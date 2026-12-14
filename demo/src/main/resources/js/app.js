import htmx from 'htmx.org';
import 'basecoat-css/all';

// keep htmx from settling width/height attributes on swapped elements:
// it strips Chart.js' canvas width/height attributes on settle, wiping the bitmap
htmx.config.attributesToSettle = ['class', 'style'];
