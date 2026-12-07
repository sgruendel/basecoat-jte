@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="accordion" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Accordion</h2>
        <a
            href="https://basecoatui.com/components/accordion"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Accordion documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="grid w-full max-w-xl gap-8">
            <section class="accordion">
                <details open>
                    <summary>Is it accessible? ${lucideChevronDown()}</summary>
                    <section>Yes. It uses native disclosure semantics.</section>
                </details>
                <details>
                    <summary>Is it styled? ${lucideChevronDown()}</summary>
                    <section>Yes. It comes with default styles that match the other components' aesthetic.</section>
                </details>
                <details>
                    <summary>Is it animated? ${lucideChevronDown()}</summary>
                    <section>Yes. It's animated by default and respects reduced motion.</section>
                </details>
                <details aria-disabled="true">
                    <summary>Can items be disabled? ${lucideChevronDown()}</summary>
                    <section>Yes, with aria-disabled="true" on the details element.</section>
                </details>
            </section>
            <section class="accordion" data-multiple>
                <details>
                    <summary>
                        What are the key considerations when implementing a comprehensive enterprise-level
                        authentication system? ${lucideChevronDown()}
                    </summary>
                    <section>
                        Implementing a robust enterprise authentication system requires careful consideration of
                        multiple factors. This includes secure password hashing and storage, multi-factor authentication
                        (MFA) implementation, session management, OAuth2 and SSO integration, regular security audits,
                        rate limiting to prevent brute force attacks, and maintaining detailed audit logs.
                    </section>
                </details>
                <details>
                    <summary>
                        How does modern distributed system architecture handle eventual consistency and data
                        synchronization across multiple regions? ${lucideChevronDown()}
                    </summary>
                    <section>
                        Modern distributed systems employ various strategies to maintain data consistency across
                        regions. This often involves using techniques like CRDT (Conflict-Free Replicated Data Types),
                        vector clocks, and gossip protocols.
                    </section>
                </details>
            </section>
        </div>
    </div>
</section>
