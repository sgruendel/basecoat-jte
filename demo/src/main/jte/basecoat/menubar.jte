<%-- see https://github.com/hunvreus/basecoat/blob/1.4.1/src/templates/nunjucks/menubar.njk --%>
<%--
  Renders a menubar: a labelled bar of menus, each with a button and the menu it opens. Arrow keys move between the
  menus, so only the first button is in the tab order.

  @param id {string} - Unique identifier for the menubar component.
  @param menus {array} - Array of menus, each with a label, items rendered like the dropdown menu's items, and an
    optional alignment relative to its button.
  @param label {string} [optional] [default="Application menu"] - Accessible name of the menubar.
  @param main_attrs {object} [optional] - Additional HTML attributes for the menubar div.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatMenu
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List
@import java.util.Map

@param String id
@param List<BasecoatMenu> menus
@param String label = "Application menu"
@param Map<?, ?> mainAttrs = null

<div
    id="${id}"
    class="${JteHelper.classAppend("menubar", mainAttrs)}"
    role="menubar"
    aria-label="${label}"
    $unsafe{JteHelper.attrs(mainAttrs, "class")}
>
    @for(var menu : ForSupport.of(menus))
        !{var menuId = id + "-" + menu.getIndex();}
        <div role="none">
            <button
                type="button"
                role="menuitem"
                id="${menuId}-trigger"
                aria-haspopup="menu"
                aria-expanded="false"
                aria-controls="${menuId}-menu"
                tabindex="${menu.isFirst() ? null : "-1"}"
            >
                ${menu.get().label()}
            </button>
            <div
                id="${menuId}-menu"
                role="menu"
                aria-labelledby="${menuId}-trigger"
                data-popover
                data-align="${menu.get().align()}"
                aria-hidden="true"
                inert
            >
                @template.basecoat.dropdownRenderItems(
                    items = menu.get().items(),
                    parentIdPrefix = menuId + "-items"
                )
            </div>
        </div>
    @endfor
</div>
