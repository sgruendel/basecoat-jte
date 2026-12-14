@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatMenu

@import java.util.List

@template.basecoat.menubar(
    id = "demo-menubar",
    menus = List.of(
        BasecoatMenu.of("File", List.of(MenuItem.of("New Tab"), MenuItem.of("New Window"))).withAlign("center"),
        BasecoatMenu.of("Edit", List.of(MenuItem.of("Undo"), MenuItem.of("Redo"))).withAlign("center")
    )
)
