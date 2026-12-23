<%-- see https://github.com/hunvreus/basecoat/blob/1.5.2/src/templates/nunjucks/dialog.njk --%>
<%--
  Renders a dialog: an optional trigger button and a native <dialog> with an optional header, body, and footer. See
  alertDialog, sheet and drawer for the other dialog-family templates.

  @param id {string} - Unique identifier for the dialog.
  @param triggerText {string} [optional] - Text for the button that opens the dialog.
  @param triggerContent {Content} [optional] - Rich content for the button that opens the dialog, instead of triggerText.
  @param title {string} [optional] - Title displayed in the header and referenced by aria-labelledby.
  @param description {string} [optional] - Description displayed below the title and referenced by aria-describedby.
  @param dialogAttrs {object} [optional] - Additional HTML attributes for the <dialog> element. With closeOnOverlayClick,
    its onclick and onpointerdown handlers run after the ones closing the dialog.
  @param triggerAttrs {object} [optional] - Additional HTML attributes for the trigger button.
  @param headerAttrs {object} [optional] - Additional HTML attributes for the header.
  @param bodyAttrs {object} [optional] - Additional HTML attributes for the body section.
  @param footerAttrs {object} [optional] - Additional HTML attributes for the footer.
  @param open {boolean} [optional] [default=false] - Whether the dialog should be open initially.
  @param closeButton {boolean} [optional] [default=true] - Whether to include a close button.
  @param closeOnOverlayClick {boolean} [optional] [default=true] - Whether clicking the overlay closes the dialog.
  @param content {Content} [optional] - The body content.
  @param footer {Content} [optional] - The footer content.
--%>

@import gg.jte.Content

@import java.util.Map

@param String id
@param String triggerText = null
@param Content triggerContent = null
@param String title = null
@param String description = null
@param Map<?, ?> dialogAttrs = null
@param Map<?, ?> triggerAttrs = null
@param Map<?, ?> headerAttrs = null
@param Map<?, ?> bodyAttrs = null
@param Map<?, ?> footerAttrs = null
@param boolean open = false
@param boolean closeButton = true
@param boolean closeOnOverlayClick = true
@param Content content = null
@param Content footer = null

@template.basecoat.dialogRender(
    component = "dialog",
    id = id,
    triggerText = triggerText,
    triggerContent = triggerContent,
    title = title,
    description = description,
    media = null,
    side = null,
    dialogAttrs = dialogAttrs,
    triggerAttrs = triggerAttrs,
    headerAttrs = headerAttrs,
    bodyAttrs = bodyAttrs,
    footerAttrs = footerAttrs,
    open = open,
    closeButton = closeButton,
    closeLabel = "Close dialog",
    closeOnOverlayClick = closeOnOverlayClick,
    content = content,
    footer = footer
)
