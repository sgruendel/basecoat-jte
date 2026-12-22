<%-- see https://github.com/hunvreus/basecoat/blob/1.5.0/src/templates/nunjucks/command.njk --%>
<%--
  Renders a command dialog (modal command palette).

  @param id {string} - Unique identifier for the command dialog.
  @param items {array} [optional] - Array of items to render (alternative to content).
  @param placeholder {string} [optional] [default="Type a command or search..."] - Placeholder text for the search input.
  @param empty_text {string} [optional] [default="No results found."] - Text displayed when no results match the search.
  @param dialog_attrs {object} [optional] - Additional HTML attributes for the dialog element. Set aria-label or
    aria-labelledby to replace the default aria-label "Command menu". Its onclick and onpointerdown handlers run after
    the ones closing the dialog.
  @param input_attrs {object} [optional] - Additional HTML attributes for the search input. Set aria-label or
    aria-labelledby to replace the default aria-label "Search commands".
  @param menu_attrs {object} [optional] - Additional HTML attributes for the listbox div. Set aria-label or
    aria-labelledby to replace the default aria-label "Commands".
  @param open {boolean} [optional] [default=false] - Whether the command dialog should be open initially.
--%>

@import gg.jte.Content
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List
@import java.util.Map

@param String id
@param List<? extends BasecoatItem> items = null
@param String placeholder = "Type a command or search..."
@param String emptyText = "No results found."
@param Map<?, ?> dialogAttrs = null
@param Map<?, ?> inputAttrs = null
@param Map<?, ?> menuAttrs = null
@param boolean open = false
@param Content content = null

!{
    // Only close if the press also started on the backdrop. An element has one handler attribute per event, so append
    // the caller's handlers.
    final var overlayClickHandlers = Map.of(
      "onpointerdown", "this.dataset.backdropPress = event.target === this"
        + (JteHelper.hasAttr(dialogAttrs, "onpointerdown") ? "; " + dialogAttrs.get("onpointerdown") : ""),
      "onclick", "if (event.target === this && this.dataset.backdropPress === 'true') this.close()"
        + (JteHelper.hasAttr(dialogAttrs, "onclick") ? "; " + dialogAttrs.get("onclick") : "")
    );
}

<dialog
    id="${id}"
    class="${JteHelper.classAppend("command-dialog", dialogAttrs)}"
    aria-label="${JteHelper.hasAttr(dialogAttrs, "aria-label") || JteHelper.hasAttr(dialogAttrs, "aria-labelledby") ? null : "Command menu"}"
    open="${open}"
    $unsafe{JteHelper.attrs(overlayClickHandlers)}
    $unsafe{JteHelper.attrs(dialogAttrs, List.of("class", "onpointerdown", "onclick"))}
>
    <div class="command">
        @template.basecoat.commandInput(
            id = id,
            placeholder = placeholder,
            inputAttrs = inputAttrs
        )
        <div
            role="listbox"
            aria-label="${JteHelper.hasAttr(menuAttrs, "aria-label") || JteHelper.hasAttr(menuAttrs, "aria-labelledby") ? null : "Commands"}"
            id="${id}-menu"
            aria-orientation="vertical"
            data-empty="${emptyText}"
            class="${JteHelper.clazz(menuAttrs)}"
            $unsafe{JteHelper.attrs(menuAttrs, "class")}
        >
            @if(items != null && !items.isEmpty())
                @template.basecoat.commandRenderItems(
                    items = items,
                    parentIdPrefix = id + "-items"
                )
            @else
                ${content}
            @endif
        </div>
    </div>
</dialog>
