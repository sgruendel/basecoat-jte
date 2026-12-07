@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="popover" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Popover</h2>
        <a
            href="https://basecoatui.com/components/popover"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Popover documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        @template.basecoat.popover(
            id = "demo-popover",
            triggerText = "Open popover",
            triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
            popoverAttrs = Map.of("class", "w-72"),
            content = @`
                <header>
                    <h4>Dimensions</h4>
                    <p>Set the dimensions for the layer.</p>
                </header>
                <form class="grid gap-2" onsubmit="event.preventDefault()">
                    <div class="grid grid-cols-3 items-center gap-4">
                        <label class="label" for="demo-popover-width">Width</label>
                        <input
                            type="text"
                            id="demo-popover-width"
                            value="100%"
                            class="input col-span-2 h-8"
                            autofocus
                        />
                    </div>
                    <div class="grid grid-cols-3 items-center gap-4">
                        <label class="label" for="demo-popover-max-width">Max. width</label>
                        <input type="text" id="demo-popover-max-width" value="300px" class="input col-span-2 h-8" />
                    </div>
                    <div class="grid grid-cols-3 items-center gap-4">
                        <label class="label" for="demo-popover-height">Height</label>
                        <input type="text" id="demo-popover-height" value="25px" class="input col-span-2 h-8" />
                    </div>
                    <div class="grid grid-cols-3 items-center gap-4">
                        <label class="label" for="demo-popover-max-height">Max. height</label>
                        <input type="text" id="demo-popover-max-height" value="none" class="input col-span-2 h-8" />
                    </div>
                </form>
            `
        )
    </div>
</section>
