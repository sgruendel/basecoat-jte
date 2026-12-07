@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="input" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Input</h2>
        <a
            href="https://basecoatui.com/components/input"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Input documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="flex max-w-sm flex-col gap-y-4">
            <input type="text" class="input" aria-label="Text" placeholder="Text" />
            <input type="text" class="input" aria-label="Disabled" disabled placeholder="Disabled" />
            <input type="text" class="input" aria-label="Error" aria-invalid="true" placeholder="Error" />
            <input type="email" class="input" aria-label="Email" placeholder="Email" />
            <input type="password" class="input" aria-label="Password" placeholder="Password" />
            <input type="number" class="input" aria-label="Number" placeholder="Number" />
            <input type="tel" class="input" aria-label="Tel" placeholder="Tel" />
            <input type="url" class="input" aria-label="Url" placeholder="Url" />
            <input type="search" class="input" aria-label="Search" placeholder="Search" />
            <input type="file" class="input" aria-label="File" />
            <input type="date" class="input" aria-label="date" />
            <input type="datetime-local" class="input" aria-label="datetime-local" />
            <input type="month" class="input" aria-label="month" />
            <input type="week" class="input" aria-label="week" />
            <input type="time" class="input" aria-label="time" />
            <div role="group" class="field">
                <label for="demo-input-field">Email</label>
                <input
                    id="demo-input-field"
                    type="email"
                    placeholder="m@example.com"
                    aria-describedby="demo-input-field-description"
                />
                <p id="demo-input-field-description">Enter your email address.</p>
            </div>
            <div role="group" class="field" data-invalid>
                <label for="demo-input-invalid">Username</label>
                <input
                    id="demo-input-invalid"
                    type="text"
                    value="admin"
                    aria-invalid="true"
                    aria-describedby="demo-input-invalid-error"
                />
                <p id="demo-input-invalid-error">This username is taken.</p>
            </div>
        </div>
    </div>
</section>
