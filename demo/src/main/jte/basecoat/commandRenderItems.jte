<%-- see https://github.com/hunvreus/basecoat/blob/1.4.3/src/templates/nunjucks/command.njk --%>
<%--
  Renders a list of items for the command component.

  @param items {array} - Array of items to render. If url is provided, an item renders as <a role="option"> instead of
    <div role="option">; a disabled link has no href.
  @param parent_id_prefix {string} [optional] - The prefix for the item id.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Separator
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List

@param List<? extends BasecoatItem> items
@param String parentIdPrefix = "items"

@for(var entry : ForSupport.of(items))
    !{var itemId = parentIdPrefix + "-" + entry.getIndex();}
    @if(entry.get() instanceof Group group)
        !{var groupLabelId = group.id() != null ? group.id() : "group-label-" + itemId;}
        <div
            role="group"
            aria-labelledby="${group.label() != null ? groupLabelId : null}"
            $unsafe{JteHelper.attrs(group.attrs())}
        >
            @if(group.label() != null)
                <span data-group-label aria-hidden="true" id="${groupLabelId}">${group.label()}</span>
            @endif
            @if(group.items() != null)
                @template.basecoat.commandRenderItems(
                    items = group.items(),
                    parentIdPrefix = itemId
                )
            @endif
        </div>
    @elseif(entry.get() instanceof Separator)
        <hr aria-hidden="true" role="separator" />
    @elseif(entry.get() instanceof MenuItem menuItem)
        @if(menuItem.url() != null)
            <a
                id="${itemId}"
                href="${menuItem.disabled() ? null : menuItem.url()}"
                tabindex="-1"
                role="option"
                data-keywords="${menuItem.keywords()}"
                aria-disabled="${menuItem.disabled() ? "true" : null}"
                $unsafe{JteHelper.attrs(menuItem.attrs(), List.of("href", "tabindex"))}
            >
                ${menuItem.icon()}
                @if(menuItem.content() != null)
                    ${menuItem.content()}
                @else
                    ${menuItem.label()}
                @endif
            </a>
        @else
            <div
                id="${itemId}"
                role="option"
                data-keywords="${menuItem.keywords()}"
                aria-disabled="${menuItem.disabled() ? "true" : null}"
                $unsafe{JteHelper.attrs(menuItem.attrs())}
            >
                ${menuItem.icon()}
                @if(menuItem.content() != null)
                    ${menuItem.content()}
                @else
                    ${menuItem.label()}
                @endif
            </div>
        @endif
    @else
        <%-- "if (true)": JTE writes the following template text after this code, which must stay reachable --%>
        !{if (true) throw new IllegalArgumentException("Unsupported command item: " + entry.get());}
    @endif
@endfor
