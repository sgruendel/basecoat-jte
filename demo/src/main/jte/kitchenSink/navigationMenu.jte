@import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu

@import java.util.List

@template.basecoat.navigationMenu(
    id = "demo-navigation",
    label = "Documentation",
    items = List.of(
        Submenu.of(
            "Get started",
            List.of(
                NavItem.of("Introduction", "https://basecoatui.com/introduction/"),
                NavItem.of("Installation", "https://basecoatui.com/installation/")
            )
        ),
        NavItem.of("Templates", "https://basecoatui.com/templates/")
    )
)
