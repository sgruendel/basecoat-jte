<%-- see https://github.com/hunvreus/basecoat/blob/1.4.1/src/templates/nunjucks/dropdown-menu.njk --%>
<%--
  Renders dropdown menu items recursively. Also used by the context menu and the menubar.

  @param items {array} - The array of items to render: menu items, checkbox and radio menu items, groups and separators.
  @param parent_id_prefix {string} [optional] - Prefix for generating element IDs.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckableMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Separator
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param List<? extends BasecoatItem> items
@param String parentIdPrefix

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
                <div data-group-label aria-hidden="true" id="${groupLabelId}">${group.label()}</div>
            @endif
            @if(group.items() != null)
                @template.basecoat.dropdownRenderItems(
                    items = group.items(),
                    parentIdPrefix = itemId
                )
            @endif
        </div>
    @elseif(entry.get() instanceof Separator)
        <hr role="separator" />
    @elseif(entry.get() instanceof CheckableMenuItem checkable)
        <div
            id="${itemId}"
            role="${checkable instanceof RadioMenuItem ? "menuitemradio" : "menuitemcheckbox"}"
            aria-checked="${Boolean.toString(checkable.checked())}"
            aria-disabled="${checkable.disabled() ? "true" : null}"
            $unsafe{JteHelper.attrs(checkable.attrs(), List.of("role", "aria-checked"))}
        >
            <span data-indicator aria-hidden="true">${lucideCheck()}</span>
            <span>@if(checkable.content() != null)${checkable.content()}@else${checkable.label()}@endif</span>
            @if(checkable.shortcut() != null)
                <kbd>${checkable.shortcut()}</kbd>
            @endif
        </div>
    @elseif(entry.get() instanceof MenuItem menuItem)
        @if(menuItem.url() != null)
            <a
                id="${itemId}"
                role="menuitem"
                tabindex="${JteHelper.hasAttr(menuItem.attrs(), "tabindex") ? null : "-1"}"
                href="${menuItem.url()}"
                aria-disabled="${menuItem.disabled() ? "true" : null}"
                $unsafe{JteHelper.attrs(menuItem.attrs(), "href")}
            >
                ${menuItem.icon()}
                @if(menuItem.content() != null)
                    ${menuItem.content()}
                @else
                    ${menuItem.label()}
                @endif
                @if(menuItem.shortcut() != null)
                    <kbd>${menuItem.shortcut()}</kbd>
                @endif
            </a>
        @else
            <div
                id="${itemId}"
                role="menuitem"
                aria-disabled="${menuItem.disabled() ? "true" : null}"
                $unsafe{JteHelper.attrs(menuItem.attrs())}
            >
                ${menuItem.icon()}
                @if(menuItem.content() != null)
                    ${menuItem.content()}
                @else
                    ${menuItem.label()}
                @endif
                @if(menuItem.shortcut() != null)
                    <kbd>${menuItem.shortcut()}</kbd>
                @endif
            </div>
        @endif
    @else
        <%-- "if (true)": JTE writes the following template text after this code, which must stay reachable --%>
        !{if (true) throw new IllegalArgumentException("Unsupported dropdown menu item: " + entry.get());}
    @endif
@endfor
