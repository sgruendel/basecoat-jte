# basecoat-jte

[![Maven Central][maven-badge]][maven-central] [![Build status][build-badge]][build-status]
[![Java 21+][java-badge]](#installation) [![Basecoat 1.5.2][basecoat-badge]](https://basecoatui.com/)
[![License: MIT][license-badge]](LICENSE)

[maven-badge]: https://img.shields.io/maven-central/v/io.github.sgruendel/basecoat-jte.svg
[maven-central]: https://central.sonatype.com/artifact/io.github.sgruendel/basecoat-jte
[build-badge]: https://github.com/sgruendel/basecoat-jte/actions/workflows/verify.yml/badge.svg?branch=main
[build-status]: https://github.com/sgruendel/basecoat-jte/actions/workflows/verify.yml
[java-badge]: https://img.shields.io/badge/Java-21%2B-blue.svg
[basecoat-badge]: https://img.shields.io/badge/Basecoat-1.5.2-18181b.svg
[license-badge]: https://img.shields.io/badge/License-MIT-green.svg

JTE templates for [Basecoat](https://basecoatui.com/) components, using
[Lucide for JTE](https://github.com/sgruendel/lucide-jte) for icons.

Compatible with [Basecoat 1.5.2](https://github.com/hunvreus/basecoat/releases/tag/1.5.2) and
[Lucide for JTE 1.96.0](https://github.com/sgruendel/lucide-jte/releases/tag/v1.96.0).

## What This Repo Contains

- `basecoat-jte` The library published to Maven Central as `io.github.sgruendel:basecoat-jte`: `JteHelper`, which
  renders `attrs`-style maps as escaped HTML attributes and converts values for form controls, the sealed `BasecoatItem`
  hierarchy the component templates take as items (see [Items](#items)), and the `BasecoatTab` and `BasecoatToast`
  records. Requires Java 21+ and depends on `jte-runtime`. It expects Jackson 3 from the application, as Spring Boot 4
  web applications provide; only `JsonHelper` needs it, which the select and combobox templates use.
- `demo` A Spring Boot app with the component templates and examples. It is not published.
  - `demo/src/main/jte/basecoat` JTE templates that mirror the original Basecoat Nunjucks macros.
  - `demo/src/main/jte/kitchenSink` Live examples showing how to use the components and icons.

The kitchen sink examples use the markup of the current Basecoat version 1.5.2, and they are the best reference for how
the JTE templates are meant to be used.

For icon imports, styling, attributes, naming, and accessibility, see the
[Lucide for JTE documentation](https://github.com/sgruendel/lucide-jte#use-icons-in-a-jte-template).

## Installation

The component templates are not part of the library JAR. You copy them into your project and own them from then on, like
shadcn/ui components. The library provides the Java classes they need, so you don't have to copy those too.

1. Add the library and Lucide for JTE to your build. The library is meant for Spring Boot 4 applications: it declares
   Jackson 3 (`tools.jackson.core:jackson-databind`) as `provided`, which the Spring Boot 4 web starter includes.

   Spring Boot 3 and earlier include Jackson 2 (`com.fasterxml.jackson`) instead. Without Jackson 3, the select and
   combobox templates fail with a `NoClassDefFoundError` when rendering multiple selection. Other applications must add
   `tools.jackson.core:jackson-databind` 3.x themselves; this setup is untested with Spring Boot 3.

   Maven:

   ```xml
   <dependency>
       <groupId>io.github.sgruendel</groupId>
       <artifactId>basecoat-jte</artifactId>
       <version>1.5.2</version>
   </dependency>
   <dependency>
       <groupId>io.github.sgruendel</groupId>
       <artifactId>lucide-jte</artifactId>
       <version>1.96.0</version>
   </dependency>
   ```

   Gradle:

   ```kotlin
   implementation("io.github.sgruendel:basecoat-jte:1.5.2")
   implementation("io.github.sgruendel:lucide-jte:1.96.0")
   ```

2. Copy `demo/src/main/jte/basecoat/` from the matching `vX.Y.Z` tag into your project's `src/main/jte/basecoat/`. The
   templates import their helpers from `io.github.sgruendel.basecoat.jte`.

3. Include Basecoat's CSS and JavaScript from the [`basecoat-css`](https://www.npmjs.com/package/basecoat-css) npm
   package. For Nova, import `basecoat-css/nova` after Tailwind in your CSS and `basecoat-css/all` in your JavaScript.
   The demo loads the base CSS and style pack separately so you can switch styles.

To update, diff `demo/src/main/jte/basecoat/` between the old and new release tags and apply the changes to your copies.
If you used `trigger` in calls to `dialog`, `alertDialog`, `drawer`, or `sheet`, rename it to `triggerText`. Calls using
`triggerContent` need no changes.

## Differences from the Nunjucks Templates

Use the [Basecoat macro reference](https://basecoatui.com/templates/) alongside the JTE examples below. When translating
a Nunjucks example, these are the main changes to make.

| In Nunjucks                        | In JTE                                                                                                          |
| ---------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| `dropdown_menu`, `trigger_attrs`   | Use camel case, e.g. `@template.basecoat.dropdownMenu` and `triggerAttrs`.                                      |
| Generated component IDs            | Pass a unique `id` for each instance. `toaster` defaults to `"toaster"`.                                        |
| `caller()` blocks                  | Pass JTE `Content` as `content`, or `options` for select and combobox.                                          |
| HTML in labels and triggers        | Strings are escaped. Use `Content` for rich labels and triggers. Dialog titles and descriptions are plain text. |
| Item dictionaries                  | Use [typed items](#items). Both select and combobox accept `List<Option>`.                                      |
| `selected` array                   | Use `selectedList` with `multiple = true`. Use `selected` for a single value.                                   |
| `tabsets`, `default_tab_index = 1` | Pass `tabs` as a `List<BasecoatTab>`. The first tab has `defaultTabIndex = 0`.                                  |
| `menu_template`                    | Context menu and menubar call `dropdownRenderItems.jte` directly.                                               |
| Sidebar `current`                  | Use `withCurrent(true)` or an `isCurrent` predicate in both sidebar and navigation menu.                        |
| Toast `duration` in milliseconds   | Pass a `Duration`, or `BasecoatToast.PERSISTENT` to keep the toast open.                                        |

### Select and combobox values

Select and combobox use Basecoat's `format="value"`. They do not support `format="object"`. For example, given
`Option.of("Berlin", "de-ber")`, use `selected = "de-ber"`. The control displays Berlin and submits `de-ber`. With
`multiple = true` and `selectedList = List.of("de-ber", "at-vie")`, the hidden input holds the JSON array
`["de-ber","at-vie"]`.

For a Java domain object, pass its ID to `selected` and build an option from its display label and ID. The templates
convert enum constants with `name()` and other objects with `toString()`. They do not extract `label` and `value`
properties. See [Items](#items) for enum and map examples.

## Using Basecoat Component Templates

Reusable component templates live in `demo/src/main/jte/basecoat`.

Current component templates include:

- `alertDialog.jte`
- `combobox.jte`
- `command.jte`
- `commandDialog.jte`
- `commandInput.jte`
- `contextMenu.jte`
- `dialog.jte`
- `drawer.jte`
- `dropdownMenu.jte`
- `menubar.jte`
- `navigationMenu.jte`
- `popover.jte`
- `select.jte`
- `sheet.jte`
- `sidebar.jte`
- `tabs.jte`
- `toast.jte`
- `toaster.jte`

Supporting render helpers are also present for nested item structures and the dialog family:

- `commandRenderItems.jte`
- `dialogRender.jte`, shared by `dialog.jte`, `alertDialog.jte`, `sheet.jte`, and `drawer.jte`
- `dropdownRenderItems.jte`, also used by `contextMenu.jte` and `menubar.jte`
- `selectRenderItems.jte`
- `sidebarRenderItems.jte`

Most of these templates support an `attrs`-style API through `Map<?, ?>` parameters for passing HTML attributes through
to the rendered elements.

For dropdown menus, popovers, and the dialog family, use `triggerText` for HTML-escaped plain text or `triggerContent`
for rich JTE content. The context menu uses `targetText` and `targetContent` for its target. Passing both parameters in
a pair throws an `IllegalArgumentException`.

The sheet and drawer need Basecoat's drawer script, which `basecoat-css/all` includes.

Example dialog usage:

```jte
@import java.util.Map

@template.basecoat.dialog(
  id = "demo-dialog",
  triggerText = "Open dialog",
  triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
  title = "Edit profile",
  description = "Make changes to your profile here.",
  content = @`
    <form class="grid gap-4">
      <div role="group" class="field">
        <label for="name">Name</label>
        <input id="name" type="text" value="Pedro Duarte" />
      </div>
    </form>
  `,
  footer = @`
    <button type="button" class="btn" data-variant="outline">Cancel</button>
    <button type="button" class="btn">Save</button>
  `
)
```

Example dropdown usage:

```jte
@import java.util.Map

@template.basecoat.dropdownMenu(
  id = "demo-dropdown",
  triggerText = "Open",
  triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
  popoverAttrs = Map.of("class", "min-w-56"),
  content = @`
    <div role="menuitem">Profile</div>
    <div role="menuitem">Billing</div>
    <hr role="separator" />
    <div role="menuitem">Log out</div>
  `
)
```

Example select usage:

```jte
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.List
@import java.util.Map

@template.basecoat.select(
  id = "fruit-select",
  name = "fruit",
  triggerAttrs = Map.of("class", "w-[180px]"),
  selected = "blueberry",
  items = List.of(
    Group.of(
      "Fruits",
      List.of(Option.of("Apple", "apple"), Option.of("Banana", "banana"), Option.of("Blueberry", "blueberry"))
    ),
    BasecoatItem.SEPARATOR,
    Option.of(@`<span class="text-muted-foreground">Other</span>`, "other").withLabel("Other")
  )
)
```

Example menubar usage, with shortcuts and checkbox and radio menu items, which the dropdown and context menus also
render:

```jte
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.RadioMenuItem
@import io.github.sgruendel.basecoat.jte.BasecoatMenu

@import java.util.List

@template.basecoat.menubar(
  id = "app-menubar",
  menus = List.of(
    BasecoatMenu.of(
      "File",
      List.of(MenuItem.of("New Tab").withShortcut("⌘T"), MenuItem.of("Print...").withShortcut("⌘P"))
    ),
    BasecoatMenu.of(
      "View",
      List.of(
        CheckboxMenuItem.of("Always Show Full URLs", true),
        BasecoatItem.SEPARATOR,
        Group.of("Zoom", List.of(RadioMenuItem.of("100%", true), RadioMenuItem.of("150%", false)))
      )
    ).withAlign("end")
  )
)
```

Example navigation menu usage, marking the link to the current page:

```jte
@import io.github.sgruendel.basecoat.jte.BasecoatItem.NavItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Submenu

@import java.util.List
@import java.util.Map

@param String currentPath

@template.basecoat.navigationMenu(
  id = "main-nav",
  isCurrent = currentPath::equals,
  items = List.of(
    Submenu.of(
      "Getting started",
      List.of(
        NavItem.of("Introduction", "/docs/introduction")
          .withDescription("Re-usable components built with Tailwind CSS.")
      )
    ).withAttrs(Map.of("class", "grid w-80 gap-1")).withAlign("start"),
    NavItem.of("Docs", "/docs")
  )
)
```

Each submenu opens its own dropdown panel below its button. The attrs of a submenu are rendered on the panel's list of
links, and `withAlign` overrides the navigation menu's `align` for its panel.

The navigation menu and the sidebar render `aria-current="page"` on links marked with `withCurrent(true)` and on links
whose URL the optional `isCurrent` predicate accepts, including links in submenus. The predicate leaves the matching
rule to the app: `currentPath::equals` for an exact match, or a method of your own for prefix matches, query strings or
context paths. It is only called for links with a URL, and `withCurrent(false)` can't override it.

For links between pages that look like tabs, write the markup by hand. `tabs.jte` renders buttons that switch panels on
the same page, like the Nunjucks macro. Basecoat's
[navigation links](https://basecoatui.com/components/tabs/#navigation-links) need no JavaScript:

```jte
@param String currentPath

<nav class="tabs" aria-label="Account">
  <a href="/profile" aria-current="${"/profile".equals(currentPath) ? "page" : null}">Profile</a>
  <a href="/billing" aria-current="${"/billing".equals(currentPath) ? "page" : null}">Billing</a>
</nav>
```

JTE omits attributes that are `null`, so only the link to the current page gets `aria-current`.

### Items

The select, combobox, dropdown menu, context menu, menubar, command, sidebar, and navigation menu templates take their
items as a `List<? extends BasecoatItem>`. `BasecoatItem` is a sealed interface: `Group`, with or without label, and
`Separator` (via `BasecoatItem.SEPARATOR`) work in every component except the navigation menu, and each component has
its own leaf types.

| Component                                | Leaf types                                      |
| ---------------------------------------- | ----------------------------------------------- |
| `select`, `combobox`                     | `Option`                                        |
| `command`, `commandDialog`               | `MenuItem`                                      |
| `dropdownMenu`, `contextMenu`, `menubar` | `MenuItem`, `CheckboxMenuItem`, `RadioMenuItem` |
| `sidebar`                                | `NavItem`, `Submenu`                            |
| `navigationMenu`                         | `NavItem`, `Submenu` of `NavItem` links         |

The menubar takes its menus as `List<BasecoatMenu>`, each with a label, its items, and an optional alignment. A template
throws an `IllegalArgumentException` for leaf types it doesn't render. Labels are plain text and HTML-escaped. Each leaf
also has a factory taking JTE `Content` for rich labels, which is rendered instead of the text label. Optional fields
are set with `with*` methods, for example
`MenuItem.of("Profile", "/profile").withIcon(lucideUser()).withDisabled(true)`.

`Option.listOf` creates the options of a select or combobox from common data structures:

| Factory                                            | Label                 | Value              |
| -------------------------------------------------- | --------------------- | ------------------ |
| `Option.listOf(Map<?, String> labelsByValue)`      | map value             | map key            |
| `Option.listOf(E[] values, Function<E, String> f)` | result of `f`         | enum constant name |
| `Option.listOf(Collection<?> values)`              | string representation | element            |

`JteHelper.value(Object)` converts enum constants with `name()` and other values with `toString()`. The select and
combobox templates apply the same conversion to `selected` and each element of `selectedList`, so you can pass enum
constants and numeric IDs directly.

In this example, the select displays **In progress** and the combobox displays **Sam Lee**. With these selections, the
controls submit `status=IN_PROGRESS` and `ownerId=42` when included in a form.

```jte
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option

@import java.util.Map

!{
  enum Status {
    OPEN("Open"), IN_PROGRESS("In progress"), DONE("Done");

    private final String displayName;

    Status(String displayName) {
      this.displayName = displayName;
    }

    public String getDisplayName() {
      return displayName;
    }
  }

  record Item(Status status, long ownerId) {}

  var item = new Item(Status.IN_PROGRESS, 42L);
  var ownerNamesById = Map.of(17L, "Alex Chen", 42L, "Sam Lee");
}

@template.basecoat.select(
  id = "status",
  name = "status",
  selected = item.status(),
  items = Option.listOf(Status.values(), Status::getDisplayName)
)
@template.basecoat.combobox(
  id = "owner",
  name = "ownerId",
  selected = item.ownerId(),
  items = Option.listOf(ownerNamesById)
)
```

## Toasts

Render the toaster container once, for example in your layout:

```jte
@template.basecoat.toaster()
```

Example toaster with an initial toast:

```jte
@import io.github.sgruendel.basecoat.jte.BasecoatToast
@import io.github.sgruendel.basecoat.jte.BasecoatToast.Button
@import io.github.sgruendel.basecoat.jte.BasecoatToast.Category

@import java.util.List

@template.basecoat.toaster(
  toasts = List.of(
    BasecoatToast.of(Category.SUCCESS, "Event has been created", "Sunday, December 03, 2023 at 9:00 AM")
      .withAction(Button.of("View"))
  )
)
```

As with the Nunjucks macros, a `null` category renders a toast without category and icon, and every toast has a close
icon button unless created with `withCloseButton(false)`. Use `Button.link(label, href)` for link buttons and
`withDuration(BasecoatToast.PERSISTENT)` to keep a toast open.

You can use `BasecoatToast` and `BasecoatToast.Button` for flash messages in sessions that use Java serialization. All
supplied values must be serializable, including custom `gg.jte.Content` icons and attribute keys and values. If a value
cannot be serialized, `ObjectOutputStream` throws `NotSerializableException`. Lucide for JTE icons are serializable
since version 1.96.0, so `withIcon(lucideRocket())` works in flash messages, too.

To add toasts later, render `@template.basecoat.toast(...)` in a response and append it to the toaster, for example with
htmx (`hx-target="#toaster" hx-swap="beforeend"`). The kitchen sink demo does this: its buttons fetch the example
templates in `demo/src/main/jte/kitchenSink/toast`, served by `ToastController`.

### GraalVM Native Image

The library JAR includes reachability metadata for the Java serialization of `BasecoatToast`, covering string and boxed
primitive attribute values. Register your application's session models and any other attribute or icon types for
serialization in your native image. Lucide for JTE includes the metadata for its icons. Java serialization in native
images requires GraalVM for JDK 25 or newer.

The component templates are compiled in your application, so their metadata has to come from there, too: add JTE's
[`NativeResourcesExtension`](https://github.com/casid/jte/blob/main/docs/maven-plugin.md#native-resources-extension) to
your build, with `gg.jte:jte-native-resources` as a dependency of the JTE Maven plugin. If you pass your own types to
`JsonHelper`, register them for reflection.

## Kitchen Sink

The demo follows the [Basecoat Kitchen Sink](https://basecoatui.com/kitchen-sink/). Use the sidebar to find a component,
then switch between **Preview** and **Code** to try the example or copy its JTE source. The header lets you select any
of the eight Basecoat styles and toggle dark mode.

Each example lives in `demo/src/main/jte/kitchenSink`. Register it in `kitchenSink.jte` using a kebab-case ID matching
the camel-case file name, e.g. `date-picker` for `datePicker.jte`. Vite reads the same files for the Code tabs.

Calendar and Date Picker use flatpickr. The Chart example uses Basecoat's Chart.js adapter (`basecoat-css/chart`). Toast
buttons request JTE fragments from `ToastController` with htmx.

The examples and chat avatars are adapted from [Basecoat](https://github.com/hunvreus/basecoat) under its
[MIT license](demo/BASECOAT-LICENSE.md).

## Run The Demo

The Spring Boot app serves the kitchen sink demo at `/`.

Requires Node.js 20.19+ or 22.12+ and Java 25+.

The demo depends on the library module. Install it into your local Maven repository first, and again after changing it:

```sh
./mvnw install -pl basecoat-jte
```

### With the Vite dev server

For local development, open two terminals in the repository root. Start Spring Boot in one and the Vite dev server in
the other.

1. Start Spring Boot on port `8080` with the `local` profile so JTE picks up template changes without a restart.

   ```sh
   ./mvnw -pl demo spring-boot:run -Dspring-boot.run.profiles=local
   ```

2. Start the Vite dev server on port `8081`:

   ```sh
   npm install
   npm run dev
   ```

3. Open the demo in your browser:

   ```text
   http://localhost:8081
   ```

The Vite dev server proxies pages and backend requests to the Spring Boot app on `http://localhost:8080`. It serves
JavaScript modules and CSS directly, with CSS hot updates and page reloads for JTE template changes.

### Without the Vite dev server

The demo uses JTE in production mode by default. If you changed
[`demo/src/main/resources/application.yaml`](demo/src/main/resources/application.yaml), restore these JTE settings.

```yaml
gg:
  jte:
    developmentMode: false
    usePrecompiledTemplates: true
```

Build the frontend assets and start Spring Boot without the `local` profile.
[`application-local.yaml`](demo/src/main/resources/application-local.yaml) overrides these settings for development.

```sh
npm install
npm run build
./mvnw -pl demo spring-boot:run
```

Open the demo at [http://localhost:8080](http://localhost:8080).

Maven precompiles the JTE templates when you start the app. After editing a Kitchen Sink example, rerun `npm run build`
to refresh its **Code** tab and restart Spring Boot with the Maven command above to update its preview.

## Build

```sh
npm ci
npm run build
./mvnw verify
```

`./mvnw verify` builds and tests both modules; the library alone builds with `./mvnw verify -pl basecoat-jte`. The
library targets Java 21, while the demo needs Java 25.

Vite writes production JavaScript and CSS to `demo/target/classes/static`, where Spring Boot serves them. Rebuild the
frontend after `./mvnw clean`, which removes that directory.

## Releasing

Only the `basecoat-jte` library is published to Maven Central. See [RELEASING.md](RELEASING.md).

## Notes

- Lucide icons come from the Maven dependency and need no local template generation
- only canonical Lucide icons have helpers, not duplicate alias exports
- icon helper names use the `lucide` prefix followed by the camel case icon name
