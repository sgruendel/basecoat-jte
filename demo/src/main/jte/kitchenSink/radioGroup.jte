@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="radio-group" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Radio Group</h2>
        <a
            href="https://basecoatui.com/components/radio-group"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Radio Group documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col gap-y-6">
            <fieldset class="fieldset max-w-sm">
                <legend data-variant="label">Density</legend>
                <div role="radiogroup" aria-label="Density">
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="radio"
                            id="demo-radio-default"
                            name="demo-radio-group"
                            value="default"
                            class="input"
                            checked
                        />
                        <label for="demo-radio-default" class="font-normal">Default</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal">
                        <input
                            type="radio"
                            id="demo-radio-comfortable"
                            name="demo-radio-group"
                            value="comfortable"
                            class="input"
                        />
                        <label for="demo-radio-comfortable" class="font-normal">Comfortable</label>
                    </div>
                    <div role="group" class="field" data-orientation="horizontal" data-disabled="true">
                        <input
                            type="radio"
                            id="demo-radio-compact"
                            name="demo-radio-group"
                            value="compact"
                            class="input"
                            disabled
                        />
                        <label for="demo-radio-compact" class="font-normal">Compact (disabled)</label>
                    </div>
                </div>
            </fieldset>
            <div role="radiogroup" aria-label="Plans" class="grid max-w-sm gap-3">
                <label for="demo-radio-plan-starter">
                    <span class="field" data-orientation="horizontal">
                        <span>
                            <strong id="demo-radio-plan-starter-label">Starter Plan</strong>
                            <span id="demo-radio-plan-starter-description"
                                >Perfect for small businesses getting started with our platform</span
                            >
                        </span>
                        <input
                            type="radio"
                            id="demo-radio-plan-starter"
                            name="demo-radio-plan"
                            value="starter"
                            class="input"
                            aria-labelledby="demo-radio-plan-starter-label"
                            aria-describedby="demo-radio-plan-starter-description"
                            checked
                        />
                    </span>
                </label>
                <label for="demo-radio-plan-pro">
                    <span class="field" data-orientation="horizontal">
                        <span>
                            <strong id="demo-radio-plan-pro-label">Pro Plan</strong>
                            <span id="demo-radio-plan-pro-description"
                                >Advanced features for growing businesses with higher demands</span
                            >
                        </span>
                        <input
                            type="radio"
                            id="demo-radio-plan-pro"
                            name="demo-radio-plan"
                            value="pro"
                            class="input"
                            aria-labelledby="demo-radio-plan-pro-label"
                            aria-describedby="demo-radio-plan-pro-description"
                        />
                    </span>
                </label>
            </div>
        </div>
    </div>
</section>
