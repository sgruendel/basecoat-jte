@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div class="flex w-full flex-col gap-6">
    <article class="item" data-variant="outline">
        <section>
            <h2>Basic Item</h2>
            <p>A simple item with title and description.</p>
        </section>
        <div>
            <button class="btn" data-variant="outline" data-size="sm">Action</button>
        </div>
    </article>
    <a href="#" class="item" data-variant="outline" data-size="sm">
        <figure>${lucideBadgeCheck().cssClass("size-5")}</figure>
        <section><h2>Your profile has been verified.</h2></section>
        <div>${lucideChevronRight().cssClass("size-4")}</div>
    </a>
</div>
