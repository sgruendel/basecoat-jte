@import io.github.sgruendel.basecoat.jte.BasecoatTab

@import java.util.List
@import java.util.Map

@template.basecoat.tabs(
    id = "demo-tabs-with-panels",
    mainAttrs = Map.of("class", "w-full"),
    tablistAttrs = Map.of("aria-label", "Settings", "class", "w-full"),
    tabs = List.of(
        BasecoatTab.of("Account").withPanel(
            @`
                <div class="card">
                    <header>
                        <h2>Account</h2>
                        <p>Make changes to your account here. Click save when you're done.</p>
                    </header>
                    <section>
                        <form class="grid gap-4">
                            <div role="group" class="field">
                                <label for="demo-tabs-account-name">Name</label>
                                <input type="text" id="demo-tabs-account-name" value="Pedro Duarte" />
                            </div>
                            <div role="group" class="field">
                                <label for="demo-tabs-account-username">Username</label>
                                <input type="text" id="demo-tabs-account-username" value="@peduarte" />
                            </div>
                        </form>
                    </section>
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
                    <section>
                        <form class="grid gap-4">
                            <div role="group" class="field">
                                <label for="demo-tabs-password-current">Current password</label>
                                <input type="password" id="demo-tabs-password-current" />
                            </div>
                            <div role="group" class="field">
                                <label for="demo-tabs-password-new">New password</label>
                                <input type="password" id="demo-tabs-password-new" />
                            </div>
                        </form>
                    </section>
                    <footer>
                        <button type="button" class="btn">Save password</button>
                    </footer>
                </div>
            `
        )
    )
)
