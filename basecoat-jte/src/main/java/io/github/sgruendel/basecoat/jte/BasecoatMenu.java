package io.github.sgruendel.basecoat.jte;

import java.util.List;
import java.util.Objects;

/**
 * A menu of the menubar template, consisting of the button in the bar and the menu it opens. Optional fields are set
 * with {@code with*} methods, each returning a new menu. A menu is immutable and copies the list of items.
 *
 * @param label the button text
 * @param items the menu items, rendered like the dropdown menu's items
 * @param align the alignment of the menu relative to its button, rendered as {@code data-align}, e.g. {@code end};
 *     {@code null} for Basecoat's default
 */
public record BasecoatMenu(String label, List<? extends BasecoatItem> items, String align) {

    /**
     * Creates a menu.
     *
     * @throws NullPointerException if {@code label}, {@code items} or an item is {@code null}
     */
    public BasecoatMenu {

        Objects.requireNonNull(label, "label");
        Objects.requireNonNull(items, "items");
        items = List.copyOf(items);
    }

    /**
     * Creates a menu with Basecoat's default alignment.
     *
     * @param label the button text
     * @param items the menu items
     * @return the menu
     * @throws NullPointerException if {@code label} or {@code items} is {@code null}
     */
    public static BasecoatMenu of(final String label, final List<? extends BasecoatItem> items) {

        return new BasecoatMenu(label, items, null);
    }

    /**
     * Returns a copy of this menu with the given alignment.
     *
     * @param align the alignment of the menu relative to its button, e.g. {@code end}, or {@code null} for Basecoat's
     *     default
     * @return the new menu
     */
    public BasecoatMenu withAlign(final String align) {

        return new BasecoatMenu(label, items, align);
    }
}
