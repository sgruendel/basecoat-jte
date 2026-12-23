package io.github.sgruendel.basecoat.jte;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import gg.jte.Content;
import io.github.sgruendel.basecoat.jte.BasecoatToast.Button;
import io.github.sgruendel.basecoat.jte.BasecoatToast.Category;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.NotSerializableException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.time.Duration;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;

class BasecoatToastTest {

    @Test
    void factoriesSetCategoryTitleAndDescription() {

        final var toast = BasecoatToast.of(Category.INFO, "Saved");
        assertEquals(Category.INFO, toast.category());
        assertEquals("Saved", toast.title());
        assertNull(toast.description());

        assertEquals(
                "Details", BasecoatToast.of(Category.ERROR, "Failed", "Details").description());
        assertTrue(toast.closeButton());
    }

    @Test
    void withersReturnUpdatedCopies() {

        final Content icon = output -> output.writeContent("<svg></svg>");
        final var toast = BasecoatToast.of(Category.WARNING, "Low disk space");
        final var updated = toast.withAction(Button.of("View"))
                .withCancel(Button.of("Dismiss"))
                .withDuration(Duration.ofSeconds(10))
                .withIcon(icon)
                .withAttrs(Map.of("data-x", "1"))
                .withCloseButton(false);

        assertNull(toast.action());
        assertEquals(Button.of("View"), updated.action());
        assertEquals(Button.of("Dismiss"), updated.cancel());
        assertEquals(Duration.ofSeconds(10), updated.duration());
        assertSame(icon, updated.icon());
        assertEquals(Map.of("data-x", "1"), updated.attrs());
        assertEquals(Category.WARNING, updated.category());
        assertEquals("Low disk space", updated.title());
        assertFalse(updated.closeButton());
        assertTrue(toast.closeButton());
    }

    @Test
    void categoryMayBeNull() {

        assertNull(BasecoatToast.of(null, "Done").category());
    }

    @Test
    void buttonFactoriesSetLabelOnclickOrHref() {

        assertEquals(new Button("View", null, null), Button.of("View"));
        assertEquals(new Button("Undo", "undo()", null), Button.of("Undo", "undo()"));
        assertEquals(new Button("Open", null, "/events/1"), Button.link("Open", "/events/1"));
    }

    @Test
    void buttonRequiresLabelAndRejectsOnclickWithHref() {

        assertThrows(IllegalArgumentException.class, () -> Button.of(null));
        assertThrows(IllegalArgumentException.class, () -> new Button("Open", "track()", "/events/1"));
    }

    @Test
    void withAttrMergesIntoExistingAttrsAndKeepsOtherFields() {

        final Content icon = output -> output.writeContent("<svg></svg>");
        final var action = Button.of("View");
        final var cancel = Button.of("Dismiss");
        final var duration = Duration.ofSeconds(10);

        assertEquals(
                new BasecoatToast(
                        Category.WARNING,
                        "Low disk space",
                        "Details",
                        action,
                        cancel,
                        duration,
                        icon,
                        Map.of("data-x", "1", "data-y", "2"),
                        false),
                new BasecoatToast(
                                Category.WARNING,
                                "Low disk space",
                                "Details",
                                action,
                                cancel,
                                duration,
                                icon,
                                Map.of("data-x", "1"),
                                false)
                        .withAttr("data-y", "2"));
    }

    @Test
    void copiesAttrs() {

        final var attrs = new HashMap<>(Map.of("data-x", "1"));
        final var toast = BasecoatToast.of(Category.INFO, "Title").withAttrs(attrs);
        attrs.clear();
        assertEquals(Map.of("data-x", "1"), toast.attrs());
    }

    @Test
    void serializesTitleOnlyToast() throws IOException, ClassNotFoundException {

        final var toast = BasecoatToast.of(Category.SUCCESS, "Saved");
        assertEquals(toast, roundTrip(toast));
    }

    @Test
    void serializationPreservesToastFieldsAndOrder() throws IOException, ClassNotFoundException {

        final var toast = BasecoatToast.of(Category.INFO, "Event created", "Tomorrow at noon")
                .withAction(Button.link("View", "/events/1"))
                .withCancel(Button.of("Undo", "undo()"))
                .withDuration(Duration.ofSeconds(10))
                .withAttrs(Map.of("data-id", "1", "class", "event"))
                .withCloseButton(false);
        final var toasts = List.of(toast, BasecoatToast.of(Category.SUCCESS, "Invitations sent"));
        assertEquals(toasts, roundTrip(toasts));
    }

    @Test
    void serializationRejectsNonSerializableValues() {

        final var toast = BasecoatToast.of(Category.INFO, "Saved");
        final Content icon = output -> output.writeContent("<svg></svg>");
        assertThrows(NotSerializableException.class, () -> roundTrip(toast.withIcon(icon)));
        assertThrows(NotSerializableException.class, () -> roundTrip(toast.withAttr("data-x", new Object())));
    }

    private static Object roundTrip(final Object value) throws IOException, ClassNotFoundException {

        final var bytes = new ByteArrayOutputStream();
        try (var output = new ObjectOutputStream(bytes)) {
            output.writeObject(value);
        }
        try (var input = new ObjectInputStream(new ByteArrayInputStream(bytes.toByteArray()))) {
            return input.readObject();
        }
    }
}
