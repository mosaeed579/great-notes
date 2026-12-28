package personal;

import android.content.Context;
import android.view.View;
import android.widget.TextView;
import android.widget.Toast;
import java.util.Locale;

public final class NetworkNotices {
    private static final int[] CONNECTION_MESSAGES = {
            0x7f12018e, // Check connection and try again
            0x7f12018f, // Check connection
            0x7f12014a, // Server timeout
            0x7f1204ca, // Network connection required
    };

    private NetworkNotices() {}

    public static boolean isConnectionMessage(Context context, CharSequence message) {
        if (message == null || message.length() == 0) return false;
        String normalized = normalize(message);
        switch (normalized) {
            case "please check your network connection and try again":
            case "please check your network connection":
            case "please check your internet connection and try again":
            case "please check your internet connection":
            case "no internet connection":
            case "no network connection":
            case "a network connection is required":
            case "the server is not responding. please try again later":
            case "يُرجى التحقق من اتصال الشبكة والمحاولة مرة أخرى":
            case "يرجى التحقق من اتصالك بالشبكة والمحاولة مرة أخرى":
                return true;
            default:
                for (int id : CONNECTION_MESSAGES) {
                    if (normalized.equals(normalize(context.getText(id)))) return true;
                }
                return false;
        }
    }

    private static String normalize(CharSequence message) {
        String text = message.toString().trim().toLowerCase(Locale.ROOT);
        int end = text.length();
        while (end > 0 && (text.charAt(end - 1) == '.' || text.charAt(end - 1) == '。')) end--;
        return text.substring(0, end).trim();
    }

    public static boolean isConnectionPopup(View content) {
        if (content == null) return false;
        View body = content.findViewById(0x7f08040d); // id_message_textview
        return body instanceof TextView
                && isConnectionMessage(content.getContext(), ((TextView) body).getText());
    }

    public static Toast makeToast(Context context, CharSequence message, int duration) {
        if (isConnectionMessage(context, message)) return new SilentToast(context);
        return Toast.makeText(context, message, duration);
    }

    private static final class SilentToast extends Toast {
        SilentToast(Context context) { super(context); }
        @Override public void show() {}
    }
}
