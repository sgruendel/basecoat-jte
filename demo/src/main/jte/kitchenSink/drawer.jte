@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="drawer" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Drawer</h2>
        <a
            href="https://basecoatui.com/components/drawer"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Drawer documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        @template.basecoat.drawer(
            id = "demo-drawer",
            trigger = "Open Drawer",
            triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
            title = "Move Goal",
            description = "Set your daily activity goal.",
            content = @`
                <p class="text-muted-foreground text-center text-7xl font-bold tracking-tighter">350</p>
                <p class="text-muted-foreground text-center text-xs uppercase">Calories/day</p>
            `,
            footer = @`
                <button type="button" class="btn">Submit</button>
                <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">
                    Cancel
                </button>
            `
        )
    </div>
</section>
