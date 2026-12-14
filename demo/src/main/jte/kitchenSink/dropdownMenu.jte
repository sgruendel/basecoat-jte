@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem

@import java.util.List
@import java.util.Map

@template.basecoat.dropdownMenu(
    id = "account",
    triggerText = "Open",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    popoverAttrs = Map.of("class", "w-40", "data-align", "center"),
    items = List.of(MenuItem.of("Profile"), MenuItem.of("Settings"), BasecoatItem.SEPARATOR, MenuItem.of("Log out"))
)
