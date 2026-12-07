@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="switch" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Switch</h2>
        <a
            href="https://basecoatui.com/components/switch"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Switch documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex max-w-sm flex-col gap-6">
            <div role="group" class="field" data-orientation="horizontal">
                <input type="checkbox" id="demo-switch-airplane" role="switch" class="input" />
                <label for="demo-switch-airplane">Airplane Mode</label>
            </div>
            <div role="group" class="field" data-orientation="horizontal">
                <input type="checkbox" id="demo-switch-bluetooth" role="switch" class="input" data-size="sm" checked />
                <label for="demo-switch-bluetooth">Bluetooth (small)</label>
            </div>
            <div role="group" class="field" data-orientation="horizontal" data-disabled="true">
                <input type="checkbox" id="demo-switch-disabled" role="switch" class="input" disabled />
                <label for="demo-switch-disabled">Disabled</label>
            </div>
            <div role="group" class="field" data-orientation="horizontal">
                <section>
                    <label for="demo-switch-focus">Share across devices</label>
                    <p id="demo-switch-focus-description">
                        Focus is shared across devices, and turns off when you leave the app.
                    </p>
                </section>
                <input
                    type="checkbox"
                    id="demo-switch-focus"
                    role="switch"
                    class="input"
                    aria-describedby="demo-switch-focus-description"
                />
            </div>
            <div role="group" class="grid gap-3" aria-label="Notification settings">
                <label>
                    <span class="field" data-orientation="horizontal">
                        <span>
                            <strong id="demo-switch-card-label">Enable notifications</strong>
                            <span id="demo-switch-card-description"
                                >Receive notifications when focus mode changes.</span
                            >
                        </span>
                        <input
                            type="checkbox"
                            role="switch"
                            class="input"
                            checked
                            aria-labelledby="demo-switch-card-label"
                            aria-describedby="demo-switch-card-description"
                        />
                    </span>
                </label>
            </div>
        </div>
    </div>
</section>
