package io.github.sgruendel.basecoat.jte;

import gg.jte.Content;
import java.util.Arrays;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.function.Function;

/**
 * Items passed to the Basecoat component templates. {@link Group} and {@link Separator} work in every component; each
 * component renders its own leaf types:
 *
 * <ul>
 *   <li>select and combobox: {@link Option}
 *   <li>command: {@link MenuItem}
 *   <li>dropdown menu, context menu and menubar: {@link MenuItem}, {@link CheckboxMenuItem} and {@link RadioMenuItem}
 *   <li>sidebar: {@link NavItem} and {@link Submenu}
 *   <li>navigation menu: {@link NavItem} and {@link Submenu}, without groups and separators
 * </ul>
 *
 * <p>Templates reject leaf types they don't render. Leaf labels are plain text and HTML-escaped; use the factories
 * taking {@link Content} for rich labels, which are rendered instead of the text label.
 *
 * <p>All items are immutable: they copy the lists and attribute maps passed to them, and lists must not contain
 * {@code null}. Optional fields are set with {@code with*} methods, each returning a new item.
 */
public sealed interface BasecoatItem {

    /** A separator, rendered as {@code <hr role="separator">}. */
    Separator SEPARATOR = new Separator();

    /**
     * A group of items with an optional heading.
     *
     * @param id the heading id, generated from the item position if {@code null}
     * @param label the heading text, or {@code null} for a group without heading
     * @param attrs additional HTML attributes for the group element
     * @param items the grouped items
     */
    record Group(String id, String label, Map<?, ?> attrs, List<? extends BasecoatItem> items) implements BasecoatItem {

        public Group {

            attrs = JteHelper.copyAttrs(attrs);
            items = items == null ? null : List.copyOf(items);
        }

        /**
         * Creates a group with a heading.
         *
         * @param label the heading text
         * @param items the grouped items
         * @return the group, with the heading id generated from the item position
         */
        public static Group of(final String label, final List<? extends BasecoatItem> items) {

            return new Group(null, label, null, items);
        }

        /**
         * Creates a group without heading, e.g. to group the radio items of a menu.
         *
         * @param items the grouped items
         * @return the group
         */
        public static Group of(final List<? extends BasecoatItem> items) {

            return new Group(null, null, null, items);
        }

        /**
         * Returns a copy of this group with the given heading id.
         *
         * @param id the heading id, or {@code null} to generate it from the item position
         * @return the new group
         */
        public Group withId(final String id) {

            return new Group(id, label, attrs, items);
        }

        /**
         * Returns a copy of this group with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the group element, rendered by {@link JteHelper#attrs(Map)}
         * @return the new group
         */
        public Group withAttrs(final Map<?, ?> attrs) {

            return new Group(id, label, attrs, items);
        }

        /**
         * Returns a copy of this group with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new group
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public Group withAttr(final String attrName, final Object attrValue) {

            return new Group(id, label, JteHelper.withAttr(attrs, attrName, attrValue), items);
        }
    }

    /** A separator. Use {@link BasecoatItem#SEPARATOR}. */
    record Separator() implements BasecoatItem {}

    /**
     * An option of a select or combobox.
     *
     * @param label the option text; also rendered as {@code data-label} when {@code content} is set, which the select
     *     trigger then shows instead of the content
     * @param content rich option content, rendered instead of {@code label}
     * @param value the submitted value; if {@code null}, the select and combobox submit the trimmed {@code label}. Set
     *     a value for an option with rich content but no label, whose submitted text is only known in the browser
     * @param attrs additional HTML attributes for the option element
     */
    record Option(String label, Content content, String value, Map<?, ?> attrs) implements BasecoatItem {

        public Option {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
        }

        /**
         * Creates an option with a text label.
         *
         * @param label the option text
         * @param value the submitted value
         * @return the option
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static Option of(final String label, final String value) {

            return new Option(label, null, value, null);
        }

        /**
         * Creates an option with rich content. Set a text label with {@link #withLabel(String)} for the select trigger
         * to show instead of the content.
         *
         * @param content the option content
         * @param value the submitted value
         * @return the option
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static Option of(final Content content, final String value) {

            return new Option(null, content, value, null);
        }

        /**
         * Creates options from a map of labels by value, in the iteration order of the map.
         *
         * @param labelsByValue the labels by value, e.g. names by ID
         * @return the options, with the keys converted by {@link JteHelper#value(Object)}
         */
        public static List<Option> listOf(final Map<?, String> labelsByValue) {

            return labelsByValue.entrySet().stream()
                    .map(entry -> of(entry.getValue(), JteHelper.value(entry.getKey())))
                    .toList();
        }

        /**
         * Creates options from enum constants, in the given order.
         *
         * @param <E> the enum type
         * @param values the enum constants, e.g. {@code Status.values()}
         * @param label the function returning the label of a constant, e.g. {@code Status::getDisplayName}
         * @return the options, with the constant names as values
         */
        public static <E extends Enum<E>> List<Option> listOf(
                final E[] values, final Function<? super E, String> label) {

            return Arrays.stream(values)
                    .map(value -> of(label.apply(value), value.name()))
                    .toList();
        }

        /**
         * Creates options from values, in the iteration order of the collection.
         *
         * @param values the values, e.g. page sizes; must not contain {@code null}
         * @return the options, with the string representations as labels and the values converted by
         *     {@link JteHelper#value(Object)}
         */
        public static List<Option> listOf(final Collection<?> values) {

            return values.stream()
                    .map(value -> of(value.toString(), JteHelper.value(value)))
                    .toList();
        }

        /**
         * Returns a copy of this option with the given text label. For an option with rich content, the select trigger
         * shows this label instead of the content.
         *
         * @param label the option text
         * @return the new option
         * @throws IllegalArgumentException if {@code label} is {@code null} and this option has no content
         */
        public Option withLabel(final String label) {

            return new Option(label, content, value, attrs);
        }

        /**
         * Returns a copy of this option with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the option element, rendered by {@link JteHelper#attrs(Map)}
         * @return the new option
         */
        public Option withAttrs(final Map<?, ?> attrs) {

            return new Option(label, content, value, attrs);
        }

        /**
         * Returns a copy of this option with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new option
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public Option withAttr(final String attrName, final Object attrValue) {

            return new Option(label, content, value, JteHelper.withAttr(attrs, attrName, attrValue));
        }
    }

    /**
     * An entry of a dropdown menu, context menu, menubar or command menu, rendered as a link if {@code url} is set.
     *
     * @param label the entry text
     * @param content rich entry content, rendered instead of {@code label}
     * @param url the link target
     * @param icon an icon rendered before the label
     * @param keywords additional search terms, used by the command menu only
     * @param shortcut a keyboard shortcut hint rendered after the label, e.g. {@code ⌘S}; not used by the command menu
     * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
     * @param attrs additional HTML attributes for the entry element
     */
    record MenuItem(
            String label,
            Content content,
            String url,
            Content icon,
            String keywords,
            String shortcut,
            boolean disabled,
            Map<?, ?> attrs)
            implements BasecoatItem {

        public MenuItem {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
        }

        /**
         * Creates an entry with a text label.
         *
         * @param label the entry text
         * @return the entry
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static MenuItem of(final String label) {

            return new MenuItem(label, null, null, null, null, null, false, null);
        }

        /**
         * Creates an entry with rich content.
         *
         * @param content the entry content
         * @return the entry
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static MenuItem of(final Content content) {

            return new MenuItem(null, content, null, null, null, null, false, null);
        }

        /**
         * Creates an entry with a text label, rendered as a link.
         *
         * @param label the entry text
         * @param url the link target, or {@code null} to render the entry without link
         * @return the entry
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static MenuItem of(final String label, final String url) {

            return new MenuItem(label, null, url, null, null, null, false, null);
        }

        /**
         * Creates an entry with rich content, rendered as a link.
         *
         * @param content the entry content
         * @param url the link target, or {@code null} to render the entry without link
         * @return the entry
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static MenuItem of(final Content content, final String url) {

            return new MenuItem(null, content, url, null, null, null, false, null);
        }

        /**
         * Returns a copy of this entry with the given icon, rendered before the label.
         *
         * @param icon the icon, e.g. an inline SVG
         * @return the new entry
         */
        public MenuItem withIcon(final Content icon) {

            return new MenuItem(label, content, url, icon, keywords, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given search terms, which only the command menu uses.
         *
         * @param keywords additional search terms, separated by spaces
         * @return the new entry
         */
        public MenuItem withKeywords(final String keywords) {

            return new MenuItem(label, content, url, icon, keywords, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given keyboard shortcut hint, which the command menu doesn't render.
         *
         * @param shortcut the shortcut hint, rendered as {@code <kbd>} after the label, e.g. {@code ⌘S}
         * @return the new entry
         */
        public MenuItem withShortcut(final String shortcut) {

            return new MenuItem(label, content, url, icon, keywords, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given disabled state.
         *
         * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
         * @return the new entry
         */
        public MenuItem withDisabled(final boolean disabled) {

            return new MenuItem(label, content, url, icon, keywords, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the entry element, rendered by {@link JteHelper#attrs(Map)}
         * @return the new entry
         */
        public MenuItem withAttrs(final Map<?, ?> attrs) {

            return new MenuItem(label, content, url, icon, keywords, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new entry
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public MenuItem withAttr(final String attrName, final Object attrValue) {

            return new MenuItem(
                    label,
                    content,
                    url,
                    icon,
                    keywords,
                    shortcut,
                    disabled,
                    JteHelper.withAttr(attrs, attrName, attrValue));
        }
    }

    /**
     * A menu entry with a checked state, rendered with a check indicator by the dropdown menu, context menu and menubar.
     */
    sealed interface CheckableMenuItem extends BasecoatItem {

        /**
         * Returns the entry text.
         *
         * @return the entry text, or {@code null} if {@link #content()} is set
         */
        String label();

        /**
         * Returns the rich entry content, rendered instead of {@link #label()}.
         *
         * @return the entry content, or {@code null} if {@link #label()} is set
         */
        Content content();

        /**
         * Returns whether the entry is checked.
         *
         * @return {@code true} if the entry is rendered with {@code aria-checked="true"}
         */
        boolean checked();

        /**
         * Returns the keyboard shortcut hint rendered after the label.
         *
         * @return the shortcut hint, or {@code null} for none
         */
        String shortcut();

        /**
         * Returns whether the entry is disabled.
         *
         * @return {@code true} if the entry is rendered with {@code aria-disabled="true"}
         */
        boolean disabled();

        /**
         * Returns the additional HTML attributes for the entry element.
         *
         * @return the attributes, or {@code null} for none
         */
        Map<?, ?> attrs();
    }

    /**
     * A menu entry toggling an option on and off, rendered with {@code role="menuitemcheckbox"}.
     *
     * @param label the entry text
     * @param content rich entry content, rendered instead of {@code label}
     * @param checked whether the entry is checked
     * @param shortcut a keyboard shortcut hint rendered after the label, e.g. {@code ⌘S}
     * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
     * @param attrs additional HTML attributes for the entry element
     */
    record CheckboxMenuItem(
            String label, Content content, boolean checked, String shortcut, boolean disabled, Map<?, ?> attrs)
            implements CheckableMenuItem {

        public CheckboxMenuItem {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
        }

        /**
         * Creates an entry with a text label.
         *
         * @param label the entry text
         * @param checked whether the entry is checked
         * @return the entry
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static CheckboxMenuItem of(final String label, final boolean checked) {

            return new CheckboxMenuItem(label, null, checked, null, false, null);
        }

        /**
         * Creates an entry with rich content.
         *
         * @param content the entry content
         * @param checked whether the entry is checked
         * @return the entry
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static CheckboxMenuItem of(final Content content, final boolean checked) {

            return new CheckboxMenuItem(null, content, checked, null, false, null);
        }

        /**
         * Returns a copy of this entry with the given keyboard shortcut hint.
         *
         * @param shortcut the shortcut hint, rendered as {@code <kbd>} after the label, e.g. {@code ⌘S}
         * @return the new entry
         */
        public CheckboxMenuItem withShortcut(final String shortcut) {

            return new CheckboxMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given disabled state.
         *
         * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
         * @return the new entry
         */
        public CheckboxMenuItem withDisabled(final boolean disabled) {

            return new CheckboxMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the entry element, rendered by {@link JteHelper#attrs(Map)}; {@code role} and
         *     {@code aria-checked} are ignored
         * @return the new entry
         */
        public CheckboxMenuItem withAttrs(final Map<?, ?> attrs) {

            return new CheckboxMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name; {@code role} and {@code aria-checked} are ignored
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new entry
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public CheckboxMenuItem withAttr(final String attrName, final Object attrValue) {

            return new CheckboxMenuItem(
                    label, content, checked, shortcut, disabled, JteHelper.withAttr(attrs, attrName, attrValue));
        }
    }

    /**
     * A menu entry choosing one of several options, rendered with {@code role="menuitemradio"}. Put the entries of one
     * choice in a {@link Group}: when one is selected, Basecoat's menu scripts uncheck the other radio entries of the
     * same group, or of the whole menu for entries outside a group.
     *
     * @param label the entry text
     * @param content rich entry content, rendered instead of {@code label}
     * @param checked whether the entry is checked
     * @param shortcut a keyboard shortcut hint rendered after the label, e.g. {@code ⌘S}
     * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
     * @param attrs additional HTML attributes for the entry element
     */
    record RadioMenuItem(
            String label, Content content, boolean checked, String shortcut, boolean disabled, Map<?, ?> attrs)
            implements CheckableMenuItem {

        public RadioMenuItem {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
        }

        /**
         * Creates an entry with a text label.
         *
         * @param label the entry text
         * @param checked whether the entry is checked
         * @return the entry
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static RadioMenuItem of(final String label, final boolean checked) {

            return new RadioMenuItem(label, null, checked, null, false, null);
        }

        /**
         * Creates an entry with rich content.
         *
         * @param content the entry content
         * @param checked whether the entry is checked
         * @return the entry
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static RadioMenuItem of(final Content content, final boolean checked) {

            return new RadioMenuItem(null, content, checked, null, false, null);
        }

        /**
         * Returns a copy of this entry with the given keyboard shortcut hint.
         *
         * @param shortcut the shortcut hint, rendered as {@code <kbd>} after the label, e.g. {@code ⌘S}
         * @return the new entry
         */
        public RadioMenuItem withShortcut(final String shortcut) {

            return new RadioMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given disabled state.
         *
         * @param disabled whether the entry is rendered with {@code aria-disabled="true"}
         * @return the new entry
         */
        public RadioMenuItem withDisabled(final boolean disabled) {

            return new RadioMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the entry element, rendered by {@link JteHelper#attrs(Map)}; {@code role} and
         *     {@code aria-checked} are ignored
         * @return the new entry
         */
        public RadioMenuItem withAttrs(final Map<?, ?> attrs) {

            return new RadioMenuItem(label, content, checked, shortcut, disabled, attrs);
        }

        /**
         * Returns a copy of this entry with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name; {@code role} and {@code aria-checked} are ignored
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new entry
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public RadioMenuItem withAttr(final String attrName, final Object attrValue) {

            return new RadioMenuItem(
                    label, content, checked, shortcut, disabled, JteHelper.withAttr(attrs, attrName, attrValue));
        }
    }

    /**
     * A link of the sidebar or navigation menu.
     *
     * @param label the link text
     * @param content rich link content, rendered instead of {@code label}
     * @param url the link target; the sidebar renders {@code #} if {@code null}
     * @param current whether the link is rendered with {@code aria-current="page"}
     * @param icon an icon rendered before the label
     * @param description a description rendered below the label in a navigation menu panel; the sidebar and top-level
     *     navigation menu links don't render it
     * @param attrs additional HTML attributes for the link element
     */
    record NavItem(
            String label,
            Content content,
            String url,
            boolean current,
            Content icon,
            String description,
            Map<?, ?> attrs)
            implements BasecoatItem {

        public NavItem {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
        }

        /**
         * Creates a link with a text label.
         *
         * @param label the link text
         * @param url the link target
         * @return the link
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static NavItem of(final String label, final String url) {

            return new NavItem(label, null, url, false, null, null, null);
        }

        /**
         * Creates a link with rich content.
         *
         * @param content the link content
         * @param url the link target
         * @return the link
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static NavItem of(final Content content, final String url) {

            return new NavItem(null, content, url, false, null, null, null);
        }

        /**
         * Returns a copy of this link with the given current page state.
         *
         * @param current whether the link is rendered with {@code aria-current="page"}
         * @return the new link
         */
        public NavItem withCurrent(final boolean current) {

            return new NavItem(label, content, url, current, icon, description, attrs);
        }

        /**
         * Returns a copy of this link with the given icon, rendered before the label.
         *
         * @param icon the icon, e.g. an inline SVG
         * @return the new link
         */
        public NavItem withIcon(final Content icon) {

            return new NavItem(label, content, url, current, icon, description, attrs);
        }

        /**
         * Returns a copy of this link with the given description, rendered below the label in a navigation menu panel.
         *
         * @param description the description text
         * @return the new link
         */
        public NavItem withDescription(final String description) {

            return new NavItem(label, content, url, current, icon, description, attrs);
        }

        /**
         * Returns a copy of this link with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the link element, rendered by {@link JteHelper#attrs(Map)}
         * @return the new link
         */
        public NavItem withAttrs(final Map<?, ?> attrs) {

            return new NavItem(label, content, url, current, icon, description, attrs);
        }

        /**
         * Returns a copy of this link with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new link
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public NavItem withAttr(final String attrName, final Object attrValue) {

            return new NavItem(
                    label, content, url, current, icon, description, JteHelper.withAttr(attrs, attrName, attrValue));
        }
    }

    /**
     * A collapsible sidebar submenu, or a navigation menu dropdown.
     *
     * @param label the summary or button text
     * @param content rich summary or button content, rendered instead of {@code label}
     * @param icon an icon rendered before the label
     * @param open whether the sidebar submenu is initially expanded; ignored by the navigation menu
     * @param align the alignment of the navigation menu dropdown relative to its button, rendered as
     *     {@code data-align}, e.g. {@code end}; {@code null} for the navigation menu's default; ignored by the sidebar
     * @param attrs additional HTML attributes for the sidebar's {@code details} element, or for the navigation menu
     *     dropdown's list of links
     * @param items the submenu items
     */
    record Submenu(
            String label,
            Content content,
            Content icon,
            boolean open,
            String align,
            Map<?, ?> attrs,
            List<? extends BasecoatItem> items)
            implements BasecoatItem {

        public Submenu {

            requireLabel(label, content);
            attrs = JteHelper.copyAttrs(attrs);
            items = items == null ? null : List.copyOf(items);
        }

        /**
         * Creates a collapsed submenu with a text label.
         *
         * @param label the summary text
         * @param items the submenu items
         * @return the submenu
         * @throws IllegalArgumentException if {@code label} is {@code null}
         */
        public static Submenu of(final String label, final List<? extends BasecoatItem> items) {

            return new Submenu(label, null, null, false, null, null, items);
        }

        /**
         * Creates a collapsed submenu with rich content.
         *
         * @param content the summary content
         * @param items the submenu items
         * @return the submenu
         * @throws IllegalArgumentException if {@code content} is {@code null}
         */
        public static Submenu of(final Content content, final List<? extends BasecoatItem> items) {

            return new Submenu(null, content, null, false, null, null, items);
        }

        /**
         * Returns a copy of this submenu with the given icon, rendered before the label.
         *
         * @param icon the icon, e.g. an inline SVG
         * @return the new submenu
         */
        public Submenu withIcon(final Content icon) {

            return new Submenu(label, content, icon, open, align, attrs, items);
        }

        /**
         * Returns a copy of this submenu with the given expanded state.
         *
         * @param open whether the submenu is initially expanded
         * @return the new submenu
         */
        public Submenu withOpen(final boolean open) {

            return new Submenu(label, content, icon, open, align, attrs, items);
        }

        /**
         * Returns a copy of this submenu with the given alignment of its navigation menu dropdown.
         *
         * @param align the alignment of the dropdown relative to its button, e.g. {@code end}, or {@code null} for the
         *     navigation menu's default
         * @return the new submenu
         */
        public Submenu withAlign(final String align) {

            return new Submenu(label, content, icon, open, align, attrs, items);
        }

        /**
         * Returns a copy of this submenu with the given additional HTML attributes, replacing any set before.
         *
         * @param attrs the attributes for the sidebar's {@code details} element or the navigation menu dropdown's list of
         *     links, rendered by {@link JteHelper#attrs(Map)}
         * @return the new submenu
         */
        public Submenu withAttrs(final Map<?, ?> attrs) {

            return new Submenu(label, content, icon, open, align, attrs, items);
        }

        /**
         * Returns a copy of this submenu with the given additional HTML attribute set, keeping the others.
         *
         * @param attrName the attribute name
         * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
         *     attribute
         * @return the new submenu
         * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
         */
        public Submenu withAttr(final String attrName, final Object attrValue) {

            return new Submenu(
                    label, content, icon, open, align, JteHelper.withAttr(attrs, attrName, attrValue), items);
        }
    }

    private static void requireLabel(final String label, final Content content) {

        if (label == null && content == null) {
            throw new IllegalArgumentException("label or content is required");
        }
    }
}
