package io.github.sgruendel.basecoat.jte;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import gg.jte.Content;
import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Group;
import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Option;
import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class BasecoatItemTest {

    private static final Content CONTENT = output -> output.writeContent("<b>rich</b>");

    @Test
    void optionFactoriesSetLabelOrContent() {

        final var text = Option.of("Apple", "apple");
        assertEquals("Apple", text.label());
        assertNull(text.content());
        assertEquals("apple", text.value());

        final var rich = Option.of(CONTENT, "apple").withLabel("Apple").withAttrs(Map.of("data-x", "1"));
        assertEquals("Apple", rich.label());
        assertSame(CONTENT, rich.content());
        assertEquals("apple", rich.value());
        assertEquals(Map.of("data-x", "1"), rich.attrs());
    }

    private enum Color {
        LIGHT_BLUE,
        RED;

        @Override
        public String toString() {

            return name().charAt(0) + name().substring(1).toLowerCase().replace('_', ' ');
        }
    }

    @Test
    void optionListOfMapKeepsIterationOrderAndConvertsKeys() {

        final Map<Object, String> labelsByValue = new LinkedHashMap<>();
        labelsByValue.put(2L, "Marine");
        labelsByValue.put(1L, "Aviation");
        labelsByValue.put(Color.LIGHT_BLUE, "Sky");

        assertEquals(
                List.of(Option.of("Marine", "2"), Option.of("Aviation", "1"), Option.of("Sky", "LIGHT_BLUE")),
                Option.listOf(labelsByValue));
    }

    @Test
    void optionListOfEnumUsesLabelFunctionAndNames() {

        assertEquals(
                List.of(Option.of("light blue", "LIGHT_BLUE"), Option.of("red", "RED")),
                Option.listOf(
                        Color.values(), color -> color.name().toLowerCase().replace('_', ' ')));
    }

    @Test
    void optionListOfCollectionUsesStringRepresentationAsLabel() {

        assertEquals(List.of(Option.of("10", "10"), Option.of("25", "25")), Option.listOf(List.of(10, 25)));
        assertEquals(
                List.of(Option.of("Light blue", "LIGHT_BLUE"), Option.of("Red", "RED")),
                Option.listOf(List.of(Color.values())));
    }

    @Test
    void menuItemWithersReturnUpdatedCopies() {

        final var item = MenuItem.of("Profile", "/profile");
        final var updated = item.withIcon(CONTENT)
                .withKeywords("account")
                .withShortcut("⇧⌘P")
                .withDisabled(true)
                .withAttrs(Map.of("data-x", "1"));

        assertNull(item.icon());
        assertFalse(item.disabled());
        assertEquals("Profile", updated.label());
        assertEquals("/profile", updated.url());
        assertSame(CONTENT, updated.icon());
        assertEquals("account", updated.keywords());
        assertEquals("⇧⌘P", updated.shortcut());
        assertTrue(updated.disabled());
        assertEquals(Map.of("data-x", "1"), updated.attrs());
        assertSame(CONTENT, MenuItem.of(CONTENT).content());
    }

    @Test
    void menuItemFactoriesAcceptUrl() {

        assertEquals("/profile", MenuItem.of("Profile", "/profile").url());
        assertEquals("/profile", MenuItem.of(CONTENT, "/profile").url());
        assertNull(MenuItem.of("Profile").url());
        assertNull(MenuItem.of(CONTENT).url());
    }

    @Test
    void checkableMenuItemsSetCheckedStateAndOptionalFields() {

        final var checkbox = CheckboxMenuItem.of("Status Bar", true)
                .withShortcut("⌘B")
                .withDisabled(true)
                .withAttrs(Map.of("data-x", "1"));
        assertEquals(new CheckboxMenuItem("Status Bar", null, true, "⌘B", true, Map.of("data-x", "1")), checkbox);
        assertFalse(CheckboxMenuItem.of(CONTENT, false).checked());

        final var radio = RadioMenuItem.of(CONTENT, false).withShortcut("⌘T");
        assertEquals(new RadioMenuItem(null, CONTENT, false, "⌘T", false, null), radio);
        assertTrue(RadioMenuItem.of("Top", true).checked());
    }

    @Test
    void sidebarItemsSupportCurrentOpenAndIcons() {

        final var home = NavItem.of("Home", "/").withCurrent(true).withIcon(CONTENT);
        assertTrue(home.current());
        assertSame(CONTENT, home.icon());
        assertEquals("Start page", home.withDescription("Start page").description());
        assertEquals("/", NavItem.of(CONTENT, "/").url());

        final var submenu = Submenu.of("Settings", List.of(home)).withOpen(true).withIcon(CONTENT);
        assertTrue(submenu.open());
        assertEquals(List.of(home), submenu.items());
        assertNull(submenu.align());
        assertEquals("end", submenu.withAlign("end").align());
        assertTrue(submenu.withAlign("end").open());
        assertSame(CONTENT, Submenu.of(CONTENT, List.of()).content());
    }

    @Test
    void groupsAcceptAnyItemListAndOptionalLabel() {

        final List<Option> options = List.of(Option.of("Apple", "apple"));
        final var group = Group.of("Fruits", options).withId("fruits").withAttrs(Map.of("data-x", "1"));
        assertEquals("fruits", group.id());
        assertEquals("Fruits", group.label());
        assertEquals(options, group.items());

        final var unlabeled = Group.of(List.of(BasecoatItem.SEPARATOR));
        assertNull(unlabeled.label());
        assertSame(BasecoatItem.SEPARATOR, unlabeled.items().getFirst());
    }

    @Test
    void leavesRequireLabelOrContent() {

        assertThrows(IllegalArgumentException.class, () -> Option.of((String) null, "x"));
        assertThrows(IllegalArgumentException.class, () -> MenuItem.of((Content) null));
        assertThrows(IllegalArgumentException.class, () -> MenuItem.of((String) null, "/"));
        assertThrows(IllegalArgumentException.class, () -> NavItem.of((String) null, "/"));
        assertThrows(IllegalArgumentException.class, () -> Submenu.of((Content) null, List.of()));
        assertThrows(IllegalArgumentException.class, () -> CheckboxMenuItem.of((String) null, true));
        assertThrows(IllegalArgumentException.class, () -> RadioMenuItem.of((Content) null, true));
    }

    @Test
    void withAttrMergesIntoExistingAttrsAndKeepsOtherFields() {

        final Content icon = output -> output.writeContent("<svg></svg>");
        final List<Option> items = List.of(Option.of("Apple", "apple"));
        final Map<String, String> attrs = Map.of("data-x", "1");
        final Map<String, String> merged = Map.of("data-x", "1", "data-y", "2");

        assertEquals(
                new Group("fruits", "Fruits", merged, items),
                new Group("fruits", "Fruits", attrs, items).withAttr("data-y", "2"));
        assertEquals(
                new Option("Apple", CONTENT, "apple", merged),
                new Option("Apple", CONTENT, "apple", attrs).withAttr("data-y", "2"));
        assertEquals(
                new MenuItem("Profile", CONTENT, "/profile", icon, "account", "⌘P", true, merged),
                new MenuItem("Profile", CONTENT, "/profile", icon, "account", "⌘P", true, attrs)
                        .withAttr("data-y", "2"));
        assertEquals(
                new CheckboxMenuItem("Status Bar", CONTENT, true, "⌘B", true, merged),
                new CheckboxMenuItem("Status Bar", CONTENT, true, "⌘B", true, attrs).withAttr("data-y", "2"));
        assertEquals(
                new RadioMenuItem("Top", CONTENT, true, "⌘T", true, merged),
                new RadioMenuItem("Top", CONTENT, true, "⌘T", true, attrs).withAttr("data-y", "2"));
        assertEquals(
                new NavItem("Home", CONTENT, "/", true, icon, "Start", merged),
                new NavItem("Home", CONTENT, "/", true, icon, "Start", attrs).withAttr("data-y", "2"));
        assertEquals(
                new Submenu("Settings", CONTENT, icon, true, "end", merged, items),
                new Submenu("Settings", CONTENT, icon, true, "end", attrs, items).withAttr("data-y", "2"));
    }

    @Test
    void withAttrSetsBooleanAndRemovesNullAttrs() {

        final var option = Option.of("Apple", "apple").withAttr("data-x", "1").withAttr("disabled", true);
        assertEquals(Map.of("data-x", "1", "disabled", true), option.attrs());
        assertEquals(Map.of("disabled", true), option.withAttr("data-x", null).attrs());
        assertThrows(IllegalArgumentException.class, () -> option.withAttr("a b", "1"));
    }

    @Test
    void itemsCopyListsAndAttrs() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("data-x", "1");
        attrs.put("title", null);
        final List<BasecoatItem> items = new ArrayList<>(List.of(NavItem.of("Home", "/")));

        final var group = new Group(null, "Group", attrs, items);
        final var submenu = new Submenu("Submenu", null, null, false, null, attrs, items);
        final var copies = List.of(
                group.attrs(),
                submenu.attrs(),
                Option.of("Apple", "apple").withAttrs(attrs).attrs(),
                MenuItem.of("Profile").withAttrs(attrs).attrs(),
                CheckboxMenuItem.of("Status Bar", true).withAttrs(attrs).attrs(),
                RadioMenuItem.of("Top", true).withAttrs(attrs).attrs(),
                NavItem.of("Home", "/").withAttrs(attrs).attrs());
        final var expectedAttrs = new LinkedHashMap<>(attrs);
        attrs.put("data-y", "2");
        items.clear();

        for (final var copy : copies) {
            assertEquals(expectedAttrs, copy);
            assertThrows(UnsupportedOperationException.class, copy::clear);
        }
        for (final var copy : List.of(group.items(), submenu.items())) {
            assertEquals(List.of(NavItem.of("Home", "/")), copy);
            assertThrows(UnsupportedOperationException.class, copy::clear);
        }
    }

    @Test
    void itemListsMayBeNullButNotContainNull() {

        assertNull(Group.of("Group", null).items());
        assertNull(Submenu.of("Submenu", null).items());

        final List<BasecoatItem> items = new ArrayList<>();
        items.add(null);
        assertThrows(NullPointerException.class, () -> Group.of(items));
        assertThrows(NullPointerException.class, () -> Submenu.of("Submenu", items));
    }
}
