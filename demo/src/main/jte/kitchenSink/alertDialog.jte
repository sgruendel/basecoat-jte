@import java.util.Map

@template.basecoat.alertDialog(
    id = "demo-alert-dialog",
    triggerText = "Show Dialog",
    title = "Are you absolutely sure?",
    description = "This action cannot be undone. This will permanently delete your account and remove your data from our servers.",
    triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
    footer = @`
        <button class="btn" data-variant="outline" onclick="this.closest('dialog').close()">Cancel</button>
        <button class="btn" onclick="this.closest('dialog').close()">Continue</button>
    `
)
