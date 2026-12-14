@param String title
@param String description
@param gg.jte.Content content

@template.layouts.base(
    title = title,
    description = description,
    content = @`<main id="content" class="p-4 md:p-6 xl:p-12">${content}</main>`
)
