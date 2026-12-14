@import java.util.Map

@template.basecoat.popover(
    id = "demo-popover",
    triggerText = "Open popover",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    popoverAttrs = Map.of("data-align", "center", "class", "w-72"),
    content = @`
        <header>
            <h4>Dimensions</h4>
            <p>Set the dimensions for the layer.</p>
        </header>
        <form class="grid gap-2" onsubmit="event.preventDefault()">
            <div class="grid grid-cols-3 items-center gap-4">
                <label class="label" for="demo-popover-width">Width</label>
                <input type="text" id="demo-popover-width" value="100%" class="input col-span-2 h-8" autofocus />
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
