@import gg.jte.Content

@import java.util.List
@import java.util.Locale
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<%-- https://github.com/hunvreus/basecoat/blob/1.5.0/site/src/docs/kitchen-sink.mdx --%>
!{
    var styles = List.of("Nova", "Vega", "Maia", "Lyra", "Mira", "Luma", "Sera", "Rhea");
    record Example(String id, String title, String classes, Content preview) {}
    var examples = List.of(
        new Example("accordion", "Accordion", "w-full max-w-sm", @`@template.kitchenSink.accordion()`),
        new Example("alert", "Alert", "w-full max-w-md", @`@template.kitchenSink.alert()`),
        new Example("alert-dialog", "Alert Dialog", "", @`@template.kitchenSink.alertDialog()`),
        new Example("aspect-ratio", "Aspect Ratio", "w-full flex justify-center", @`
            @template.kitchenSink.aspectRatio()
        `),
        new Example("attachment", "Attachment", "w-full", @`@template.kitchenSink.attachment()`),
        new Example("avatar", "Avatar", "", @`@template.kitchenSink.avatar()`),
        new Example("badge", "Badge", "", @`@template.kitchenSink.badge()`),
        new Example("breadcrumb", "Breadcrumb", "", @`@template.kitchenSink.breadcrumb()`),
        new Example("bubble", "Bubble", "w-full", @`@template.kitchenSink.bubble()`),
        new Example("button", "Button", "", @`@template.kitchenSink.button()`),
        new Example("button-group", "Button Group", "", @`@template.kitchenSink.buttonGroup()`),
        new Example("calendar", "Calendar", "grid w-full grid-cols-[minmax(0,1fr)] min-h-[334px] max-w-full place-items-center", @`
            @template.kitchenSink.calendar()
        `),
        new Example("card", "Card", "w-full max-w-sm", @`@template.kitchenSink.card()`),
        new Example("carousel", "Carousel", "w-full px-12 py-16", @`@template.kitchenSink.carousel()`),
        new Example("chart", "Chart", "w-full", @`@template.kitchenSink.chart()`),
        new Example("checkbox", "Checkbox", "", @`@template.kitchenSink.checkbox()`),
        new Example("code-block", "Code Block", "w-full max-w-md", @`@template.kitchenSink.codeBlock()`),
        new Example("collapsible", "Collapsible", "w-full max-w-[350px]", @`@template.kitchenSink.collapsible()`),
        new Example("combobox", "Combobox", "", @`@template.kitchenSink.combobox()`),
        new Example("command", "Command", "w-full max-w-sm", @`@template.kitchenSink.command()`),
        new Example("context-menu", "Context Menu", "w-full max-w-xs", @`@template.kitchenSink.contextMenu()`),
        new Example("data-table", "Data Table", "w-full", @`@template.kitchenSink.dataTable()`),
        new Example("date-picker", "Date Picker", "grid min-h-[238px] w-full items-center max-w-[212px]", @`
            @template.kitchenSink.datePicker()
        `),
        new Example("dialog", "Dialog", "", @`@template.kitchenSink.dialog()`),
        new Example("direction", "Direction", "w-full flex justify-center", @`@template.kitchenSink.direction()`),
        new Example("drawer", "Drawer", "", @`@template.kitchenSink.drawer()`),
        new Example("dropdown-menu", "Dropdown Menu", "", @`@template.kitchenSink.dropdownMenu()`),
        new Example("empty", "Empty", "", @`@template.kitchenSink.empty()`),
        new Example("field", "Field", "w-full max-w-md", @`@template.kitchenSink.field()`),
        new Example("hover-card", "Hover Card", "", @`@template.kitchenSink.hoverCard()`),
        new Example("input", "Input", "w-full max-w-xs", @`@template.kitchenSink.input()`),
        new Example("input-group", "Input Group", "w-full max-w-xs", @`@template.kitchenSink.inputGroup()`),
        new Example("input-otp", "Input OTP", "", @`@template.kitchenSink.inputOtp()`),
        new Example("item", "Item", "w-full max-w-md", @`@template.kitchenSink.item()`),
        new Example("kbd", "Kbd", "", @`@template.kitchenSink.kbd()`),
        new Example("label", "Label", "", @`@template.kitchenSink.label()`),
        new Example("marker", "Marker", "w-full", @`@template.kitchenSink.marker()`),
        new Example("menubar", "Menubar", "", @`@template.kitchenSink.menubar()`),
        new Example("message", "Message", "w-full", @`@template.kitchenSink.message()`),
        new Example("message-scroller", "Message Scroller", "w-full max-w-sm", @`
            @template.kitchenSink.messageScroller()
        `),
        new Example("native-select", "Native Select", "", @`@template.kitchenSink.nativeSelect()`),
        new Example("navigation-menu", "Navigation Menu", "", @`@template.kitchenSink.navigationMenu()`),
        new Example("pagination", "Pagination", "", @`@template.kitchenSink.pagination()`),
        new Example("popover", "Popover", "", @`@template.kitchenSink.popover()`),
        new Example("progress", "Progress", "w-full max-w-sm", @`@template.kitchenSink.progress()`),
        new Example("questionnaire", "Questionnaire", "grid content-center min-h-[510px] w-full max-w-md", @`
            @template.kitchenSink.questionnaire()
        `),
        new Example("radio-group", "Radio Group", "", @`@template.kitchenSink.radioGroup()`),
        new Example("resizable", "Resizable", "w-full max-w-sm", @`@template.kitchenSink.resizable()`),
        new Example("scroll-area", "Scroll Area", "w-full", @`@template.kitchenSink.scrollArea()`),
        new Example("select", "Select", "", @`@template.kitchenSink.select()`),
        new Example("separator", "Separator", "w-full max-w-sm", @`@template.kitchenSink.separator()`),
        new Example("sheet", "Sheet", "", @`@template.kitchenSink.sheet()`),
        new Example("sidebar-toggle", "Sidebar toggle", "", @`@template.kitchenSink.sidebarToggle()`),
        new Example("skeleton", "Skeleton", "w-full max-w-xs", @`@template.kitchenSink.skeleton()`),
        new Example("slider", "Slider", "w-full max-w-sm", @`@template.kitchenSink.slider()`),
        new Example("spinner", "Spinner", "w-full max-w-xs", @`@template.kitchenSink.spinner()`),
        new Example("switch", "Switch", "", @`@template.kitchenSink.switch()`),
        new Example("table", "Table", "w-full", @`@template.kitchenSink.table()`),
        new Example("tabs", "Tabs", "max-w-[400px] w-full", @`@template.kitchenSink.tabs()`),
        new Example("textarea", "Textarea", "w-full max-w-xs", @`@template.kitchenSink.textarea()`),
        new Example("theme-switcher", "Theme Switcher", "", @`@template.kitchenSink.themeSwitcher()`),
        new Example("toast", "Toast", "", @`@template.kitchenSink.toast()`),
        new Example("toggle", "Toggle", "", @`@template.kitchenSink.toggle()`),
        new Example("toggle-group", "Toggle Group", "", @`@template.kitchenSink.toggleGroup()`),
        new Example("tooltip", "Tooltip", "", @`@template.kitchenSink.tooltip()`),
        new Example("trace", "Trace", "w-full", @`@template.kitchenSink.trace()`),
        new Example("typography", "Typography", "w-full", @`@template.kitchenSink.typography()`)
    );
}

@template.layouts.base(
    title = "Kitchen Sink · Basecoat for JTE",
    description = "Try every Basecoat component on one page.",
    head = @`
        <script data-styles="${String.join(",", styles).toLowerCase(Locale.ROOT)}">
            try {
                const saved = localStorage.getItem('styleVariant');
                if (document.currentScript.dataset.styles.split(',').includes(saved)) {
                    const pack = document.getElementById('style-pack');
                    pack.setAttribute('blocking', 'render');
                    pack.href = new URL(saved + '.css', pack.href).href;
                    document.documentElement.dataset.styleVariant = saved;
                }
            } catch (_) {}
        </script>
    `,
    content = @`
        @template.basecoat.sidebar(
            id = "sidebar",
            label = "Kitchen Sink components",
            header = @`
                <a class="flex items-center gap-2 p-2 text-sm font-semibold" href="#content">
                    ${lucideLayers().cssClass("size-5")} Basecoat for JTE
                </a>
                <div class="input-group">
                    <input
                        type="search"
                        placeholder="Find a component..."
                        aria-label="Find a component"
                        id="component-search"
                    />
                    <span data-align="start">${lucideSearch()}</span>
                </div>
            `,
            contentAttrs = Map.of("class", "scrollbar"),
            content = @`
                <div role="group" aria-labelledby="components-title">
                    <h3 id="components-title">Components</h3>
                    <ul>
                        @for(var example : examples)
                            <li>
                                <a href="#${example.id()}"><span>${example.title()}</span></a>
                            </li>
                        @endfor
                    </ul>
                    <p class="text-muted-foreground p-2 text-sm" role="status" hidden>No matching components</p>
                </div>
            `
        )
        <main id="content">
            <script type="module" src="/js/kitchen-sink.js"></script>
            <header class="bg-background sticky top-0 z-20 flex h-14 items-center gap-2 border-b px-4 sm:px-6">
                <button
                    type="button"
                    class="btn"
                    data-size="icon-sm"
                    data-variant="ghost"
                    aria-label="Toggle sidebar"
                    aria-controls="sidebar"
                    onclick="document.getElementById('sidebar').toggle()"
                >
                    ${lucidePanelLeft()}
                </button>
                <span class="hidden text-sm font-medium sm:inline">Kitchen Sink</span>
                <select id="style-picker" class="select ms-auto w-28" data-size="sm" aria-label="Style pack">
                    @for(var style : styles)
                        <option value="${style.toLowerCase(Locale.ROOT)}">${style}</option>
                    @endfor
                </select>
                <script>
                    document.getElementById('style-picker').value =
                        document.documentElement.dataset.styleVariant ?? 'nova';
                </script>
                @template.kitchenSink.themeSwitcher()
                <a
                    class="btn"
                    data-variant="ghost"
                    data-size="icon-sm"
                    aria-label="View on GitHub"
                    href="https://github.com/sgruendel/basecoat-jte"
                    >${lucideCodeXml()}</a
                >
            </header>
            <div class="mx-auto max-w-3xl px-4 py-10 sm:px-8 sm:py-14">
                <h1 class="text-3xl font-semibold tracking-tight sm:text-4xl">Kitchen Sink</h1>
                <p class="text-muted-foreground mt-3">Try every Basecoat component on one page.</p>
                @for(var example : examples)
                    @template.layouts.preview(
                        id = example.id(),
                        title = example.title(),
                        classes = example.classes(),
                        content = example.preview()
                    )
                @endfor
            </div>
        </main>
    `
)
