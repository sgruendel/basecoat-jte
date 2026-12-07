@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="combobox" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Combobox</h2>
        <a
            href="https://basecoatui.com/components/combobox"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Combobox documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        !{
            var frameworks = List.of(
                Option.of("Next.js", "next"),
                Option.of("SvelteKit", "sveltekit"),
                Option.of("Nuxt.js", "nuxt"),
                Option.of("Remix", "remix"),
                Option.of("Astro", "astro")
            );
            var timezones = List.of(
                Group.of(
                    "Americas",
                    List.of(
                        Option.of("(GMT-5) New York", "America/New_York"),
                        Option.of("(GMT-8) Los Angeles", "America/Los_Angeles"),
                        Option.of("(GMT-6) Chicago", "America/Chicago"),
                        Option.of("(GMT-5) Toronto", "America/Toronto"),
                        Option.of("(GMT-3) Sao Paulo", "America/Sao_Paulo")
                    )
                ),
                Group.of(
                    "Europe",
                    List.of(
                        Option.of("(GMT+0) London", "Europe/London"),
                        Option.of("(GMT+1) Paris", "Europe/Paris"),
                        Option.of("(GMT+1) Berlin", "Europe/Berlin"),
                        Option.of("(GMT+1) Madrid", "Europe/Madrid"),
                        Option.of("(GMT+1) Amsterdam", "Europe/Amsterdam")
                    )
                ),
                Group.of(
                    "Asia/Pacific",
                    List.of(
                        Option.of("(GMT+9) Tokyo", "Asia/Tokyo"),
                        Option.of("(GMT+8) Shanghai", "Asia/Shanghai"),
                        Option.of("(GMT+8) Singapore", "Asia/Singapore"),
                        Option.of("(GMT+4) Dubai", "Asia/Dubai"),
                        Option.of("(GMT+11) Sydney", "Australia/Sydney")
                    )
                )
            );
        }
        <div class="flex flex-wrap items-start gap-4">
            @template.basecoat.combobox(
                id = "demo-combobox-framework",
                name = "framework",
                placeholder = "Select a framework",
                inputAttrs = Map.of("class", "w-48", "aria-label", "Framework"),
                listboxAttrs = Map.of("data-empty", "No framework found."),
                items = frameworks
            )

            @template.basecoat.combobox(
                id = "demo-combobox-clear",
                name = "framework-clear",
                placeholder = "With clear button",
                clear = true,
                selected = "astro",
                inputAttrs = Map.of("class", "w-48", "aria-label", "Framework"),
                listboxAttrs = Map.of("data-empty", "No framework found."),
                items = frameworks
            )

            @template.basecoat.combobox(
                id = "demo-combobox-multiple",
                name = "frameworks",
                placeholder = "Add frameworks",
                multiple = true,
                selectedList = List.of("next", "remix"),
                inputAttrs = Map.of("aria-label", "Frameworks"),
                mainAttrs = Map.of("class", "w-72"),
                listboxAttrs = Map.of("data-empty", "No framework found."),
                items = frameworks
            )

            @template.basecoat.combobox(
                id = "demo-combobox-timezone",
                name = "timezone",
                placeholder = "Select a timezone",
                autoHighlight = true,
                inputAttrs = Map.of("class", "w-60", "aria-label", "Timezone"),
                listboxAttrs = Map.of(
                    "data-empty", "No timezone found.",
                    "class", "scrollbar max-h-64 overflow-y-auto"
                ),
                items = timezones
            )
        </div>
    </div>
</section>
