<link rel="stylesheet" href="{$baseUrl|escape}/plugins/blocks/logoBlocks/css/management.css">
<script src="{$baseUrl|escape}/plugins/blocks/logoBlocks/js/sortableGrid.js"></script>
<div class="sponsors-order-messages" data-grid-class="sponsors-sortable-blocks" hidden data-saving="{translate|escape key="plugins.block.logoBlocks.orderSaving"}" data-saved="{translate|escape key="plugins.block.logoBlocks.orderSaved"}" data-error="{translate|escape key="plugins.block.logoBlocks.invalidOrder"}"></div>
{include file="controllers/grid/grid.tpl"}
