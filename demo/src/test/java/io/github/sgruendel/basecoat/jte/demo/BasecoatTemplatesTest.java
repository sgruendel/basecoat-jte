package io.github.sgruendel.basecoat.jte.demo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import gg.jte.Content;
import gg.jte.ContentType;
import gg.jte.TemplateEngine;
import gg.jte.output.StringOutput;
import io.github.sgruendel.basecoat.jte.BasecoatItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Group;
import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Option;
import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem;
import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu;
import io.github.sgruendel.basecoat.jte.BasecoatMenu;
import io.github.sgruendel.basecoat.jte.BasecoatTab;
import io.github.sgruendel.basecoat.jte.BasecoatToast;
import io.github.sgruendel.basecoat.jte.BasecoatToast.Button;
import io.github.sgruendel.basecoat.jte.BasecoatToast.Category;
import java.time.Duration;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** Renders the precompiled Basecoat component templates with {@link BasecoatItem} lists. */
class BasecoatTemplatesTest {

    private static final TemplateEngine ENGINE = TemplateEngine.createPrecompiled(ContentType.Html);

    private static final Content ICON = output -> output.writeContent("<svg class=\"icon\"></svg>");

    private static Content html(final String html) {

        return output -> output.writeContent(html);
    }

    private static String render(final String template, final Map<String, Object> params) {

        final var output = new StringOutput();
        ENGINE.render(template, params, output);
        return output.toString().replaceAll("\\s+", " ");
    }

    @Test
    void selectRendersGroupsSeparatorsAndOptions() {

        final var html = render(
                "basecoat/select.jte",
                Map.of(
                        "id",
                        "fruit",
                        "selected",
                        "banana",
                        "items",
                        List.of(
                                Group.of("Fruits", List.of(Option.of("Apple", "apple"), Option.of("Banana", "banana"))),
                                BasecoatItem.SEPARATOR,
                                Option.of(html("<b>Other</b>"), "other").withLabel("Other"),
                                Option.of("<i>escaped</i>", "escaped"))));

        assertThat(html)
                .contains("<span>Banana</span>")
                .contains("role=\"group\" aria-labelledby=\"group-label-fruit-items-0\"")
                .contains("<div data-group-label aria-hidden=\"true\" id=\"group-label-fruit-items-0\">Fruits</div>")
                .contains("id=\"fruit-items-0-1\" role=\"option\" data-value=\"banana\" aria-selected=\"true\"")
                .contains("<hr role=\"separator\" />")
                .contains("data-value=\"other\" data-label=\"Other\" > <b>Other</b> </div>")
                .contains("&lt;i&gt;escaped&lt;/i&gt;")
                .contains("<input type=\"hidden\" name=\"fruit-value\" value=\"banana\"");
    }

    @ParameterizedTest
    @ValueSource(strings = {"basecoat/select.jte", "basecoat/combobox.jte"})
    void selectAndComboboxUseCustomOptionsWhenItemsAreEmpty(String template) {

        final var options = html("<div role=\"option\">Custom</div>");
        final var params = new HashMap<String, Object>();
        params.put("id", "fruit");
        params.put("options", options);
        assertThat(render(template, params)).contains("Custom");

        params.put("items", List.of());
        assertThat(render(template, params)).contains("Custom");

        params.put("items", List.of(Option.of("Apple", "apple")));
        assertThat(render(template, params)).contains("Apple").doesNotContain("Custom");
    }

    @ParameterizedTest
    @ValueSource(strings = {"basecoat/select.jte", "basecoat/combobox.jte"})
    void selectAndComboboxKeepSelectedValueOfCustomOptions(String template) {

        final var params = new HashMap<String, Object>();
        params.put("id", "fruit");
        params.put("name", "fruit");
        params.put("selected", "banana");
        params.put("options", html("<div role=\"option\" data-value=\"banana\">Banana</div>"));
        assertThat(render(template, params)).contains("<input type=\"hidden\" name=\"fruit\" value=\"banana\"");

        params.put("items", List.of());
        assertThat(render(template, params)).contains("<input type=\"hidden\" name=\"fruit\" value=\"banana\"");
    }

    @Test
    void singleSelectWithoutOptionsClearsSelectedValue() {

        final var params = new HashMap<String, Object>();
        params.put("id", "fruit");
        params.put("selected", "banana");
        assertThat(render("basecoat/select.jte", params)).contains("name=\"fruit-value\" value=\"\"");

        params.put("items", List.of());
        assertThat(render("basecoat/select.jte", params)).contains("name=\"fruit-value\" value=\"\"");
    }

    @Test
    void selectTriggerShowsContentOfOptionWithoutTextLabel() {

        final var html = render(
                "basecoat/select.jte",
                Map.of("id", "rich", "selected", "1", "items", List.of(Option.of(html("<b>One</b>"), "1"))));

        assertThat(html).contains("<span><b>One</b></span>").doesNotContain("data-label");
    }

    @Test
    void comboboxRendersOptions() {

        final var html = render(
                "basecoat/combobox.jte",
                Map.of("id", "fruit", "selected", "apple", "items", List.of(Option.of("Apple", "apple"))));

        assertThat(html)
                .contains("role=\"option\" data-value=\"apple\" aria-selected=\"true\"")
                .contains("value=\"apple\"");
    }

    @Test
    void selectWithoutSelectionDefaultsToFirstOptionUnlessPlaceholderIsSet() {

        final List<Option> items = List.of(Option.of("Apple", "apple"), Option.of("Banana", "banana"));

        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "items", items)))
                .contains("<span>Apple</span>")
                .contains("name=\"fruit-value\" value=\"apple\"")
                .doesNotContain("aria-selected");

        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "placeholder", "Pick a fruit", "items", items)))
                .contains("data-placeholder=\"Pick a fruit\"")
                .contains("<span>Pick a fruit</span>")
                .contains("name=\"fruit-value\" value=\"\"");

        assertThat(render(
                        "basecoat/select.jte",
                        Map.of("id", "fruit", "placeholder", "Pick a fruit", "selected", "banana", "items", items)))
                .contains("<span>Banana</span>")
                .contains("name=\"fruit-value\" value=\"banana\"");
    }

    @Test
    void selectFindsOptionsInNestedGroups() {

        final List<BasecoatItem> items = List.of(
                Group.of("Food", List.of(Group.of("Fruits", List.of(Option.of("Apple", "apple"))))),
                Option.of("Banana", "banana"));

        assertThat(render("basecoat/select.jte", Map.of("id", "food", "selected", "apple", "items", items)))
                .contains("<span>Apple</span>")
                .contains("name=\"food-value\" value=\"apple\"")
                .contains("id=\"food-items-0-0-0\" role=\"option\" data-value=\"apple\" aria-selected=\"true\"");

        // without selection, the first option in document order is the nested one
        assertThat(render("basecoat/select.jte", Map.of("id", "food", "items", items)))
                .contains("<span>Apple</span>")
                .contains("name=\"food-value\" value=\"apple\"");
    }

    @Test
    void multipleSelectAndComboboxWriteSelectedValuesAsJsonArray() {

        final List<Option> items =
                List.of(Option.of("Apple", "apple"), Option.of("Banana", "banana"), Option.of("Cherry", "cherry"));
        final Map<String, Object> params =
                Map.of("id", "fruit", "multiple", true, "selectedList", List.of("apple", "cherry"), "items", items);

        assertThat(render("basecoat/select.jte", params))
                .contains("<span>Apple, Cherry</span>")
                .contains("value=\"[&#34;apple&#34;,&#34;cherry&#34;]\"");
        assertThat(render("basecoat/combobox.jte", params)).contains("value=\"[&#34;apple&#34;,&#34;cherry&#34;]\"");
        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "multiple", true, "items", items)))
                .contains("value=\"[]\"");
    }

    @Test
    void selectAndComboboxConvertNonStringSelectionsToOptionValues() {

        final List<Option> items = Option.listOf(Map.of(1L, "One"));
        final List<Option> enumItems =
                Option.listOf(Category.values(), category -> category.name().toLowerCase());

        assertThat(render("basecoat/select.jte", Map.of("id", "number", "selected", 1L, "items", items)))
                .contains("data-value=\"1\" aria-selected=\"true\"");
        assertThat(render("basecoat/combobox.jte", Map.of("id", "number", "selected", 1L, "items", items)))
                .contains("data-value=\"1\" aria-selected=\"true\"");
        assertThat(render(
                        "basecoat/select.jte", Map.of("id", "category", "selected", Category.INFO, "items", enumItems)))
                .contains("<span>info</span>")
                .contains("data-value=\"INFO\" aria-selected=\"true\"");
        assertThat(render(
                        "basecoat/select.jte",
                        Map.of(
                                "id",
                                "category",
                                "multiple",
                                true,
                                "selectedList",
                                List.of(Category.INFO, Category.ERROR),
                                "items",
                                enumItems)))
                .contains("value=\"[&#34;INFO&#34;,&#34;ERROR&#34;]\"");
    }

    @Test
    void groupHeadingIdsAreUniquePerComponentUnlessSetExplicitly() {

        final List<BasecoatItem> items = List.of(
                Group.of("Fruits", List.of(Group.of("Berries", List.of(Option.of("Strawberry", "strawberry"))))),
                Group.of("Vegetables", List.of(Option.of("Carrot", "carrot"))).withId("veggies"));

        assertThat(render("basecoat/select.jte", Map.of("id", "food", "items", items)))
                .contains("<div data-group-label aria-hidden=\"true\" id=\"group-label-food-items-0\">Fruits</div>")
                .contains("<div data-group-label aria-hidden=\"true\" id=\"group-label-food-items-0-0\">Berries</div>")
                .contains("aria-labelledby=\"veggies\"")
                .contains("<div data-group-label aria-hidden=\"true\" id=\"veggies\">Vegetables</div>");

        assertThat(render(
                        "basecoat/dropdownMenu.jte",
                        Map.of("id", "menu", "items", List.of(Group.of("Account", List.of(MenuItem.of("Profile")))))))
                .contains("<div data-group-label aria-hidden=\"true\" id=\"group-label-menu-items-0\">Account</div>");
    }

    @Test
    void dropdownMenuRendersLinksIconsAndDisabledItems() {

        final var html = render(
                "basecoat/dropdownMenu.jte",
                Map.of(
                        "id",
                        "menu",
                        "triggerText",
                        "Open",
                        "items",
                        List.of(
                                Group.of(
                                        "Account",
                                        List.of(
                                                MenuItem.of("Profile", "/profile")
                                                        .withIcon(ICON),
                                                MenuItem.of("Billing")
                                                        .withDisabled(true)
                                                        .withKeywords("ignored"))),
                                BasecoatItem.SEPARATOR,
                                MenuItem.of(html("<b>Log out</b>")))));

        assertThat(html)
                .contains("<a id=\"menu-items-0-0\" role=\"menuitem\" tabindex=\"-1\" href=\"/profile\" > "
                        + "<svg class=\"icon\"></svg> Profile </a>")
                .contains("<div id=\"menu-items-0-1\" role=\"menuitem\" aria-disabled=\"true\" > Billing </div>")
                .contains("<div id=\"menu-items-2\" role=\"menuitem\" > <b>Log out</b> </div>")
                .doesNotContain("data-keywords");
    }

    @ParameterizedTest
    @ValueSource(strings = {"basecoat/command.jte", "basecoat/commandDialog.jte"})
    void commandInputsDisableBrowserTextAssistanceByDefault(String template) {

        assertThat(render(template, Map.of("id", "command")))
                .contains("autocomplete=\"off\" autocorrect=\"off\" spellcheck=\"false\"");
    }

    @ParameterizedTest
    @ValueSource(strings = {"basecoat/command.jte", "basecoat/commandDialog.jte"})
    void commandInputsRespectExplicitAutocorrect(String template) {

        for (final var name : List.of("autocorrect", "autoCorrect")) {
            assertThat(render(template, Map.of("id", "command", "inputAttrs", Map.of(name, "on"))))
                    .contains(name + "=\"on\"")
                    .doesNotContain("autocorrect=\"off\"");
        }
        assertThat(render(template, Map.of("id", "command", "inputAttrs", Map.of("autocorrect", false))))
                .contains("autocorrect=\"off\"");
    }

    @Test
    void commandRendersKeywordsAndDisabledItems() {

        final var html = render(
                "basecoat/command.jte",
                Map.of(
                        "id",
                        "cmd",
                        "items",
                        List.of(Group.of(
                                "Suggestions",
                                List.of(
                                        MenuItem.of("Calendar").withKeywords("events schedule"),
                                        MenuItem.of("Search", "/search").withDisabled(true))))));

        assertThat(html)
                .contains(
                        "<span data-group-label aria-hidden=\"true\" id=\"group-label-cmd-items-0\">Suggestions</span>")
                .contains("id=\"cmd-items-0-0\" role=\"option\" data-keywords=\"events schedule\" > Calendar")
                .contains("<a id=\"cmd-items-0-1\" tabindex=\"-1\" role=\"option\" aria-disabled=\"true\" >")
                .doesNotContain("href");
    }

    @Test
    void sidebarRendersGroupsSubmenusAndCurrentLinks() {

        final var html = render(
                "basecoat/sidebar.jte",
                Map.of(
                        "id",
                        "nav",
                        "menu",
                        List.of(
                                Group.of(List.of(NavItem.of("Home", "/")
                                        .withCurrent(true)
                                        .withIcon(ICON))),
                                Group.of(
                                        "Settings",
                                        List.of(Submenu.of(
                                                        "Account", List.of(NavItem.of(html("<b>Profile</b>"), "/me")))
                                                .withOpen(true))))));

        assertThat(html)
                .contains("<div role=\"group\" > <ul>")
                .contains("<a href=\"/\" aria-current=\"page\" > <svg class=\"icon\"></svg> <span>Home</span> </a>")
                .contains("<h3 id=\"group-label-nav-content-1\">Settings</h3>")
                .contains("<details id=\"submenu-nav-content-1-0\" open >")
                .contains("<span>Account</span>")
                .contains("<a href=\"/me\" > <span><b>Profile</b></span> </a>");
    }

    @Test
    void templatesRejectLeafTypesOfOtherComponents() {

        assertThatThrownBy(() ->
                        render("basecoat/select.jte", Map.of("id", "x", "items", List.of(NavItem.of("Home", "/")))))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessageStartingWith("Unsupported select item: NavItem");

        assertThatThrownBy(() -> render("basecoat/sidebar.jte", Map.of("id", "x", "menu", List.of(MenuItem.of("x")))))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessageStartingWith("Unsupported sidebar item: MenuItem");
    }

    @Test
    void triggersRenderEitherTextOrContent() {

        assertThat(render("basecoat/dropdownMenu.jte", Map.of("id", "menu", "triggerText", "<Open>")))
                .contains("> &lt;Open&gt; </button>");
        assertThat(render("basecoat/popover.jte", Map.of("id", "pop", "triggerContent", ICON, "content", html("x"))))
                .contains("> <svg class=\"icon\"></svg> </button>")
                .contains("<div id=\"pop-popover\" data-popover aria-hidden=\"true\" inert > x </div>");

        assertThatThrownBy(() -> render(
                        "basecoat/dropdownMenu.jte",
                        Map.of("id", "menu", "triggerText", "Open", "triggerContent", ICON)))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("triggerText and triggerContent are exclusive");
        assertThatThrownBy(() -> render(
                        "basecoat/popover.jte",
                        Map.of("id", "pop", "triggerText", "Open", "triggerContent", ICON, "content", html("x"))))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("triggerText and triggerContent are exclusive");
    }

    @ParameterizedTest
    @ValueSource(
            strings = {"basecoat/dialog.jte", "basecoat/alertDialog.jte", "basecoat/drawer.jte", "basecoat/sheet.jte"})
    void dialogFamilyTriggersRenderEitherTextOrContent(String template) {

        assertThat(render(template, Map.of("id", "dlg", "triggerText", "<Open>")))
                .contains("showModal()\" > &lt;Open&gt; </button>");
        assertThat(render(template, Map.of("id", "dlg", "triggerContent", ICON)))
                .contains("showModal()\" > <svg class=\"icon\"></svg> </button>");
        assertThat(render(template, Map.of("id", "dlg"))).doesNotContain("showModal()");

        assertThatThrownBy(() -> render(template, Map.of("id", "dlg", "triggerText", "Open", "triggerContent", ICON)))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("triggerText and triggerContent are exclusive");
    }

    @Test
    void groupsWithoutLabelRenderWithoutHeading() {

        final var selectHtml = render(
                "basecoat/select.jte",
                Map.of("id", "x", "items", List.of(Group.of(List.of(Option.of("Apple", "apple"))))));
        final var dropdownHtml = render(
                "basecoat/dropdownMenu.jte",
                Map.of("id", "x", "items", List.of(Group.of(List.of(MenuItem.of("Profile"))))));
        final var commandHtml = render(
                "basecoat/command.jte",
                Map.of("id", "x", "items", List.of(Group.of(List.of(MenuItem.of("Calendar"))))));

        for (final var html : List.of(selectHtml, dropdownHtml, commandHtml)) {
            assertThat(html)
                    .contains("<div role=\"group\" >")
                    .doesNotContain("data-group-label")
                    .doesNotContain("group-label-");
        }
    }

    @Test
    void dialogsOnlyCloseOnClicksThatStartedOnTheBackdrop() {

        final var onPointerDown = "onpointerdown=\"this.dataset.backdropPress = event.target === this\"";
        final var onClick = "onclick=\"if (event.target === this &amp;&amp; "
                + "this.dataset.backdropPress === &#39;true&#39;) this.close()\"";

        assertThat(render("basecoat/dialog.jte", Map.of("id", "dlg")))
                .contains(onPointerDown)
                .contains(onClick);
        assertThat(render("basecoat/dialog.jte", Map.of("id", "dlg", "closeOnOverlayClick", false)))
                .doesNotContain("backdropPress");
        assertThat(render("basecoat/commandDialog.jte", Map.of("id", "cmd")))
                .contains(onPointerDown)
                .contains(onClick);
    }

    @ParameterizedTest
    @ValueSource(strings = {"basecoat/dialog.jte", "basecoat/commandDialog.jte"})
    void dialogsRunHandlersSetByCallerAfterTheirOwn(String template) {

        for (final var dialogAttrs : List.of(
                Map.of("onclick", "clicked()", "onpointerdown", "pressed()"),
                Map.of("onClick", "clicked()", "onPointerDown", "pressed()"))) {
            assertThat(render(template, Map.of("id", "dlg", "dialogAttrs", dialogAttrs)))
                    .contains("event.target === this; pressed()\"")
                    .contains("this.close(); clicked()\"")
                    .containsOnlyOnce("clicked()")
                    .containsOnlyOnce("pressed()");
        }
    }

    @Test
    void dialogKeepsHandlersSetByCallerWithoutOverlayClick() {

        final Map<String, Object> params =
                Map.of("id", "dlg", "closeOnOverlayClick", false, "dialogAttrs", Map.of("onclick", "clicked()"));
        assertThat(render("basecoat/dialog.jte", params)).contains("onclick=\"clicked()\"");
    }

    @Test
    void toasterRendersEachToastWithItsFields() {

        final var html = render(
                "basecoat/toaster.jte",
                Map.of(
                        "toasts",
                        List.of(
                                BasecoatToast.of(Category.SUCCESS, "Saved", "All changes stored")
                                        .withAction(Button.of("View"))
                                        .withCancel(Button.of("Undo", "undo()")),
                                BasecoatToast.of(Category.ERROR, "Upload failed")
                                        .withDuration(Duration.ofSeconds(10))
                                        .withIcon(ICON)
                                        .withAttrs(Map.of("data-x", "1")))));

        assertThat(html)
                .contains("<ol id=\"toaster\" class=\"toaster\" role=\"list\" aria-label=\"Notifications\" >")
                .contains("data-category=\"success\"")
                .contains("<h2>Saved</h2>")
                .contains("<p>All changes stored</p>")
                .contains("data-toast-action")
                .contains("View")
                .contains("data-toast-cancel")
                .contains("onclick=\"undo()\"")
                .contains("<div class=\"toast-content\" role=\"alert\" aria-atomic=\"true\">")
                .contains("<li class=\"toast\" data-category=\"error\" data-duration=\"10000\" data-x=\"1\" >")
                .contains("<h2>Upload failed</h2>")
                .contains("<svg class=\"icon\"></svg>");
        assertThat(html.split("class=\"toast\"", -1)).hasSize(3);
        assertThat(html.split("aria-label=\"Close toast\"", -1)).hasSize(3);
    }

    @Test
    void toastPreservesQuotedActionAndCancelHandlers() {

        final var html = render(
                "basecoat/toast.jte",
                Map.of("action", Button.of("View", "view('item')"), "cancel", Button.of("Undo", "undo(\"item\")")));

        assertThat(html).contains("onclick=\"view(&#39;item&#39;)\"", "onclick=\"undo(&#34;item&#34;)\"");
        assertThat(render("basecoat/toast.jte", Map.of("action", Button.of("Dismiss"))))
                .doesNotContain("onclick");
    }

    @Test
    void toasterKeepsItsRoleAndUsesCustomAriaLabel() {

        final var html = render(
                "basecoat/toaster.jte",
                Map.of("attrs", Map.of("class", "x", "role", "region", "aria-label", "Alerts", "data-align", "start")));

        assertThat(html)
                .contains("<ol id=\"toaster\" class=\"toaster x\" role=\"list\" aria-label=\"Alerts\""
                        + " data-align=\"start\" >")
                .doesNotContain("region");
    }

    @Test
    void toastRendersLoadingCategoryAndOmitsCloseButtonOnRequest() {

        final var html = render(
                "basecoat/toaster.jte",
                Map.of(
                        "toasts",
                        List.of(BasecoatToast.of(Category.LOADING, "Creating event")
                                .withCloseButton(false))));

        assertThat(html)
                .contains("data-category=\"loading\"")
                .contains("role=\"status\"")
                .doesNotContain("Close toast")
                .doesNotContain("<footer>");
    }

    @Test
    void toastWithoutCategoryHasNoCategoryOrIcon() {

        final var params = new HashMap<String, Object>();
        params.put("category", null);
        params.put("title", "Event created");
        params.put("closeButton", false);
        assertThat(render("basecoat/toast.jte", params))
                .doesNotContain("data-category")
                .contains("role=\"status\"")
                .doesNotContain("<svg");

        assertThat(render(
                        "basecoat/toaster.jte",
                        Map.of(
                                "toasts",
                                List.of(BasecoatToast.of(null, "Event created").withCloseButton(false)))))
                .doesNotContain("data-category")
                .doesNotContain("<svg");
    }

    @Test
    void toastRendersLinkButtonsAndSkipsEmptyTexts() {

        final var html = render(
                "basecoat/toaster.jte",
                Map.of(
                        "toasts",
                        List.of(BasecoatToast.of(Category.INFO, "", "Event created")
                                .withAction(Button.link("Open", "/events/1"))
                                .withCancel(Button.link("Undo", "/events/1/undo"))
                                .withDuration(BasecoatToast.PERSISTENT))));

        assertThat(html)
                .doesNotContain("<h2>")
                .contains("<p>Event created</p>")
                .contains("data-duration=\"-1\"")
                .contains("<a href=\"/events/1\" class=\"btn\" data-variant=\"outline\" data-size=\"sm\""
                        + " data-toast-action")
                .contains("<a href=\"/events/1/undo\" class=\"btn\" data-variant=\"outline\" data-size=\"sm\""
                        + " data-toast-cancel");
    }

    @Test
    void tabsWithoutEntriesRenderAnEmptyTablist() {

        assertThat(render("basecoat/tabs.jte", Map.of("id", "empty")))
                .contains("role=\"tablist\"")
                .doesNotContain("role=\"tab\"", "role=\"tabpanel\"");
    }

    @Test
    void tabsDefaultToHorizontalOrientationUnlessSet() {

        final var tablistAttrs = new HashMap<String, Object>();
        final Map<String, Object> params = Map.of("id", "demo", "tablistAttrs", tablistAttrs);
        assertThat(render("basecoat/tabs.jte", params)).contains("aria-orientation=\"horizontal\"");

        tablistAttrs.put("aria-orientation", null);
        assertThat(render("basecoat/tabs.jte", params)).contains("aria-orientation=\"horizontal\"");

        tablistAttrs.put("aria-orientation", "vertical");
        assertThat(render("basecoat/tabs.jte", params))
                .contains("aria-orientation=\"vertical\"")
                .doesNotContain("horizontal");
    }

    @Test
    void tabPanelsDoNotCarryAriaSelected() {

        final var html = render(
                "basecoat/tabs.jte",
                Map.of(
                        "id",
                        "t",
                        "tabs",
                        List.of(
                                BasecoatTab.of("A").withPanel(html("<p>a</p>")),
                                BasecoatTab.of("B").withPanel(html("<p>b</p>")))));

        assertThat(html).contains("role=\"tabpanel\"").contains(" hidden");
        assertThat(html.split("aria-selected", -1)).hasSize(3);
    }

    @Test
    void tabsRenderBooleanAriaDisabledAsAttributeValues() {

        final var html = render(
                "basecoat/tabs.jte",
                Map.of(
                        "id",
                        "t",
                        "tabs",
                        List.of(
                                BasecoatTab.of("A").withTabAttr("aria-disabled", true),
                                BasecoatTab.of("B").withTabAttr("aria-disabled", false),
                                BasecoatTab.of("C").withTabAttr("disabled", true))));

        assertThat(html)
                .contains("id=\"t-tab-0\" aria-controls=\"t-panel-0\" aria-selected=\"true\" tabindex=\"-1\""
                        + " aria-disabled=\"true\" >")
                .contains("id=\"t-tab-1\" aria-controls=\"t-panel-1\" aria-selected=\"false\" tabindex=\"-1\""
                        + " aria-disabled=\"false\" >")
                .contains("id=\"t-tab-2\" aria-controls=\"t-panel-2\" aria-selected=\"false\" tabindex=\"-1\" disabled"
                        + " >");
    }

    @Test
    void dropdownMenuRendersCheckboxAndRadioItemsAndShortcuts() {

        final var html = render(
                "basecoat/dropdownMenu.jte",
                Map.of(
                        "id",
                        "view",
                        "items",
                        List.of(
                                MenuItem.of("Profile").withShortcut("⇧⌘P"),
                                CheckboxMenuItem.of("Status Bar", true).withShortcut("⌘B"),
                                CheckboxMenuItem.of("Activity Bar", false)
                                        .withDisabled(true)
                                        .withAttrs(Map.of("role", "x", "aria-checked", "x", "data-x", "1")),
                                Group.of(
                                        "Position",
                                        List.of(
                                                RadioMenuItem.of("Top", false),
                                                RadioMenuItem.of(html("<b>Bottom</b>"), true))))));

        assertThat(html)
                .contains("<div id=\"view-items-0\" role=\"menuitem\" > Profile <kbd>⇧⌘P</kbd> </div>")
                .contains("<div id=\"view-items-1\" role=\"menuitemcheckbox\" aria-checked=\"true\" >"
                        + " <span data-indicator aria-hidden=\"true\"> <svg")
                .contains("<span>Status Bar</span> <kbd>⌘B</kbd> </div>")
                .contains("<div id=\"view-items-2\" role=\"menuitemcheckbox\" aria-checked=\"false\""
                        + " aria-disabled=\"true\" data-x=\"1\" >")
                .contains("<div id=\"view-items-3-0\" role=\"menuitemradio\" aria-checked=\"false\" >")
                .contains("<div id=\"view-items-3-1\" role=\"menuitemradio\" aria-checked=\"true\" >")
                .contains("<span><b>Bottom</b></span>")
                .doesNotContain("role=\"x\"");
    }

    @Test
    void dropdownMenuLinksKeepTabindexSetByCaller() {

        assertThat(render(
                        "basecoat/dropdownMenu.jte",
                        Map.of(
                                "id",
                                "m",
                                "items",
                                List.of(MenuItem.of("Home", "/").withAttr("tabindex", "0")))))
                .contains("<a id=\"m-items-0\" role=\"menuitem\" href=\"/\" tabindex=\"0\" >");
    }

    @Test
    void commandAndItsListboxHaveDefaultAccessibleNamesUnlessSetByCaller() {

        assertThat(render("basecoat/command.jte", Map.of("id", "cmd")))
                .contains("<div id=\"cmd\" class=\"command\" >")
                .contains("role=\"combobox\" aria-label=\"Search commands\"")
                .contains("role=\"listbox\" aria-label=\"Commands\" id=\"cmd-menu\"");
        assertThat(render("basecoat/commandDialog.jte", Map.of("id", "cmd")))
                .contains("aria-label=\"Command menu\"")
                .contains("aria-label=\"Search commands\"")
                .contains("aria-label=\"Commands\"");

        final var labelled = render(
                "basecoat/commandDialog.jte",
                Map.of(
                        "id",
                        "cmd",
                        "dialogAttrs",
                        Map.of("aria-labelledby", "heading"),
                        "inputAttrs",
                        Map.of("aria-label", "Search"),
                        "menuAttrs",
                        Map.of("aria-labelledby", "heading")));
        assertThat(labelled)
                .doesNotContain("Command menu")
                .doesNotContain("Search commands")
                .doesNotContain("\"Commands\"")
                .contains("aria-label=\"Search\"");
    }

    @Test
    void multipleSelectWithoutSelectionShowsPlaceholderInsteadOfFirstOption() {

        final List<Option> items = List.of(Option.of("Apple", "apple"), Option.of("Banana", "banana"));

        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "multiple", true, "items", items)))
                .contains("<span></span>")
                .contains("value=\"[]\"");
        assertThat(render(
                        "basecoat/select.jte",
                        Map.of("id", "fruit", "multiple", true, "placeholder", "Pick fruits", "items", items)))
                .contains("<span>Pick fruits</span>");
    }

    @Test
    void selectOptionsWithoutValueSubmitTheirLabel() {

        final List<Option> items =
                List.of(new Option(" Apple ", null, null, null), new Option("Banana", null, null, null));

        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "items", items)))
                .contains("id=\"fruit-items-0\" role=\"option\" data-value=\"Apple\"")
                .contains("name=\"fruit-value\" value=\"Apple\"");
        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "selected", "Banana", "items", items)))
                .contains("<span>Banana</span>")
                .contains("id=\"fruit-items-1\" role=\"option\" data-value=\"Banana\" aria-selected=\"true\"")
                .contains("name=\"fruit-value\" value=\"Banana\"");
    }

    @Test
    void richOptionsWithoutValueRenderTheirLabelAsValue() {

        // Basecoat's scripts read data-value, or else the rendered text, which would be "Banana" here
        final List<Option> items = List.of(
                new Option("Apple label", html("<b>Apple</b>"), null, null),
                new Option("Banana label", html("<b>Banana</b>"), null, null));
        final String banana = "data-value=\"Banana label\" data-label=\"Banana label\" aria-selected=\"true\"";

        assertThat(render("basecoat/select.jte", Map.of("id", "fruit", "selected", "Banana label", "items", items)))
                .contains(banana)
                .contains("name=\"fruit-value\" value=\"Banana label\"");
        assertThat(render(
                        "basecoat/select.jte",
                        Map.of(
                                "id",
                                "fruit",
                                "multiple",
                                true,
                                "selectedList",
                                List.of("Banana label"),
                                "items",
                                items)))
                .contains(banana)
                .contains("name=\"fruit-value\" value=\"[&#34;Banana label&#34;]\"");
        assertThat(render("basecoat/combobox.jte", Map.of("id", "fruit", "selected", "Banana label", "items", items)))
                .contains(banana)
                .contains("value=\"Banana label\"");
    }

    @Test
    void comboboxTreatsEmptySelectionAsNoSelection() {

        final var html = render(
                "basecoat/combobox.jte",
                Map.of("id", "fruit", "selected", "", "items", List.of(Option.of("None", ""), Option.of("A", "a"))));

        assertThat(html).doesNotContain("aria-selected").contains("value=\"\"");
    }

    @Test
    void comboboxOnlyNamesItsHiddenInputWhenRequested() {

        assertThat(render("basecoat/combobox.jte", Map.of("id", "fruit", "selected", "apple")))
                .contains("<input type=\"hidden\" value=\"apple\"")
                .doesNotContain("name=");
        assertThat(render("basecoat/combobox.jte", Map.of("id", "fruit", "name", "choice", "selected", "apple")))
                .contains("<input type=\"hidden\" name=\"choice\" value=\"apple\"");
    }

    @Test
    void dialogFamilyRendersComponentClassesRolesAndCloseButtons() {

        final var dialog = render("basecoat/dialog.jte", Map.of("id", "dlg", "title", "Title"));
        assertThat(dialog)
                .contains("<dialog id=\"dlg\" class=\"dialog\" aria-labelledby=\"dlg-title\"")
                .contains("aria-label=\"Close dialog\"")
                .doesNotContain("role=")
                .doesNotContain("data-side");

        final var alertDialog = render(
                "basecoat/alertDialog.jte",
                Map.of(
                        "id",
                        "alert",
                        "triggerText",
                        "Delete",
                        "title",
                        "Sure?",
                        "media",
                        ICON,
                        "footer",
                        html("<b>ok</b>")));
        assertThat(alertDialog)
                .contains("<dialog role=\"alertdialog\" id=\"alert\" class=\"alert-dialog\"")
                .contains("<header > <figure><svg class=\"icon\"></svg></figure> <h2 id=\"alert-title\">Sure?</h2>")
                .contains("<footer ><b>ok</b></footer>")
                .doesNotContain("backdropPress")
                .doesNotContain("Close");
        assertThat(render("basecoat/alertDialog.jte", Map.of("id", "alert", "dialogAttrs", Map.of("role", "dialog"))))
                .contains("<dialog id=\"alert\" class=\"alert-dialog\"")
                .contains("role=\"dialog\"")
                .doesNotContain("alertdialog");

        assertThat(render("basecoat/sheet.jte", Map.of("id", "sheet")))
                .contains("<dialog id=\"sheet\" class=\"sheet\" data-side=\"right\" >")
                .contains("aria-label=\"Close sheet\"");
        assertThat(render(
                        "basecoat/sheet.jte",
                        Map.of("id", "sheet", "side", "left", "dialogAttrs", Map.of("data-side", "top"))))
                .contains("data-side=\"left\"")
                .doesNotContain("top");

        assertThat(render("basecoat/drawer.jte", Map.of("id", "drawer")))
                .contains("<dialog id=\"drawer\" class=\"drawer\" >")
                .doesNotContain("<button");
        assertThat(render(
                        "basecoat/drawer.jte",
                        Map.of("id", "drawer", "dialogAttrs", Map.of("data-side", "top"), "closeButton", true)))
                .contains("data-side=\"top\"")
                .contains("aria-label=\"Close drawer\"");
    }

    @Test
    void contextMenuRendersTargetAndMenu() {

        final var html = render(
                "basecoat/contextMenu.jte",
                Map.of(
                        "id",
                        "ctx",
                        "targetText",
                        "Right click here",
                        "targetAttrs",
                        Map.of("class", "border"),
                        "items",
                        List.of(MenuItem.of("Back").withShortcut("⌘["))));

        assertThat(html)
                .contains("<div id=\"ctx\" class=\"context-menu\" >")
                .contains("<div id=\"ctx-target\" tabindex=\"0\" aria-controls=\"ctx-menu\" class=\"border\" >"
                        + " Right click here </div>")
                .contains(
                        "<div id=\"ctx-menu\" role=\"menu\" aria-labelledby=\"ctx-target\" popover=\"manual\" hidden >")
                .contains("<div id=\"ctx-items-0\" role=\"menuitem\" > Back <kbd>⌘[</kbd> </div>");

        assertThat(render(
                        "basecoat/contextMenu.jte",
                        Map.of("id", "ctx", "targetContent", ICON, "targetAttrs", Map.of("tabindex", "-1"))))
                .contains("<div id=\"ctx-target\" aria-controls=\"ctx-menu\" tabindex=\"-1\" > <svg");
        assertThatThrownBy(() -> render(
                        "basecoat/contextMenu.jte", Map.of("id", "ctx", "targetText", "x", "targetContent", ICON)))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessage("targetText and targetContent are exclusive");
    }

    @Test
    void menubarRendersMenusWithOnlyTheFirstButtonInTabOrder() {

        final var html = render(
                "basecoat/menubar.jte",
                Map.of(
                        "id",
                        "app",
                        "menus",
                        List.of(
                                BasecoatMenu.of("File", List.of(MenuItem.of("New Tab"))),
                                BasecoatMenu.of("View", List.of(CheckboxMenuItem.of("Status Bar", true)))
                                        .withAlign("end"))));

        assertThat(html)
                .contains("<div id=\"app\" class=\"menubar\" role=\"menubar\" aria-label=\"Application menu\" >")
                .contains("<button type=\"button\" role=\"menuitem\" id=\"app-0-trigger\" aria-haspopup=\"menu\""
                        + " aria-expanded=\"false\" aria-controls=\"app-0-menu\" > File </button>")
                .contains("<div id=\"app-0-menu\" role=\"menu\" aria-labelledby=\"app-0-trigger\" data-popover"
                        + " aria-hidden=\"true\" inert >")
                .contains("<div id=\"app-0-items-0\" role=\"menuitem\" > New Tab </div>")
                .contains("aria-controls=\"app-1-menu\" tabindex=\"-1\" > View </button>")
                .contains("data-popover data-align=\"end\" aria-hidden=\"true\" inert >")
                .contains("<div id=\"app-1-items-0\" role=\"menuitemcheckbox\" aria-checked=\"true\" >");
    }

    @Test
    void navigationMenuRendersLinksAndPanels() {

        final var html = render(
                "basecoat/navigationMenu.jte",
                Map.of(
                        "id",
                        "nav",
                        "items",
                        List.of(
                                Submenu.of(
                                        "Getting started",
                                        List.of(NavItem.of("Introduction", "/docs")
                                                .withDescription("Re-usable components.")
                                                .withIcon(ICON)
                                                .withAttrs(Map.of("class", "p-4", "data-x", "1")))),
                                Submenu.of(
                                                "Components",
                                                List.of(NavItem.of("Alert", "/alert")
                                                        .withAttrs(Map.of("class", "font-bold"))))
                                        .withAttrs(Map.of("id", "components", "class", "grid-cols-2"))
                                        .withAlign("end"),
                                NavItem.of("Docs", "/docs").withCurrent(true)),
                        "align",
                        "center"));

        assertThat(html)
                .contains("<nav id=\"nav\" class=\"navigation-menu\" aria-label=\"Main navigation\" >")
                .contains("<li> <button type=\"button\" aria-controls=\"nav-0\" aria-expanded=\"false\">"
                        + " Getting started <svg")
                .contains("</button> <div id=\"nav-0\" data-popover data-align=\"center\" aria-hidden=\"true\" inert >"
                        + " <ul > <li> <a href=\"/docs\" class=\"flex-col items-start gap-1 p-4\""
                        + " data-x=\"1\" > <div class=\"flex items-center gap-1.5 leading-none"
                        + " font-medium\"> <svg class=\"icon\"></svg> Introduction </div> <p"
                        + " class=\"text-muted-foreground line-clamp-2 leading-snug\"> Re-usable components."
                        + " </p> </a> </li> </ul> </div> </li>")
                .contains("<button type=\"button\" aria-controls=\"components\" aria-expanded=\"false\">")
                .contains(
                        "</button> <div id=\"components\" data-popover data-align=\"end\" aria-hidden=\"true\" inert >"
                                + " <ul class=\"grid-cols-2\"> <li> <a href=\"/alert\" class=\"font-bold\" > Alert"
                                + " </a> </li> </ul> </div> </li>")
                .contains("<li> <a href=\"/docs\" aria-current=\"page\" > Docs </a> </li> </ul> </nav>");
        assertThat(html.split("data-popover", -1)).hasSize(3);
    }

    @Test
    void navigationMenuRejectsGroupsAndSeparators() {

        assertThatThrownBy(() -> render(
                        "basecoat/navigationMenu.jte",
                        Map.of("id", "nav", "items", List.of(Group.of(List.of(NavItem.of("Home", "/")))))))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessageStartingWith("Unsupported navigation menu item: Group");
        assertThatThrownBy(() -> render(
                        "basecoat/navigationMenu.jte",
                        Map.of("id", "nav", "items", List.of(Submenu.of("Docs", List.of(BasecoatItem.SEPARATOR))))))
                .rootCause()
                .isInstanceOf(IllegalArgumentException.class)
                .hasMessageStartingWith("Unsupported navigation menu link: Separator");
    }

    @Test
    void navigationMenuMarksLinksAcceptedByIsCurrent() {

        final Predicate<String> isCurrent = "/models"::equals;
        final var html = render(
                "basecoat/navigationMenu.jte",
                Map.of(
                        "id",
                        "nav",
                        "isCurrent",
                        isCurrent,
                        "items",
                        List.of(
                                Submenu.of(
                                        "Inventory",
                                        List.of(NavItem.of("Items", "/items"), NavItem.of("Models", "/models"))),
                                NavItem.of("Models", "/models"),
                                NavItem.of("Docs", "/docs"))));

        assertThat(html)
                .contains("<li> <a href=\"/models\" aria-current=\"page\" > Models </a> </li> <li> <a href=\"/docs\"")
                .contains("<li> <a href=\"/models\" aria-current=\"page\" > Models </a> </li> </ul>")
                .contains("<a href=\"/items\" > Items </a>")
                .contains("<a href=\"/docs\" > Docs </a>");
        assertThat(html.split("aria-current=", -1)).hasSize(3);
    }

    @Test
    void isCurrentAddsToLinksMarkedWithCurrent() {

        final Predicate<String> isCurrent = "/models"::equals;
        final var html = render(
                "basecoat/navigationMenu.jte",
                Map.of(
                        "id",
                        "nav",
                        "isCurrent",
                        isCurrent,
                        "items",
                        List.of(
                                NavItem.of("Models", "/models"),
                                NavItem.of("Docs", "/docs").withCurrent(true),
                                NavItem.of("Items", "/items"))));

        assertThat(html)
                .contains("<a href=\"/models\" aria-current=\"page\" >")
                .contains("<a href=\"/docs\" aria-current=\"page\" >")
                .contains("<a href=\"/items\" >");
    }

    @Test
    void sidebarPassesIsCurrentToNestedLinksWithUrl() {

        final List<String> tested = new ArrayList<>();
        final Predicate<String> isCurrent = url -> {
            tested.add(url);
            return url.equals("/me");
        };
        final var html = render(
                "basecoat/sidebar.jte",
                Map.of(
                        "id",
                        "nav",
                        "isCurrent",
                        isCurrent,
                        "menu",
                        List.of(Group.of(List.of(
                                NavItem.of("Home", "/"),
                                NavItem.of("Placeholder", null),
                                Submenu.of(
                                        "Settings",
                                        List.of(Submenu.of(
                                                "Account",
                                                List.of(
                                                        NavItem.of("Profile", "/me"),
                                                        NavItem.of("Logout", null))))))))));

        assertThat(html)
                .contains("<a href=\"/me\" aria-current=\"page\" > <span>Profile</span> </a>")
                .contains("<a href=\"/\" > <span>Home</span> </a>")
                .contains("<a href=\"#\" > <span>Placeholder</span> </a>")
                .contains("<a href=\"#\" > <span>Logout</span> </a>");
        assertThat(tested).containsExactly("/", "/me");
    }

    @Test
    void tabsRenderEveryPanelFocusableUnlessTabindexIsSet() {

        final var html = render(
                "basecoat/tabs.jte",
                Map.of(
                        "id",
                        "t",
                        "tabs",
                        List.of(
                                BasecoatTab.of("A").withPanel(html("<p>a</p>")),
                                BasecoatTab.of("B"),
                                BasecoatTab.of("C").withPanelAttr("tabindex", "-1"))));

        assertThat(html)
                .contains("<div role=\"tabpanel\" id=\"t-panel-0\" aria-labelledby=\"t-tab-0\" tabindex=\"0\" >")
                .contains("<div role=\"tabpanel\" id=\"t-panel-1\" aria-labelledby=\"t-tab-1\" tabindex=\"0\" hidden >"
                        + " </div>")
                .contains(
                        "<div role=\"tabpanel\" id=\"t-panel-2\" aria-labelledby=\"t-tab-2\" hidden tabindex=\"-1\" >");
    }

    @Test
    void sidebarLinksWithoutUrlPointToHashAndMainAttrsCannotOverrideId() {

        final var html = render(
                "basecoat/sidebar.jte",
                Map.of(
                        "id",
                        "nav",
                        "mainAttrs",
                        Map.of("id", "other", "data-x", "1"),
                        "menu",
                        List.of(Group.of(List.of(NavItem.of("Home", null))))));

        assertThat(html).contains("<a href=\"#\" >").contains("data-x=\"1\"").doesNotContain("other");
    }
}
