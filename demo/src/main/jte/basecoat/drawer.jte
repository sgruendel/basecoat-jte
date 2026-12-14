<%-- see https://github.com/hunvreus/basecoat/blob/1.4.6/src/templates/nunjucks/dialog.njk --%>
<%--
  Renders a drawer: an optional trigger button and a native <dialog> sliding in from an edge of the screen, with an
  optional header, body, and footer. Requires Basecoat's drawer script, which handles overlay clicks and animated
  closing.

  @param id {string} - Unique identifier for the drawer.
  @param triggerText {string} [optional] - Text for the button that opens the drawer.
  @param triggerContent {Content} [optional] - Rich content for the button that opens the drawer, instead of triggerText.
  @param title {string} [optional] - Title displayed in the header and referenced by aria-labelledby.
  @param description {string} [optional] - Description displayed below the title and referenced by aria-describedby.
  @param side {string} [optional] - Edge to attach to: top, right, bottom, or left. Basecoat attaches the drawer to the
    bottom when omitted.
  @param dialogAttrs {object} [optional] - Additional HTML attributes for the <dialog> element.
  @param triggerAttrs {object} [optional] - Additional HTML attributes for the trigger button.
  @param headerAttrs {object} [optional] - Additional HTML attributes for the header.
  @param bodyAttrs {object} [optional] - Additional HTML attributes for the body section.
  @param footerAttrs {object} [optional] - Additional HTML attributes for the footer.
  @param closeButton {boolean} [optional] [default=false] - Whether to include a close button.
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
@param String side = null
@param Map<?, ?> dialogAttrs = null
@param Map<?, ?> triggerAttrs = null
@param Map<?, ?> headerAttrs = null
@param Map<?, ?> bodyAttrs = null
@param Map<?, ?> footerAttrs = null
@param boolean closeButton = false
@param Content content = null
@param Content footer = null

@template.basecoat.dialogRender(
    component = "drawer",
    id = id,
    triggerText = triggerText,
    triggerContent = triggerContent,
    title = title,
    description = description,
    media = null,
    side = side,
    dialogAttrs = dialogAttrs,
    triggerAttrs = triggerAttrs,
    headerAttrs = headerAttrs,
    bodyAttrs = bodyAttrs,
    footerAttrs = footerAttrs,
    open = false,
    closeButton = closeButton,
    closeLabel = "Close drawer",
    closeOnOverlayClick = false,
    content = content,
    footer = footer
)
