package io.github.sgruendel.basecoat.jte;

import gg.jte.Content;
import java.util.Map;

/**
 * A tab of the tabs template, consisting of the tab button and its panel. The tab button shows either plain
 * text, which is HTML-escaped, or rich content, so exactly one of {@code tabText} and {@code tabContent} must be set.
 * Optional fields are set with {@code with*} methods, each returning a new tab. A tab is immutable and copies the
 * attribute maps passed to it.
 *
 * @param tabText the tab button text; {@code null} if {@code tabContent} is set
 * @param tabContent rich tab button content; {@code null} if {@code tabText} is set
 * @param tabAttrs additional HTML attributes for the tab button; set {@code disabled} or {@code aria-disabled} to
 *     disable the tab, see {@link #isDisabled()}
 * @param panel the panel content; an empty panel if {@code null}
 * @param panelAttrs additional HTML attributes for the panel element; set {@code tabindex} to override the default
 *     {@code 0}, which makes a panel without focusable content reachable by keyboard
 */
public record BasecoatTab(String tabText, Content tabContent, Map<?, ?> tabAttrs, Content panel, Map<?, ?> panelAttrs) {

    /**
     * Creates a tab.
     *
     * @throws IllegalArgumentException unless exactly one of {@code tabText} and {@code tabContent} is set
     */
    public BasecoatTab {

        if ((tabText == null) == (tabContent == null)) {
            throw new IllegalArgumentException("exactly one of tabText and tabContent is required");
        }
        tabAttrs = JteHelper.copyAttrs(tabAttrs);
        panelAttrs = JteHelper.copyAttrs(panelAttrs);
    }

    /**
     * Creates a tab with a text button and no panel.
     *
     * @param tabText the tab button text
     * @return the tab
     * @throws IllegalArgumentException if {@code tabText} is {@code null}
     */
    public static BasecoatTab of(final String tabText) {

        return new BasecoatTab(tabText, null, null, null, null);
    }

    /**
     * Creates a tab with a rich content button and no panel.
     *
     * @param tabContent the tab button content
     * @return the tab
     * @throws IllegalArgumentException if {@code tabContent} is {@code null}
     */
    public static BasecoatTab of(final Content tabContent) {

        return new BasecoatTab(null, tabContent, null, null, null);
    }

    /**
     * Returns a copy of this tab with the given additional HTML attributes for the tab button, replacing
     * any set before.
     *
     * @param tabAttrs the attributes for the tab button, rendered by {@link JteHelper#attrs(Map)}; set
     *     {@code disabled} or {@code aria-disabled} to disable the tab
     * @return the new tab
     */
    public BasecoatTab withTabAttrs(final Map<?, ?> tabAttrs) {

        return new BasecoatTab(tabText, tabContent, tabAttrs, panel, panelAttrs);
    }

    /**
     * Returns a copy of this tab with the given additional HTML attribute for the tab button set, keeping the others.
     *
     * @param attrName the attribute name
     * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
     *     attribute
     * @return the new tab
     * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
     */
    public BasecoatTab withTabAttr(final String attrName, final Object attrValue) {

        return new BasecoatTab(
                tabText, tabContent, JteHelper.withAttr(tabAttrs, attrName, attrValue), panel, panelAttrs);
    }

    /**
     * Returns a copy of this tab with the given panel.
     *
     * @param panel the panel content, or {@code null} for an empty panel
     * @return the new tab
     */
    public BasecoatTab withPanel(final Content panel) {

        return new BasecoatTab(tabText, tabContent, tabAttrs, panel, panelAttrs);
    }

    /**
     * Returns a copy of this tab with the given additional HTML attributes for the panel, replacing any set before.
     *
     * @param panelAttrs the attributes for the panel element, rendered by {@link JteHelper#attrs(Map)}
     * @return the new tab
     */
    public BasecoatTab withPanelAttrs(final Map<?, ?> panelAttrs) {

        return new BasecoatTab(tabText, tabContent, tabAttrs, panel, panelAttrs);
    }

    /**
     * Returns a copy of this tab with the given additional HTML attribute for the panel set, keeping the others.
     *
     * @param attrName the attribute name
     * @param attrValue the attribute value, rendered by {@link JteHelper#attrs(Map)}, or {@code null} to remove the
     *     attribute
     * @return the new tab
     * @throws IllegalArgumentException if {@code attrName} is not a valid HTML attribute name
     */
    public BasecoatTab withPanelAttr(final String attrName, final Object attrValue) {

        return new BasecoatTab(
                tabText, tabContent, tabAttrs, panel, JteHelper.withAttr(panelAttrs, attrName, attrValue));
    }

    /**
     * Checks if the tab is disabled by its {@code disabled} or {@code aria-disabled} attribute. A {@code disabled}
     * attribute disables the button whatever its value, unless {@link JteHelper#attrs(Map)} omits it for a
     * {@code null} or {@code false} value.
     *
     * @return {@code true} if the tab button renders a {@code disabled} attribute or {@code aria-disabled="true"}
     */
    public boolean isDisabled() {

        return JteHelper.hasAttr(tabAttrs, "disabled")
                || (tabAttrs != null && "true".equals(String.valueOf(tabAttrs.get("aria-disabled"))));
    }
}
