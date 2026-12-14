@import static io.github.sgruendel.basecoat.jte.demo.util.JteContext.isDevserver

<link rel="icon" type="image/svg+xml" href="/favicon.svg" />
@if(isDevserver())
    <link href="/css/app.css" rel="stylesheet" />
    <link id="style-pack" href="/css/styles/nova.css" rel="stylesheet" />
    <script type="module" src="/@vite/client"></script>
    <script type="module" src="/js/app.js"></script>
@else
    <link href="/css/bundle.css" rel="stylesheet" />
    <link id="style-pack" href="/css/nova.css" rel="stylesheet" />
    <script type="module" src="/js/bundle.js"></script>
@endif
