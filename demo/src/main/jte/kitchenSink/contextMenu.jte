@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem

@import java.util.List
@import java.util.Map

@template.basecoat.contextMenu(
    id = "demo-context-menu",
    menuAttrs = Map.of("class", "w-48"),
    targetText = "Right click here",
    targetAttrs = Map.of(
        "class", "flex aspect-video w-full max-w-xs items-center justify-center rounded-xl border border-dashed text-sm"
    ),
    items = List.of(
        MenuItem.of("Back").withShortcut("⌘["),
        MenuItem.of("Forward").withShortcut("⌘]").withDisabled(true),
        MenuItem.of("Reload").withShortcut("⌘R"),
        BasecoatItem.SEPARATOR,
        CheckboxMenuItem.of("Show Bookmarks", true),
        CheckboxMenuItem.of("Show Full URLs", false),
        BasecoatItem.SEPARATOR,
        Group.of("People", List.of(RadioMenuItem.of("Pedro Duarte", true), RadioMenuItem.of("Colm Tuite", false)))
    )
)
