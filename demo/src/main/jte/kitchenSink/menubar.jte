@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatMenu

@import java.util.List

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="menubar" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Menubar</h2>
        <a
            href="https://basecoatui.com/components/menubar"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Menubar documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        @template.basecoat.menubar(
            id = "demo-menubar",
            menus = List.of(
                BasecoatMenu.of(
                    "File",
                    List.of(
                        MenuItem.of("New Tab").withShortcut("⌘T"),
                        MenuItem.of("New Window").withShortcut("⌘N"),
                        MenuItem.of("New Incognito Window").withDisabled(true),
                        BasecoatItem.SEPARATOR,
                        MenuItem.of("Print...").withShortcut("⌘P")
                    )
                ),
                BasecoatMenu.of(
                    "Edit",
                    List.of(
                        MenuItem.of("Undo").withShortcut("⌘Z"),
                        MenuItem.of("Redo").withShortcut("⇧⌘Z"),
                        BasecoatItem.SEPARATOR,
                        MenuItem.of("Cut"),
                        MenuItem.of("Copy"),
                        MenuItem.of("Paste")
                    )
                ),
                BasecoatMenu.of(
                    "View",
                    List.of(
                        CheckboxMenuItem.of("Always Show Bookmarks Bar", false),
                        CheckboxMenuItem.of("Always Show Full URLs", true),
                        BasecoatItem.SEPARATOR,
                        MenuItem.of("Reload").withShortcut("⌘R"),
                        MenuItem.of("Force Reload").withShortcut("⇧⌘R").withDisabled(true)
                    )
                ),
                BasecoatMenu.of(
                    "Profiles",
                    List.of(
                        Group.of(
                            List.of(
                                RadioMenuItem.of("Andy", false),
                                RadioMenuItem.of("Benoit", true),
                                RadioMenuItem.of("Luis", false)
                            )
                        ),
                        BasecoatItem.SEPARATOR,
                        MenuItem.of("Edit..."),
                        MenuItem.of("Add Profile...")
                    )
                ).withAlign("end")
            )
        )
    </div>
</section>
