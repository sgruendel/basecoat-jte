@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.List
@import java.util.Map

@template.basecoat.combobox(
    id = "framework-combobox",
    name = "framework",
    placeholder = "Select a framework",
    inputAttrs = Map.of("aria-label", "Framework"),
    listboxAttrs = Map.of("data-empty", "No items found."),
    items = List.of("Next.js", "SvelteKit", "Nuxt.js", "Remix", "Astro").stream()
        .map(label -> Option.of(label, label)).toList()
)
