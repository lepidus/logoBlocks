(function ($) {
	$(function() {
		// OJS's default AjaxFormHandler serializes text fields only.
		// Keep its modal lifecycle while submitting the upload as multipart data.
		if (!$.pkp.controllers.form.LogoBlocksFormHandler) {
			$.pkp.controllers.form.LogoBlocksFormHandler = function($form, options) {
				this.parent($form, options);
			};
			$.pkp.classes.Helper.inherits($.pkp.controllers.form.LogoBlocksFormHandler,
				$.pkp.controllers.form.AjaxFormHandler);
			$.pkp.controllers.form.LogoBlocksFormHandler.prototype.submitForm = function() {
				var $form = this.getHtmlElement();
				var data = new FormData($form[0]);
				var handler = this;
				this.disableFormControls();
				$.ajax({
					url: $form.attr('action'),
					type: 'POST',
					data: data,
					processData: false,
					contentType: false,
					dataType: 'json',
					success: this.callbackWrapper(this.handleResponse),
					error: function() {
						handler.enableFormControls();
						handler.hideSpinner();
						$form.find('.sponsorsBlockNetworkError').show();
					}
				});
			};
		}
		var $form = $('#sponsorsBlockLogoForm');
		$form.pkpHandler('$.pkp.controllers.form.LogoBlocksFormHandler');
		initializeLogoPreview($form);
	});

	function initializeLogoPreview($form) {
		var $crop = $form.find('[name="crop"]');
		var $result = $form.find('.sponsors-preview-result');
		var $image = $result.find('img');
		var $placeholder = $form.find('.sponsors-preview-placeholder');
		var $loading = $form.find('.sponsors-preview-loading');
		var $error = $form.find('.sponsors-preview-error');
		var pending = null;
		var revision = 0;

		var currentLogoUrl = $image.attr('src');

		function updatePreview() {
			var requestRevision = ++revision;
			if (pending) {
				pending.abort();
				pending = null;
			}
			$loading.hide();
			$error.hide();
			var fileInput = $form.find('[name="logo"]')[0];
			$form.find('.sponsors-upload-filename').text(fileInput && fileInput.files.length ? fileInput.files[0].name : '');
			var hasImage = fileInput ? fileInput.files.length > 0 : $form.find('[name="galleryId"]:checked').length > 0;
			$crop.prop('disabled', !hasImage);
			$form.find('.sponsors-crop-control').prop('hidden', !hasImage);
			if (!hasImage) {
				$placeholder.toggle(!currentLogoUrl);
				$result.toggle(!!currentLogoUrl);
				if (currentLogoUrl) { $image.attr('src', currentLogoUrl); }
				return;
			}
			$result.hide();
			$placeholder.show();
			$loading.show();
			pending = $.ajax({
				url: $form.attr('data-preview-url'),
				type: 'POST',
				data: new FormData($form[0]),
				processData: false,
				contentType: false,
				dataType: 'json',
				success: function(response) {
					if (requestRevision !== revision || !$.contains(document, $form[0])) { return; }
					if (response.status && typeof response.content === 'string' && response.content.indexOf('data:image/png;base64,') === 0) {
						$placeholder.hide();
						$image.attr('src', response.content);
						$result.show();
					} else {
						$error.show();
					}
				},
				error: function(xhr, status) {
					if (requestRevision === revision && status !== 'abort') { $error.show(); }
				},
				complete: function() {
					if (requestRevision === revision) {
						$loading.hide();
						pending = null;
					}
				}
			});
		}
		$form.on('change', '[name="logo"], [name="galleryId"], [name="crop"]', updatePreview);
		updatePreview();
	}
})(jQuery);
