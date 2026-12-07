@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="button" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Button</h2>
        <a
            href="https://basecoatui.com/components/button"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Button documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col gap-6">
            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <button type="button" class="btn">Primary</button>
                <button type="button" class="btn" data-variant="outline">Outline</button>
                <button type="button" class="btn" data-variant="ghost">Ghost</button>
                <button type="button" class="btn" data-variant="destructive">
                    ${lucideSend().attr("data-icon", "inline-start")} Danger
                </button>
                <button type="button" class="btn" data-variant="secondary">Secondary</button>
                <button type="button" class="btn" data-variant="link">Link</button>
                <button type="button" class="btn" data-variant="outline">
                    ${lucideSend().attr("data-icon", "inline-start")} Send
                </button>
                <button type="button" class="btn" data-variant="outline">
                    Learn more ${lucideArrowRight().attr("data-icon", "inline-end")}
                </button>
                <button type="button" class="btn" data-variant="outline" disabled>
                    ${lucideLoader().cssClass("animate-spin").attr("data-icon", "inline-start")} Loading
                </button>
            </div>

            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <button type="button" class="btn" data-size="sm">Primary</button>
                <button type="button" class="btn" data-variant="outline" data-size="sm">Outline</button>
                <button type="button" class="btn" data-variant="ghost" data-size="sm">Ghost</button>
                <button type="button" class="btn" data-variant="destructive" data-size="sm">
                    ${lucideSend().attr("data-icon", "inline-start")} Danger
                </button>
                <button type="button" class="btn" data-variant="secondary" data-size="sm">Secondary</button>
                <button type="button" class="btn" data-variant="link" data-size="sm">Link</button>
                <button type="button" class="btn" data-variant="outline" data-size="sm">
                    ${lucideSend().attr("data-icon", "inline-start")} Send
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="sm">
                    Learn more ${lucideArrowRight().attr("data-icon", "inline-end")}
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="sm" disabled>
                    ${lucideLoader().cssClass("animate-spin").attr("data-icon", "inline-start")} Loading
                </button>
            </div>

            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <button type="button" class="btn" data-size="lg">Primary</button>
                <button type="button" class="btn" data-variant="outline" data-size="lg">Outline</button>
                <button type="button" class="btn" data-variant="ghost" data-size="lg">Ghost</button>
                <button type="button" class="btn" data-variant="destructive" data-size="lg">
                    ${lucideSend().attr("data-icon", "inline-start")} Danger
                </button>
                <button type="button" class="btn" data-variant="secondary" data-size="lg">Secondary</button>
                <button type="button" class="btn" data-variant="link" data-size="lg">Link</button>
                <button type="button" class="btn" data-variant="outline" data-size="lg">
                    ${lucideSend().attr("data-icon", "inline-start")} Send
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="lg">
                    Learn more ${lucideArrowRight().attr("data-icon", "inline-end")}
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="lg" disabled>
                    ${lucideLoader().cssClass("animate-spin").attr("data-icon", "inline-start")} Loading
                </button>
            </div>

            <div class="flex flex-wrap items-center gap-2 md:flex-row">
                <button type="button" class="btn" data-size="icon" aria-label="Download">${lucideDownload()}</button>
                <button type="button" class="btn" data-variant="secondary" data-size="icon" aria-label="Upload">
                    ${lucideUpload()}
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="icon" aria-label="Next">
                    ${lucideArrowRight()}
                </button>
                <button type="button" class="btn" data-variant="ghost" data-size="icon" aria-label="More">
                    ${lucideEllipsis()}
                </button>
                <button type="button" class="btn" data-variant="destructive" data-size="icon" aria-label="Delete">
                    ${lucideTrash()}
                </button>
                <button type="button" class="btn" data-variant="outline" data-size="icon" aria-label="Loading" disabled>
                    ${lucideLoader().cssClass("animate-spin")}
                </button>
            </div>
        </div>
    </div>
</section>
