@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="sheet" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Sheet</h2>
        <a
            href="https://basecoatui.com/components/sheet"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Sheet documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="flex flex-wrap gap-2 p-4">
        @for(var side : new String[] {"top", "right", "bottom", "left"})
            @template.basecoat.sheet(
                id = "demo-sheet-" + side,
                trigger = side.substring(0, 1).toUpperCase() + side.substring(1),
                triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
                title = "Edit profile",
                description = "Make changes to your profile here. Click save when you're done.",
                side = side,
                bodyAttrs = Map.of("class", "px-4"),
                content = @`
                    <form class="grid gap-4">
                        <div class="field">
                            <label for="demo-sheet-${side}-name">Name</label>
                            <input type="text" id="demo-sheet-${side}-name" value="Pedro Duarte" />
                        </div>
                        <div class="field">
                            <label for="demo-sheet-${side}-username">Username</label>
                            <input type="text" id="demo-sheet-${side}-username" value="peduarte" />
                        </div>
                    </form>
                `,
                footer = @`
                    <button type="button" class="btn">Save changes</button>
                    <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">
                        Close
                    </button>
                `
            )
        @endfor
    </div>
</section>
