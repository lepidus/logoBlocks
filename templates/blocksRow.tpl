{assign var=rowId value="component-"|concat:$row->getGridId():"-row-":$row->getId()}
{assign var=blockData value=$row->getData()}
<tr id="{$rowId|escape}" class="gridRow sponsors-block-row" data-order-id="{$row->getId()|escape}">
	<td>
		<div style="display: flex; align-items: center; justify-content: space-between; gap: 16px;">
            <span style="display: inline-flex; align-items: center; gap: 12px;">
                <button type="button" class="sponsors-drag-handle" aria-label="{translate|escape key="plugins.block.logoBlocks.moveBlock"} — {$blockData.title|escape}" title="{translate|escape key="plugins.block.logoBlocks.blockOrderHelp"}">
                    <span aria-hidden="true" class="sponsors-block-drag-dots"></span>
                </button>
                {$cells[0]}
            </span>
			<span class="sponsors-block-edit" style="display: inline-flex; align-items: center; gap: 12px;">
				{foreach from=$row->getActions($smarty.const.GRID_ACTION_POSITION_DEFAULT) item=action}
					{include file="linkAction/linkAction.tpl" action=$action contextId=$rowId anyhtml=true}
				{/foreach}
                <button type="button" class="sponsors-block-switch" role="switch"
                    aria-checked="{if $blockData.visible}true{else}false{/if}"
                    aria-label="{translate|escape key="plugins.block.logoBlocks.visibility"} — {$blockData.title|escape}"
                    title="{translate|escape key="plugins.block.logoBlocks.visibility"}"
                    data-url="{$blockData.visibilityUrl|escape}" data-csrf="{$blockData.csrfToken|escape}"
                    data-error="{translate|escape key="plugins.block.logoBlocks.visibilityError"}">
                    <span aria-hidden="true"></span>
                </button>
			</span>
		</div>
		<p class="sponsors-block-visibility-error" role="alert" hidden></p>
	</td>
</tr>
