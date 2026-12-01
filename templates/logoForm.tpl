<link rel="stylesheet" href="{$baseUrl|escape}/plugins/blocks/logoBlocks/css/management.css">
<script src="{$baseUrl|escape}/plugins/blocks/logoBlocks/js/logoForm.js"></script>
<form class="pkp_form" id="sponsorsBlockLogoForm" method="post" enctype="multipart/form-data" action="{$logoFormUrl|escape}" data-preview-url="{$logoPreviewUrl|escape}">
	{csrf}
	{if !empty($logoRevision)}<input type="hidden" name="logoRevision" value="{$logoRevision|escape}">{/if}
	{include file="common/formErrors.tpl"}
	<p class="sponsorsBlockNetworkError pkp_form_error" role="alert">{translate key="plugins.block.logoBlocks.networkError"}</p>
	{fbvFormArea id="sponsorsBlockLogoDetails"}
		{fbvElement type="text" id="name" value=$name label=$logoNameLabel required=true maxlength="200"}
		{fbvElement type="text" id="acronym" value=$acronym label="plugins.block.logoBlocks.acronym" maxlength="30"}
		{fbvElement type="text" id="description" value=$description label="plugins.block.logoBlocks.logoDescription" maxlength="100"}
		{fbvElement type="text" id="url" value=$url label="plugins.block.logoBlocks.urlWithHelp" placeholder="plugins.block.logoBlocks.urlPlaceholder"}
	{/fbvFormArea}
	{include file=$logoPreviewTemplate previewFormId="sponsorsBlockLogoForm"}
	{fbvFormButtons submitText="common.save"}
</form>
