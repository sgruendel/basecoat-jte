@import java.util.Map

@template.basecoat.sheet(
    id = "sheet-profile",
    triggerText = "Open",
    title = "Edit profile",
    description = "Make changes to your profile here. Click save when you're done.",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    bodyAttrs = Map.of("class", "px-4"),
    content = @`
        <form id="sheet-profile-form" method="dialog" class="grid gap-6">
            <div class="grid gap-3">
                <label class="label" for="sheet-profile-name">Name</label>
                <input class="input" type="text" value="Pedro Duarte" id="sheet-profile-name" />
            </div>
            <div class="grid gap-3">
                <label class="label" for="sheet-profile-username">Username</label>
                <input class="input" type="text" value="@peduarte" id="sheet-profile-username" />
            </div>
        </form>
    `,
    footer = @`
        <button type="submit" form="sheet-profile-form" class="btn">Save changes</button>
        <button type="button" class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Close</button>
    `
)
