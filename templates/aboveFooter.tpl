<section id="sponsorsBlockAboveFooter-{$sponsorsBlockId|escape}" class="pkp_block block_sponsorsBlock block_sponsorsBlock_above_footer{if $sponsorsBlockGrayscale} block_sponsorsBlock_grayscale{/if}" aria-labelledby="sponsorsBlockAboveFooterTitle-{$sponsorsBlockId|escape}">
	<div class="pkp_structure_content">
		<h2 id="sponsorsBlockAboveFooterTitle-{$sponsorsBlockId|escape}" class="title">{$sponsorsBlockTitle|escape}</h2>
		<div class="content">
			<ul>
				{foreach from=$sponsorsBlockLogos item=logo}
					<li{if $sponsorsDescriptionPlacement == "footer" || $sponsorsDescriptionPlacement == "both"} class="sponsorsBlockWithDescription"{/if}>
						<div>
							{if $logo.url}<a href="{$logo.url|escape}" target="_blank" rel="noopener noreferrer">{/if}
							<img src="{$sponsorsBlockPublicUrl|escape}/{$logo.file|escape}" alt="{$logo.name|escape}" title="{$logo.name|escape}" loading="lazy">
							{if $logo.url}</a>{/if}
						</div>
						{if ($sponsorsDescriptionPlacement == "footer" || $sponsorsDescriptionPlacement == "both") && !empty($logo.description)}
							<p class="sponsorsBlockDescription">{$logo.description|escape}</p>
						{/if}
					</li>
				{/foreach}
			</ul>
		</div>
	</div>
</section>
