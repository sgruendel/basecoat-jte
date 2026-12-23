<%-- see https://github.com/hunvreus/basecoat/blob/1.5.2/src/templates/nunjucks/dialog.njk --%>
<%--
  Renders an alert dialog: an optional trigger button and a native <dialog role="alertdialog"> with an optional header,
  body, and footer. It has no close button and ignores overlay clicks, so the user must choose an action in the footer.

  @param id {string} - Unique identifier for the alert dialog.
  @param triggerText {string} [optional] - Text for the button that opens the alert dialog.
  @param triggerContent {Content} [optional] - Rich content for the button that opens the alert dialog, instead of
    triggerText.
  @param title {string} [optional] - Title displayed in the header and referenced by aria-labelledby.
  @param description {string} [optional] - Description displayed below the title and referenced by aria-describedby.
  @param media {Content} [optional] - An icon or image, rendered in a <figure> in the header.
  @param dialogAttrs {object} [optional] - Additional HTML attributes for the <dialog> element. Set role to replace the
    default role="alertdialog".
  @param triggerAttrs {object} [optional] - Additional HTML attributes for the trigger button.
  @param headerAttrs {object} [optional] - Additional HTML attributes for the header.
  @param bodyAttrs {object} [optional] - Additional HTML attributes for the body section.
  @param footerAttrs {object} [optional] - Additional HTML attributes for the footer.
  @param content {Content} [optional] - The body content.
  @param footer {Content} [optional] - The footer content, usually the cancel and confirm buttons.
--%>

@import gg.jte.Content

@import java.util.Map

@param String id
@param String triggerText = null
@param Content triggerContent = null
@param String title = null
@param String description = null
@param Content media = null
@param Map<?, ?> dialogAttrs = null
@param Map<?, ?> triggerAttrs = null
@param Map<?, ?> headerAttrs = null
@param Map<?, ?> bodyAttrs = null
@param Map<?, ?> footerAttrs = null
@param Content content = null
@param Content footer = null

@template.basecoat.dialogRender(
    component = "alert-dialog",
    id = id,
    triggerText = triggerText,
    triggerContent = triggerContent,
    title = title,
    description = description,
    media = media,
    side = null,
    dialogAttrs = dialogAttrs,
    triggerAttrs = triggerAttrs,
    headerAttrs = headerAttrs,
    bodyAttrs = bodyAttrs,
    footerAttrs = footerAttrs,
    open = false,
    closeButton = false,
    closeLabel = null,
    closeOnOverlayClick = false,
    content = content,
    footer = footer
)
