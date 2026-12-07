<%-- see https://github.com/hunvreus/basecoat/blob/1.4.1/src/templates/nunjucks/tabs.njk --%>
<%--
  Renders a tabs component.

  @param id {string} - Unique identifier for the tabs component.
  @param tabsets {array} - An array of objects, each representing a tab and panel.
    Each object should have:
    - id {string}: Unique identifier prefix for the tab and panel.
    - tab {string}: HTML content for the tab button.
    - panel {string} [optional]: HTML content for the tab panel; every tab has a panel, empty if this is omitted.
    - tab_attrs {object} [optional]: Additional HTML attributes for the tab button.
    - panel_attrs {object} [optional]: Additional HTML attributes for the tab panel div. Set tabindex to replace the
      default tabindex="0".
  @param main_attrs {object} [optional] - Additional HTML attributes for the main container div.
  @param tablist_attrs {object} [optional] - Additional HTML attributes for the tablist nav element.
    Set aria-orientation="vertical" for vertical tabs or data-variant="line" for line tabs.
  @param default_tab_index {number} [optional] [default=0] - The 0-based index of the tab to be active initially.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatTab
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List
@import java.util.Map
@import java.util.Objects

@param String id
@param List<BasecoatTab> tabs = null
@param Map<?, ?> mainAttrs = null
@param Map<?, ?> tablistAttrs = null
@param int defaultTabIndex = 0

!{
    final String orientation;
    if (tablistAttrs != null && tablistAttrs.containsKey("aria-orientation")) {
      orientation = tablistAttrs.get("aria-orientation").toString();
    } else {
      orientation = "horizontal";
    }
}

<div id="${id}" class="${JteHelper.classAppend("tabs", mainAttrs)}" $unsafe{JteHelper.attrs(mainAttrs, "class")}>
    <nav role="tablist" aria-orientation="${orientation}" $unsafe{JteHelper.attrs(tablistAttrs, "aria-orientation")}>
        @for(var tab : ForSupport.of(tabs))
            !{
                var isDefaultTab = tab.getIndex() == defaultTabIndex;
                var tabAttrs = tab.get().tabAttrs();
                var ariaDisabled = tabAttrs != null ? Objects.toString(tabAttrs.get("aria-disabled"), null) : null;
            }
            <button
                type="button"
                role="tab"
                id="${id}-tab-${tab.getIndex()}"
                aria-controls="${id}-panel-${tab.getIndex()}"
                aria-selected="${Boolean.toString(isDefaultTab)}"
                aria-disabled="${ariaDisabled}"
                tabindex="${isDefaultTab && !tab.get().isDisabled() ? "0" : "-1"}"
                $unsafe{JteHelper.attrs(tabAttrs, "aria-disabled")}
            >
                @if(tab.get().tabContent() != null)
                    ${tab.get().tabContent()}
                @else
                    ${tab.get().tabText()}
                @endif
            </button>
        @endfor
    </nav>

    @for(var tab : ForSupport.of(tabs))
        !{var isDefaultTab = tab.getIndex() == defaultTabIndex;}
        <div
            role="tabpanel"
            id="${id}-panel-${tab.getIndex()}"
            aria-labelledby="${id}-tab-${tab.getIndex()}"
            tabindex="${JteHelper.hasAttr(tab.get().panelAttrs(), "tabindex") ? null : "0"}"
            hidden="${!isDefaultTab}"
            $unsafe{JteHelper.attrs(tab.get().panelAttrs())}
        >
            ${tab.get().panel()}
        </div>
    @endfor
</div>
