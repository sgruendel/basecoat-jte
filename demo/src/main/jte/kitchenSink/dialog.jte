@import java.util.Map

@template.basecoat.dialog(
    id = "demo-dialog-edit-profile",
    triggerText = "Open Dialog",
    title = "Edit profile",
    description = "Make changes to your profile here. Click save when you're done.",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    dialogAttrs = Map.of("class", "[&>div]:sm:max-w-sm"),
    content = @`
        <form class="grid gap-4">
            <div class="grid gap-3">
                <label class="label" for="demo-dialog-edit-profile-name">Name</label>
                <input class="input" type="text" value="Pedro Duarte" id="demo-dialog-edit-profile-name" autofocus />
            </div>
            <div class="grid gap-3">
                <label class="label" for="demo-dialog-edit-profile-username">Username</label>
                <input class="input" type="text" value="@peduarte" id="demo-dialog-edit-profile-username" />
            </div>
        </form>
    `,
    footer = @`
        <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">
            Cancel
        </button>
        <button type="button" class="btn" onclick="this.closest('dialog').close()">Save changes</button>
    `
)
