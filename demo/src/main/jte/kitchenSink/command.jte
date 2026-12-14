@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@template.basecoat.command(
    id = "demo-command-standalone",
    mainAttrs = Map.of("class", "border"),
    inputAttrs = Map.of("autocorrect", "off"),
    items = List.of(
        Group.of(
            "Suggestions",
            List.of(
                MenuItem.of(@`<span>Calendar</span>`).withIcon(lucideCalendar()).withKeywords(
                    "date event schedule"
                ).withAttrs(Map.of("data-filter", "Calendar")),
                MenuItem.of(@`<span>Search Emoji</span>`).withIcon(lucideFaceSlightlySmiling()).withKeywords(
                    "emoji smile reaction"
                ).withAttrs(Map.of("data-filter", "Search Emoji")),
                MenuItem.of(@`<span>Calculator</span>`).withIcon(lucideCalculator()).withDisabled(true)
            )
        ),
        BasecoatItem.SEPARATOR,
        Group.of(
            "Settings",
            List.of(
                MenuItem.of(@`<span>Profile</span><span data-shortcut>⌘P</span>`).withIcon(lucideUser()).withKeywords(
                    "user account"
                ).withAttrs(Map.of("data-filter", "Profile")),
                MenuItem.of(@`<span>Billing</span><span data-shortcut>⌘B</span>`).withIcon(
                    lucideCreditCard()
                ).withKeywords("invoice payment").withAttrs(Map.of("data-filter", "Billing")),
                MenuItem.of(@`<span>Settings</span><span data-shortcut>⌘S</span>`).withIcon(
                    lucideSettings()
                ).withKeywords("config preferences").withAttrs(Map.of("data-filter", "Settings"))
            )
        )
    )
)
