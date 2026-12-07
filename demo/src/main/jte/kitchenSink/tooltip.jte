@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="tooltip" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Tooltip</h2>
        <a
            href="https://basecoatui.com/components/tooltip"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Tooltip documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-wrap items-center gap-4">
            <button type="button" class="btn" data-variant="outline" data-tooltip="Top tooltip">Top</button>
            <button type="button" class="btn" data-variant="outline" data-tooltip="Right tooltip" data-side="right">
                Right
            </button>
            <button type="button" class="btn" data-variant="outline" data-tooltip="Bottom tooltip" data-side="bottom">
                Bottom
            </button>
            <button type="button" class="btn" data-variant="outline" data-tooltip="Left tooltip" data-side="left">
                Left
            </button>
            <button
                type="button"
                class="btn"
                data-variant="outline"
                data-size="icon"
                aria-label="Add to library"
                data-tooltip="Add to library"
            >
                ${lucidePlus()}
            </button>
        </div>
    </div>
</section>
