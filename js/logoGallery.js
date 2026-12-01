$(function() {
	var $form = $('#sponsorsBlockGalleryForm');
	$form.pkpHandler('$.pkp.controllers.form.AjaxFormHandler');
	var $linkArea = $form.find('.sponsors-gallery-link');
	var $url = $linkArea.find('[name="url"]');
	var $description = $linkArea.find('[name="description"]');
	var selectedId = $form.find('[name="galleryId"]:checked').val();
	var links = Object.create(null);
	var descriptions = Object.create(null);
	$linkArea.prop('hidden', !selectedId);
	$form.on('change', '[name="galleryId"]', function() {
		if (selectedId) {
			links[selectedId] = $url.val();
			descriptions[selectedId] = $description.val();
		}
		selectedId = this.value;
		$url.val(Object.prototype.hasOwnProperty.call(links, selectedId) ? links[selectedId] : '');
		$description.val(Object.prototype.hasOwnProperty.call(descriptions, selectedId) ? descriptions[selectedId] : '');
		$linkArea.prop('hidden', false);
	});
});
