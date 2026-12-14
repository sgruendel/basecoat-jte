@import java.util.List

!{
    record Visitors(String date, int desktop, int mobile) {}
    var visitors = List.of(
        new Visitors("Apr 1", 222, 150),
        new Visitors("Apr 5", 373, 290),
        new Visitors("Apr 9", 59, 110),
        new Visitors("Apr 13", 342, 380),
        new Visitors("Apr 17", 446, 360),
        new Visitors("Apr 21", 137, 200),
        new Visitors("Apr 25", 215, 250),
        new Visitors("Apr 29", 315, 240),
        new Visitors("May 3", 247, 190),
        new Visitors("May 7", 388, 300),
        new Visitors("May 11", 335, 270),
        new Visitors("May 15", 473, 380),
        new Visitors("May 19", 235, 180),
        new Visitors("May 23", 252, 290),
        new Visitors("May 27", 420, 460),
        new Visitors("May 31", 178, 230),
        new Visitors("Jun 4", 439, 380),
        new Visitors("Jun 8", 385, 320),
        new Visitors("Jun 12", 492, 420),
        new Visitors("Jun 16", 371, 310),
        new Visitors("Jun 20", 408, 450),
        new Visitors("Jun 24", 132, 180),
        new Visitors("Jun 28", 149, 200)
    );
}

<div><canvas id="chart-example-overview" aria-label="Visitors by device" role="img"></canvas></div>
<details class="mt-4 text-sm">
    <summary class="cursor-pointer">View chart data</summary>
    <table class="table">
        <caption>
            Visitors by device
        </caption>
        <thead>
            <tr>
                <th>Date</th>
                <th>Desktop</th>
                <th>Mobile</th>
            </tr>
        </thead>
        <tbody>
            @for(var row : visitors)
                <tr>
                    <td>${row.date()}</td>
                    <td>${row.desktop()}</td>
                    <td>${row.mobile()}</td>
                </tr>
            @endfor
        </tbody>
    </table>
</details>
<script type="module">
    const canvas = document.getElementById('chart-example-overview');
    const data = Array.from(canvas.closest('[data-example]').querySelectorAll('tbody tr'), (row) => ({
        date: row.cells[0].textContent,
        desktop: Number(row.cells[1].textContent),
        mobile: Number(row.cells[2].textContent),
    }));
    const dataset = { borderWidth: 1.5, fill: true, tension: 0.35, pointRadius: 0 };
    basecoat.chart(canvas, {
        type: 'line',
        labelKey: 'date',
        legend: true,
        data,
        series: {
            desktop: { label: 'Desktop', color: 'var(--chart-2)', surface: 'gradient', dataset },
            mobile: { label: 'Mobile', color: 'var(--chart-1)', surface: 'gradient', dataset },
        },
        options: {
            interaction: { mode: 'index', intersect: false },
            scales: {
                x: { grid: { display: false }, ticks: { maxTicksLimit: 6 } },
                y: { beginAtZero: true, stacked: true, ticks: { display: false } },
            },
        },
    });
</script>
