@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="pagination" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Pagination</h2>
        <a
            href="https://basecoatui.com/components/pagination"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Pagination documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <nav role="navigation" aria-label="pagination" class="mx-auto flex w-full justify-center">
            <ul class="flex flex-row items-center gap-1">
                <li>
                    <a href="#" class="btn" data-variant="ghost">
                        ${lucideChevronLeft().attr("data-icon", "inline-start").attr("data-rtl-flip", true)} Previous
                    </a>
                </li>
                <li><a href="#" class="btn" data-variant="ghost" data-size="icon">1</a></li>
                <li><a href="#" aria-current="page" class="btn" data-variant="outline" data-size="icon">2</a></li>
                <li><a href="#" class="btn" data-variant="ghost" data-size="icon">3</a></li>
                <li>
                    <div class="flex size-9 items-center justify-center" aria-hidden="true">
                        ${lucideEllipsis().cssClass("size-4 shrink-0")}
                    </div>
                </li>
                <li>
                    <a href="#" class="btn" data-variant="ghost">
                        Next ${lucideChevronRight().attr("data-icon", "inline-end").attr("data-rtl-flip", true)}
                    </a>
                </li>
            </ul>
        </nav>
    </div>
</section>
