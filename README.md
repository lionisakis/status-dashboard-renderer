# status-dashboard renderer

Drawing code for an inline status dashboard widget. It reads JSON from `<script type="application/json" id="sd-data">`
and draws into `<div id="sd">`. No data, no network calls. Load a pinned commit via jsDelivr:

    <script src="https://cdn.jsdelivr.net/gh/lionisakis/status-dashboard-renderer@<commit>/sd.js"></script>
