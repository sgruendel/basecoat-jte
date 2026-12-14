@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div class="mx-auto flex w-full max-w-sm flex-col gap-8 py-12">
    <div class="marker">
        ${lucideGitBranch()}
        <span>Switched to a new branch</span>
    </div>
    <div class="marker" role="status">
        ${lucideLoaderCircle().cssClass("animate-spin motion-reduce:animate-none")}
        <span class="shimmer">Thinking...</span>
    </div>
    <div class="marker" data-variant="separator">
        <span>Conversation compacted</span>
    </div>
    <div class="marker">
        ${lucideSearch()}
        <span>Explored 4 files</span>
    </div>
</div>
