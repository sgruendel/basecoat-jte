@import io.github.sgruendel.basecoat.jte.BasecoatItem.CheckboxMenuItem

@import java.util.List
@import java.util.Map

@import static io.github.sgruendel.lucide.jte.LucideIcons.*

!{
    record Payment(String id, String status, String email, String amount) {}
    var payments = List.of(
        new Payment("m5gr84i9", "success", "ken99@example.com", "$316.00"),
        new Payment("3u1reuv4", "success", "Abe45@example.com", "$242.00"),
        new Payment("derv1ws0", "processing", "Monserrat44@example.com", "$837.00"),
        new Payment("5kma53ae", "success", "Silas22@example.com", "$874.00"),
        new Payment("bhqecj4p", "failed", "carmella@example.com", "$721.00")
    );
}

<div id="payments-demo" class="w-full space-y-4">
    <div class="flex items-center justify-between gap-4">
        <input
            type="search"
            class="input max-w-sm"
            placeholder="Filter emails..."
            aria-label="Filter emails"
            aria-controls="payments-demo-table"
        />
        @template.basecoat.dropdownMenu(
            id = "payments-columns",
            triggerContent = @`Columns ${lucideChevronDown()}`,
            triggerAttrs = Map.of("class", "btn", "data-variant", "outline"),
            popoverAttrs = Map.of("data-align", "end", "class", "w-44"),
            items = List.of(
                CheckboxMenuItem.of("Status", true).withAttrs(Map.of("data-column", "1")),
                CheckboxMenuItem.of("Email", true).withAttrs(Map.of("data-column", "2")),
                CheckboxMenuItem.of("Amount", true).withAttrs(Map.of("data-column", "3"))
            )
        )
    </div>
    <div class="table-container rounded-md border">
        <table id="payments-demo-table" class="table" aria-label="Payments">
            <thead>
                <tr>
                    <th><input type="checkbox" class="input" aria-label="Select visible rows" /></th>
                    <th>Status</th>
                    <th>
                        <button type="button" class="btn" data-variant="ghost" data-size="sm">
                            Email ${lucideArrowUpDown()}
                        </button>
                    </th>
                    <th class="text-end">Amount</th>
                    <th class="text-end"><span class="sr-only">Actions</span></th>
                </tr>
            </thead>
            <tbody>
                @for(var payment : payments)
                    <tr>
                        <td>
                            <input
                                type="checkbox"
                                class="input"
                                value="${payment.id()}"
                                aria-label="Select ${payment.email()}"
                            />
                        </td>
                        <td class="capitalize">${payment.status()}</td>
                        <td><bdi>${payment.email()}</bdi></td>
                        <td class="text-end font-medium"><bdi>${payment.amount()}</bdi></td>
                        <td class="text-end">
                            <button
                                type="button"
                                class="btn group"
                                data-variant="ghost"
                                data-size="icon-xs"
                                data-tooltip="Copy ID"
                                aria-label="Copy ID for ${payment.email()}"
                            >
                                ${lucideCopy().cssClass("group-data-copied:hidden")}
                                ${lucideCheck().cssClass("hidden group-data-copied:block")}
                            </button>
                        </td>
                    </tr>
                @endfor
            </tbody>
        </table>
        <p class="text-muted-foreground p-4 text-center text-sm" data-empty hidden>No results.</p>
    </div>
    <div class="flex flex-wrap items-center justify-between gap-3 text-sm">
        <span class="text-muted-foreground" data-selection-count aria-live="polite"></span>
        <div class="flex items-center gap-2">
            <span class="text-muted-foreground" data-page-count aria-live="polite"></span>
            <button type="button" class="btn" data-variant="outline" data-size="sm" data-previous>Previous</button>
            <button type="button" class="btn" data-variant="outline" data-size="sm" data-next>Next</button>
        </div>
    </div>
    <span role="status" class="sr-only"></span>
</div>
<script type="module">
    const root = document.getElementById('payments-demo');
    const table = root.querySelector('table');
    const body = table.tBodies[0];
    const rows = [...body.rows];
    const filter = root.querySelector('input[type="search"]');
    const all = table.querySelector('thead input');
    const sort = table.querySelector('thead button');
    const previous = root.querySelector('[data-previous]');
    const next = root.querySelector('[data-next]');
    const email = (row) => row.cells[2].textContent.toLowerCase();
    const checkbox = (row) => row.querySelector('input');
    const pageSize = 3;
    let page = 0;

    function update() {
        const matches = rows.filter((row) => email(row).includes(filter.value.trim().toLowerCase()));
        const pages = Math.max(1, Math.ceil(matches.length / pageSize));
        const visible = matches.slice(page * pageSize, (page + 1) * pageSize);
        for (const row of rows) {
            row.hidden = !visible.includes(row);
            row.dataset.state = checkbox(row).checked ? 'selected' : 'unselected';
        }
        const checked = visible.filter((row) => checkbox(row).checked).length;
        all.checked = checked > 0 && checked === visible.length;
        all.indeterminate = checked > 0 && !all.checked;
        all.disabled = !visible.length;
        root.querySelector('[data-empty]').hidden = !!matches.length;
        root.querySelector('[data-selection-count]').textContent =
            matches.filter((row) => checkbox(row).checked).length + ' of ' + matches.length + ' row(s) selected.';
        root.querySelector('[data-page-count]').textContent = 'Page ' + (page + 1) + ' of ' + pages;
        previous.disabled = page === 0;
        next.disabled = page === pages - 1;
    }
    filter.oninput = () => {
        page = 0;
        update();
    };
    previous.onclick = () => {
        page--;
        update();
    };
    next.onclick = () => {
        page++;
        update();
    };
    table.onchange = (event) => {
        if (event.target === all) {
            for (const row of rows) if (!row.hidden) checkbox(row).checked = all.checked;
        }
        update();
    };
    sort.onclick = () => {
        const ascending = sort.parentElement.getAttribute('aria-sort') !== 'ascending';
        sort.parentElement.setAttribute('aria-sort', ascending ? 'ascending' : 'descending');
        rows.sort((a, b) => email(a).localeCompare(email(b)) * (ascending ? 1 : -1));
        body.append(...rows);
        page = 0;
        update();
    };
    const columns = new MutationObserver((records) => {
        for (const { target } of records) {
            for (const row of table.rows)
                row.cells[target.dataset.column].hidden = target.getAttribute('aria-checked') === 'false';
        }
    });
    for (const item of root.querySelectorAll('[data-column]'))
        columns.observe(item, { attributeFilter: ['aria-checked'] });
    body.onclick = async (event) => {
        const button = event.target.closest('button');
        if (!button) return;
        const status = root.querySelector('[role="status"]');
        try {
            await navigator.clipboard.writeText(checkbox(button.closest('tr')).value);
            button.dataset.copied = '';
            status.textContent = 'Payment ID copied.';
            setTimeout(() => delete button.dataset.copied, 1500);
        } catch {
            status.textContent = 'Could not copy payment ID.';
        }
    };
    update();
</script>
