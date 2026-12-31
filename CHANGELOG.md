# Changelog

## Release (2026-12-31)

* ember-bootstrap-power-select 8.0.0 (major)

#### :boom: Breaking Change
* `ember-bootstrap-power-select`
  * [#591](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/591) Drop support for Ember Bootstrap < 6 ([@jelhan](https://github.com/jelhan))
  * [#588](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/588) Use custom-select class with Bootstrap 4 ([@jelhan](https://github.com/jelhan))
  * [#586](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/586) Set form-select class on trigger ([@jelhan](https://github.com/jelhan))
  * [#585](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/585) Reflect validation state on trigger element by setting appropriate CSS classes and ARIA attributes  ([@jelhan](https://github.com/jelhan))
  * [#583](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/583) Use id of form element for trigger ([@jelhan](https://github.com/jelhan))
  * [#575](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/575) Drop support for Ember Power Select < 9 ([@jelhan](https://github.com/jelhan))
  * [#563](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/563) Migrate to v2 addon ([@jelhan](https://github.com/jelhan))

#### :rocket: Enhancement
* `ember-bootstrap-power-select`
  * [#597](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/597) Support @rootEventType argument ([@jelhan](https://github.com/jelhan))
  * [#596](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/596) Support @resultCountMessage argument ([@jelhan](https://github.com/jelhan))
  * [#595](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/595) Support @destinationElement argument ([@jelhan](https://github.com/jelhan))
  * [#594](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/594) Support @title argument ([@jelhan](https://github.com/jelhan))
  * [#593](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/593) Support @ebdContentComponent, @ebdTriggerComponent, @noMatchesMessageComponent and @searchMessageComponent ([@jelhan](https://github.com/jelhan))
  * [#592](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/592) Support @required argument ([@jelhan](https://github.com/jelhan))
  * [#587](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/587) Support @size argument ([@jelhan](https://github.com/jelhan))
  * [#584](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/584) Use label of form element as fallback for accessible name ([@jelhan](https://github.com/jelhan))
  * [#577](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/577) Convert addon, tests and demo app to TypeScript ([@jelhan](https://github.com/jelhan))
  * [#570](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/570) Support @typeAheadOptionMatcher argument ([@jelhan](https://github.com/jelhan))

#### :bug: Bug Fix
* `ember-bootstrap-power-select`
  * [#573](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/573) Drop unused `@class` argument ([@jelhan](https://github.com/jelhan))

#### :memo: Documentation
* `ember-bootstrap-power-select`
  * [#568](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/568) Fix @optionLabelPath argument name in README ([@jelhan](https://github.com/jelhan))
  * [#567](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/567) Remove dropped PowerSelectMultipleControl from README ([@jelhan](https://github.com/jelhan))

#### :house: Internal
* `ember-bootstrap-power-select`
  * [#590](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/590) Add test for @powerSelectComponent argument ([@jelhan](https://github.com/jelhan))
  * [#566](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/566) Manage Node version through .node-version file ([@jelhan](https://github.com/jelhan))
  * [#564](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/564) Convert component and tests to template tags ([@jelhan](https://github.com/jelhan))

#### Committers: 1
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## Release (2026-12-29)

* ember-bootstrap-power-select 7.0.1 (patch)

#### :bug: Bug Fix
* `ember-bootstrap-power-select`
  * [#560](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/560) Remove usage of undeclared `ensure-safe-component` helper ([@jelhan](https://github.com/jelhan))

#### Committers: 1
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## Release (2026-10-03)

* ember-bootstrap-power-select 7.0.0 (major)

#### :boom: Breaking Change
* `ember-bootstrap-power-select`
  * [#512](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/512) drop support for PowerSelectMultipleControl component ([@jelhan](https://github.com/jelhan))
  * [#509](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/509) drop support for Node 20 and other EOL versions ([@jelhan](https://github.com/jelhan))
  * [#506](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/506) drop support for Ember Power Select < 8.11 ([@jelhan](https://github.com/jelhan))
  * [#504](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/504) drop support for Ember < 4.12 ([@jelhan](https://github.com/jelhan))

#### :rocket: Enhancement
* `ember-bootstrap-power-select`
  * [#516](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/516) support Ember Power Select v9 ([@jelhan](https://github.com/jelhan))
  * [#477](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/477) Drop blueprints to prepare for v2 addon migration ([@jelhan](https://github.com/jelhan))

#### :house: Internal
* `ember-bootstrap-power-select`
  * [#475](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/475) upgrade with Ember CLI v6.12 blueprints ([@jelhan](https://github.com/jelhan))

#### Committers: 1
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## Release (2026-09-26)

* ember-bootstrap-power-select 6.2.0 (minor)

#### :rocket: Enhancement
* `ember-bootstrap-power-select`
  * [#471](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/471) support multiple argument introduced in Ember Power Select 8.11 ([@jelhan](https://github.com/jelhan))

#### :house: Internal
* `ember-bootstrap-power-select`
  * [#470](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/470) Disable tests for Ember >= 7 temporarily ([@jelhan](https://github.com/jelhan))
  * [#468](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/468) Skip autogenerated changelog file for Prettier ([@jelhan](https://github.com/jelhan))

#### Committers: 1
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## Release (2026-03-06)

* ember-bootstrap-power-select 6.1.0 (minor)

#### :rocket: Enhancement
* `ember-bootstrap-power-select`
  * [#430](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/430) Support Embroider optimized ([@jelhan](https://github.com/jelhan))

#### :house: Internal
* `ember-bootstrap-power-select`
  * [#455](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/455) clean-up release-it which was replaced by release-plan ([@jelhan](https://github.com/jelhan))
  * [#452](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/452) setup release-plan ([@jelhan](https://github.com/jelhan))
  * [#437](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/437) @ember/test-waiters v4 does not support Ember 3.28 breaking lockfile maintenance ([@jelhan](https://github.com/jelhan))
  * [#434](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/434) ensure test coverage with Ember v3.28 and v4.12 ([@jelhan](https://github.com/jelhan))

#### Committers: 1
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## v6.0.0 (2025-09-25)

#### :boom: Breaking Change

- [#422](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/422) drop support for Ember classic (pre Octane) ([@jelhan](https://github.com/jelhan))
- [#395](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/395) drop support for Node < 20 ([@jelhan](https://github.com/jelhan))

#### :rocket: Enhancement

- [#392](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/392) Adds support for @searchFieldPosition argument introduced in Ember Power Select v8.6.2
- [#393](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/393) drop rsvp and fs-extra dependencies ([@craigteegarden](https://github.com/craigteegarden))

#### :memo: Documentation

- [#371](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/371) fix: advanced search example documentation ([@artemgurzhii](https://github.com/artemgurzhii))

#### :house: Internal

- [#428](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/428) upgrade with Ember CLI v6.4 blueprints ([@jelhan](https://github.com/jelhan))
- [#426](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/426) upgrade with Ember CLI v5.12 blueprints ([@jelhan](https://github.com/jelhan))
- [#425](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/425) upgrade with Ember CLI v4.12 blueprints ([@jelhan](https://github.com/jelhan))
- [#396](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/396) ensure test coverage with ember-power-select v7 and v8 ([@jelhan](https://github.com/jelhan))
- [#399](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/399) run blueprint tests in CI ([@jelhan](https://github.com/jelhan))
- [#398](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/398) test against latest releases of all supported Ember major versions ([@jelhan](https://github.com/jelhan))
- [#397](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/397) migrate to PNPM ([@jelhan](https://github.com/jelhan))

#### Committers: 4

- Artem Hurzhii ([@artemgurzhii](https://github.com/artemgurzhii))
- Craig Teegarden ([@craigteegarden](https://github.com/craigteegarden))
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))
- [@yeehaw1990-2](https://github.com/yeehaw1990-2)

## v5.0.0 (2023-02-24)

Releasing latest RC (v5.0.0-0) as stable version. Please find details in release notes for that release.

## v5.0.0-0 (2023-02-20)

#### :boom: Breaking Change

- [#354](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/354) explicitly declare peer depencencies on ember-bootstrap, ember-power-select and ember-source ([@jelhan](https://github.com/jelhan))
- [#353](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/353) drop support for ember-power-select v4 and v5 ([@jelhan](https://github.com/jelhan))
- [#352](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/352) drop support for Ember Bootstrap v4 ([@jelhan](https://github.com/jelhan))
- [#351](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/351) drop support for node 12 ([@jelhan](https://github.com/jelhan))
- [#350](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/350) drop support for Ember < 3.28 ([@jelhan](https://github.com/jelhan))

#### :bug: Bug Fix

- [#346](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/346) Support Power Select's onKeydown argument ([@jmmorganMSTS](https://github.com/jmmorganMSTS))

#### :house: Internal

- [#361](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/361) upgrade blueprint files to Ember CLI 4.10 ([@jelhan](https://github.com/jelhan))
- [#360](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/360) remove test scenario for Ember with jQuery ([@jelhan](https://github.com/jelhan))
- [#349](https://github.com/ember-bootstrap/ember-bootstrap-power-select/pull/349) refactor to template-only components ([@jelhan](https://github.com/jelhan))

#### Committers: 2

- James M. Morgan ([@jmmorganMSTS](https://github.com/jmmorganMSTS))
- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))

## v4.1.0 (2022-07-19)

#### :bug: Bug Fix

- [#313](https://github.com/kaliber5/ember-bootstrap-power-select/pull/313) Placeholder argument for power-select-multiple control ([@NLaza](https://github.com/NLaza))

#### Committers: 2

- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))
- [@NLaza](https://github.com/NLaza)

## v4.0.1 (2022-05-23)

#### :bug: Bug Fix

- [#312](https://github.com/kaliber5/ember-bootstrap-power-select/pull/312) Fix for ember-bootstrap v5.1 ([@simonihmig](https://github.com/simonihmig))

#### Committers: 1

- Simon Ihmig ([@simonihmig](https://github.com/simonihmig))

## v4.0.0 (2022-04-20)

#### :boom: Breaking Change

- [#303](https://github.com/kaliber5/ember-bootstrap-power-select/pull/303) upgrade ember-auto-import to v2 ([@jelhan](https://github.com/jelhan))
- [#300](https://github.com/kaliber5/ember-bootstrap-power-select/pull/300) drop support for node 10 ([@jelhan](https://github.com/jelhan))

#### :rocket: Enhancement

- [#307](https://github.com/kaliber5/ember-bootstrap-power-select/pull/307) support Ember Power Select to v5 ([@jelhan](https://github.com/jelhan))
- [#306](https://github.com/kaliber5/ember-bootstrap-power-select/pull/306) support Ember Bootstrap v5 ([@jelhan](https://github.com/jelhan))

#### :bug: Bug Fix

- [#298](https://github.com/kaliber5/ember-bootstrap-power-select/pull/298) Address hasBlock deprecation: update to has-block ([@sacarino](https://github.com/sacarino))

#### :house: Internal

- [#308](https://github.com/kaliber5/ember-bootstrap-power-select/pull/308) fix patterns not supported by Ember v4 in tests ([@jelhan](https://github.com/jelhan))
- [#305](https://github.com/kaliber5/ember-bootstrap-power-select/pull/305) Upgrade Ember, Ember CLI and blueprints to 3.28 ([@jelhan](https://github.com/jelhan))

#### Committers: 2

- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))
- Shane ([@sacarino](https://github.com/sacarino))

## v3.0.1 (2021-02-27)

#### :bug: Bug Fix

- [#209](https://github.com/kaliber5/ember-bootstrap-power-select/pull/209) Add back `@placeholder` argument ([@lolmaus](https://github.com/lolmaus))

#### Committers: 2

- Andrey Mikhaylov (lolmaus) ([@lolmaus](https://github.com/lolmaus))
- [@dependabot-preview[bot]](https://github.com/apps/dependabot-preview)

## v3.0.0 (2020-09-24)

#### :boom: Breaking Change

- [#113](https://github.com/kaliber5/ember-bootstrap-power-select/pull/113) Update support for ember-bootstrap v4 and ember-power-select v4, drop support for older versions ([@simonihmig](https://github.com/simonihmig))
- [#103](https://github.com/kaliber5/ember-bootstrap-power-select/pull/103) Drop support for Ember < 3.16 ([@simonihmig](https://github.com/simonihmig))
- [#101](https://github.com/kaliber5/ember-bootstrap-power-select/pull/101) Drop support for node 8 ([@simonihmig](https://github.com/simonihmig))

#### :rocket: Enhancement

- [#113](https://github.com/kaliber5/ember-bootstrap-power-select/pull/113) Update support for ember-bootstrap v4 and ember-power-select v4, drop support for older versions ([@simonihmig](https://github.com/simonihmig))

#### :house: Internal

- [#109](https://github.com/kaliber5/ember-bootstrap-power-select/pull/109) Setup release-it ([@simonihmig](https://github.com/simonihmig))
- [#105](https://github.com/kaliber5/ember-bootstrap-power-select/pull/105) Setup dependabot ([@simonihmig](https://github.com/simonihmig))
- [#104](https://github.com/kaliber5/ember-bootstrap-power-select/pull/104) Move CI to Github Actions ([@simonihmig](https://github.com/simonihmig))
- [#100](https://github.com/kaliber5/ember-bootstrap-power-select/pull/100) Update to Ember 3.21, fix linting ([@simonihmig](https://github.com/simonihmig))

#### Committers: 3

- Jeldrik Hanschke ([@jelhan](https://github.com/jelhan))
- Simon Ihmig ([@simonihmig](https://github.com/simonihmig))
- [@dependabot-preview[bot]](https://github.com/apps/dependabot-preview)

## 2.0.0 (2019-09-16)

#### Features

- Adds support for Ember Power Select v3.
- Does not require `ember-power-select-blockless` anymore. You may be able to remove it from your project.

#### :boom: Breaking Change

- Increased minimum supported versions of dependencies:
  - Ember Power Select v3.
  - Ember Bootstrap v3.
  - Ember.js v3.11 or above (per Ember Power Select v3).
  - Ember CLI v2.13 or above.
  - Node.js v8 or above.
- Please also review the [breaking changes introduced by Ember Power Select v3](https://github.com/cibernox/ember-power-select/blob/master/CHANGELOG.md#300-beta1).

It may work well together with Ember Bootstrap v2 but is not offically supported.
