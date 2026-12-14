@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div class="date-picker field" data-stay-open>
    <input type="date" name="pick" hidden id="pick-value" />
    <div class="popover">
        <button
            class="btn data-empty:text-muted-foreground w-full justify-between font-normal"
            type="button"
            id="pick-trigger"
            data-variant="outline"
            aria-haspopup="dialog"
            aria-controls="pick-popup"
            aria-expanded="false"
        >
            <span data-date-format="F J, Y">Pick a date</span>${lucideChevronDown().cssClass("size-4")}
        </button>
        <div
            id="pick-popup"
            data-popover
            role="dialog"
            aria-label="Pick a date"
            aria-hidden="true"
            class="w-max max-w-[min(90vw,40rem)] p-0"
        >
            <div class="calendar">
                <input hidden />
            </div>
        </div>
    </div>
</div>
