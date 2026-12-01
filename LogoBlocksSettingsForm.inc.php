<?php

import('lib.pkp.classes.form.Form');

/** The block title is saved independently from the grid's individual logos. */
class LogoBlocksSettingsForm extends Form
{
    private $plugin;
    private $contextId;
    private $newBlock;

    public function __construct($plugin, $contextId, $newBlock = false)
    {
        $this->plugin = $plugin;
        $this->newBlock = $newBlock;
        $this->contextId = $contextId;
        parent::__construct($plugin->getTemplateResource('settingsForm.tpl'));
        $this->setData('placement', $plugin->getBlockPlacement($contextId));
        $this->setData('descriptionPlacement', $plugin->getDescriptionPlacement($contextId));
        $this->addCheck(new FormValidatorPost($this));
        $this->addCheck(new FormValidatorCSRF($this));
    }

    public function initData()
    {
        $this->setData('title', $this->plugin->getBlockTitles($this->contextId));
        $this->setData('descriptionPlacement', $this->plugin->getDescriptionPlacement($this->contextId));
        $this->setData('grayscaleLogos', (bool) $this->plugin->getBlockSetting($this->contextId, 'grayscaleLogos'));
        $this->setData('placement', $this->plugin->getBlockPlacement($this->contextId));
    }

    public function readInputData()
    {
        $this->readUserVars(array('title', 'placement', 'descriptionPlacement', 'grayscaleLogos'));
    }

    public function validate($callHooks = true)
    {
        if (!in_array($this->getData('placement'), array('sidebar', 'footer', 'both'), true)) {
            $this->addError('placement', __('plugins.block.logoBlocks.placementRequired'));
        }
        if ($this->getData('descriptionPlacement') === null) {
            $this->setData('descriptionPlacement', $this->plugin->getDescriptionPlacement($this->contextId));
        }
        if (!in_array($this->getData('descriptionPlacement'), array('none', 'sidebar', 'footer', 'both'), true)) {
            $this->addError('descriptionPlacement', __('plugins.block.logoBlocks.descriptionPlacementRequired'));
        }
        $input = $this->getData('title');
        $titles = array();
        foreach ($this->supportedLocales as $locale => $name) {
            $value = is_array($input) && isset($input[$locale]) ? $input[$locale] : '';
            if (!is_string($value)) {
                $this->addError('title', __('plugins.block.logoBlocks.requiredName'));
            } elseif (mb_strlen(trim($value)) > 200) {
                $this->addError('title', __('plugins.block.logoBlocks.titleTooLong'));
            }
            $titles[$locale] = is_string($value) ? trim($value) : '';
        }
        $this->setData('title', $titles);
        // New blocks require a title in the current interface language.
        if ($this->newBlock && (!isset($titles[AppLocale::getLocale()]) || $titles[AppLocale::getLocale()] === '')) {
            $this->addError('title', __('plugins.block.logoBlocks.requiredName'));
        } elseif (!count(array_filter($titles, function ($title) {
            return $title !== '';
        }))) {
            $this->addError('title', __('plugins.block.logoBlocks.requiredName'));
        }
        return parent::validate($callHooks);
    }

    public function fetch($request, $template = null, $display = false)
    {
        TemplateManager::getManager($request)->assign(array(
            'sponsorsNewBlock' => $this->newBlock,
            'sponsorsTitleLocale' => AppLocale::getLocale(),
            'sponsorsDescriptionPlacementOptions' => array(
                'none' => 'plugins.block.logoBlocks.descriptionHidden',
                'sidebar' => 'plugins.block.logoBlocks.placementSidebar',
                'footer' => 'plugins.block.logoBlocks.placementFooter',
                'both' => 'plugins.block.logoBlocks.placementBoth',
            ),
            'sponsorsBlockPlacementOptions' => array(
                'sidebar' => 'plugins.block.logoBlocks.placementSidebar',
                'footer' => 'plugins.block.logoBlocks.placementFooter',
                'both' => 'plugins.block.logoBlocks.placementBoth',
            ),
            'sponsorsSettingsUrl' => $this->plugin->getManageUrl(
                $request,
                $this->newBlock ? 'addBlock' : 'editBlock',
                array('blockId' => $this->plugin->getBlockId(), 'save' => 1)
            ),
            'sponsorsBlockGridUrl' => $this->plugin->getGridUrl($request, 'fetchGrid'),
        ));
        return parent::fetch($request, $template, $display);
    }

    public function execute(...$functionArgs)
    {
        // Retain translations for languages temporarily disabled in the journal.
        $titles = array_replace($this->plugin->getBlockTitles($this->contextId), $this->getData('title'));
        $this->plugin->updateBlockSetting($this->contextId, 'title', $titles, 'object');
        $this->plugin->updateBlockSetting(
            $this->contextId,
            'showAboveFooter',
            in_array($this->getData('placement'), array('footer', 'both'), true),
            'bool'
        );
        $this->plugin->updateBlockSetting($this->contextId, 'showSidebar', $this->getData('placement') !== 'footer', 'bool');
        $this->plugin->updateBlockSetting(
            $this->contextId,
            'grayscaleLogos',
            in_array($this->getData('grayscaleLogos'), array('1', 1, true), true),
            'bool'
        );
        $this->plugin->updateBlockSetting($this->contextId, 'descriptionPlacement', $this->getData('descriptionPlacement'), 'string');
        if ($this->newBlock) {
            $this->plugin->registerBlock($this->contextId);
        }
        return true;
    }
}
