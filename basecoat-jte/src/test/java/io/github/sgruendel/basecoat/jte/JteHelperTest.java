package io.github.sgruendel.basecoat.jte;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class JteHelperTest {

    private enum Color {
        LIGHT_BLUE;

        @Override
        public String toString() {

            return "Light blue";
        }
    }

    @Test
    void valueUsesEnumNameAndStringRepresentation() {

        assertNull(JteHelper.value(null));
        assertEquals("42", JteHelper.value(42L));
        assertEquals("apple", JteHelper.value("apple"));
        assertEquals("LIGHT_BLUE", JteHelper.value(Color.LIGHT_BLUE));
    }

    @Test
    void hasAttrIsTrueForAttributesThatAreRendered() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("aria-label", "Label");
        attrs.put("disabled", true);
        attrs.put("hidden", false);
        attrs.put("title", null);
        attrs.put("aria-expanded", false);

        assertTrue(JteHelper.hasAttr(attrs, "aria-label"));
        assertTrue(JteHelper.hasAttr(attrs, "disabled"));
        assertFalse(JteHelper.hasAttr(attrs, "hidden"));
        assertFalse(JteHelper.hasAttr(attrs, "title"));
        // attrs renders aria-expanded="false"
        assertTrue(JteHelper.hasAttr(attrs, "aria-expanded"));
        assertFalse(JteHelper.hasAttr(attrs, "role"));
        assertFalse(JteHelper.hasAttr(null, "role"));
        assertFalse(JteHelper.hasAttr(Map.of(), "role"));
    }

    @Test
    void attrsReturnsNullForNullOrEmptyMap() {

        assertNull(JteHelper.attrs(null));
        assertNull(JteHelper.attrs(Map.of()));
    }

    @Test
    void attrsRendersValidHtmlAttributeNames() {

        assertEquals(" data-test=\"value\"", JteHelper.attrs(Map.of("data-test", "value")));
        assertEquals(" aria-label=\"Close\"", JteHelper.attrs(Map.of("aria-label", "Close")));
        assertEquals(" x-on:click=\"toggle\"", JteHelper.attrs(Map.of("x-on:click", "toggle")));
        assertEquals(" DATA-COUNT=\"1\"", JteHelper.attrs(Map.of("DATA-COUNT", "1")));
    }

    @Test
    void attrsRejectsInvalidHtmlAttributeNames() {

        final var invalidNames = List.of(
                "",
                "data slot",
                "data/slot",
                "data=slot",
                "data>slot",
                "data\"slot",
                "data'slot",
                "\u0000data",
                "data\uFDD0slot");

        invalidNames.forEach(
                name -> assertThrows(IllegalArgumentException.class, () -> JteHelper.attrs(Map.of(name, "value"))));
    }

    @Test
    void attrsEscapesRegularHtmlAttributeValues() {

        assertEquals(" title=\"Tom &amp; Jerry\"", JteHelper.attrs(Map.of("title", "Tom & Jerry")));
        assertEquals(
                " data-text=\"&lt;quoted &#34;text&#34;>\"", JteHelper.attrs(Map.of("data-text", "<quoted \"text\">")));
        assertEquals(" data-space=\"a\u00A0b\"", JteHelper.attrs(Map.of("data-space", "a\u00A0b")));
    }

    @Test
    void attrsEscapesCompleteEventHandlersAsHtmlAttributes() {

        assertEquals(
                " onclick=\"if (a &lt; b &amp;&amp; ready) save(&#39;x&#39;, &#34;y&#34;)\"",
                JteHelper.attrs(Map.of("onclick", "if (a < b && ready) save('x', \"y\")")));
    }

    @Test
    void overlayClickHandlersIgnoreOmittedHandlersAndPreserveOtherAttributes() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("onClick", false);
        attrs.put("ONPOINTERDOWN", null);
        attrs.put("data-id", "123");

        final var merged = JteHelper.withOverlayClickHandlers(attrs);
        final var defaults = JteHelper.withOverlayClickHandlers(null);
        assertEquals(defaults.get("onclick"), merged.get("onclick"));
        assertEquals(defaults.get("onpointerdown"), merged.get("onpointerdown"));
        assertEquals("123", merged.get("data-id"));
        assertEquals(3, merged.size());
    }

    @Test
    void attrsHandlesBooleanAndNullValues() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("disabled", true);
        attrs.put("hidden", false);
        attrs.put("title", null);
        attrs.put("id", "primary");

        assertEquals(" disabled id=\"primary\"", JteHelper.attrs(attrs));
    }

    @Test
    void attrsRendersBooleanAriaAttributesAsValues() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("aria-disabled", true);
        attrs.put("aria-expanded", false);
        attrs.put("ARIA-Hidden", true);
        attrs.put("aria-label", null);

        assertEquals(" aria-disabled=\"true\" aria-expanded=\"false\" ARIA-Hidden=\"true\"", JteHelper.attrs(attrs));
    }

    @Test
    void attrsSkipsSingleKey() {

        final Map<?, ?> attrs = new LinkedHashMap<>(Map.of(
                "class", "btn",
                "id", "primary"));

        assertEquals(" id=\"primary\"", JteHelper.attrs(attrs, "class"));
    }

    @Test
    void attrsSkipsMultipleKeys() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("class", "btn");
        attrs.put("id", "primary");
        attrs.put("data-size", "lg");

        assertEquals(" data-size=\"lg\"", JteHelper.attrs(attrs, List.of("class", "id")));
    }

    @Test
    void attrsListSkipFallsBackToAllAttrsWhenSkipListIsNullOrEmpty() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("id", "primary");
        attrs.put("data-size", "lg");

        assertEquals(" id=\"primary\" data-size=\"lg\"", JteHelper.attrs(attrs, null));
        assertEquals(" id=\"primary\" data-size=\"lg\"", JteHelper.attrs(attrs, List.of()));
    }

    @Test
    void clazzUsesClassAttributeWhenPresent() {

        assertEquals("btn btn-primary", JteHelper.clazz(Map.of("class", "btn btn-primary")));
        assertNull(JteHelper.clazz(Map.of("class", "")));
        assertNull(JteHelper.clazz(Map.of("id", "primary")));
        assertNull(JteHelper.clazz(null));
    }

    @Test
    void classAppendUsesClassAttributeWhenPresent() {

        assertEquals("btn btn-primary", JteHelper.classAppend("btn", Map.of("class", "btn-primary")));
        assertEquals("btn", JteHelper.classAppend("btn", Map.of("class", "")));
        assertEquals("btn", JteHelper.classAppend("btn", Map.of("id", "primary")));
        assertEquals("btn", JteHelper.classAppend("btn", null));
    }

    @Test
    void withAttrAddsReplacesAndRemovesInInsertionOrder() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("id", "primary");
        attrs.put("title", "Save");

        final var added = JteHelper.withAttr(attrs, "disabled", true);
        assertEquals(" id=\"primary\" title=\"Save\" disabled", JteHelper.attrs(added));
        assertEquals(" id=\"secondary\" title=\"Save\"", JteHelper.attrs(JteHelper.withAttr(attrs, "id", "secondary")));
        assertEquals(" title=\"Save\"", JteHelper.attrs(JteHelper.withAttr(attrs, "id", null)));
        assertEquals(Map.of("id", "primary", "title", "Save"), attrs);
    }

    @Test
    void withAttrAcceptsNullMapAndReturnsUnmodifiableCopy() {

        final var attrs = JteHelper.withAttr(null, "data-x", "1");
        assertEquals(Map.of("data-x", "1"), attrs);
        assertTrue(JteHelper.withAttr(null, "data-x", null).isEmpty());
        assertThrows(UnsupportedOperationException.class, () -> attrs.clear());
    }

    @Test
    void withAttrRejectsInvalidHtmlAttributeNames() {

        assertThrows(IllegalArgumentException.class, () -> JteHelper.withAttr(null, "a b", "1"));
        assertThrows(IllegalArgumentException.class, () -> JteHelper.withAttr(null, "", "1"));
        assertThrows(IllegalArgumentException.class, () -> JteHelper.withAttr(null, null, "1"));
    }

    @Test
    void copyAttrsKeepsOrderAndNullValues() {

        final Map<String, Object> attrs = new LinkedHashMap<>();
        attrs.put("title", "Save");
        attrs.put("id", null);
        attrs.put("class", "btn");

        final var copy = JteHelper.copyAttrs(attrs);
        attrs.clear();
        assertEquals(List.of("title", "id", "class"), List.copyOf(copy.keySet()));
        assertThrows(UnsupportedOperationException.class, copy::clear);
        assertNull(JteHelper.copyAttrs(null));
    }
}
