<div class="pkp_block block_sponsorsBlock block_sponsorsBlock_sidebar{if $sponsorsBlockGrayscale} block_sponsorsBlock_grayscale{/if}">
	<h2 class="title">{$sponsorsBlockTitle|escape}</h2>
	<div class="content">
		<ul>
			{foreach from=$sponsorsBlockLogos item=logo}
				<li>
					<div>
						{if $logo.url}<a href="{$logo.url|escape}" target="_blank" rel="noopener noreferrer">{/if}
						<img src="{$sponsorsBlockPublicUrl|escape}/{$logo.file|escape}" alt="{$logo.name|escape}" title="{$logo.name|escape}" loading="lazy">
						{if $logo.url}</a>{/if}
					</div>
					{if ($sponsorsDescriptionPlacement == "sidebar" || $sponsorsDescriptionPlacement == "both") && !empty($logo.description)}
						<p class="sponsorsBlockDescription">{$logo.description|escape}</p>
					{/if}
				</li>
			{/foreach}
		</ul>
	</div>
</div>
