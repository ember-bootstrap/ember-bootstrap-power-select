// Local stand-in: ember-bootstrap does not publish types for BsForm.
// Covers only what the tests and demo app use. Remove once upstream ships types.
declare module 'ember-bootstrap/components/bs-form' {
  import Component from '@glimmer/component';
  import type { ComponentLike } from '@glint/template';
  import type { PowerSelectControlSignature } from '#src/components/bs-form/element/control/power-select.gts';

  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  type ControlSignature = PowerSelectControlSignature<any, boolean, any>;

  // BsForm pre-binds value, onChange etc., so every argument is optional.
  type BoundControl = ComponentLike<{
    Element: ControlSignature['Element'];
    Args: Partial<ControlSignature['Args']>;
    Blocks: ControlSignature['Blocks'];
  }>;

  interface ElementSignature {
    Element: HTMLDivElement;
    Args: {
      controlComponent?: ComponentLike<ControlSignature>;
      controlType?: string;
      customError?: string;
      customWarning?: string;
      label?: string;
      optionLabelPath?: string;
      options?: readonly unknown[];
      property?: string;
      required?: boolean;
      size?: 'sm' | 'lg';
    };
    Blocks: {
      default: [
        {
          control: BoundControl;
          id: string;
          setValue: (value: unknown) => void;
          validation?: string;
          value: unknown;
        },
      ];
    };
  }

  export interface BsFormSignature {
    Element: HTMLFormElement;
    Args: { disabled?: boolean; model?: object; readonly?: boolean };
    Blocks: { default: [{ element: ComponentLike<ElementSignature> }] };
  }

  export default class BsForm extends Component<BsFormSignature> {}
}
