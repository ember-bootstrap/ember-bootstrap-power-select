import { get } from '@ember/helper';
import PowerSelectComponent from 'ember-power-select/components/power-select';

const PowerSelectControl = <template>
  {{#let
    (if @powerSelectComponent @powerSelectComponent PowerSelectComponent)
    as |PowerSelect|
  }}
    <PowerSelect
      @afterOptionsComponent={{@afterOptionsComponent}}
      @allowClear={{@allowClear}}
      @animationEnabled={{@animationEnabled}}
      @ariaDescribedBy={{@ariaDescribedBy}}
      @ariaInvalid={{@ariaInvalid}}
      @ariaLabel={{@ariaLabel}}
      @ariaLabelledBy={{@ariaLabelledBy}}
      @beforeOptionsComponent={{@beforeOptionsComponent}}
      @buildSelection={{@buildSelection}}
      @calculatePosition={{@calculatePosition}}
      @class={{@class}}
      @closeOnSelect={{@closeOnSelect}}
      @defaultHighlighted={{@defaultHighlighted}}
      @destination={{@destination}}
      @disabled={{@disabled}}
      @dropdownClass={{@dropdownClass}}
      @eventType={{@eventType}}
      @extra={{@extra}}
      @groupComponent={{@groupComponent}}
      @highlightOnHover={{@highlightOnHover}}
      @horizontalPosition={{@horizontalPosition}}
      @initiallyOpened={{@initiallyOpened}}
      @loadingMessage={{@loadingMessage}}
      @matcher={{@matcher}}
      @matchTriggerWidth={{@matchTriggerWidth}}
      @multiple={{@multiple}}
      @noMatchesMessage={{@noMatchesMessage}}
      @onBlur={{@onBlur}}
      @onChange={{@onChange}}
      @onClose={{@onClose}}
      @onFocus={{@onFocus}}
      @onInput={{@onInput}}
      @onKeydown={{@onKeydown}}
      @onOpen={{@onOpen}}
      @options={{@options}}
      @optionsComponent={{@optionsComponent}}
      @placeholder={{@placeholder}}
      @placeholderComponent={{@placeholderComponent}}
      @preventScroll={{@preventScroll}}
      @registerAPI={{@registerAPI}}
      @renderInPlace={{@renderInPlace}}
      @scrollTo={{@scrollTo}}
      @search={{@search}}
      @searchEnabled={{@searchEnabled}}
      @searchFieldPosition={{@searchFieldPosition}}
      @searchField={{if
        (has-block)
        @searchField
        (if @searchField @searchField @optionLabelPath)
      }}
      @searchMessage={{@searchMessage}}
      @searchPlaceholder={{@searchPlaceholder}}
      @selected={{@value}}
      @selectedItemComponent={{@selectedItemComponent}}
      @tabindex={{@tabindex}}
      @triggerClass={{@triggerClass}}
      @triggerComponent={{@triggerComponent}}
      @triggerId={{@triggerId}}
      @triggerRole={{@triggerRole}}
      @typeAheadOptionMatcher={{@typeAheadOptionMatcher}}
      @verticalPosition={{@verticalPosition}}
      ...attributes
      as |item select|
    >
      {{#if (has-block)}}
        {{yield item select}}
      {{else}}
        {{#if @optionLabelPath}}
          {{get item @optionLabelPath}}
        {{else}}
          {{item}}
        {{/if}}
      {{/if}}
    </PowerSelect>
  {{/let}}
</template>;

export default PowerSelectControl;
