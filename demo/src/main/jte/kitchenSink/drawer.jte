@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@template.basecoat.drawer(
    id = "demo-drawer",
    triggerText = "Open Drawer",
    title = "Move Goal",
    description = "Set your daily activity goal.",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    headerAttrs = Map.of("class", "mx-auto w-full max-w-sm"),
    footerAttrs = Map.of("class", "mx-auto w-full max-w-sm"),
    bodyAttrs = Map.of("class", "px-4"),
    content = @`
        <div class="mx-auto w-full max-w-sm">
            <div class="flex items-center justify-center gap-6">
                <button
                    type="button"
                    class="btn rounded-full"
                    data-variant="outline"
                    data-size="icon-sm"
                    aria-label="Decrease"
                    onclick="const goal = document.getElementById('calories'); goal.value = Math.max(0, goal.value - 10)"
                >
                    ${lucideMinus()}
                </button>
                <div class="text-center">
                    <output id="calories" class="text-7xl font-bold">350</output>
                    <div class="text-muted-foreground text-xs uppercase">Calories/day</div>
                </div>
                <button
                    type="button"
                    class="btn rounded-full"
                    data-variant="outline"
                    data-size="icon-sm"
                    aria-label="Increase"
                    onclick="const goal = document.getElementById('calories'); goal.value = Number(goal.value) + 10"
                >
                    ${lucidePlus()}
                </button>
            </div>
        </div>
    `,
    footer = @`
        <button type="button" class="btn" onclick="this.closest('dialog').close()">Submit</button>
        <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">
            Cancel
        </button>
    `
)
