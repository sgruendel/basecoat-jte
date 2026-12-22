package io.github.sgruendel.basecoat.jte;

import gg.jte.TemplateOutput;
import gg.jte.html.escape.Escape;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;
import java.util.regex.Pattern;

/**
 * Helpers for the Basecoat component templates, mainly for rendering the HTML attribute maps the templates take as
 * {@code *Attrs} parameters.
 *
 * <p>Attribute maps render each entry as an HTML attribute, with the key's string representation as name: a
 * {@code null} or {@code false} value omits the attribute, {@code true} renders it without value, e.g.
 * {@code disabled}, and any other value is rendered as escaped string, e.g. {@code data-x="1"}.
 *
 * <p>Event handler attributes ({@code on*}) take complete, trusted JavaScript handlers. HTML escaping preserves the
 * code when the browser reads the attribute. Never include user input in a handler.
 */
public final class JteHelper {

    // see https://html.spec.whatwg.org/multipage/syntax.html#attributes-2 for valid attribute names
    private static final Pattern HTML_ATTR_NAME = Pattern.compile("^(?!.*[\\p{Cntrl} \"'/>=])"
            + "(?!.*[\\x{FDD0}-\\x{FDEF}\\x{FFFE}\\x{FFFF}\\x{1FFFE}\\x{1FFFF}\\x{2FFFE}\\x{2FFFF}"
            + "\\x{3FFFE}\\x{3FFFF}\\x{4FFFE}\\x{4FFFF}\\x{5FFFE}\\x{5FFFF}\\x{6FFFE}\\x{6FFFF}"
            + "\\x{7FFFE}\\x{7FFFF}\\x{8FFFE}\\x{8FFFF}\\x{9FFFE}\\x{9FFFF}\\x{AFFFE}\\x{AFFFF}"
            + "\\x{BFFFE}\\x{BFFFF}\\x{CFFFE}\\x{CFFFF}\\x{DFFFE}\\x{DFFFF}\\x{EFFFE}\\x{EFFFF}"
            + "\\x{FFFFE}\\x{FFFFF}\\x{10FFFE}\\x{10FFFF}]).+$");

    private JteHelper() {}

    /**
     * Renders HTML attributes, to be written with {@code $unsafe{...}} into an element's start tag.
     *
     * <p>A {@code null} value omits the attribute. A {@link Boolean} value renders a boolean HTML attribute: {@code
     * true} renders the attribute name only and {@code false} omits it. ARIA attributes ({@code aria-*}) are no boolean
     * attributes, so their {@link Boolean} values are rendered as {@code "true"} and {@code "false"}, e.g. {@code
     * aria-disabled="true"}, which Basecoat's scripts check for.
     *
     * @param attrs the attributes, may be {@code null}
     * @return the attributes, each preceded by a space, or {@code null} if {@code attrs} is {@code null} or empty
     * @throws IllegalArgumentException if an attribute name is not a valid HTML attribute name
     */
    public static String attrs(final Map<?, ?> attrs) {

        if (attrs == null || attrs.isEmpty()) {
            return null;
        }

        final StringBuilder sb = new StringBuilder();
        attrs.forEach((k, v) -> sb.append(htmlAttr(k.toString(), v)));
        return sb.toString();
    }

    /**
     * Renders HTML attributes except one, which the template renders itself, e.g. {@code class} merged with the
     * component's own class by {@link #classAppend(String, Map)}.
     *
     * @param attrs the attributes, may be {@code null}
     * @param keyToSkip the key of the attribute not to render
     * @return the remaining attributes, each preceded by a space, or {@code null} if {@code attrs} is {@code null} or
     *     empty
     * @throws IllegalArgumentException if an attribute name is not a valid HTML attribute name
     * @see #attrs(Map)
     */
    public static String attrs(final Map<?, ?> attrs, final Object keyToSkip) {

        if (attrs == null || attrs.isEmpty()) {
            return null;
        }

        final StringBuilder sb = new StringBuilder();
        attrs.entrySet().stream()
                .filter(entry -> !Objects.equals(keyToSkip, entry.getKey()))
                .forEach(entry -> sb.append(htmlAttr(entry.getKey().toString(), entry.getValue())));
        return sb.toString();
    }

    /**
     * Renders HTML attributes except the ones the template renders itself.
     *
     * @param attrs the attributes, may be {@code null}
     * @param keysToSkip the keys of the attributes not to render, may be {@code null}
     * @return the remaining attributes, each preceded by a space, or {@code null} if {@code attrs} is {@code null} or
     *     empty
     * @throws IllegalArgumentException if an attribute name is not a valid HTML attribute name
     * @see #attrs(Map)
     */
    public static String attrs(final Map<?, ?> attrs, final List<?> keysToSkip) {

        if (attrs == null || attrs.isEmpty()) {
            return null;
        }
        if (keysToSkip == null || keysToSkip.isEmpty()) {
            return attrs(attrs);
        }

        final StringBuilder sb = new StringBuilder();
        attrs.entrySet().stream()
                .filter(entry -> !keysToSkip.contains(entry.getKey()))
                .forEach(entry -> sb.append(htmlAttr(entry.getKey().toString(), entry.getValue())));
        return sb.toString();
    }

    /**
     * Checks if an attribute map renders an attribute, so a template only renders its own default for that attribute
     * if the caller didn't set it, e.g. a default {@code aria-label}.
     *
     * @param attrs the attributes, may be {@code null}
     * @param key the key of the attribute
     * @return {@code true} if {@link #attrs(Map)} renders the attribute: its value is not {@code null}, and not
     *     {@code false} unless it is an ARIA attribute
     */
    public static boolean hasAttr(final Map<?, ?> attrs, final Object key) {

        if (attrs == null || attrs.isEmpty() || key == null) {
            return false;
        }
        return isRendered(key.toString(), attrs.get(key));
    }

    /**
     * Adds handlers that close a dialog when a click starts and ends on its backdrop. Matches attribute names
     * case-insensitively and appends the caller's trusted handlers after the built-in ones.
     *
     * @param attrs the dialog attributes, may be {@code null}
     * @return an unmodifiable copy with the combined {@code onpointerdown} and {@code onclick} handlers
     */
    public static Map<?, ?> withOverlayClickHandlers(final Map<?, ?> attrs) {

        final Map<Object, Object> merged = new LinkedHashMap<>();
        merged.put("onpointerdown", "this.dataset.backdropPress = event.target === this");
        merged.put("onclick", "if (event.target === this && this.dataset.backdropPress === 'true') this.close()");
        if (attrs != null) {
            attrs.forEach((key, value) -> {
                final String name = key.toString().toLowerCase(Locale.ROOT);
                if ("onclick".equals(name) || "onpointerdown".equals(name)) {
                    if (isRendered(name, value)) {
                        merged.put(name, merged.get(name) + "; " + value);
                    }
                } else {
                    merged.put(key, value);
                }
            });
        }
        return Collections.unmodifiableMap(merged);
    }

    /**
     * Returns the {@code class} attribute of an attribute map.
     *
     * @param attrs the attributes, may be {@code null}
     * @return the string representation of the {@code class} value, or {@code null} if it is missing or empty
     */
    public static String clazz(final Map<?, ?> attrs) {

        if (attrs != null && !attrs.isEmpty()) {
            final Object clazz = attrs.get("class");
            if (clazz != null) {
                final var classString = String.valueOf(clazz);
                if (!classString.isEmpty()) {
                    return classString;
                }
            }
        }
        return null;
    }

    /**
     * Appends the {@code class} attribute of an attribute map to a component's own class.
     *
     * @param className the component's own class, e.g. {@code tabs}
     * @param attrs the attributes, may be {@code null}
     * @return {@code className}, followed by a space and the {@code class} value if it is set and not empty
     */
    public static String classAppend(final String className, final Map<?, ?> attrs) {

        if (attrs != null && !attrs.isEmpty()) {
            final Object classAppend = attrs.get("class");
            if (classAppend != null) {
                final var classAppendString = String.valueOf(classAppend);
                if (!classAppendString.isEmpty()) {
                    return className + " " + classAppendString;
                }
            }
        }
        return className;
    }

    /**
     * Converts a value to the string submitted by a form control, e.g. the selected value of a select or combobox.
     *
     * @param value the value to convert, e.g. an ID or an enum constant
     * @return the name of an enum constant, the string representation of any other value, or {@code null} for
     *     {@code null}
     */
    public static String value(final Object value) {

        return switch (value) {
            case null -> null;
            case Enum<?> constant -> constant.name();
            default -> value.toString();
        };
    }

    /**
     * Returns a copy of an attribute map with one attribute set or removed, backing the {@code withAttr} methods.
     *
     * @param attrs the attributes, may be {@code null}
     * @param attrName the attribute name
     * @param attrValue the attribute value, rendered by {@link #attrs(Map)}, or {@code null} to remove the attribute
     * @return an unmodifiable copy of {@code attrs} in insertion order, with the attribute added last if it is new
     * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
     */
    static Map<?, ?> withAttr(final Map<?, ?> attrs, final String attrName, final Object attrValue) {

        requireHtmlAttrName(attrName);
        final Map<Object, Object> copy = attrs == null ? new LinkedHashMap<>() : new LinkedHashMap<>(attrs);
        if (attrValue == null) {
            copy.remove(attrName);
        } else {
            copy.put(attrName, attrValue);
        }
        return Collections.unmodifiableMap(copy);
    }

    /**
     * Copies an attribute map, so later changes to it don't affect the item it was passed to. Unlike
     * {@link Map#copyOf(Map)}, the copy keeps the insertion order and {@code null} values, which omit an attribute.
     *
     * @param attrs the attributes, may be {@code null}
     * @return an unmodifiable copy of {@code attrs}, or {@code null} if {@code attrs} is {@code null}
     */
    static Map<?, ?> copyAttrs(final Map<?, ?> attrs) {

        return attrs == null ? null : Collections.unmodifiableMap(new LinkedHashMap<>(attrs));
    }

    private static void requireHtmlAttrName(final String name) {

        if (name == null || !HTML_ATTR_NAME.matcher(name).matches()) {
            throw new IllegalArgumentException("Illegal HTML attribute name " + name);
        }
    }

    private static boolean isAriaAttr(final String name) {

        return name.regionMatches(true, 0, "aria-", 0, "aria-".length());
    }

    private static boolean isRendered(final String name, final Object value) {

        return value != null && (!Boolean.FALSE.equals(value) || isAriaAttr(name));
    }

    private static String htmlAttr(final String name, final Object value) {

        requireHtmlAttrName(name);
        if (!isRendered(name, value)) {
            return "";
        }
        if (value instanceof Boolean && !isAriaAttr(name)) {
            return " " + name;
        }
        return " %s=\"%s\"".formatted(name, escapeHtmlAttributeValue(value.toString()));
    }

    private static String escapeHtmlAttributeValue(final String value) {

        final StringBuilder sb = new StringBuilder();
        final TemplateOutput to = new StringBuilderTemplateOutput(sb);

        Escape.htmlAttribute(value, to);
        return sb.toString();
    }

    private record StringBuilderTemplateOutput(StringBuilder sb) implements TemplateOutput {

        @Override
        public void writeContent(final String value) {

            sb.append(value);
        }

        @Override
        public void writeContent(final String value, final int beginIndex, final int endIndex) {

            sb.append(value, beginIndex, endIndex);
        }
    }
}
