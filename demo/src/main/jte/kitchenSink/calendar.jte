<div class="calendar rounded-lg border" id="calendar-demo">
    <input hidden />
</div>
<script type="module">
    const root = document.getElementById('calendar-demo');
    basecoat.calendar(root, {
        defaultDate: new Date(),
        monthSelectorType: 'dropdown',
        shorthandCurrentMonth: true,
    });
</script>
