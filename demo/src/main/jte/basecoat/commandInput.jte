<%-- see https://github.com/hunvreus/basecoat/blob/1.5.0/src/templates/nunjucks/command.njk --%>

@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param String id
@param String placeholder
@param Map<?, ?> inputAttrs = null

<header>
    ${lucideSearch()}
    <input
        type="text"
        id="${id}-input"
        placeholder="${placeholder}"
        autocomplete="off"
        autocorrect="off"
        spellcheck="false"
        aria-autocomplete="list"
        role="combobox"
        aria-label="${JteHelper.hasAttr(inputAttrs, "aria-label") || JteHelper.hasAttr(inputAttrs, "aria-labelledby") ? null : "Search commands"}"
        aria-expanded="true"
        aria-controls="${id}-menu"
        $unsafe{JteHelper.attrs(inputAttrs)}
    />
</header>
