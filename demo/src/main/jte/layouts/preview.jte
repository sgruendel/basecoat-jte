@import gg.jte.Content
@import io.github.sgruendel.basecoat.jte.BasecoatTab

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param String id
@param String title
@param String classes
@param Content content

!{
    var docs = id.equals("typography") ? "typeset" : "components/" + (id.equals("sidebar-toggle") ? "sidebar" : id);
}

<section id="${id}" data-example class="mt-12 scroll-mt-20">
    <header class="mb-3 flex items-center justify-between gap-2">
        <h2 class="text-xl font-semibold tracking-tight"><a href="#${id}">${title}</a></h2>
        <a
            href="https://basecoatui.com/${docs}/"
            class="btn text-muted-foreground"
            data-variant="ghost"
            data-size="icon-sm"
            aria-label="${title} documentation"
            data-tooltip="See documentation"
            data-side="left"
            >${lucideBookOpen()}</a
        >
    </header>
    @template.basecoat.tabs(
        id = "preview-" + id,
        tablistAttrs = Map.of("aria-label", title + " example", "data-variant", "line"),
        tabs = List.of(
            BasecoatTab.of("Preview").withPanel(
                @`
                    <div class="flex min-h-60 items-center justify-center rounded-xl border p-4 sm:p-8">
                        <div class="${classes} min-w-0">${content}</div>
                    </div>
                `
            ),
            BasecoatTab.of("Code").withPanel(
                @`
                    <div class="code-block">
                        <header>
                            <span>JTE</span>
                            <div>
                                <button
                                    type="button"
                                    class="btn"
                                    data-variant="ghost"
                                    data-size="icon-xs"
                                    data-copy
                                    aria-label="Copy ${title} example"
                                >
                                    ${lucideCopy()} ${lucideCheck()}
                                </button>
                            </div>
                        </header>
                        <pre
                            class="scrollbar max-h-96"
                            tabindex="0"
                            aria-label="${title} source"
                        ><code data-source></code></pre>
                    </div>
                `
            )
        )
    )
</section>
