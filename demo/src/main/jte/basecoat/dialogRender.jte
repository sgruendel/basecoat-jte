<%-- see https://github.com/hunvreus/basecoat/blob/1.5.0/src/templates/nunjucks/dialog.njk --%>
<%--
  Internal renderer shared by the dialog-family templates dialog, alertDialog, sheet and drawer. Not part of the public
  API: use those templates instead.

  Renders an optional trigger button and a native <dialog> with an optional header, body, and footer.

  @param component {string} - The component class: dialog, alert-dialog, sheet, or drawer.
  @param id {string} - Unique identifier for the dialog.
  @param triggerText {string} [optional] - Text for the button that opens the dialog.
  @param triggerContent {Content} [optional] - Rich content for the button that opens the dialog, instead of triggerText.
  @param title {string} [optional] - Title displayed in the header and referenced by aria-labelledby.
  @param description {string} [optional] - Description displayed below the title and referenced by aria-describedby.
  @param media {Content} [optional] - An icon or image, rendered in a <figure> in the header.
  @param side {string} [optional] - Edge to attach to, rendered as data-side; overrides data-side of dialogAttrs.
  @param dialogAttrs {object} [optional] - Additional HTML attributes for the <dialog> element. With closeOnOverlayClick,
    its onclick and onpointerdown handlers run after the ones closing the dialog.
  @param triggerAttrs {object} [optional] - Additional HTML attributes for the trigger button.
  @param headerAttrs {object} [optional] - Additional HTML attributes for the header.
  @param bodyAttrs {object} [optional] - Additional HTML attributes for the body section.
  @param footerAttrs {object} [optional] - Additional HTML attributes for the footer.
  @param open {boolean} - Whether the dialog should be open initially.
  @param closeButton {boolean} - Whether to include a close button.
  @param closeLabel {string} [optional] - The accessible name of the close button.
  @param closeOnOverlayClick {boolean} - Whether clicking the overlay closes the dialog.
  @param content {Content} [optional] - The body content.
  @param footer {Content} [optional] - The footer content.
--%>

@import gg.jte.Content
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.ArrayList
@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param String component
@param String id
@param String triggerText
@param Content triggerContent
@param String title
@param String description
@param Content media
@param String side
@param Map<?, ?> dialogAttrs
@param Map<?, ?> triggerAttrs
@param Map<?, ?> headerAttrs
@param Map<?, ?> bodyAttrs
@param Map<?, ?> footerAttrs
@param boolean open
@param boolean closeButton
@param String closeLabel
@param boolean closeOnOverlayClick
@param Content content
@param Content footer

!{
    if (triggerText != null && triggerContent != null) {
        throw new IllegalArgumentException("triggerText and triggerContent are exclusive");
    }
}

!{
    final var dialogTitleId = title != null ? id + "-title" : null;
    final var dialogDescriptionId = description != null ? id + "-description" : null;
    // an alert dialog keeps a role set by the caller, e.g. dialog for a non-urgent confirmation
    final var role = "alert-dialog".equals(component) && !JteHelper.hasAttr(dialogAttrs, "role") ? "alertdialog" : null;
    final var renderedDialogAttrs = new ArrayList<String>(List.of("class"));
    if (side != null) {
      renderedDialogAttrs.add("data-side");
    }
    // Only close if the press also started on the backdrop. An element has one handler attribute per event, so append
    // the caller's handlers.
    final Map<String, String> overlayClickHandlers;
    if (closeOnOverlayClick) {
      overlayClickHandlers = Map.of(
        "onpointerdown", "this.dataset.backdropPress = event.target === this"
          + (JteHelper.hasAttr(dialogAttrs, "onpointerdown") ? "; " + dialogAttrs.get("onpointerdown") : ""),
        "onclick", "if (event.target === this && this.dataset.backdropPress === 'true') this.close()"
          + (JteHelper.hasAttr(dialogAttrs, "onclick") ? "; " + dialogAttrs.get("onclick") : "")
      );
      renderedDialogAttrs.addAll(overlayClickHandlers.keySet());
    } else {
      overlayClickHandlers = null;
    }
}

@if(triggerText != null || triggerContent != null)
    <button type="button" onclick="document.getElementById('${id}').showModal()" $unsafe{JteHelper.attrs(triggerAttrs)}>
        @if(triggerContent != null)
            ${triggerContent}
        @else
            ${triggerText}
        @endif
    </button>
@endif
<dialog
    role="${role}"
    id="${id}"
    class="${JteHelper.classAppend(component, dialogAttrs)}"
    data-side="${side}"
    aria-labelledby="${dialogTitleId}"
    aria-describedby="${dialogDescriptionId}"
    open="${open}"
    $unsafe{JteHelper.attrs(overlayClickHandlers)}
    $unsafe{JteHelper.attrs(dialogAttrs, renderedDialogAttrs)}
>
    <div>
        @if(title != null || description != null || media != null)
            <header $unsafe{JteHelper.attrs(headerAttrs)}>
                @if(media != null)
                    <figure>${media}</figure>
                @endif
                @if(title != null)
                    <h2 id="${dialogTitleId}">${title}</h2>
                @endif
                @if(description != null)
                    <p id="${dialogDescriptionId}">${description}</p>
                @endif
            </header>
        @endif
        @if(content != null)
            <section $unsafe{JteHelper.attrs(bodyAttrs)}>${content}</section>
        @endif
        @if(footer != null)
            <footer $unsafe{JteHelper.attrs(footerAttrs)}>${footer}</footer>
        @endif
        @if(closeButton)
            <button
                type="button"
                class="btn"
                data-variant="ghost"
                data-size="icon-sm"
                aria-label="${closeLabel}"
                onclick="this.closest('dialog').close()"
            >
                ${lucideX()}
            </button>
        @endif
    </div>
</dialog>
