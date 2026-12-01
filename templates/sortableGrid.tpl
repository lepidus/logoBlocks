<style>
{literal}
.pkp_controllers_grid.sponsors-sortable-grid > table { table-layout: fixed; width: 100%; border-collapse: separate; border-spacing: 0 12px; background: #fff; padding: 0 10px 4px; border: 0; }
.pkp_controllers_grid.sponsors-sortable-grid { background: #fff; }
.pkp_controllers_grid.sponsors-sortable-grid > .header h4 { font-size: 14px; }
/* Keep native column headers available to assistive technology. */
.sponsors-sortable-grid > table > thead { position: absolute; width: 1px; height: 1px; margin: -1px; padding: 0; overflow: hidden; clip: rect(0, 0, 0, 0); clip-path: inset(50%); white-space: nowrap; border: 0; }
.sponsors-sortable-grid .sponsors-logo-row > td { background: #fff; border-top: 1px solid #dfe4e8; border-bottom: 1px solid #dfe4e8; padding: 14px 16px; vertical-align: middle; }
.sponsors-sortable-grid .sponsors-logo-row > td:first-child { border-left: 1px solid #dfe4e8; border-radius: 10px; }
.sponsors-sortable-grid .sponsors-logo-row > td:last-child { border-right: 1px solid #dfe4e8; border-radius: 10px; }
.sponsors-logo-heading { display: flex; align-items: center; gap: 12px; }
.sponsors-logo-image { flex: 0 0 150px; margin: 0 30px 0 12px; }
.sponsors-sortable-grid .sponsors-logo-image img { width: 150px; height: 50px; object-fit: contain; }
.sponsors-logo-details { flex: 1 1 auto; min-width: 0; }
.sponsors-logo-name { margin-bottom: 6px; font-size: 14px; font-weight: normal; overflow-wrap: anywhere; }
.sponsors-logo-full-name { margin-left: 8px; font-size: 12px; }
.sponsors-logo-link { display: flex; align-items: center; gap: 8px; color: #006798; }
.sponsors-logo-link svg { flex: 0 0 16px; }
.sponsors-logo-url { min-width: 0; overflow-x: auto; white-space: nowrap; }
.sponsors-logo-url:focus-visible { outline: 2px solid #006798; outline-offset: 2px; }
.sponsors-sortable-grid .sponsors-logo-heading .gridCellContainer { padding: 0; }
@media (max-width: 600px) {
	.sponsors-sortable-grid .sponsors-logo-row > td { padding: 12px 8px; }
	.sponsors-logo-heading { gap: 6px; }
	.sponsors-logo-image { flex-basis: 80px; margin: 0; }
	.sponsors-sortable-grid .sponsors-logo-image img { width: 80px; }
}
.sponsors-drag-handle { border: 0; background: transparent; padding: 8px; cursor: grab; flex: 0 0 auto; }
.sponsors-drag-handle:active { cursor: grabbing; }
.sponsors-drag-handle:focus-visible, .sponsors-toggle-actions:focus-visible { outline: 2px solid #006798; border-radius: 4px; }
.sponsors-drag-handle:disabled { cursor: wait; opacity: .5; }
.sponsors-drag-dots { display: block; width: 8px; height: 14px; background: radial-gradient(circle, #94a3b8 1.2px, transparent 1.5px) 0 0 / 4px 4px; }
.sponsors-logo-actions { display: flex; gap: 12px; margin: 12px 0 0 36px; }
.sponsors-logo-actions[hidden] { display: none; }
.sponsors-toggle-actions { border: 0; background: transparent; padding: 8px; cursor: pointer; flex: 0 0 auto; }
.sponsors-actions-arrow { display: block; width: 0; height: 0; border-top: 5px solid transparent; border-bottom: 5px solid transparent; border-left: 7px solid #006798; }
.sponsors-toggle-actions[aria-expanded="true"] .sponsors-actions-arrow { transform: rotate(90deg); }
.sponsors-order-status { min-height: 1.5em; margin: 8px 0; color: #526477; }
.sponsors-order-status.is-error { color: #b42318; }
.sponsors-sortable-grid .ui-sortable-helper { box-shadow: 0 4px 12px #0002; }
.sponsors-sortable-grid.is-saving .pkp_controllers_linkAction { pointer-events: none; opacity: .5; }
{/literal}
</style>
<script src="{$baseUrl|escape}/plugins/blocks/logoBlocks/js/sortableGrid.js"></script>
<div class="sponsors-order-messages" data-grid-class="sponsors-sortable-grid" hidden data-saving="{translate|escape key="plugins.block.logoBlocks.orderSaving"}" data-saved="{translate|escape key="plugins.block.logoBlocks.orderSaved"}" data-error="{translate|escape key="plugins.block.logoBlocks.invalidOrder"}"></div>
{include file="controllers/grid/grid.tpl"}
