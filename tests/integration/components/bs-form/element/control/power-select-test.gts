import { module, test } from 'qunit';
import { setupRenderingTest } from 'ember-qunit';
import {
  render,
  click,
  find,
  findAll,
  triggerKeyEvent,
  type TestContext,
  triggerEvent,
} from '@ember/test-helpers';
import BsForm from 'ember-bootstrap/components/bs-form';
import { clickTrigger } from 'ember-power-select/test-support/helpers';
import type { PowerSelectSignature } from 'ember-power-select/components/power-select';
import type { PowerSelectNoMatchesMessageSignature } from 'ember-power-select/components/power-select/no-matches-message';
import type { PowerSelectSearchMessageSignature } from 'ember-power-select/components/power-select/search-message';
import type { BasicDropdownContentSignature } from 'ember-basic-dropdown/components/basic-dropdown-content';
import type { BasicDropdownTriggerSignature } from 'ember-basic-dropdown/components/basic-dropdown-trigger';
import type { TOC } from '@ember/component/template-only';
import { PowerSelectControl } from '#src/index.ts';

interface Context extends TestContext {
  model: { prop: unknown };
  onKeydown: (select: unknown, event: KeyboardEvent) => boolean;
  options: unknown[];
  typeAheadOptionMatcher: (option: string | undefined, term: string) => number;
}

const noop = () => {};

const toText = (value: unknown) => String(value);

const CustomPowerSelect: TOC<PowerSelectSignature<unknown, boolean, unknown>> =
  <template>
    <div data-test-custom class={{@triggerClass}} ...attributes>
      {{toText @selected}}
    </div>
  </template>;

const CustomDropdownTrigger: TOC<BasicDropdownTriggerSignature> = <template>
  <div data-test-custom-trigger ...attributes>{{yield}}</div>
</template>;

const CustomDropdownContent: TOC<BasicDropdownContentSignature> = <template>
  <div data-test-custom-content ...attributes>{{yield}}</div>
</template>;

const CustomSearchMessage: TOC<PowerSelectSearchMessageSignature> = <template>
  <ul data-test-custom-search-message ...attributes><li
    >{{@searchMessage}}</li></ul>
</template>;

const CustomNoMatchesMessage: TOC<PowerSelectNoMatchesMessageSignature> =
  <template>
    <ul data-test-custom-no-matches-message ...attributes><li
      >{{@noMatchesMessage}}</li></ul>
  </template>;

// Set by the Bootstrap 4 scenario in .try.mjs. Not read from the config of Ember
// Bootstrap on purpose, as the tests should notice if the control can't read it.
const selectClass =
  import.meta.env.BOOTSTRAPVERSION === '4' ? 'custom-select' : 'form-select';

module(
  'Integration | Component | bs form/element/control/power select',
  function (hooks) {
    setupRenderingTest(hooks);

    hooks.beforeEach(function (this: Context) {
      this.set('model', {
        prop: 'foo',
      });
      this.set('options', ['foo', 'bar']);
    });

    test('it renders as blockless element', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').exists({ count: 1 });
      assert.dom('.ember-power-select-selected-item').hasText('foo');
      await clickTrigger();
      assert.dom('.ember-power-select-option').exists({ count: 2 });
      assert.dom(findAll('.ember-power-select-option')[0]).hasText('foo');
      assert.dom(findAll('.ember-power-select-option')[1]).hasText('bar');
      await click(findAll('.ember-power-select-option')[1]!);
      assert.strictEqual(this.model.prop, 'bar');
    });

    test('it renders as blockless control component', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              {{el.control}}
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').exists({ count: 1 });
      assert.dom('.ember-power-select-selected-item').hasText('foo');
      await clickTrigger();
      assert.dom('.ember-power-select-option').exists({ count: 2 });
      assert.dom(findAll('.ember-power-select-option')[0]).hasText('foo');
      assert.dom(findAll('.ember-power-select-option')[1]).hasText('bar');
      await click(findAll('.ember-power-select-option')[1]!);
      assert.strictEqual(this.model.prop, 'bar');
    });

    test('it renders as block control component', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control as |val|>
                {{val}}
              </el.control>
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').exists({ count: 1 });
      assert.dom('.ember-power-select-selected-item').hasText('foo');
      await clickTrigger();
      assert.dom('.ember-power-select-option').exists({ count: 2 });
      assert.dom(findAll('.ember-power-select-option')[0]).hasText('foo');
      assert.dom(findAll('.ember-power-select-option')[1]).hasText('bar');
      await click(findAll('.ember-power-select-option')[1]!);
      assert.strictEqual(this.model.prop, 'bar');
    });

    test('it support @controlType syntax', async function (this: Context, assert) {
      const self = this;
      this.owner.register(
        'component:bs-form/element/control/power-select',
        PowerSelectControl,
      );
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlType="power-select"
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').exists({ count: 1 });
      assert.dom('.ember-power-select-selected-item').hasText('foo');
      await clickTrigger();
      assert.dom('.ember-power-select-option').exists({ count: 2 });
      assert.dom(findAll('.ember-power-select-option')[0]).hasText('foo');
      assert.dom(findAll('.ember-power-select-option')[1]).hasText('bar');
      await click(findAll('.ember-power-select-option')[1]!);
      assert.strictEqual(this.model.prop, 'bar');
    });

    test('it can disable select', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @disabled={{true}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.ok(
        find('.ember-power-select-trigger')!.getAttribute('aria-disabled'),
      );
    });

    test('it can disable select in block mode', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @disabled={{true}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control as |val|>
                {{val}}
              </el.control>
            </form.element>
          </BsForm>
        </template>,
      );
      assert.ok(
        find('.ember-power-select-trigger')!.getAttribute('aria-disabled'),
      );
    });

    test('it can render array of objects with objectLabelPath', async function (this: Context, assert) {
      const self = this;
      this.set(
        'options',
        this.options.map((title) => ({ title })),
      );
      this.set('model', {
        prop: this.options[0],
      });
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              @optionLabelPath="title"
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').exists({ count: 1 });
      assert.dom('.ember-power-select-selected-item').hasText('foo');
      await clickTrigger();
      assert.dom('.ember-power-select-option').exists({ count: 2 });
      assert.dom(findAll('.ember-power-select-option')[0]).hasText('foo');
      assert.dom(findAll('.ember-power-select-option')[1]).hasText('bar');
      await click(findAll('.ember-power-select-option')[1]!);
      assert.strictEqual(this.model.prop, this.options[1]);
    });

    test('it passes power-select options', async function (this: Context, assert) {
      const self = this;
      let lastKeyPress: number | null = null;
      this.set('onKeydown', function (_select: unknown, event: KeyboardEvent) {
        lastKeyPress = event.keyCode;
        return true;
      });
      await render(
        <template>
          <BsForm as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop2"
              @options={{self.options}}
              as |el|
            >
              <el.control
                @onKeydown={{self.onKeydown}}
                @placeholder="something"
                @searchEnabled={{false}}
                @triggerClass="form-control"
              />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.form-control').exists();
      assert.dom('.ember-power-select-placeholder').hasText('something');
      await triggerKeyEvent('.form-control', 'keydown', 'X');
      assert.strictEqual(lastKeyPress, 88);
      await clickTrigger();
      assert.dom('.ember-power-select-search-input').doesNotExist();
    });

    test('it passes @typeAheadOptionMatcher to power-select', async function (this: Context, assert) {
      const self = this;
      // Matches on the last character, which the default matcher does not do.
      this.set('typeAheadOptionMatcher', (option: string, term: string) =>
        option.endsWith(term.toLowerCase()) ? 0 : -1,
      );
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control
                @typeAheadOptionMatcher={{self.typeAheadOptionMatcher}}
              />
            </form.element>
          </BsForm>
        </template>,
      );
      await triggerKeyEvent('.ember-power-select-trigger', 'keydown', 'R');
      assert.strictEqual(this.model.prop, 'bar');
    });

    test('it passes HTML attributes', async function (this: Context, assert) {
      // HTML attributes are not applied to any element if `renderInPlace` is `false`
      await render(
        <template>
          <BsForm as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              as |el|
            >
              <el.control @renderInPlace={{true}} data-test-foo />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('[data-test-foo]').exists();
    });

    test('it uses the id referenced by the label', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @label="My label"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      const id = find('label')!.getAttribute('for')!;
      assert.ok(id);
      assert.dom('.ember-power-select-trigger').hasAttribute('id', id);
    });

    test('it prefers @triggerId over the id of the form element', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @label="My label"
              @options={{self.options}}
              as |el|
            >
              <el.control @triggerId="custom" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAttribute('id', 'custom');
    });

    test('it uses @label as accessible name', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @label="My label"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAria('label', 'My label');
    });

    test('it prefers @ariaLabel over @label', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @label="My label"
              @options={{self.options}}
              as |el|
            >
              <el.control @ariaLabel="Custom" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAria('label', 'Custom');
    });

    test('it does not use @label as accessible name if @ariaLabelledBy is set', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @label="My label"
              @options={{self.options}}
              as |el|
            >
              <el.control @ariaLabelledBy="custom" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAria('labelledby', 'custom');
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('label');
    });

    test('it does not set a validation state by default', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').doesNotHaveClass('is-invalid');
      assert.dom('.ember-power-select-trigger').doesNotHaveClass('is-valid');
      assert.dom('.ember-power-select-trigger').doesNotHaveClass('is-warning');
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('invalid');
    });

    test('it reflects an error', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @customError="broken"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass('is-invalid');
      assert.dom('.ember-power-select-trigger').hasAria('invalid', 'true');
    });

    test('it reflects a warning', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @customWarning="careful"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass('is-warning');
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('invalid');
    });

    test('it reflects a successful validation', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <PowerSelectControl
            @value="foo"
            @options={{self.options}}
            @onChange={{noop}}
            @validationType="success"
          />
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass('is-valid');
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('invalid');
    });

    test('it keeps @triggerClass if there is an error', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @customError="broken"
              @options={{self.options}}
              as |el|
            >
              <el.control @triggerClass="custom" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass('custom');
      assert.dom('.ember-power-select-trigger').hasClass('is-invalid');
    });

    test('it prefers @ariaInvalid over the validation state', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @customError="broken"
              @options={{self.options}}
              as |el|
            >
              <el.control @ariaInvalid="false" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAria('invalid', 'false');
    });

    test('it has the class of a Bootstrap select', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass(selectClass);
    });

    test('it keeps the class of a Bootstrap select if @triggerClass is set', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @triggerClass="custom" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass(selectClass);
      assert.dom('.ember-power-select-trigger').hasClass('custom');
    });

    test('it does not set a size by default', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert
        .dom('.ember-power-select-trigger')
        .doesNotHaveClass(`${selectClass}-sm`);
      assert
        .dom('.ember-power-select-trigger')
        .doesNotHaveClass(`${selectClass}-lg`);
    });

    test('it supports small size', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @size="sm"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass(`${selectClass}-sm`);
    });

    test('it supports large size', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @size="lg"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasClass(`${selectClass}-lg`);
    });

    test('it supports @title', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @title="Select an option" />
            </form.element>
          </BsForm>
        </template>,
      );
      assert
        .dom('.ember-power-select-trigger')
        .hasAttribute('title', 'Select an option');
    });

    test('it renders @powerSelectComponent instead of the default one', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control
                @powerSelectComponent={{CustomPowerSelect}}
                @triggerClass="custom"
              />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').doesNotExist();
      assert.dom('[data-test-custom]').exists({ count: 1 });
      assert.dom('[data-test-custom]').hasText('foo');
      assert.dom('[data-test-custom]').hasClass('custom');
    });

    test('it is not marked as required by default', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('required');
    });

    test('it is marked as required', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @required={{true}}
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').hasAria('required', 'true');
    });

    test('it is not marked as required if @required is false', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @required={{false}}
              @options={{self.options}}
            />
          </BsForm>
        </template>,
      );
      assert.dom('.ember-power-select-trigger').doesNotHaveAria('required');
    });

    test('it supports @destinationElement', async function (this: Context, assert) {
      const self = this;
      const destinationElement = document.createElement('div');
      document.querySelector('#ember-testing')!.append(destinationElement);
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @destinationElement={{destinationElement}} />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      assert
        .dom('.ember-power-select-option', destinationElement)
        .exists({ count: 2 });
    });

    test('it supports @ebdTriggerComponent', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @ebdTriggerComponent={{CustomDropdownTrigger}} />
            </form.element>
          </BsForm>
        </template>,
      );
      assert.dom('[data-test-custom-trigger]').hasText('foo');
    });

    test('it supports @ebdContentComponent', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @ebdContentComponent={{CustomDropdownContent}} />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      assert
        .dom('[data-test-custom-content] .ember-power-select-option')
        .exists({ count: 2 });
    });

    test('it supports @resultCountMessage', async function (this: Context, assert) {
      const self = this;
      const resultCountMessage = (count: number) => `${count} Ergebnisse`;
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @resultCountMessage={{resultCountMessage}} />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      assert
        .dom('.ember-power-select-dropdown [role="status"]')
        .hasText('2 Ergebnisse');
    });

    test('it supports @rootEventType', async function (this: Context, assert) {
      const self = this;
      await render(
        <template>
          <button type="button" data-test-outside>Outside</button>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control @rootEventType="click" />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      await triggerEvent('[data-test-outside]', 'mousedown');
      assert
        .dom('.ember-power-select-dropdown')
        .exists('stays open on mousedown, which is the default event');
      await click('[data-test-outside]');
      assert.dom('.ember-power-select-dropdown').doesNotExist();
    });

    test('it supports @searchMessageComponent', async function (this: Context, assert) {
      const self = this;
      this.set('options', []);
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control
                @search={{noop}}
                @searchMessage="Type something"
                @searchMessageComponent={{CustomSearchMessage}}
              />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      assert.dom('[data-test-custom-search-message]').hasText('Type something');
    });

    test('it supports @noMatchesMessageComponent', async function (this: Context, assert) {
      const self = this;
      this.set('options', []);
      await render(
        <template>
          <BsForm @model={{self.model}} as |form|>
            <form.element
              @controlComponent={{PowerSelectControl}}
              @property="prop"
              @options={{self.options}}
              as |el|
            >
              <el.control
                @noMatchesMessage="Nothing found"
                @noMatchesMessageComponent={{CustomNoMatchesMessage}}
              />
            </form.element>
          </BsForm>
        </template>,
      );
      await clickTrigger();
      assert
        .dom('[data-test-custom-no-matches-message]')
        .hasText('Nothing found');
    });
  },
);
