@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div class="mx-auto flex w-full max-w-sm flex-col gap-3 py-12">
    <ul class="attachment-group" tabindex="0" role="list" aria-label="Attached images">
        <li class="attachment" data-orientation="vertical">
            <figure>
                <img
                    src="https://images.unsplash.com/photo-1497366754035-f200968a6e72?w=900&amp;auto=format&amp;fit=crop&amp;q=80"
                    alt="Workspace"
                    loading="lazy"
                />
            </figure>
            <section>
                <p dir="auto">workspace.png</p>
                <p>PNG · 820 KB</p>
            </section>
        </li>
        <li class="attachment" data-orientation="vertical">
            <figure>
                <img
                    src="https://images.unsplash.com/photo-1497215728101-856f4ea42174?w=900&amp;auto=format&amp;fit=crop&amp;q=80"
                    alt="Desk"
                    loading="lazy"
                />
            </figure>
            <section>
                <p dir="auto">desk-reference.jpg</p>
                <p>JPG · 1.1 MB</p>
            </section>
        </li>
        <li class="attachment" data-orientation="vertical">
            <figure>
                <img
                    src="https://images.unsplash.com/photo-1497366811353-6870744d04b2?w=900&amp;auto=format&amp;fit=crop&amp;q=80"
                    alt="Office"
                    loading="lazy"
                />
            </figure>
            <section>
                <p dir="auto">office-reference.jpg</p>
                <p>JPG · 940 KB</p>
            </section>
        </li>
    </ul>
    <div class="attachment w-full" data-state="uploading">
        <figure aria-hidden="true">${lucideLoaderCircle().cssClass("animate-spin motion-reduce:animate-none")}</figure>
        <section>
            <p dir="auto">sales-dashboard.pdf</p>
            <p>Uploading · 64%</p>
        </section>
        <div>
            <button
                type="button"
                class="btn"
                data-variant="ghost"
                data-size="icon-xs"
                aria-label="Cancel sales-dashboard.pdf upload"
                onclick="const attachment = this.closest('.attachment'); const parent = attachment.parentElement; if (!parent.hasAttribute('tabindex')) parent.tabIndex = -1; parent.focus({ preventScroll: true }); attachment.remove()"
            >
                ${lucideX()}
            </button>
        </div>
    </div>
    <div class="attachment w-full">
        <figure aria-hidden="true">${lucideFileCode()}</figure>
        <section>
            <p dir="auto">message-renderer.tsx</p>
            <p>TypeScript · 12 KB</p>
        </section>
        <div>
            <button
                type="button"
                class="btn"
                data-variant="ghost"
                data-size="icon-xs"
                aria-label="Remove message-renderer.tsx"
                onclick="const attachment = this.closest('.attachment'); const parent = attachment.parentElement; if (!parent.hasAttribute('tabindex')) parent.tabIndex = -1; parent.focus({ preventScroll: true }); attachment.remove()"
            >
                ${lucideX()}
            </button>
        </div>
    </div>
</div>
