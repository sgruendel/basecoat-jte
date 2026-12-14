@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.List
@import java.util.Map

@template.basecoat.select(
    id = "select-demo",
    placeholder = "Select a fruit",
    triggerAttrs = Map.of("class", "w-[180px]", "aria-label", "Fruit"),
    items = List.of(
        Group.of(
            "Fruits",
            List.of(
                Option.of("Apple", "apple"),
                Option.of("Banana", "banana"),
                Option.of("Blueberry", "blueberry"),
                Option.of("Grapes", "grapes"),
                Option.of("Pineapple", "pineapple")
            )
        )
    )
)
