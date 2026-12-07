<%-- see https://github.com/hunvreus/basecoat/blob/1.4.1/src/templates/nunjucks/navigation-menu.njk --%>
<%--
  Renders a navigation menu: top-level links and buttons opening lists of links, which share one panel.

  @param id {string} - Unique identifier for the navigation menu component.
  @param items {array} - Array of top-level items: a NavItem renders a link, a Submenu renders a button opening its
    NavItem links. The links of a submenu show their icon and description. The attrs of a submenu are rendered on its
    list of links, whose id defaults to the component id followed by the item index.
  @param label {string} [optional] [default="Main navigation"] - Accessible name of the navigation.
  @param main_attrs {object} [optional] - Additional HTML attributes for the nav element.
  @param align {string} [optional] - Alignment of the shared panel relative to the menu, rendered as data-align.
  @param isCurrent {Predicate<String>} [optional] - Marks links whose URL it accepts as the current page, in addition to
    NavItem.current(). It is only called for links with a URL, and withCurrent(false) can't override it.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.ArrayList
@import java.util.List
@import java.util.Map
@import java.util.function.Predicate

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param String id
@param List<? extends BasecoatItem> items
@param String label = "Main navigation"
@param Map<?, ?> mainAttrs = null
@param String align = null
@param Predicate<String> isCurrent = null

!{
    // the id of each submenu's list of links, shared by its button and the list in the panel
    final List<String> panelIds = new ArrayList<>();
    for (int i = 0; i < items.size(); i++) {
      panelIds.add(
        items.get(i) instanceof Submenu submenu && JteHelper.hasAttr(submenu.attrs(), "id")
          ? String.valueOf(submenu.attrs().get("id"))
          : id + "-" + i
      );
    }
}

<nav
    id="${id}"
    class="${JteHelper.classAppend("navigation-menu", mainAttrs)}"
    aria-label="${label}"
    $unsafe{JteHelper.attrs(mainAttrs, "class")}
>
    <ul>
        @for(var entry : ForSupport.of(items))
            @if(entry.get() instanceof Submenu submenu)
                !{var panelId = panelIds.get(entry.getIndex());}
                <li>
                    <button type="button" aria-controls="${panelId}" aria-expanded="false">
                        ${submenu.icon()}
                        @if(submenu.content() != null)
                            ${submenu.content()}
                        @else
                            ${submenu.label()}
                        @endif
                        ${lucideChevronDown()}
                    </button>
                </li>
            @elseif(entry.get() instanceof NavItem navItem)
                !{var current = navItem.current() || isCurrent != null && navItem.url() != null && isCurrent.test(navItem.url());}
                <li>
                    <a
                        href="${navItem.url()}"
                        aria-current="${current ? "page" : null}"
                        $unsafe{JteHelper.attrs(navItem.attrs(), List.of("href", "aria-current"))}
                    >
                        ${navItem.icon()}
                        @if(navItem.content() != null)
                            ${navItem.content()}
                        @else
                            ${navItem.label()}
                        @endif
                    </a>
                </li>
            @else
                <%-- "if (true)": JTE writes the following template text after this code, which must stay reachable --%>
                !{if (true) throw new IllegalArgumentException("Unsupported navigation menu item: " + entry.get());}
            @endif
        @endfor
    </ul>
    <div data-popover data-align="${align}" aria-hidden="true">
        @for(var entry : ForSupport.of(items))
            @if(entry.get() instanceof Submenu submenu)
                !{var panelId = panelIds.get(entry.getIndex());}
                <ul
                    id="${panelId}"
                    aria-hidden="true"
                    $unsafe{JteHelper.attrs(submenu.attrs(), List.of("id", "aria-hidden"))}
                >
                    @if(submenu.items() != null)
                        @for(var link : submenu.items())
                            @if(link instanceof NavItem navItem)
                                !{var current = navItem.current() || isCurrent != null && navItem.url() != null && isCurrent.test(navItem.url());}
                                <li>
                                    <a
                                        href="${navItem.url()}"
                                        aria-current="${current ? "page" : null}"
                                        $unsafe{JteHelper.attrs(navItem.attrs(), List.of("href", "aria-current"))}
                                    >
                                        ${navItem.icon()}
                                        @if(navItem.content() != null)
                                            ${navItem.content()}
                                        @else
                                            ${navItem.label()}
                                        @endif
                                        @if(navItem.description() != null)
                                            <p>${navItem.description()}</p>
                                        @endif
                                    </a>
                                </li>
                            @else
                                <%-- "if (true)": JTE writes the following template text after this code, which must stay reachable --%>
                                !{if (true) throw new IllegalArgumentException("Unsupported navigation menu link: " + link);}
                            @endif
                        @endfor
                    @endif
                </ul>
            @endif
        @endfor
    </div>
</nav>
