@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="breadcrumb" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Breadcrumb</h2>
        <a
            href="https://basecoatui.com/components/breadcrumb"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Breadcrumb documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <nav class="breadcrumb" aria-label="Breadcrumb">
            <ol>
                <li><a href="#">Home</a></li>
                <li aria-hidden="true">${lucideChevronRight().attr("data-rtl-flip", true)}</li>
                <li>
                    @template.basecoat.dropdownMenu(
                        id = "demo-breadcrumb-menu",
                        triggerContent = @`${lucideEllipsis()}<span class="sr-only">Toggle menu</span>`,
                        triggerAttrs = Map.of("class", "btn", "data-variant", "ghost", "data-size", "icon-sm"),
                        items = List.of(MenuItem.of("Documentation"), MenuItem.of("Themes"), MenuItem.of("GitHub"))
                    )
                </li>
                <li aria-hidden="true">${lucideChevronRight().attr("data-rtl-flip", true)}</li>
                <li><a href="#">Components</a></li>
                <li aria-hidden="true">${lucideChevronRight().attr("data-rtl-flip", true)}</li>
                <li><span aria-current="page">Breadcrumb</span></li>
            </ol>
        </nav>
    </div>
</section>
