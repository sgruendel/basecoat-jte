@param String title
@param String description
@param gg.jte.Content content
@param gg.jte.Content head = null

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>${title}</title>
        <meta name="description" content="${description}" />
        <script>
            try {
                const mode = localStorage.getItem('themeMode');
                document.documentElement.classList.toggle(
                    'dark',
                    mode ? mode === 'dark' : matchMedia('(prefers-color-scheme: dark)').matches,
                );
            } catch (_) {}
        </script>
        @template.layouts.assets()
        ${head}
    </head>
    <body>
        ${content} @template.basecoat.toaster()
    </body>
</html>
