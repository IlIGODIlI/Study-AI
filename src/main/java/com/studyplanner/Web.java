package com.studyplanner;

import jakarta.servlet.http.HttpServletRequest;

/** Helpers for reading forms and writing pages safely. */
public final class Web {

    /** A mistake in a form. The message is shown to the user. */
    public static class BadInput extends Exception {
        public BadInput(String message) {
            super(message);
        }
    }

    private Web() {
    }

    public static double number(HttpServletRequest request, String name, double min, double max) throws BadInput {
        return number(name, request.getParameter(name), min, max);
    }

    static double number(String name, String text, double min, double max) throws BadInput {
        try {
            double value = Double.parseDouble(text == null ? "" : text.trim());
            if (value >= min && value <= max) { // false for NaN too
                return value;
            }
        } catch (NumberFormatException ignored) {
            // falls through to the message below
        }
        throw new BadInput(String.format("%s must be a number from %.0f to %.0f", name, min, max));
    }

    /** Makes text safe inside HTML and quoted attributes. */
    public static String escape(Object value) {
        return String.valueOf(value).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }

    /** Writes text as a JavaScript string that can't close the surrounding script tag. */
    public static String script(String value) {
        StringBuilder out = new StringBuilder("\"");
        for (char c : value.toCharArray()) {
            if (Character.isLetterOrDigit(c) || c == ' ') {
                out.append(c);
            } else {
                out.append(String.format("\\u%04x", (int) c));
            }
        }
        return out.append('"').toString();
    }
}
