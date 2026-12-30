# Family Space tests

The behaviour tests of Family Space: Gherkin features run by
[webship-js](https://www.npmjs.com/package/webship-js) (Playwright and Cucumber)
with the Drupal steps of
[@webship-js/drupal-core-steps](https://www.npmjs.com/package/@webship-js/drupal-core-steps).
`cucumber.js` in the project root holds the configuration.

| Folder | What it holds |
| --- | --- |
| `features/` | the features (3 files, 4 scenarios) |
| `step-definitions/` | this project's own steps: the chat panel of the space |
| `recipes/familyspace_test/` | the test fixtures: the Echo test model of Drupal AI as the chat model |
| `reports/`, `screenshots/`, `videos/` | what a run writes (not committed) |

## From nothing to a green run

### 1. A Drupal core site with Family Space, in DDEV

```bash
mkdir familyspace-site && cd familyspace-site
ddev config --project-type=drupal11 --docroot=web
ddev start
ddev composer create-project drupal/recommended-project
ddev composer config minimum-stability dev
ddev composer config prefer-stable true
ddev composer require drupal/familyspace:1.0.x-dev
# Drupal 11.5: ddev composer require drush/drush:^13, then
ddev drush site:install minimal --account-name=webmaster -y
# (Drupal 12: install with the Minimal profile in the browser.)
ddev exec vendor/bin/dr recipe:apply ../recipes/familyspace
```

### 2. The test accounts

The suite logs in as the accounts that `cucumber.js` lists in
`worldParameters.users`, and never creates or deletes an account: the site
build does. One a role of the space, the webmaster, and an account without a
role. Choose the passwords and keep them in your environment only:

```bash
export WEBMASTER_PASS='…' AUTHENTICATED_USER_PASS='…' PARENT_PASS='…' CHILD_PASS='…'
ddev exec vendor/bin/dr user:password webmaster "$WEBMASTER_PASS"
ddev exec vendor/bin/dr user:create authenticated_user --mail=authenticated_user@example.test --password="$AUTHENTICATED_USER_PASS"
ddev exec vendor/bin/dr user:create parent --mail=parent@example.test --password="$PARENT_PASS" && ddev exec vendor/bin/dr user:role:add parent parent
ddev exec vendor/bin/dr user:create child --mail=child@example.test --password="$CHILD_PASS" && ddev exec vendor/bin/dr user:role:add child child
```

Then the test fixtures, so the chat answers without a real AI model (the Echo
provider is in Drupal AI's test modules: set
`$settings['extension_discovery_scan_tests'] = TRUE;` in `settings.php`):

```bash
ddev exec vendor/bin/dr recipe:apply ../recipes/familyspace/tests/recipes/familyspace_test
```

### 3. Run the suite

With Node.js 24 and Yarn 4 (through Corepack):

```bash
corepack enable
yarn install
npx playwright install chromium
LAUNCH_URL=https://familyspace-site.ddev.site yarn test
```

CI does the same on a fresh Drupal 12 and 11.5: see `functional-testing (Drupal 12)`
in `.gitlab-ci.yml`.
