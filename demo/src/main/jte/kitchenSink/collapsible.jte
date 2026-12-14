@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div class="relative w-full">
    <h2 class="flex h-8 items-center px-4 text-sm font-semibold">Order #4189</h2>
    <div class="mt-2 flex items-center justify-between rounded-md border px-4 py-2 text-sm">
        <span class="text-muted-foreground">Status</span>
        <span class="font-medium">Shipped</span>
    </div>
    <details>
        <summary class="btn absolute end-4 top-0" data-variant="ghost" data-size="icon-sm" aria-label="Toggle details">
            ${lucideChevronsUpDown().cssClass("size-4")}
        </summary>
        <div class="mt-2 grid gap-2 text-sm">
            <div class="rounded-md border px-4 py-2">
                <p class="font-medium">Shipping address</p>
                <p class="text-muted-foreground">100 Market St, San Francisco</p>
            </div>
            <div class="rounded-md border px-4 py-2">
                <p class="font-medium">Items</p>
                <p class="text-muted-foreground">2x Studio Headphones</p>
            </div>
        </div>
    </details>
</div>
