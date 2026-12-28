#![cfg_attr(not(test), no_std)]

use core::ffi::c_void;
use core::mem::MaybeUninit;

const MAX_POINTS: usize = 2048;

// The abort-only library cannot participate in stack unwinding.
#[cfg(not(test))]
core::arch::global_asm!(".hidden rust_eh_personality");

#[cfg(not(test))]
#[no_mangle]
extern "C" fn rust_eh_personality() -> i32 {
    3 // _URC_FATAL_PHASE1_ERROR
}

#[cfg(not(test))]
#[panic_handler]
fn panic(_info: &core::panic::PanicInfo<'_>) -> ! {
    #[cfg(target_arch = "aarch64")]
    unsafe { core::arch::asm!("brk #0", options(noreturn, nomem, nostack)) }
    #[cfg(target_arch = "arm")]
    unsafe { core::arch::asm!("udf #0", options(noreturn, nomem, nostack)) }
    #[cfg(target_arch = "x86_64")]
    unsafe { core::arch::asm!("ud2", options(noreturn, nomem, nostack)) }
}

// The fixed JNI function-table indices are defined by the JNI specification.
#[repr(C)]
struct JniFunctions {
    before_array_length: [*const c_void; 171],
    array_length: unsafe extern "system" fn(JniEnv, *mut c_void) -> i32,
    before_float_region: [*const c_void; 41],
    set_float_region: unsafe extern "system" fn(JniEnv, *mut c_void, i32, i32, *const f32),
}

type JniEnv = *const *const JniFunctions;

fn fill_points(output: &mut [MaybeUninit<f32>], first: usize, columns: usize, step: f32) {
    let mut row = first / columns;
    let mut column = first % columns;
    for point in output.chunks_exact_mut(2) {
        point[0].write((column + 1) as f32 * step);
        point[1].write((row + 1) as f32 * step);
        column += 1;
        if column == columns {
            column = 0;
            row += 1;
        }
    }
}

#[no_mangle]
unsafe extern "system" fn Java_personal_PaperDots_fillBatch(
    env: JniEnv,
    _class: *mut c_void,
    coordinates: *mut c_void,
    first: i32,
    columns: i32,
    count: i32,
    step: f32,
) -> i32 {
    if coordinates.is_null()
        || !(0..262_144).contains(&first)
        || !(1..=262_144).contains(&columns)
        || !(1..=MAX_POINTS as i32).contains(&count)
        || !step.is_finite()
        || step < 4.0
    {
        return 0;
    }
    let length = count * 2;
    let jni = &**env;
    if (jni.array_length)(env, coordinates) < length {
        return 0;
    }
    let mut buffer = [MaybeUninit::<f32>::uninit(); MAX_POINTS * 2];
    fill_points(&mut buffer[..length as usize], first as usize, columns as usize, step);
    (jni.set_float_region)(env, coordinates, 0, length, buffer.as_ptr().cast::<f32>());
    length
}

struct LineSegments<'a> {
    floats: &'a mut [MaybeUninit<f32>],
    length: usize,
}

impl LineSegments<'_> {
    fn push(&mut self, segment: [f32; 4]) -> Option<()> {
        let end = self.length + segment.len();
        for (slot, value) in self.floats.get_mut(self.length..end)?.iter_mut().zip(segment) {
            slot.write(value);
        }
        self.length = end;
        Some(())
    }

    fn horizontal(&mut self, left: f32, width: f32, mut y: f32, bottom: f32, step: f32) -> Option<()> {
        while y < bottom {
            self.push([left, y, width, y])?;
            y += step;
        }
        Some(())
    }
}

fn fill_lines(output: &mut [MaybeUninit<f32>], width: f32, height: f32, pattern: i32, step: f32) -> Option<usize> {
    let mut lines = LineSegments { floats: output, length: 0 };
    match pattern {
        1 | 4 => {
            let spacing = step * 1.6;
            lines.horizontal(0.0, width, spacing, height - 2.0, spacing)?;
        }
        2 => {
            let mut x = step;
            while x < width {
                lines.push([x, 0.0, x, height])?;
                x += step;
            }
            lines.horizontal(0.0, width, step, height, step)?;
        }
        5 => {
            let header = height * 0.12;
            let divider = width * 0.28;
            let footer = height * 0.82;
            lines.push([0.0, header, width, header])?;
            lines.push([divider, header, divider, footer])?;
            lines.push([0.0, footer, width, footer])?;
            lines.horizontal(divider, width, header + step, footer, step)?;
        }
        _ => return None,
    }
    Some(lines.length)
}

#[no_mangle]
unsafe extern "system" fn Java_personal_PaperDots_fillLines(
    env: JniEnv,
    _class: *mut c_void,
    coordinates: *mut c_void,
    width: f32,
    height: f32,
    pattern: i32,
    step: f32,
) -> i32 {
    if coordinates.is_null() || !width.is_finite() || !height.is_finite()
        || !step.is_finite() || width <= 0.0 || height <= 0.0 || step < 4.0
    {
        return -1;
    }
    let jni = &**env;
    let capacity = (jni.array_length)(env, coordinates) as usize;
    let mut buffer = [MaybeUninit::<f32>::uninit(); MAX_POINTS * 2];
    let fit = capacity.min(buffer.len());
    let Some(length) = fill_lines(&mut buffer[..fit], width, height, pattern, step) else {
        return -1;
    };
    if length > 0 {
        (jni.set_float_region)(env, coordinates, 0, length as i32, buffer.as_ptr().cast::<f32>());
    }
    length as i32
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn batch_continues_across_row_boundary() {
        let mut out = [MaybeUninit::uninit(); 8];
        fill_points(&mut out, 2, 3, 12.5);
        let points = out.map(|value| unsafe { value.assume_init() });
        assert_eq!(points, [37.5, 12.5, 12.5, 25.0, 25.0, 25.0, 37.5, 25.0]);
    }

    #[test]
    fn grid_preserves_columns_before_rows_and_rejects_insufficient_space() {
        let mut out = [MaybeUninit::uninit(); 20];
        let count = fill_lines(&mut out, 19.0, 18.0, 2, 6.0);
        assert_eq!(count, Some(20));
        let points = out.map(|value| unsafe { value.assume_init() });
        assert_eq!(points, [6.0, 0.0, 6.0, 18.0, 12.0, 0.0, 12.0, 18.0,
                            18.0, 0.0, 18.0, 18.0, 0.0, 6.0, 19.0, 6.0, 0.0, 12.0, 19.0, 12.0]);
        assert_eq!(fill_lines(&mut out[..16], 19.0, 18.0, 2, 6.0), None);
    }
}
