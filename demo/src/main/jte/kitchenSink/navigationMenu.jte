@import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="navigation-menu" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Navigation Menu</h2>
        <a
            href="https://basecoatui.com/components/navigation-menu"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Navigation Menu documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        !{
            var gettingStarted = List.of(
                NavItem.of(
                    @`
                        <div class="mb-2 text-lg font-medium">Basecoat</div>
                        <p class="text-muted-foreground text-sm leading-tight">
                            Beautifully designed components built with Tailwind CSS.
                        </p>
                    `,
                    "#"
                ).withAttrs(
                    Map.of(
                        "class",
                        "flex h-full w-full flex-col items-start justify-end bg-linear-to-b from-muted/50 to-muted p-4 no-underline"
                    )
                ),
                NavItem.of("Introduction", "#").withDescription("Re-usable components built with Tailwind CSS."),
                NavItem.of("Installation", "#").withDescription("How to install dependencies and structure your app."),
                NavItem.of("Typography", "#").withDescription("Styles for headings, paragraphs, lists...etc")
            );
            var components = List.of(
                NavItem.of("Alert Dialog", "#").withDescription(
                    "A modal dialog that interrupts the user with important content and expects a response."
                ),
                NavItem.of("Hover Card", "#").withDescription("For sighted users to preview content available behind a link."),
                NavItem.of("Progress", "#").withDescription(
                    "Displays an indicator showing the completion progress of a task, typically displayed as a progress bar."
                ),
                NavItem.of("Scroll Area", "#").withDescription("Scroll through content within a fixed area."),
                NavItem.of("Tabs", "#").withDescription(
                    "A set of layered sections of content—known as tab panels—that are displayed one at a time."
                ),
                NavItem.of("Tooltip", "#").withDescription(
                    "A popup that displays information related to an element when the element receives keyboard focus or the mouse hovers over it."
                )
            );
            var withIcon = List.of(
                NavItem.of("Backlog", "#").withIcon(lucideCircleExclamationPoint()),
                NavItem.of("To Do", "#").withIcon(lucideCircleDashed()),
                NavItem.of("Done", "#").withIcon(lucideCircleCheck())
            );
        }
        @template.basecoat.navigationMenu(
            id = "demo-navigation-menu",
            items = List.of(
                Submenu.of("Getting started", gettingStarted).withAttrs(
                    Map.of(
                        "class", "grid gap-2 md:w-[400px] lg:w-[500px] lg:grid-cols-[.75fr_1fr] [&>li:first-child]:row-span-3"
                    )
                ),
                Submenu.of("Components", components).withAttrs(
                    Map.of("class", "grid w-[400px] gap-2 md:w-[500px] md:grid-cols-2 lg:w-[600px]")
                ),
                Submenu.of("With Icon", withIcon).withAttrs(Map.of("class", "w-[200px]")).withAlign("end"),
                NavItem.of("Docs", "#").withCurrent(true)
            )
        )
    </div>
</section>
