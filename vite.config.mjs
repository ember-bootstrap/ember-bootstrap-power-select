import { defineConfig } from 'vite';
import { extensions, ember, classicEmberSupport } from '@embroider/vite';
import { babel } from '@rollup/plugin-babel';

export default defineConfig({
  // Exposes BOOTSTRAPVERSION, which configures Ember Bootstrap, to the tests.
  envPrefix: ['VITE_', 'BOOTSTRAPVERSION'],
  plugins: [
    // Needed because Ember Bootstrap is still a v1 addon.
    classicEmberSupport(),
    ember(),
    babel({
      babelHelpers: 'inline',
      extensions,
    }),
  ],
  build: {
    rollupOptions: {
      input: {
        tests: 'tests/index.html',
      },
    },
  },
});
