<%-- see https://github.com/hunvreus/basecoat/blob/1.4.3/src/templates/nunjucks/context-menu.njk --%>
<%--
  Renders a context menu: a target region followed by the menu it opens on right click, long press or the keyboard's
  context menu key.

  @param id {string} - Unique identifier for the context menu component.
  @param targetText {string} [optional] - Text for the target region.
  @param targetContent {Content} [optional] - Rich content for the target region, instead of targetText.
  @param items {array} [optional] - Array of menu items, rendered like the dropdown menu's items (alternative to
    content).
  @param main_attrs {object} [optional] - Additional HTML attributes for the main container div.
  @param target_attrs {object} [optional] - Additional HTML attributes for the target div. Set tabindex to replace the
    default tabindex="0", which lets keyboard users focus the target.
  @param menu_attrs {object} [optional] - Additional HTML attributes for the menu div.
--%>

@import gg.jte.Content
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List
@import java.util.Map

@param String id
@param String targetText = null
@param Content targetContent = null
@param List<? extends BasecoatItem> items = null
@param Map<?, ?> mainAttrs = null
@param Map<?, ?> targetAttrs = null
@param Map<?, ?> menuAttrs = null
@param Content content = null

!{
    if (targetText != null && targetContent != null) {
        throw new IllegalArgumentException("targetText and targetContent are exclusive");
    }
}

<div
    id="${id}"
    class="${JteHelper.classAppend("context-menu", mainAttrs)}"
    $unsafe{JteHelper.attrs(mainAttrs, "class")}
>
    <div
        id="${id}-target"
        tabindex="${JteHelper.hasAttr(targetAttrs, "tabindex") ? null : "0"}"
        aria-controls="${id}-menu"
        $unsafe{JteHelper.attrs(targetAttrs)}
    >
        @if(targetContent != null)
            ${targetContent}
        @else
            ${targetText}
        @endif
    </div>
    <div
        id="${id}-menu"
        role="menu"
        aria-labelledby="${id}-target"
        popover="manual"
        hidden
        $unsafe{JteHelper.attrs(menuAttrs)}
    >
        @if(items != null)
            @template.basecoat.dropdownRenderItems(
                items = items,
                parentIdPrefix = id + "-items"
            )
        @else
            ${content}
        @endif
    </div>
</div>
