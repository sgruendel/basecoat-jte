@import io.github.sgruendel.basecoat.jte.BasecoatItem
@import io.github.sgruendel.basecoat.jte.BasecoatItem.MenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<div id="conversation-demo">
    <section class="card h-140 gap-0 overflow-visible">
        <header class="border-b">
            <h2>New Chat</h2>
            <p>How can I help you today?</p>
            <button
                type="button"
                class="btn card-action"
                data-size="icon"
                data-variant="outline"
                aria-label="Reset New Chat"
                data-reset
            >
                ${lucideRotateCw()}
            </button>
        </header>
        <div class="relative min-h-0 min-w-0 flex-1 px-0">
            <section
                class="h-full scroll-pt-16 [scrollbar-width:thin] [scrollbar-gutter:stable] overflow-y-auto overscroll-contain [overflow-anchor:none]"
                tabindex="0"
                aria-label="New Chat conversation"
            >
                <div
                    role="log"
                    aria-label="Messages"
                    aria-relevant="additions"
                    class="flex min-h-full flex-col gap-6 p-4 [&>*]:min-w-0 [&>*]:shrink-0"
                >
                    <section class="empty">
                        <header>
                            <figure>${lucideMessageCircleDashed()}</figure>
                            <h3>Morning, Basecoat!</h3>
                            <p>What are we working on today? Press send to start a new conversation</p>
                        </header>
                    </section>
                </div>
            </section>
            <button
                type="button"
                aria-label="Scroll to latest message"
                class="btn hidden:hidden absolute start-1/2 bottom-4 -translate-x-1/2"
                data-variant="secondary"
                data-size="icon-sm"
                hidden
            >
                ${lucideArrowDown()}
            </button>
        </div>
        <footer>
            <div class="input-group">
                <p data-prompt class="mx-3 my-2 line-clamp-2 h-10"></p>
                <div role="group" aria-label="Message actions" data-align="block-end">
                    @template.basecoat.dropdownMenu(
                        id = "conversation-files",
                        triggerContent = lucidePlus(),
                        triggerAttrs = Map.of(
                            "aria-label", "Add files",
                            "class", "btn",
                            "data-size", "icon-sm",
                            "data-variant", "outline"
                        ),
                        popoverAttrs = Map.of("data-side", "top", "class", "w-44"),
                        items = List.of(
                            MenuItem.of("Add Photos & Files").withIcon(lucidePaperclip()),
                            BasecoatItem.SEPARATOR,
                            MenuItem.of("Create Image").withIcon(lucideImage()),
                            MenuItem.of("Deep Research").withIcon(lucideTelescope()),
                            MenuItem.of("Web Search").withIcon(lucideGlobe())
                        )
                    )
                    <button class="btn ms-auto" type="button" aria-label="Send" data-send data-size="icon-sm">
                        ${lucideArrowUp()}
                    </button>
                </div>
            </div>
        </footer>
    </section>
    <p class="text-muted-foreground mt-4 text-center text-xs text-balance">
        Demo is read only. Press send to send messages.
    </p>
    <template>
        <article class="message" data-align="end">
            <div>
                <span class="sr-only">You:</span>
                <div class="bubble" data-variant="muted">
                    <p>
                        I'm building a chat for our app and the scroll behavior is driving me nuts. Every time the AI
                        streams a reply, the whole thread jumps around.
                    </p>
                </div>
            </div>
        </article>
        <article class="message">
            <div>
                <span class="sr-only">Assistant:</span>
                <div class="bubble" data-variant="ghost">
                    <p>
                        That's the classic streaming scroll problem. Check the scroll position before appending each
                        token. If the reader is at the bottom, scroll to the new end, so users always see the latest
                        text land in place.
                    </p>
                    <p>
                        The important part: it only auto-scrolls while the reader is already at the bottom. The moment
                        they scroll up to read something earlier, auto-scroll backs off and their position is preserved.
                        You get smooth streaming without fighting the user's intent.
                    </p>
                </div>
            </div>
        </article>
        <article class="message" data-align="end">
            <div>
                <span class="sr-only">You:</span>
                <div class="bubble" data-variant="muted">
                    <p>
                        Okay, but when someone sends a new message the view still feels jarring — like the whole
                        conversation reloads from the top.
                    </p>
                </div>
            </div>
        </article>
        <article class="message">
            <div>
                <span class="sr-only">Assistant:</span>
                <div class="bubble" data-variant="ghost">
                    <p>
                        Mark a message with <code>data-anchor</code> on the turn that should settle near the top instead
                        of blindly snapping to the document bottom.
                    </p>
                    <p>
                        It also leaves a small peek of the previous exchange visible above the anchor, so context isn't
                        lost. The reply starts in view without that disorienting jump you get from a plain overflow
                        container.
                    </p>
                </div>
            </div>
        </article>
        <article class="message" data-align="end">
            <div>
                <span class="sr-only">You:</span>
                <div class="bubble" data-variant="muted">
                    <p>And if they've scrolled up to re-read an older answer? I don't want to yank them back down.</p>
                </div>
            </div>
        </article>
        <article class="message">
            <div>
                <span class="sr-only">Assistant:</span>
                <div class="bubble" data-variant="ghost">
                    <p>
                        You won't. Auto-scroll only runs when the viewport is already pinned to the bottom, so scrolling
                        up is a deliberate opt-out — their place in the thread stays put even as new tokens keep
                        arriving below.
                    </p>
                    <p>
                        When there is content they haven't seen yet, the jump button appears at the bottom of the
                        viewport. One tap jumps them back to the newest message and re-engages auto-scroll. Same pattern
                        as Slack or iMessage: quiet when you're caught up, helpful when you're not.
                    </p>
                </div>
            </div>
        </article>
        <article class="message" data-align="end">
            <div>
                <span class="sr-only">You:</span>
                <div class="bubble" data-variant="muted">
                    <p>Last one — does this work with assistive tech?</p>
                </div>
            </div>
        </article>
        <article class="message">
            <div>
                <span class="sr-only">Assistant:</span>
                <div class="bubble" data-variant="ghost">
                    <p>
                        The transcript uses <code>role="log"</code> and <code>aria-relevant="additions"</code> by
                        default, so screen readers announce new messages as they stream in.
                    </p>
                    <p>
                        The scroll button is a real <code>&lt;button&gt;</code> with an sr-only label, and it's removed
                        from the tab order when you're already at the bottom — no ghost focus stops.
                    </p>
                </div>
            </div>
        </article>
    </template>
</div>
<script type="module">
    const card = document.getElementById('conversation-demo');
    const log = card.querySelector('[role="log"]');
    const viewport = log.parentElement;
    const latest = viewport.nextElementSibling;
    const send = card.querySelector('[data-send]');
    const reset = card.querySelector('[data-reset]');
    const queue = card.querySelector('template').content.children;
    const empty = log.firstElementChild;
    let cursor = 0;

    function update() {
        latest.hidden = viewport.scrollHeight - viewport.clientHeight - viewport.scrollTop <= 2;
        send.disabled = reset.disabled || cursor >= queue.length;
        card.querySelector('[data-prompt]').textContent =
            queue[cursor]?.querySelector('p').textContent || 'No messages queued. Reset the conversation.';
    }
    viewport.onscroll = update;
    latest.onclick = () => {
        log.style.minHeight = '';
        viewport.scrollTop = viewport.scrollHeight;
        update();
    };
    reset.onclick = () => {
        cursor = 0;
        log.replaceChildren(empty);
        latest.click();
    };
    send.onclick = async () => {
        const turn = queue[cursor++].cloneNode(true);
        const reply = queue[cursor++].cloneNode(true);
        const bubble = reply.querySelector('.bubble');
        const text = [...bubble.querySelectorAll('p')].map((p) => p.textContent).join('\n\n');
        const partial = document.createElement('p');
        partial.className = 'whitespace-pre-line';
        const paragraphs = [...bubble.children];
        bubble.replaceChildren(partial);
        empty.remove();
        reset.disabled = true;
        log.setAttribute('aria-busy', 'true');
        log.append(turn, reply);
        const top =
            turn.getBoundingClientRect().top -
            viewport.getBoundingClientRect().top +
            viewport.scrollTop -
            parseFloat(getComputedStyle(viewport).scrollPaddingTop);
        log.style.minHeight = top + viewport.clientHeight + 'px';
        viewport.scrollTop = top;
        update();
        for (const token of text.match(/\S+\s*/g)) {
            partial.append(token);
            await new Promise((resolve) => setTimeout(resolve, 25));
        }
        bubble.replaceChildren(...paragraphs);
        log.removeAttribute('aria-busy');
        reset.disabled = false;
        update();
    };
    update();
</script>
