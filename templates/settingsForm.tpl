<link rel="stylesheet" href="{$baseUrl|escape}/plugins/blocks/logoBlocks/css/management.css">
<script>
	$(function() {ldelim}
		$('#sponsorsBlockSettingsForm').pkpHandler('$.pkp.controllers.form.AjaxFormHandler');
	{rdelim});
</script>
<form class="pkp_form" id="sponsorsBlockSettingsForm" method="post" action="{$sponsorsSettingsUrl|escape}">
	{csrf}
	{include file="common/formErrors.tpl"}
	{fbvFormArea id="sponsorsBlockTitleArea"}
		{* FBV uses primaryLocale for required translations; scope this override to the title. *}
		{assign var="sponsorsOriginalPrimaryLocale" value=$primaryLocale}
		{assign var="sponsorsOriginalFormLocale" value=$formLocale}
		{if $sponsorsNewBlock}
			{assign var="primaryLocale" value=$sponsorsTitleLocale}
			{assign var="formLocale" value=$sponsorsTitleLocale}
		{/if}
		{fbvElement type="text" id="title" value=$title label="plugins.block.logoBlocks.title" multilingual=true maxlength="200" required=$sponsorsNewBlock}
		{assign var="primaryLocale" value=$sponsorsOriginalPrimaryLocale}
		{assign var="formLocale" value=$sponsorsOriginalFormLocale}
	{/fbvFormArea}
	{if $sponsorsNewBlock}
		<p>{translate key="plugins.block.logoBlocks.createHelp"}</p>
	{else}
		{load_url_in_div id="sponsorsBlockGridContainer" url=$sponsorsBlockGridUrl}
	{/if}
	<section id="sponsorsBlockCustomizationArea" aria-labelledby="sponsorsBlockCustomizationTitle">
		<h3 id="sponsorsBlockCustomizationTitle">{translate key="plugins.block.logoBlocks.customization"}</h3>
		{fbvFormSection list=true}
			{fbvElement type="select" id="placement" from=$sponsorsBlockPlacementOptions selected=$placement label="plugins.block.logoBlocks.placementRequired" required=true}
		{/fbvFormSection}
		{fbvFormSection list=true}
			{fbvElement type="select" id="descriptionPlacement" from=$sponsorsDescriptionPlacementOptions selected=$descriptionPlacement label="plugins.block.logoBlocks.descriptionPlacement" required=true}
		{/fbvFormSection}
		{fbvFormSection list=true}
			{fbvElement type="checkbox" id="grayscaleLogos" value="1" checked=$grayscaleLogos label="plugins.block.logoBlocks.grayscaleLogos"}
		{/fbvFormSection}
		{fbvFormButtons submitText="common.save"}
	</section>
</form>
