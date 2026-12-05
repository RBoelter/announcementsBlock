#!/bin/bash
# Copy into a plugin repo as .github/actions/tests.sh (same content works on
# every branch - it only cares about the plugin's own path). Sourced by
# pkp-github-actions' run-plugin-actions.sh once the app + this plugin are
# installed and built. Pattern verified against pkp/quickSubmit and
# pkp/oaiJats's real tests.sh.
set -e

# pkp-github-actions sets PKP_CYPRESS_BROWSER to a Chrome that Cypress 12 can
# drive (Chrome 158 breaks it, pkp/pkp-lib#13907); the runner's own Chrome is
# only the fallback for older versions of the action.
npx cypress run --headless --browser "${PKP_CYPRESS_BROWSER:-chrome}" \
  --config '{"specPattern":["plugins/blocks/announcementsBlock/cypress/tests/functional/*.cy.js"]}'
