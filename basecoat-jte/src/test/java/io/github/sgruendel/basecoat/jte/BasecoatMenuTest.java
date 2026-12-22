package io.github.sgruendel.basecoat.jte;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Test;

class BasecoatMenuTest {

    @Test
    void factoryUsesDefaultAlignmentAndWithAlignSetsIt() {

        final List<MenuItem> items = List.of(MenuItem.of("New Tab"));
        final var menu = BasecoatMenu.of("File", items);
        assertEquals("File", menu.label());
        assertEquals(items, menu.items());
        assertNull(menu.align());

        assertEquals(new BasecoatMenu("File", items, "end"), menu.withAlign("end"));
    }

    @Test
    void requiresLabelAndItems() {

        assertThrows(NullPointerException.class, () -> BasecoatMenu.of(null, List.of()));
        assertThrows(NullPointerException.class, () -> BasecoatMenu.of("File", null));
    }

    @Test
    void copiesItems() {

        final var items = new ArrayList<>(List.of(MenuItem.of("New Tab")));
        final var menu = BasecoatMenu.of("File", items);
        items.clear();
        assertEquals(List.of(MenuItem.of("New Tab")), menu.items());
    }
}
