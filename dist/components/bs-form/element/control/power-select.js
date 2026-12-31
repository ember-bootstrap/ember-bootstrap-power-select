import { get } from '@ember/helper';
import { macroCondition, getConfig } from '@embroider/macros';
import PowerSelectComponent from 'ember-power-select/components/power-select';
import { precompileTemplate } from '@ember/template-compilation';
import { setComponentTemplate } from '@ember/component';
import templateOnly from '@ember/component/template-only';

// this widest signature. The generic one is restored on the default export.
// Follows the Bootstrap version Ember Bootstrap is configured for.
const SELECT_CLASS = macroCondition(getConfig('ember-bootstrap')?.isBS4 ?? false) ? 'custom-select' : 'form-select';
// Same classes as set by the controls of Ember Bootstrap.
function validationClass(validationType) {
  switch (validationType) {
    case 'error':
      return 'is-invalid';
    case 'success':
      return 'is-valid';
    case 'warning':
      return 'is-warning';
    default:
      return undefined;
  }
}
function sizeClass(size) {
  return size === 'sm' || size === 'lg' ? `${SELECT_CLASS}-${size}` : undefined;
}
function ariaInvalid(validationType) {
  return validationType === 'error' ? 'true' : undefined;
}
function classNames(...classes) {
  return classes.filter(Boolean).join(' ');
}
const DefaultPowerSelect = PowerSelectComponent;
const PowerSelectControl = setComponentTemplate(precompileTemplate("{{#let (if @powerSelectComponent @powerSelectComponent DefaultPowerSelect) as |PowerSelect|}}\n  <PowerSelect @afterOptionsComponent={{@afterOptionsComponent}} @allowClear={{@allowClear}} @animationEnabled={{@animationEnabled}} @ariaDescribedBy={{@ariaDescribedBy}} @ariaInvalid={{if @ariaInvalid @ariaInvalid (ariaInvalid @validationType)}} @ariaLabel={{if @ariaLabel @ariaLabel (unless @ariaLabelledBy @label)}} @ariaLabelledBy={{@ariaLabelledBy}} @beforeOptionsComponent={{@beforeOptionsComponent}} @buildSelection={{@buildSelection}} @calculatePosition={{@calculatePosition}} @closeOnSelect={{@closeOnSelect}} @defaultHighlighted={{@defaultHighlighted}} @destination={{@destination}} @destinationElement={{@destinationElement}} @disabled={{@disabled}} @dropdownClass={{@dropdownClass}} @ebdContentComponent={{@ebdContentComponent}} @ebdTriggerComponent={{@ebdTriggerComponent}} @eventType={{@eventType}} @extra={{@extra}} @groupComponent={{@groupComponent}} @highlightOnHover={{@highlightOnHover}} @horizontalPosition={{@horizontalPosition}} @initiallyOpened={{@initiallyOpened}} @loadingMessage={{@loadingMessage}} @matcher={{@matcher}} @matchTriggerWidth={{@matchTriggerWidth}} @multiple={{@multiple}} @noMatchesMessage={{@noMatchesMessage}} @noMatchesMessageComponent={{@noMatchesMessageComponent}} @onBlur={{@onBlur}} @onChange={{@onChange}} @onClose={{@onClose}} @onFocus={{@onFocus}} @onInput={{@onInput}} @onKeydown={{@onKeydown}} @onOpen={{@onOpen}} @options={{@options}} @optionsComponent={{@optionsComponent}} @placeholder={{@placeholder}} @placeholderComponent={{@placeholderComponent}} @preventScroll={{@preventScroll}} @registerAPI={{@registerAPI}} @renderInPlace={{@renderInPlace}} @resultCountMessage={{@resultCountMessage}} {{!-- Rendered as aria-required, which needs the string \"true\". --}} @required={{if @required \"true\"}} @rootEventType={{@rootEventType}} @scrollTo={{@scrollTo}} @search={{@search}} @searchEnabled={{@searchEnabled}} @searchFieldPosition={{@searchFieldPosition}} @searchField={{if (has-block) @searchField (if @searchField @searchField @optionLabelPath)}} @searchMessage={{@searchMessage}} @searchMessageComponent={{@searchMessageComponent}} @searchPlaceholder={{@searchPlaceholder}} @selected={{@value}} @selectedItemComponent={{@selectedItemComponent}} @tabindex={{@tabindex}} @title={{@title}} @triggerClass={{classNames SELECT_CLASS (sizeClass @size) @triggerClass (validationClass @validationType)}} @triggerComponent={{@triggerComponent}} @triggerId={{if @triggerId @triggerId @id}} @triggerRole={{@triggerRole}} @typeAheadOptionMatcher={{@typeAheadOptionMatcher}} @verticalPosition={{@verticalPosition}} ...attributes as |item select|>\n    {{#if (has-block)}}\n      {{yield item select}}\n    {{else}}\n      {{#if @optionLabelPath}}\n        {{!-- @glint-expect-error: type of the property is not known --}}\n        {{get item @optionLabelPath}}\n      {{else}}\n        {{!-- @glint-expect-error: options without a label path are rendered as is --}}\n        {{item}}\n      {{/if}}\n    {{/if}}\n  </PowerSelect>\n{{/let}}", {
  strictMode: true,
  scope: () => ({
    DefaultPowerSelect,
    ariaInvalid,
    classNames,
    SELECT_CLASS,
    sizeClass,
    validationClass,
    get
  })
}), templateOnly());

export { PowerSelectControl as default };
//# sourceMappingURL=power-select.js.map
