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
                NavItem.of("Introduction", "#").withDescription("Re-usable components built with Tailwind CSS."),
                NavItem.of("Installation", "#").withDescription("How to install dependencies and structure your app."),
                NavItem.of("Typography", "#").withDescription("Styles for headings, paragraphs, lists...etc")
            );
            var components = List.of(
                NavItem.of("Alert Dialog", "#")
                    .withIcon(lucideTriangleExclamationPoint())
                    .withDescription("A modal dialog that interrupts the user."),
                NavItem.of("Hover Card", "#")
                    .withIcon(lucideMousePointer())
                    .withDescription("Preview content available behind a link."),
                NavItem.of("Progress", "#")
                    .withIcon(lucideLoader())
                    .withDescription("Displays an indicator showing the completion progress."),
                NavItem.of("Tabs", "#")
                    .withIcon(lucidePanelTop())
                    .withDescription("Layered sections of content, displayed one at a time.")
            );
        }
        @template.basecoat.navigationMenu(
            id = "demo-navigation-menu",
            items = List.of(
                Submenu.of("Getting started", gettingStarted).withAttrs(Map.of("class", "grid w-80 gap-1")),
                Submenu.of("Components", components).withAttrs(Map.of("class", "grid w-[32rem] grid-cols-2 gap-1")),
                NavItem.of("Docs", "#").withCurrent(true)
            )
        )
    </div>
</section>
