<div
    class="scrollbar mx-auto h-72 w-48 max-w-full overflow-y-auto rounded-md border"
    role="region"
    tabindex="0"
    aria-labelledby="scroll-area-tags"
>
    <div class="p-4">
        <h2 id="scroll-area-tags" class="mb-4 text-sm leading-none font-medium">Tags</h2>
        <ul class="space-y-2 pb-2 text-sm [&>li]:border-b [&>li]:pb-2">
            @for(int i = 50; i > 0; i--)
                <li>v1.2.0-beta.${i}</li>
            @endfor
        </ul>
    </div>
</div>
