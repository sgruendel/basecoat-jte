@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="avatar" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Avatar</h2>
        <a
            href="https://basecoatui.com/components/avatar"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Avatar documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-row flex-wrap items-center gap-4">
            <span class="avatar">
                <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                <span aria-hidden="true">HU</span>
            </span>

            <span class="avatar"><span>CN</span></span>

            <span class="avatar" data-size="lg">
                <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                <span aria-hidden="true">HU</span>
            </span>

            <span class="avatar rounded-lg after:rounded-lg">
                <img src="https://github.com/hunvreus.png" alt="@hunvreus" class="rounded-lg" />
                <span aria-hidden="true">HU</span>
            </span>

            <span class="avatar">
                <img src="https://github.com/shadcn.png" alt="@shadcn" />
                <span aria-hidden="true">CN</span>
                <span class="avatar-badge bg-green-600 dark:bg-green-800"></span>
            </span>

            <div class="avatar-group [&_.avatar]:grayscale">
                <span class="avatar">
                    <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                    <span aria-hidden="true">HU</span>
                </span>
                <span class="avatar">
                    <img src="https://github.com/shadcn.png" alt="@shadcn" />
                    <span aria-hidden="true">CN</span>
                </span>
                <span class="avatar">
                    <img src="https://github.com/adamwathan.png" alt="@adamwathan" />
                    <span aria-hidden="true">AD</span>
                </span>
            </div>

            <div class="avatar-group [&_.avatar]:grayscale">
                <span class="avatar" data-size="lg">
                    <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                    <span aria-hidden="true">HU</span>
                </span>
                <span class="avatar" data-size="lg">
                    <img src="https://github.com/shadcn.png" alt="@shadcn" />
                    <span aria-hidden="true">CN</span>
                </span>
                <span class="avatar" data-size="lg">
                    <img src="https://github.com/adamwathan.png" alt="@adamwathan" />
                    <span aria-hidden="true">AD</span>
                </span>
                <span data-count>+3</span>
            </div>
        </div>
    </div>
</section>
