@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="checkbox" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Checkbox</h2>
        <a
            href="https://basecoatui.com/components/checkbox"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Checkbox documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div role="group" class="fieldset max-w-lg">
            <div role="group" class="field" data-orientation="horizontal">
                <input type="checkbox" id="demo-checkbox-terms" class="input" />
                <label for="demo-checkbox-terms">Accept terms and conditions</label>
            </div>
            <div role="group" class="field" data-orientation="horizontal">
                <input
                    type="checkbox"
                    id="demo-checkbox-description"
                    class="input"
                    checked
                    aria-describedby="demo-checkbox-description-text"
                />
                <section>
                    <label for="demo-checkbox-description">Accept terms and conditions</label>
                    <p id="demo-checkbox-description-text">
                        By clicking this checkbox, you agree to the terms and conditions.
                    </p>
                </section>
            </div>
            <div role="group" class="field" data-orientation="horizontal" data-disabled="true">
                <input type="checkbox" id="demo-checkbox-disabled" class="input" disabled />
                <label for="demo-checkbox-disabled">Enable notifications</label>
            </div>
            <div role="group" class="field" data-orientation="horizontal" data-invalid>
                <input type="checkbox" id="demo-checkbox-invalid" class="input" aria-invalid="true" />
                <label for="demo-checkbox-invalid">I have read the privacy policy</label>
            </div>
            <label>
                <span class="field" data-orientation="horizontal">
                    <input
                        type="checkbox"
                        class="input"
                        checked
                        aria-labelledby="demo-checkbox-card-label"
                        aria-describedby="demo-checkbox-card-description"
                    />
                    <span>
                        <strong id="demo-checkbox-card-label">Enable notifications</strong>
                        <span id="demo-checkbox-card-description">
                            You can enable or disable notifications at any time.
                        </span>
                    </span>
                </span>
            </label>
        </div>
    </div>
</section>
