<%-- see https://github.com/hunvreus/basecoat/blob/1.4.1/src/templates/nunjucks/select.njk --%>
<%--
  Renders a list of items for the select component.

  @param items {array} - The array of items to render.
  @param parent_id_prefix {string} [optional] - The prefix for the item id.
--%>

@import gg.jte.support.ForSupport
@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Group
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Option
@import io.github.sgruendel.basecoat.jte.BasecoatItem.Separator
@import io.github.sgruendel.basecoat.jte.JteHelper

@import java.util.List

@param List<? extends BasecoatItem> items
@param List<String> selectedArray
@param String parentIdPrefix

@for(var entry : ForSupport.of(items))
    !{var itemId = parentIdPrefix + "-" + entry.getIndex();}
    @if(entry.get() instanceof Group group)
        !{var groupLabelId = group.id() != null ? group.id() : "group-label-" + itemId;}
        <div
            role="group"
            aria-labelledby="${group.label() != null ? groupLabelId : null}"
            $unsafe{JteHelper.attrs(group.attrs())}
        >
            @if(group.label() != null)
                <div data-group-label aria-hidden="true" id="${groupLabelId}">${group.label()}</div>
            @endif
            @if(group.items() != null)
                @template.basecoat.selectRenderItems(
                    items = group.items(),
                    selectedArray = selectedArray,
                    parentIdPrefix = itemId
                )
            @endif
        </div>
    @elseif(entry.get() instanceof Separator)
        <hr role="separator" />
    @elseif(entry.get() instanceof Option option)
        <%--
          An option without value submits its trimmed text label. It is rendered as data-value, because Basecoat's
          scripts would otherwise read the text of rich content instead of the label used for the selection here.
        --%>
        !{var optionValue = option.value() != null ? option.value() : (option.label() != null ? option.label().trim() : null);}
        <div
            id="${itemId}"
            role="option"
            data-value="${optionValue}"
            data-label="${option.content() != null ? option.label() : null}"
            aria-selected="${optionValue != null && selectedArray.contains(optionValue) ? "true" : null}"
            $unsafe{JteHelper.attrs(option.attrs())}
        >
            @if(option.content() != null)
                ${option.content()}
            @else
                ${option.label()}
            @endif
        </div>
    @else
        <%-- "if (true)": JTE writes the following template text after this code, which must stay reachable --%>
        !{if (true) throw new IllegalArgumentException("Unsupported select item: " + entry.get());}
    @endif
@endfor
