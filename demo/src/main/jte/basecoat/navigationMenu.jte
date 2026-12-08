<%-- see https://github.com/hunvreus/basecoat/blob/1.4.3/src/templates/nunjucks/navigation-menu.njk --%>
<%--
  Renders a navigation menu: top-level links and buttons, each opening its own dropdown panel with a list of links.

  @param id {string} - Unique identifier for the navigation menu component.
  @param items {array} - Array of top-level items: a NavItem renders a link, a Submenu renders a button opening its
    NavItem links. The links of a submenu show their icon and description. The attrs of a submenu are rendered on its
    list of links, except for its id, which identifies the dropdown panel and defaults to the component id followed by
    the item index. The align of a submenu overrides the align of the navigation menu for its dropdown panel.
  @param label {string} [optional] [default="Main navigation"] - Accessible name of the navigation.
  @param main_attrs {object} [optional] - Additional HTML attributes for the nav element.
  @param align {string} [optional] - Default alignment of the dropdown panels relative to their buttons, rendered as
    data-align.
  @param isCurrent {Predicate<String>} [optional] - Marks links whose URL it accepts as the current page, in addition to
    NavItem.current(). It is only called for links with a URL, and withCurrent(false) can't override it.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu
@import io.github.sgruendel.basecoat.jte.JteHelper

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

<nav
    id="${id}"
    class="${JteHelper.classAppend("navigation-menu", mainAttrs)}"
    aria-label="${label}"
    $unsafe{JteHelper.attrs(mainAttrs, "class")}
>
    <ul>
        @for(var entry : ForSupport.of(items))
            @if(entry.get() instanceof Submenu submenu)
                !{
                    var panelId = JteHelper.hasAttr(submenu.attrs(), "id")
                      ? String.valueOf(submenu.attrs().get("id"))
                      : id + "-" + entry.getIndex();
                }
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
                    <div
                        id="${panelId}"
                        data-popover
                        data-align="${submenu.align() != null ? submenu.align() : align}"
                        aria-hidden="true"
                        inert
                    >
                        <ul $unsafe{JteHelper.attrs(submenu.attrs(), List.of("id", "aria-hidden"))}>
                            @if(submenu.items() != null)
                                @for(var link : submenu.items())
                                    @if(link instanceof NavItem navItem)
                                        !{var current = navItem.current() || isCurrent != null && navItem.url() != null && isCurrent.test(navItem.url());}
                                        <li>
                                            <a
                                                href="${navItem.url()}"
                                                class="${navItem.description() != null ? JteHelper.classAppend("flex-col items-start gap-1", navItem.attrs()) : JteHelper.clazz(navItem.attrs())}"
                                                aria-current="${current ? "page" : null}"
                                                $unsafe{JteHelper.attrs(navItem.attrs(), List.of("href", "class", "aria-current"))}
                                            >
                                                @if(navItem.description() != null)
                                                    <div class="flex items-center gap-1.5 leading-none font-medium">
                                                        ${navItem.icon()}
                                                        @if(navItem.content() != null)
                                                            ${navItem.content()}
                                                        @else
                                                            ${navItem.label()}
                                                        @endif
                                                    </div>
                                                    <p class="text-muted-foreground line-clamp-2 leading-snug">
                                                        ${navItem.description()}
                                                    </p>
                                                @else
                                                    ${navItem.icon()}
                                                    @if(navItem.content() != null)
                                                        ${navItem.content()}
                                                    @else
                                                        ${navItem.label()}
                                                    @endif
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
                    </div>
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
</nav>
