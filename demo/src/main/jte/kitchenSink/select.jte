@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="select" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Select</h2>
        <a
            href="https://basecoatui.com/components/select"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Select documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col gap-4">
            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <select class="select w-[180px]" aria-label="Fruit">
                    <optgroup label="Fruits">
                        <option>Apple</option>
                        <option>Banana</option>
                        <option>Blueberry</option>
                    </optgroup>
                    <optgroup label="Grapes">
                        <option>Pineapple</option>
                    </optgroup>
                </select>
                <select class="select w-[180px]" data-size="sm" aria-label="Small size">
                    <option>Small</option>
                    <option>Apple</option>
                    <option>Banana</option>
                </select>
                <select class="select w-[180px]" aria-label="Disabled" disabled>
                    <option>Disabled</option>
                </select>
                <select class="select w-[180px]" aria-label="Invalid" aria-invalid="true">
                    <option>Invalid</option>
                </select>
            </div>

            <div class="flex flex-wrap items-center gap-4">
                <div class="flex flex-wrap items-center gap-2 md:flex-row">
                    @template.basecoat.select(
                        id = "select-default",
                        triggerAttrs = Map.of("class", "w-[180px]"),
                        selected = "blueberry",
                        items = List.of(
                            Group.of(
                                "Fruits",
                                List.of(
                                    Option.of("Apple", "apple"),
                                    Option.of("Banana", "banana"),
                                    Option.of("Blueberry", "blueberry")
                                )
                            ),
                            Group.of("Grapes", List.of(Option.of("Pineapple", "pineapple")))
                        )
                    )
                    @template.basecoat.select(
                        id = "select-scrollbar",
                        placeholder = "Select an item",
                        triggerAttrs = Map.of("class", "w-[180px]"),
                        listboxAttrs = Map.of("class", "scrollbar overflow-y-auto max-h-64"),
                        options = @`
                            @for(int i = 0; i < 100; i++)
                                <div role="option" data-value="item-${i}">Item ${i}</div>
                            @endfor
                        `
                    )

                    @template.basecoat.select(
                        id = "select-disabled",
                        triggerAttrs = Map.of("disabled", true, "class", "w-[180px]"),
                        options = @`<div role="option" data-value="disabled" aria-selected="true">Disabled</div>`
                    )

                    @template.basecoat.select(
                        id = "select-with-icon",
                        name = "chart-type",
                        triggerAttrs = Map.of("class", "w-[180px]"),
                        options = @`
                            <div role="option" data-value="bar" aria-selected="true">
                                ${lucideChartBar().cssClass("text-muted-foreground")} Bar
                            </div>
                            <div role="option" data-value="line">
                                ${lucideChartLine().cssClass("text-muted-foreground")} Line
                            </div>
                            <div role="option" data-value="pie">
                                ${lucideChartPie().cssClass("text-muted-foreground")} Pie
                            </div>
                        `
                    )
                </div>
            </div>

            <div role="group" class="field max-w-xs" data-invalid="true">
                <label for="select-invalid-trigger">Fruit</label>
                @template.basecoat.select(
                    id = "select-invalid",
                    name = "fruit",
                    placeholder = "Select a fruit",
                    triggerAttrs = Map.of("class", "w-[180px]", "aria-invalid", "true"),
                    items = List.of(
                        Option.of("Apple", "apple"),
                        Option.of("Banana", "banana"),
                        Option.of("Blueberry", "blueberry")
                    )
                )
                <p role="alert">Please select a valid fruit.</p>
            </div>

            <div class="flex flex-wrap items-center gap-2">
                @template.basecoat.select(
                    id = "select-multiple",
                    name = "fruits",
                    multiple = true,
                    placeholder = "Select fruits",
                    selectedList = List.of("apple", "banana"),
                    triggerAttrs = Map.of("class", "w-[240px]"),
                    items = List.of(
                        Option.of("Apple", "apple"),
                        Option.of("Banana", "banana"),
                        Option.of("Blueberry", "blueberry"),
                        Option.of("Pineapple", "pineapple")
                    )
                )
            </div>
        </div>
    </div>
</section>
