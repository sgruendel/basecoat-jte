@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="alert" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Alert</h2>
        <a
            href="https://basecoatui.com/components/alert"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Alert documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="grid max-w-xl items-start gap-4">
            <div class="alert">
                ${lucideCircleCheckBig()}
                <h2>Success! Your changes have been saved</h2>
                <p>This is an alert with icon, title and description.</p>
            </div>

            <div class="alert">
                ${lucideBookmarkCheck()}
                <p>This is an alert with icon, description and no title.</p>
            </div>

            <div class="alert">
                <p>This one has a description only. No title. No icon.</p>
            </div>

            <div class="alert">
                ${lucidePopcorn()}
                <h2>Let's try one with icon and title.</h2>
            </div>

            <div class="alert">
                ${lucideCircleFadingArrowUp()}
                <h2>Update available</h2>
                <p>A new version is ready to install.</p>
                <footer>
                    <button type="button" class="btn" data-variant="outline" data-size="sm">Install</button>
                </footer>
            </div>

            <div class="alert">
                ${lucideShieldExclamationPoint()}
                <h2>
                    This is a very long alert title that demonstrates how the component handles extended text content
                    and potentially wraps across multiple lines
                </h2>
            </div>

            <div class="alert">
                ${lucideGift()}
                <p>
                    This is a very long alert description that demonstrates how the component handles extended text
                    content and potentially wraps across multiple lines
                </p>
            </div>

            <div class="alert">
                ${lucideCircleExclamationPoint()}
                <h2>
                    This is an extremely long alert title that spans multiple lines to demonstrate how the component
                    handles very lengthy headings while maintaining readability and proper text wrapping behavior
                </h2>
                <p>
                    This is an equally long description that contains detailed information about the alert. It shows how
                    the component can accommodate extensive content while preserving proper spacing, alignment, and
                    readability across different screen sizes and viewport widths. This helps ensure the user experience
                    remains consistent regardless of the content length.
                </p>
            </div>

            <div class="alert" data-variant="destructive">
                ${lucideCircleExclamationPoint()}
                <h2>Something went wrong!</h2>
                <p>Your session has expired. Please log in again.</p>
            </div>

            <div class="alert" data-variant="destructive">
                ${lucideCircleExclamationPoint()}
                <h2>Something went wrong!</h2>
                <div>
                    <p>Please verify your billing information and try again.</p>
                    <ul>
                        <li>Check your card details</li>
                        <li>Ensure sufficient funds</li>
                        <li>Verify billing address</li>
                    </ul>
                </div>
            </div>

            <div
                class="alert border-amber-50 bg-amber-50 text-amber-900 dark:border-amber-950 dark:bg-amber-950 dark:text-amber-100"
            >
                ${lucideCircleCheckBig()}
                <h2>Plot Twist: This Alert is Actually Amber!</h2>
                <p>This one has custom colors for light and dark mode.</p>
            </div>
        </div>
    </div>
</section>
