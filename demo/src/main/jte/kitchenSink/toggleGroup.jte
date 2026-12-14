@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<fieldset>
    <legend class="sr-only">Text formatting</legend>
    <div class="flex gap-2">
        <label class="btn" data-variant="outline" data-size="icon">
            <input type="checkbox" name="toggle-group-1" value="bold" aria-label="Bold" />
            ${lucideLetterB()}
        </label>
        <label class="btn" data-variant="outline" data-size="icon">
            <input type="checkbox" name="toggle-group-1" value="italic" aria-label="Italic" />
            ${lucideItalic()}
        </label>
        <label class="btn" data-variant="outline" data-size="icon">
            <input type="checkbox" name="toggle-group-1" value="underline" aria-label="Underline" />
            ${lucideUnderline()}
        </label>
    </div>
</fieldset>
