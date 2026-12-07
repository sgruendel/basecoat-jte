@template.layouts.layout(
    title = "Kitchen Sink",
    description = "A collection of all the components available in Basecoat.",
    content = @`
        <div class="flex justify-center gap-x-10">
            <div>
                <header class="mb-8 space-y-2">
                    <h1 class="text-3xl font-semibold tracking-tight">Kitchen Sink</h1>
                    <p class="text-muted-foreground">A collection of all the components available in Basecoat.</p>
                </header>
                <div class="grid flex-1 gap-4">
                    @template.kitchenSink.accordion()
                    @template.kitchenSink.alert()
                    @template.kitchenSink.alertDialog()
                    @template.kitchenSink.avatar()
                    @template.kitchenSink.badge()
                    @template.kitchenSink.breadcrumb()
                    @template.kitchenSink.button()
                    @template.kitchenSink.card()
                    @template.kitchenSink.checkbox()
                    @template.kitchenSink.combobox()
                    @template.kitchenSink.contextMenu()
                    @template.kitchenSink.dialog()
                    @template.kitchenSink.drawer()
                    @template.kitchenSink.dropdownMenu()
                    @template.kitchenSink.form()
                    @template.kitchenSink.input()
                    @template.kitchenSink.label()
                    @template.kitchenSink.menubar()
                    @template.kitchenSink.navigationMenu()
                    @template.kitchenSink.pagination()
                    @template.kitchenSink.popover()
                    @template.kitchenSink.radioGroup()
                    @template.kitchenSink.select()
                    @template.kitchenSink.sheet()
                    @template.kitchenSink.skeleton()
                    @template.kitchenSink.slider()
                    @template.kitchenSink.switch()
                    @template.kitchenSink.table()
                    @template.kitchenSink.tabs()
                    @template.kitchenSink.textarea()
                    @template.kitchenSink.toast()
                    @template.kitchenSink.tooltip()
                </div>
            </div>
            <div class="hidden w-full max-w-50 text-sm xl:block"><%-- toc omitted --%></div>
        </div>
    `
)
