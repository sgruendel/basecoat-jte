@import static io.github.sgruendel.lucide.jte.LucideIcons.*

<section id="table" class="w-full scroll-mt-14 rounded-lg border">
    <header class="flex items-center justify-between border-b px-4 py-3">
        <h2 class="text-sm font-medium">Table</h2>
        <a
            href="https://basecoatui.com/components/table"
            class="text-muted-foreground hover:text-foreground"
            aria-label="Table documentation"
            data-tooltip="See documentation"
            data-side="left"
        >
            ${lucideBookOpen().cssClass("size-4")}
        </a>
    </header>
    <div class="p-4">
        <div class="table-container">
            <table class="table">
                <caption>
                    A list of your recent invoices.
                </caption>
                <thead>
                    <tr>
                        <th>Invoice</th>
                        <th>Status</th>
                        <th>Method</th>
                        <th class="text-end">Amount</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td class="font-medium">INV001</td>
                        <td>Paid</td>
                        <td>Credit Card</td>
                        <td class="text-end">$250.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV002</td>
                        <td>Pending</td>
                        <td>PayPal</td>
                        <td class="text-end">$150.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV003</td>
                        <td>Unpaid</td>
                        <td>Bank Transfer</td>
                        <td class="text-end">$350.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV004</td>
                        <td>Paid</td>
                        <td>Paypal</td>
                        <td class="text-end">$450.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV005</td>
                        <td>Paid</td>
                        <td>Credit Card</td>
                        <td class="text-end">$550.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV006</td>
                        <td>Pending</td>
                        <td>Bank Transfer</td>
                        <td class="text-end">$200.00</td>
                    </tr>
                    <tr>
                        <td class="font-medium">INV007</td>
                        <td>Unpaid</td>
                        <td>Credit Card</td>
                        <td class="text-end">$300.00</td>
                    </tr>
                </tbody>
                <tfoot>
                    <tr>
                        <td colspan="3">Total</td>
                        <td class="text-end">$2,500.00</td>
                    </tr>
                </tfoot>
            </table>
        </div>
    </div>
</section>
