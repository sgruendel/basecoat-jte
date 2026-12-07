@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="textarea" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Textarea</h2>
        <a
            href="https://basecoatui.com/components/textarea"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Textarea documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex max-w-sm flex-col gap-6">
            <textarea class="textarea" aria-label="Message" placeholder="Type your message here"></textarea>
            <div role="group" class="field">
                <label for="demo-textarea-label">Label</label>
                <textarea id="demo-textarea-label" placeholder="Type your message here"></textarea>
            </div>
            <div role="group" class="field">
                <label for="demo-textarea-description">With label and description</label>
                <textarea
                    id="demo-textarea-description"
                    placeholder="Type your message here"
                    aria-describedby="demo-textarea-description-text"
                ></textarea>
                <p id="demo-textarea-description-text">Type your message and press enter to send.</p>
            </div>
            <div role="group" class="field" data-invalid>
                <label for="demo-textarea-invalid">Invalid</label>
                <textarea
                    id="demo-textarea-invalid"
                    placeholder="Type your message here"
                    aria-invalid="true"
                    aria-describedby="demo-textarea-invalid-error"
                ></textarea>
                <p id="demo-textarea-invalid-error">Your message is too short.</p>
            </div>
            <div role="group" class="field" data-disabled="true">
                <label for="demo-textarea-disabled">Disabled</label>
                <textarea id="demo-textarea-disabled" placeholder="Type your message here" disabled></textarea>
            </div>
        </div>
    </div>
</section>
