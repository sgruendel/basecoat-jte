@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="card" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Card</h2>
        <a
            href="https://basecoatui.com/components/card"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Card documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex flex-col items-start gap-4">
            <div class="card w-full max-w-sm">
                <header>
                    <h2>Login to your account</h2>
                    <p>Enter your email below to login to your account</p>
                    <div class="card-action">
                        <button type="button" class="btn" data-variant="link">Sign Up</button>
                    </div>
                </header>
                <div>
                    <form class="grid gap-6">
                        <div class="grid gap-2">
                            <label class="label" for="demo-card-form-email">Email</label>
                            <input class="input" type="email" id="demo-card-form-email" placeholder="m@example.com" />
                        </div>
                        <div class="grid gap-2">
                            <div class="flex items-center">
                                <label class="label" for="demo-card-form-password">Password</label>
                                <a href="#" class="ms-auto inline-block text-sm underline-offset-4 hover:underline">
                                    Forgot your password?
                                </a>
                            </div>
                            <input class="input" type="password" id="demo-card-form-password" />
                        </div>
                    </form>
                </div>
                <footer class="flex-col gap-2">
                    <button type="button" class="btn w-full">Login</button>
                    <button type="button" class="btn w-full" data-variant="outline">Login with Google</button>
                </footer>
            </div>

            <div class="card w-full max-w-sm">
                <header>
                    <h2>Meeting Notes</h2>
                    <p>Transcript from the meeting with the client.</p>
                </header>
                <div>
                    <p>Client requested dashboard redesign with focus on mobile responsiveness.</p>
                    <ol class="mt-4 flex list-decimal flex-col gap-2 ps-6">
                        <li>New analytics widgets for daily/weekly metrics</li>
                        <li>Simplified navigation menu</li>
                        <li>Dark mode support</li>
                        <li>Timeline: 6 weeks</li>
                        <li>Follow-up meeting scheduled for next Tuesday</li>
                    </ol>
                </div>
                <footer>
                    <div class="avatar-group [&_.avatar]:grayscale">
                        <span class="avatar">
                            <img src="https://github.com/hunvreus.png" alt="@hunvreus" />
                            <span aria-hidden="true">HU</span>
                        </span>
                        <span class="avatar">
                            <img src="https://github.com/shadcn.png" alt="@shadcn" />
                            <span aria-hidden="true">CN</span>
                        </span>
                        <span class="avatar">
                            <img src="https://github.com/adamwathan.png" alt="@adamwathan" />
                            <span aria-hidden="true">AD</span>
                        </span>
                    </div>
                </footer>
            </div>

            <div class="card w-full max-w-sm">
                <img
                    alt="Photo by Drew Beamer"
                    loading="lazy"
                    class="aspect-video w-full object-cover"
                    src="https://images.unsplash.com/photo-1588345921523-c2dcdb7f1dcd?w=800&dpr=2&q=80&w=1080&q=75"
                />
                <header>
                    <h2>Is this an image?</h2>
                    <p>This is a card with an image.</p>
                    <div class="card-action">
                        <span class="badge" data-variant="secondary">Featured</span>
                    </div>
                </header>
                <footer class="gap-2">
                    <span class="badge" data-variant="outline">${lucideBed().attr("data-icon", "inline-start")} 1</span>
                    <span class="badge" data-variant="outline"
                        >${lucideBath().attr("data-icon", "inline-start")} 2</span
                    >
                    <span class="badge" data-variant="outline"
                        >${lucideLandPlot().attr("data-icon", "inline-start")} 350m²</span
                    >
                    <span class="ms-auto font-medium tabular-nums">$135,000</span>
                </footer>
            </div>

            <div class="card w-full max-w-sm" data-size="sm">
                <header>
                    <h2>Small Card</h2>
                    <p>This card uses the small size variant.</p>
                    <div class="card-action">
                        <button type="button" class="btn" data-size="sm" data-variant="outline">Action</button>
                    </div>
                </header>
                <div>
                    <p>The card component supports a size attribute for a more compact appearance.</p>
                </div>
            </div>

            <div class="flex w-full flex-wrap items-start gap-8 md:*:[.card]:basis-1/4">
                <div class="card">
                    <div>Content Only</div>
                </div>

                <div class="card">
                    <header>
                        <h2>Header Only</h2>
                        <p>This is a card with a header and a description.</p>
                    </header>
                </div>

                <div class="card">
                    <header>
                        <h2>Header and Content</h2>
                        <p>This is a card with a header and a content.</p>
                    </header>
                    <div>Content only.</div>
                </div>

                <div class="card">
                    <footer>Footer Only</footer>
                </div>

                <div class="card">
                    <header>
                        <h2>Header + Footer</h2>
                        <p>This is a card with a header and a footer.</p>
                    </header>
                    <footer>Footer</footer>
                </div>

                <div class="card">
                    <div>Content</div>
                    <footer>Footer</footer>
                </div>

                <div class="card">
                    <header>
                        <h2>Header + Content + Footer</h2>
                        <p>This is a card with a header, content and footer.</p>
                    </header>
                    <div>Content</div>
                    <footer>Footer</footer>
                </div>
            </div>
        </div>
    </div>
</section>
