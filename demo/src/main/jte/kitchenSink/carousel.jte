@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div
    class="carousel mx-auto w-full max-w-[12rem] sm:max-w-xs"
    role="region"
    aria-roledescription="carousel"
    aria-label="Numbered cards"
>
    <ul role="list" class="scrollbar gap-4" tabindex="0" aria-label="Slides">
        @for(int slide = 1; slide <= 5; slide++)
            <li>
                <div class="card">
                    <section class="flex aspect-square items-center justify-center p-6">
                        <span class="text-4xl font-semibold">${slide}</span>
                    </section>
                </div>
            </li>
        @endfor
    </ul>
    <button
        type="button"
        class="btn absolute inset-y-0 -start-12 my-auto"
        data-variant="outline"
        data-size="icon-sm"
        aria-label="Previous slide"
        hidden
    >
        ${lucideChevronLeft().cssClass("rtl:rotate-180")}
    </button>
    <button
        type="button"
        class="btn absolute inset-y-0 -end-12 my-auto"
        data-variant="outline"
        data-size="icon-sm"
        aria-label="Next slide"
        hidden
    >
        ${lucideChevronRight().cssClass("rtl:rotate-180")}
    </button>
</div>
