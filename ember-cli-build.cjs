'use strict';

/**
 * This build file is only used for the demo app and the test suite. It does
 * not influence how the addon or the app using it behave.
 *
 * It is needed because Ember Bootstrap is still a v1 addon, which can only be
 * consumed through `@embroider/compat`.
 */
const EmberApp = require('ember-cli/lib/broccoli/ember-app');
const { compatBuild } = require('@embroider/compat');

module.exports = async function (defaults) {
  const { buildOnce } = await import('@embroider/vite');

  const app = new EmberApp(defaults, {
    'ember-bootstrap': {
      bootstrapVersion: 5,
      importBootstrapCSS: false,
      insertEmberWormholeElementToDom: false,
    },
  });

  return compatBuild(app, buildOnce);
};
