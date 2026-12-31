import { type PowerSelectArgs, type PowerSelectSignature } from 'ember-power-select/components/power-select';
import type { ComponentLike } from '@glint/template';
type ForwardedArgs = 'afterOptionsComponent' | 'allowClear' | 'animationEnabled' | 'ariaDescribedBy' | 'ariaInvalid' | 'ariaLabel' | 'ariaLabelledBy' | 'beforeOptionsComponent' | 'buildSelection' | 'calculatePosition' | 'closeOnSelect' | 'defaultHighlighted' | 'destination' | 'destinationElement' | 'disabled' | 'dropdownClass' | 'ebdContentComponent' | 'ebdTriggerComponent' | 'eventType' | 'extra' | 'groupComponent' | 'highlightOnHover' | 'horizontalPosition' | 'initiallyOpened' | 'loadingMessage' | 'matcher' | 'matchTriggerWidth' | 'multiple' | 'noMatchesMessage' | 'noMatchesMessageComponent' | 'onBlur' | 'onChange' | 'onClose' | 'onFocus' | 'onInput' | 'onKeydown' | 'onOpen' | 'options' | 'optionsComponent' | 'placeholder' | 'placeholderComponent' | 'preventScroll' | 'registerAPI' | 'renderInPlace' | 'resultCountMessage' | 'rootEventType' | 'scrollTo' | 'search' | 'searchEnabled' | 'searchFieldPosition' | 'searchField' | 'searchMessage' | 'searchMessageComponent' | 'searchPlaceholder' | 'selectedItemComponent' | 'tabindex' | 'title' | 'triggerClass' | 'triggerComponent' | 'triggerId' | 'triggerRole' | 'typeAheadOptionMatcher' | 'verticalPosition';
export interface PowerSelectControlSignature<T = unknown, IsMultiple extends boolean = false, TExtra = undefined> {
    Element: PowerSelectSignature<T, IsMultiple, TExtra>['Element'];
    Args: Pick<PowerSelectArgs<T, IsMultiple, TExtra>, ForwardedArgs> & {
        id?: string;
        label?: string;
        optionLabelPath?: string;
        powerSelectComponent?: ComponentLike<PowerSelectSignature<T, IsMultiple, TExtra>>;
        required?: boolean;
        size?: 'sm' | 'lg';
        validationType?: 'error' | 'success' | 'warning' | null;
        value?: PowerSelectArgs<T, IsMultiple, TExtra>['selected'];
    };
    Blocks: PowerSelectSignature<T, IsMultiple, TExtra>['Blocks'];
}
declare const _default: abstract new <T, IsMultiple extends boolean = false, TExtra = undefined>() => InstanceType<ComponentLike<PowerSelectControlSignature<T, IsMultiple, TExtra>>>;
export default _default;
//# sourceMappingURL=power-select.d.ts.map