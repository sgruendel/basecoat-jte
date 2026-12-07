@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="badge" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Badge</h2>
        <a
            href="https://basecoatui.com/components/badge"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Badge documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col gap-2">
            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <span class="badge">Primary</span>
                <span class="badge" data-variant="secondary">Secondary</span>
                <span class="badge" data-variant="outline">Outline</span>
                <span class="badge" data-variant="destructive">Destructive</span>
                <span class="badge" data-variant="ghost">Ghost</span>
                <span class="badge" data-variant="outline"
                    >${lucideCheck().attr("data-icon", "inline-start")} Badge</span
                >
                <span class="badge" data-variant="destructive"
                    >${lucideCircleExclamationPoint().attr("data-icon", "inline-start")} Alert</span
                >
                <span class="badge" data-variant="secondary">
                    ${lucideLoaderCircle().cssClass("animate-spin").attr("role", "status").attr("aria-label", "Loading").attr("data-icon", "inline-start")}
                    Syncing
                </span>
                <span class="badge min-w-5 rounded-full px-1">8</span>
                <span class="badge min-w-5 rounded-full px-1" data-variant="destructive">99</span>
                <span class="badge min-w-5 rounded-full px-1 font-mono tabular-nums" data-variant="outline">20+</span>
            </div>
            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <a href="#" class="badge">Link ${lucideArrowRight().attr("data-icon", "inline-end")}</a>
                <a href="#" class="badge" data-variant="secondary"
                    >Link ${lucideArrowRight().attr("data-icon", "inline-end")}</a
                >
                <a href="#" class="badge" data-variant="destructive"
                    >Link ${lucideArrowRight().attr("data-icon", "inline-end")}</a
                >
                <a href="#" class="badge" data-variant="outline"
                    >Link ${lucideArrowRight().attr("data-icon", "inline-end")}</a
                >
                <a href="#" class="badge" data-variant="link"
                    >Link ${lucideArrowRight().attr("data-icon", "inline-end")}</a
                >
            </div>
        </div>
    </div>
</section>
