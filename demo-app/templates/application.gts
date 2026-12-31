import Component from '@glimmer/component';
import { tracked } from '@glimmer/tracking';
import pageTitle from 'ember-page-title/helpers/page-title';
import BsForm from 'ember-bootstrap/components/bs-form';
import BasicDropdownWormhole from 'ember-basic-dropdown/components/basic-dropdown-wormhole';
import { PowerSelectControl } from '#src/index.ts';

const join = (values: string[] | undefined) => values?.join(', ');

interface PojoOption {
  title: string;
}

export default class Application extends Component {
  options = ['foo', 'bar'];
  optionsPojo: PojoOption[] = [{ title: 'foo' }, { title: 'bar' }];

  @tracked foo: string | undefined;
  @tracked bar: string | undefined;
  @tracked baz: string | undefined;
  @tracked qux: PojoOption | undefined;
  @tracked fooMulti: string[] | undefined;
  @tracked barMulti: string[] | undefined;
  @tracked bazMulti: string[] | undefined;
  @tracked quxMulti: PojoOption[] | undefined;

  get quxMultiTitles() {
    return this.quxMulti?.map(({ title }) => title);
  }

  <template>
    {{pageTitle "Demo App"}}

    <h2>Ember Bootstrap Power Select</h2>

    <BsForm @model={{this}} as |form|>
      <fieldset>
        <legend>
          Power Select
        </legend>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="foo"
          @label="foo"
          @options={{this.options}}
          as |el|
        >
          <el.control
            @placeholder="Select an option"
            @searchEnabled={{false}}
            @searchPlaceholder="Type your name"
          />
        </form.element>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="bar"
          @label="bar"
          @options={{this.options}}
          as |el|
        >
          <el.control as |item|>
            {{item}}
          </el.control>
        </form.element>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="baz"
          @label="baz"
          @options={{this.options}}
        />
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="qux"
          @label="qux"
          @options={{this.optionsPojo}}
          @optionLabelPath="title"
        />
      </fieldset>

      <fieldset>
        <legend>
          Power Select Multiple
        </legend>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="fooMulti"
          @label="foo"
          @options={{this.options}}
          as |el|
        >
          <el.control
            @multiple={{true}}
            @placeholder="Select an option"
            @searchEnabled={{false}}
            @searchPlaceholder="Type your name"
          />
        </form.element>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="barMulti"
          @label="bar"
          @options={{this.options}}
          as |el|
        >
          <el.control @multiple={{true}} as |item|>
            {{item}}
          </el.control>
        </form.element>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="bazMulti"
          @label="baz"
          @options={{this.options}}
          as |el|
        >
          <el.control @multiple={{true}} />
        </form.element>
        <form.element
          @controlComponent={{PowerSelectControl}}
          @property="quxMulti"
          @label="qux"
          @options={{this.optionsPojo}}
          @optionLabelPath="title"
          as |el|
        >
          <el.control @multiple={{true}} />
        </form.element>
      </fieldset>
    </BsForm>

    <h3>Power Select Values</h3>
    <p><strong>foo: </strong>{{this.foo}}</p>
    <p><strong>bar: </strong>{{this.bar}}</p>
    <p><strong>baz: </strong>{{this.baz}}</p>
    <p><strong>qux: </strong>{{this.qux.title}}</p>

    <h3>Power Select Multiple Values</h3>
    <p><strong>foo: </strong>{{join this.fooMulti}}</p>
    <p><strong>bar: </strong>{{join this.barMulti}}</p>
    <p><strong>baz: </strong>{{join this.bazMulti}}</p>
    <p><strong>qux: </strong>{{join this.quxMultiTitles}}</p>

    <BasicDropdownWormhole />
  </template>
}
