import { get } from '@ember/helper';
import { getConfig, macroCondition } from '@embroider/macros';
import PowerSelectComponent, {
  type PowerSelectArgs,
  type PowerSelectSignature,
} from 'ember-power-select/components/power-select';
import type { TOC } from '@ember/component/template-only';
import type { ComponentLike } from '@glint/template';

// Must match the arguments passed to `<PowerSelect>` below. `@selected` is
// missing on purpose: it is set from `@value`, which Ember Bootstrap provides.
type ForwardedArgs =
  | 'afterOptionsComponent'
  | 'allowClear'
  | 'animationEnabled'
  | 'ariaDescribedBy'
  | 'ariaInvalid'
  | 'ariaLabel'
  | 'ariaLabelledBy'
  | 'beforeOptionsComponent'
  | 'buildSelection'
  | 'calculatePosition'
  | 'closeOnSelect'
  | 'defaultHighlighted'
  | 'destination'
  | 'destinationElement'
  | 'disabled'
  | 'dropdownClass'
  | 'ebdContentComponent'
  | 'ebdTriggerComponent'
  | 'eventType'
  | 'extra'
  | 'groupComponent'
  | 'highlightOnHover'
  | 'horizontalPosition'
  | 'initiallyOpened'
  | 'loadingMessage'
  | 'matcher'
  | 'matchTriggerWidth'
  | 'multiple'
  | 'noMatchesMessage'
  | 'noMatchesMessageComponent'
  | 'onBlur'
  | 'onChange'
  | 'onClose'
  | 'onFocus'
  | 'onInput'
  | 'onKeydown'
  | 'onOpen'
  | 'options'
  | 'optionsComponent'
  | 'placeholder'
  | 'placeholderComponent'
  | 'preventScroll'
  | 'registerAPI'
  | 'renderInPlace'
  | 'resultCountMessage'
  | 'rootEventType'
  | 'scrollTo'
  | 'search'
  | 'searchEnabled'
  | 'searchFieldPosition'
  | 'searchField'
  | 'searchMessage'
  | 'searchMessageComponent'
  | 'searchPlaceholder'
  | 'selectedItemComponent'
  | 'tabindex'
  | 'title'
  | 'triggerClass'
  | 'triggerComponent'
  | 'triggerId'
  | 'triggerRole'
  | 'typeAheadOptionMatcher'
  | 'verticalPosition';

export interface PowerSelectControlSignature<
  T = unknown,
  IsMultiple extends boolean = false,
  TExtra = undefined,
> {
  Element: PowerSelectSignature<T, IsMultiple, TExtra>['Element'];
  Args: Pick<PowerSelectArgs<T, IsMultiple, TExtra>, ForwardedArgs> & {
    id?: string;
    label?: string;
    optionLabelPath?: string;
    powerSelectComponent?: ComponentLike<
      PowerSelectSignature<T, IsMultiple, TExtra>
    >;
    required?: boolean;
    size?: 'sm' | 'lg';
    validationType?: 'error' | 'success' | 'warning' | null;
    value?: PowerSelectArgs<T, IsMultiple, TExtra>['selected'];
  };
  Blocks: PowerSelectSignature<T, IsMultiple, TExtra>['Blocks'];
}

// A template-only component can not be generic. The template is checked against
// this widest signature. The generic one is restored on the default export.
type AnySignature = PowerSelectControlSignature<unknown, boolean, unknown>;

// Follows the Bootstrap version Ember Bootstrap is configured for.
const SELECT_CLASS = macroCondition(
  getConfig<{ isBS4?: boolean } | undefined>('ember-bootstrap')?.isBS4 ?? false,
)
  ? 'custom-select'
  : 'form-select';

// Same classes as set by the controls of Ember Bootstrap.
function validationClass(validationType?: string | null): string | undefined {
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

function sizeClass(size?: 'sm' | 'lg'): string | undefined {
  return size === 'sm' || size === 'lg' ? `${SELECT_CLASS}-${size}` : undefined;
}

function ariaInvalid(validationType?: string | null): string | undefined {
  return validationType === 'error' ? 'true' : undefined;
}

function classNames(...classes: (string | undefined)[]): string {
  return classes.filter(Boolean).join(' ');
}

const DefaultPowerSelect = PowerSelectComponent as unknown as ComponentLike<
  PowerSelectSignature<unknown, boolean, unknown>
>;

const PowerSelectControl: TOC<AnySignature> = <template>
  {{#let
    (if @powerSelectComponent @powerSelectComponent DefaultPowerSelect)
    as |PowerSelect|
  }}
    <PowerSelect
      @afterOptionsComponent={{@afterOptionsComponent}}
      @allowClear={{@allowClear}}
      @animationEnabled={{@animationEnabled}}
      @ariaDescribedBy={{@ariaDescribedBy}}
      @ariaInvalid={{if
        @ariaInvalid
        @ariaInvalid
        (ariaInvalid @validationType)
      }}
      @ariaLabel={{if @ariaLabel @ariaLabel (unless @ariaLabelledBy @label)}}
      @ariaLabelledBy={{@ariaLabelledBy}}
      @beforeOptionsComponent={{@beforeOptionsComponent}}
      @buildSelection={{@buildSelection}}
      @calculatePosition={{@calculatePosition}}
      @closeOnSelect={{@closeOnSelect}}
      @defaultHighlighted={{@defaultHighlighted}}
      @destination={{@destination}}
      @destinationElement={{@destinationElement}}
      @disabled={{@disabled}}
      @dropdownClass={{@dropdownClass}}
      @ebdContentComponent={{@ebdContentComponent}}
      @ebdTriggerComponent={{@ebdTriggerComponent}}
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
      @noMatchesMessageComponent={{@noMatchesMessageComponent}}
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
      @resultCountMessage={{@resultCountMessage}}
      {{! Rendered as aria-required, which needs the string "true". }}
      @required={{if @required "true"}}
      @rootEventType={{@rootEventType}}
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
      @searchMessageComponent={{@searchMessageComponent}}
      @searchPlaceholder={{@searchPlaceholder}}
      @selected={{@value}}
      @selectedItemComponent={{@selectedItemComponent}}
      @tabindex={{@tabindex}}
      @title={{@title}}
      @triggerClass={{classNames
        SELECT_CLASS
        (sizeClass @size)
        @triggerClass
        (validationClass @validationType)
      }}
      @triggerComponent={{@triggerComponent}}
      @triggerId={{if @triggerId @triggerId @id}}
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
          {{! @glint-expect-error: type of the property is not known }}
          {{get item @optionLabelPath}}
        {{else}}
          {{! @glint-expect-error: options without a label path are rendered as is }}
          {{item}}
        {{/if}}
      {{/if}}
    </PowerSelect>
  {{/let}}
</template>;

export default PowerSelectControl as unknown as abstract new <
  T,
  IsMultiple extends boolean = false,
  TExtra = undefined,
>() => InstanceType<
  ComponentLike<PowerSelectControlSignature<T, IsMultiple, TExtra>>
>;
