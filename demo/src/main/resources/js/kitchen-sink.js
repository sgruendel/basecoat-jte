import Chart from 'chart.js/auto';
import flatpickr from 'flatpickr';
import 'basecoat-css/chart';
import 'basecoat-css/date-picker';

window.Chart = Chart;
window.flatpickr = flatpickr;

// Show the same JTE source that renders the preview, including its imports.
const sources = import.meta.glob('../../jte/kitchenSink/*.jte', { query: '?raw', import: 'default', eager: true });
const examples = document.querySelectorAll('[data-example]');
const links = document.querySelectorAll('#sidebar section li a');
for (const example of examples) {
    const name = example.id.replace(/-([a-z])/g, (_, letter) => letter.toUpperCase());
    example.querySelector('[data-source]').textContent = sources['../../jte/kitchenSink/' + name + '.jte'];
}

const search = document.getElementById('component-search');
search.addEventListener('input', () => {
    const term = search.value.trim().toLowerCase();
    for (const link of links) link.parentElement.hidden = !link.textContent.toLowerCase().includes(term);
    document.querySelector('#sidebar [role="status"]').hidden = !!document.querySelector('#sidebar li:not([hidden])');
});
search.addEventListener('keydown', (event) => {
    if (event.key === 'Enter') document.querySelector('#sidebar li:not([hidden]) a')?.click();
});

const observer = new IntersectionObserver(
    (entries) => {
        for (const entry of entries) {
            if (!entry.isIntersecting) continue;
            document.querySelector('#sidebar [aria-current]')?.removeAttribute('aria-current');
            const link = document.querySelector('#sidebar a[href="#' + entry.target.id + '"]');
            link.setAttribute('aria-current', 'page');
            if (link.parentElement.hidden) continue;
            const list = link.closest('section');
            const bounds = link.getBoundingClientRect();
            const viewport = list.getBoundingClientRect();
            if (bounds.top < viewport.top || bounds.bottom > viewport.bottom) {
                list.scrollTop += bounds.top - viewport.top - list.clientHeight / 2;
            }
        }
    },
    { rootMargin: '-80px 0px -65% 0px' },
);
for (const example of examples) observer.observe(example);

const picker = document.getElementById('style-picker');
const pack = document.getElementById('style-pack');
document.documentElement.dataset.styleVariant = picker.value;
pack.addEventListener('load', () => document.dispatchEvent(new CustomEvent('basecoat:stylechange')));
picker.addEventListener('change', () => {
    pack.href = new URL(picker.value + '.css', pack.href).href;
    document.documentElement.dataset.styleVariant = picker.value;
    try {
        localStorage.setItem('styleVariant', picker.value);
    } catch {}
});
