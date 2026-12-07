@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="slider" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Slider</h2>
        <a
            href="https://basecoatui.com/components/slider"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Slider documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="max-w-sm">
            <input type="range" class="input w-full" aria-label="Level" min="0" max="27" value="12" />
        </div>
    </div>
</section>
