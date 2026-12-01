<style>
{literal}
.sponsors-block-switch {
    box-sizing: border-box;
    display: inline-flex;
    align-items: center;
    flex-shrink: 0;
    width: 34px;
    height: 20px;
    padding: 2px;
    border: 0;
    border-radius: 12px;
    background: #777;
    cursor: pointer;
}
.sponsors-block-switch[aria-checked="true"] { background: #10a64a; }
.sponsors-block-switch > span {
    width: 16px;
    height: 16px;
    border-radius: 50%;
    background: #fff;
    transform: translateX(0);
}
.sponsors-block-switch[aria-checked="true"] > span { transform: translateX(14px); }
.sponsors-block-switch:focus-visible { outline: 2px solid #006798; outline-offset: 3px; }
.sponsors-block-switch:disabled { opacity: .6; cursor: wait; }
.sponsors-block-visibility-error { color: #b21e32; margin: 8px 0 0; }

.sponsors-drag-handle { border: 0; background: transparent; padding: 8px; cursor: grab; flex-shrink: 0; }
.sponsors-drag-handle:active { cursor: grabbing; }
.sponsors-drag-handle:focus-visible { outline: 2px solid #006798; border-radius: 4px; }
.sponsors-drag-handle:disabled { cursor: wait; opacity: .5; }
.sponsors-block-drag-dots { display: block; width: 8px; height: 14px; background: radial-gradient(circle, #94a3b8 1.2px, transparent 1.5px) 0 0 / 4px 4px; }
.sponsors-order-status { min-height: 1.5em; margin: 8px 0; color: #526477; }
.sponsors-order-status.is-error { color: #b42318; }
.sponsors-sortable-blocks.is-saving .pkp_controllers_linkAction { pointer-events: none; opacity: .5; }
{/literal}
</style>
<script src="{$baseUrl|escape}/plugins/blocks/logoBlocks/js/sortableGrid.js"></script>
<div class="sponsors-order-messages" data-grid-class="sponsors-sortable-blocks" hidden data-saving="{translate|escape key="plugins.block.logoBlocks.orderSaving"}" data-saved="{translate|escape key="plugins.block.logoBlocks.orderSaved"}" data-error="{translate|escape key="plugins.block.logoBlocks.invalidOrder"}"></div>
{include file="controllers/grid/grid.tpl"}
