@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="context-menu" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Context Menu</h2>
        <a
            href="https://basecoatui.com/components/context-menu"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Context Menu documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        @template.basecoat.contextMenu(
            id = "demo-context-menu",
            targetText = "Right click here",
            targetAttrs = Map.of(
                "class", "flex h-36 w-full max-w-xs items-center justify-center rounded-md border border-dashed text-sm"
            ),
            items = List.of(
                MenuItem.of("Back").withShortcut("⌘["),
                MenuItem.of("Forward").withShortcut("⌘]").withDisabled(true),
                MenuItem.of("Reload").withShortcut("⌘R"),
                BasecoatItem.SEPARATOR,
                CheckboxMenuItem.of("Show Bookmarks", true),
                CheckboxMenuItem.of("Show Full URLs", false),
                BasecoatItem.SEPARATOR,
                Group.of(
                    "People",
                    List.of(RadioMenuItem.of("Pedro Duarte", true), RadioMenuItem.of("Colm Tuite", false))
                )
            )
        )
    </div>
</section>
