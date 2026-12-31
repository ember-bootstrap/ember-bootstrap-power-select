export default {
  scenarios: [
    {
      name: 'ember-lts-4.12',
      npm: {
        devDependencies: {
          'ember-source': '~4.12.0',
        },
      },
    },
    {
      name: 'ember-lts-5.12',
      npm: {
        devDependencies: {
          'ember-source': '~5.12.0',
        },
      },
    },
    {
      name: 'ember-lts-6.12',
      npm: {
        devDependencies: {
          'ember-source': '~6.12.0',
        },
      },
    },
    {
      name: 'bootstrap-4',
      npm: {
        devDependencies: {
          bootstrap: '~4.6.2',
        },
      },
      env: {
        // Overrides the bootstrapVersion option of Ember Bootstrap.
        BOOTSTRAPVERSION: '4',
      },
    },
  ],
};
