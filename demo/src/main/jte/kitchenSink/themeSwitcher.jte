@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<button
    type="button"
    data-tooltip="Toggle dark mode"
    data-side="bottom"
    onclick="window.basecoat.theme.toggle()"
    class="btn"
    data-variant="outline"
    data-size="icon-sm"
>
    <span class="sr-only dark:hidden">Switch to dark mode</span>
    <span class="sr-only hidden dark:inline">Switch to light mode</span>
    <span class="hidden dark:block">${lucideSun()}</span>
    <span class="block dark:hidden">${lucideMoon()}</span>
</button>
