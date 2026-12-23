<%-- see https://github.com/hunvreus/basecoat/blob/1.5.2/src/templates/nunjucks/command.njk --%>

@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

@param String id
@param String placeholder
@param Map<?, ?> inputAttrs = null

!{
    final boolean hasAutocorrect = inputAttrs != null && inputAttrs.keySet().stream()
      .anyMatch(key -> "autocorrect".equalsIgnoreCase(key.toString()) && JteHelper.hasAttr(inputAttrs, key));
}

<header>
    ${lucideSearch()}
    <input
        type="text"
        id="${id}-input"
        placeholder="${placeholder}"
        autocomplete="off"
        autocorrect="${hasAutocorrect ? null : "off"}"
        spellcheck="false"
        aria-autocomplete="list"
        role="combobox"
        aria-label="${JteHelper.hasAttr(inputAttrs, "aria-label") || JteHelper.hasAttr(inputAttrs, "aria-labelledby") ? null : "Search commands"}"
        aria-expanded="true"
        aria-controls="${id}-menu"
        $unsafe{JteHelper.attrs(inputAttrs)}
    />
</header>
