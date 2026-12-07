@import io.github.sgruendel.basecoat.jte.BasecoatTab

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="tabs" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Tabs</h2>
        <a
            href="https://basecoatui.com/components/tabs"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Tabs documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col gap-6">
            @template.basecoat.tabs(
                id = "demo-tabs-with-panels",
                tabs = List.of(
                    BasecoatTab.of("Account").withPanel(
                        @`
                            <div class="card">
                                <header>
                                    <h2>Account</h2>
                                    <p>Make changes to your account here. Click save when you're done.</p>
                                </header>
                                <div>
                                    <form class="grid gap-6">
                                        <div role="group" class="field">
                                            <label for="demo-tabs-account-name">Name</label>
                                            <input type="text" id="demo-tabs-account-name" value="Pedro Duarte" />
                                        </div>
                                        <div role="group" class="field">
                                            <label for="demo-tabs-account-username">Username</label>
                                            <input type="text" id="demo-tabs-account-username" value="peduarte" />
                                        </div>
                                    </form>
                                </div>
                                <footer>
                                    <button type="button" class="btn">Save changes</button>
                                </footer>
                            </div>
                        `
                    ),
                    BasecoatTab.of("Password").withPanel(
                        @`
                            <div class="card">
                                <header>
                                    <h2>Password</h2>
                                    <p>Change your password here. After saving, you'll be logged out.</p>
                                </header>
                                <div>
                                    <form class="grid gap-6">
                                        <div role="group" class="field">
                                            <label for="demo-tabs-password-current">Current password</label>
                                            <input type="password" id="demo-tabs-password-current" />
                                        </div>
                                        <div role="group" class="field">
                                            <label for="demo-tabs-password-new">New password</label>
                                            <input type="password" id="demo-tabs-password-new" />
                                        </div>
                                    </form>
                                </div>
                                <footer>
                                    <button type="button" class="btn">Save Password</button>
                                </footer>
                            </div>
                        `
                    )
                ),
                mainAttrs = Map.of("class", "max-w-[300px]"),
                tablistAttrs = Map.of("class", "w-full")
            )

            @template.basecoat.tabs(
                id = "demo-tabs-without-panels",
                tabs = List.of(BasecoatTab.of("Home"), BasecoatTab.of("Settings"))
            )

            @template.basecoat.tabs(
                id = "demo-tabs-line",
                tabs = List.of(
                    BasecoatTab.of("Overview").withPanel(@`Overview content.`),
                    BasecoatTab.of("Analytics").withPanel(@`Analytics content.`),
                    BasecoatTab.of("Reports").withPanel(@`Reports content.`)
                ),
                tablistAttrs = Map.of("aria-label", "Dashboard", "data-variant", "line")
            )

            @template.basecoat.tabs(
                id = "demo-tabs-vertical",
                tabs = List.of(
                    BasecoatTab.of("Account").withPanel(@`Account content.`),
                    BasecoatTab.of("Password").withPanel(@`Password content.`),
                    BasecoatTab.of("Notifications").withPanel(@`Notifications content.`)
                ),
                tablistAttrs = Map.of("aria-label", "Settings", "aria-orientation", "vertical")
            )

            @template.basecoat.tabs(
                id = "demo-tabs-disabled",
                tabs = List.of(
                    BasecoatTab.of("Home"),
                    BasecoatTab.of("Disabled").withTabAttrs(Map.of("disabled", true))
                )
            )

            @template.basecoat.tabs(
                id = "demo-tabs-with-icons",
                tabs = List.of(
                    BasecoatTab.of(
                        @`
                            ${lucideAppWindow()}
                            Preview
                        `
                    ),
                    BasecoatTab.of(
                        @`
                            ${lucideCode()}
                            Code
                        `
                    )
                )
            )
        </div>
    </div>
</section>
