@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="dropdown-menu" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Dropdown Menu</h2>
        <a
            href="https://basecoatui.com/components/dropdown-menu"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Dropdown Menu documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        !{
            var outline = Map.of("class", "btn", "data-variant", "outline");
            var defaultItems = List.of(
                Group.of(
                    "My Account",
                    List.of(
                        MenuItem.of("Profile").withShortcut("⇧⌘P"),
                        MenuItem.of("Billing").withShortcut("⌘B"),
                        MenuItem.of("Settings").withShortcut("⌘S"),
                        MenuItem.of("Keyboard shortcuts").withShortcut("⌘K")
                    )
                ),
                BasecoatItem.SEPARATOR,
                MenuItem.of("GitHub"),
                MenuItem.of("Support"),
                MenuItem.of("API").withDisabled(true),
                BasecoatItem.SEPARATOR,
                MenuItem.of("Logout").withShortcut("⇧⌘Q")
            );
            var checkboxItems = List.of(
                Group.of(
                    "Account Options",
                    List.of(
                        MenuItem.of("Profile").withIcon(lucideUser()).withShortcut("⇧⌘P"),
                        MenuItem.of("Billing").withIcon(lucideCreditCard()).withShortcut("⌘B"),
                        MenuItem.of("Settings").withIcon(lucideSettings()).withShortcut("⌘S")
                    )
                ),
                BasecoatItem.SEPARATOR,
                Group.of(
                    "Appearance",
                    List.of(
                        CheckboxMenuItem.of("Status Bar", true).withShortcut("⇧⌘P"),
                        CheckboxMenuItem.of("Activity Bar", false).withShortcut("⌘B").withDisabled(true),
                        CheckboxMenuItem.of("Panel", false).withShortcut("⌘S")
                    )
                ),
                BasecoatItem.SEPARATOR,
                MenuItem.of("Logout").withIcon(lucideLogOut()).withShortcut("⇧⌘Q")
            );
            var radioItems = List.of(
                Group.of(
                    "Panel Position",
                    List.of(
                        RadioMenuItem.of("Top", false),
                        RadioMenuItem.of("Bottom", true),
                        RadioMenuItem.of("Right", false)
                    )
                )
            );
            var profileItems = List.of(
                MenuItem.of("Upgrade to Pro").withIcon(lucideStar()),
                BasecoatItem.SEPARATOR,
                Group.of(
                    List.of(
                        MenuItem.of("Account").withIcon(lucideUser()),
                        MenuItem.of("Billing").withIcon(lucideCreditCard()),
                        MenuItem.of("Notifications").withIcon(lucideBell())
                    )
                ),
                BasecoatItem.SEPARATOR,
                MenuItem.of("Sign out").withIcon(lucideLogOut())
            );
            var actionItems = List.of(
                MenuItem.of("Edit").withIcon(lucidePencil()),
                MenuItem.of("Share").withIcon(lucideShare()),
                BasecoatItem.SEPARATOR,
                MenuItem.of("Delete").withIcon(lucideTrash()).withAttr("data-variant", "destructive")
            );
        }
        <div class="flex flex-wrap items-start gap-4">
            @template.basecoat.dropdownMenu(
                id = "dropdown-menu-default",
                triggerText = "Open",
                triggerAttrs = outline,
                popoverAttrs = Map.of("class", "min-w-56"),
                items = defaultItems
            )

            @template.basecoat.dropdownMenu(
                id = "dropdown-menu-checkboxes",
                triggerText = "Checkboxes",
                triggerAttrs = outline,
                popoverAttrs = Map.of("class", "min-w-56"),
                items = checkboxItems
            )

            @template.basecoat.dropdownMenu(
                id = "dropdown-menu-radio-group",
                triggerText = "Radio Group",
                triggerAttrs = outline,
                popoverAttrs = Map.of("class", "min-w-56"),
                items = radioItems
            )

            @template.basecoat.dropdownMenu(
                id = "dropdown-profile-wide",
                triggerContent = @`
                    <span class="avatar">
                        <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                        <span aria-hidden="true">HU</span>
                    </span>
                    <span class="grid flex-1 text-start text-sm leading-tight">
                        <span class="truncate font-medium">hunvreus</span>
                        <span class="text-muted-foreground truncate text-xs">hunvreus@example.com</span>
                    </span>
                    ${lucideChevronsUpDown().cssClass("text-muted-foreground ms-auto")}
                `,
                triggerAttrs = Map.of(
                    "class", "btn h-12 justify-start px-2 md:max-w-[200px]",
                    "data-variant", "outline"
                ),
                popoverAttrs = Map.of("class", "min-w-56"),
                items = profileItems
            )

            @template.basecoat.dropdownMenu(
                id = "dropdown-profile-avatar",
                triggerContent = @`
                    <span class="avatar">
                        <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                        <span aria-hidden="true">HU</span>
                    </span>
                `,
                triggerAttrs = Map.of(
                    "class", "btn rounded-full",
                    "data-variant", "ghost",
                    "data-size", "icon",
                    "aria-label", "Open profile menu"
                ),
                popoverAttrs = Map.of("class", "min-w-56", "data-align", "end"),
                items = profileItems
            )

            @template.basecoat.dropdownMenu(
                id = "dropdown-actions",
                triggerContent = @`${lucideEllipsis()}`,
                triggerAttrs = Map.of(
                    "class", "btn",
                    "data-variant", "ghost",
                    "data-size", "icon",
                    "aria-label", "Actions"
                ),
                popoverAttrs = Map.of("class", "min-w-32"),
                items = actionItems
            )
        </div>
    </div>
</section>
