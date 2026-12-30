# Family Space

A private home on the web for a family: a profile for each person, the tasks and events of the week, and an avatar that knows each of you, helps the children with homework at home, and keeps notes the parents review.

A Drupal site template of the Avatar Space family, for Drupal core and the
[Website](https://www.drupal.org/project/website) project template: Family, School,
University, Company, Organization, Club, Clinic, Dev and Test Space.

## What it gives you

- **Family members**: relation, birth date (the avatar works out ages), photo, "about", and the account of those who sign in.
- **Tasks**: chores and jobs for one or more of the family, due dates, repeats, done or to do.
- **Events**: what is coming up, and who goes.
- **Categories** (a vocabulary) for tasks and events: Chores, Homework, Health, Shopping, Outings and Celebrations.
- **Pages** (the Webpage content type) for anything else the space wants to say, built with Display Builder, and a contact form.
- Tabs: **Dashboard** (the front page), **Family**, **Tasks**, **Events**.
- **Example content** to start from: a family of five (Daniel, Sofia, Leo, Mia and Grandma Rose), their tasks for the week and the year's events. Edit them, or delete them and add your own.

## Roles

- **Parent**: adds and edits the family, the tasks and the events, reviews the avatar's notes, and gets the Navigation sidebar.
- **Child**: sees the family's pages and talks to the Family helper.

## Dashboards

Each role has its dashboard, built with [Web Dashboard](https://www.drupal.org/project/webdashboard), [Webpage](https://www.drupal.org/project/webpage)
and Display Builder. The front page is the dashboard of the person who is logged in, and people land on
it after they log in. Each list shows the most pressing items first, with a date, a person or a status, and a link to all of them. Change a dashboard in *Structure > Web Dashboards*.

Every dashboard opens with the space at a glance, the *Space cards* of
[Avatar Space](https://www.drupal.org/project/avatar_space): a card for each
part of the space, with its icon, what it is for and how many of them the
person may see, which opens the list.

- **Administrator**: The space at a glance, what they may add, a welcome card, Quick tasks.
- **Content editor**: The space at a glance, a welcome card, what they may add.
- **Parent**: To do, Coming up, a welcome card, what they may add.
- **Child**: My tasks, Coming up, a welcome card.

## Privacy

The space is private: people who are not signed in are asked to sign in. Everyone logs in to use the space, its
avatar and its AI: the chat is shown only to people who are logged in.

## Install

Family Space installs on Drupal core 11.5 or 12, or on the [Website](https://www.drupal.org/project/website)
project template (`drupal/website`); it can also be chosen in the Drupal CMS
installer. Until its
modules have stable releases, the template comes from its development release,
so the project takes development releases (`prefer-stable` keeps the rest
stable).

On Drupal core:

```bash
composer create-project drupal/recommended-project my-space
cd my-space
composer config minimum-stability dev
composer config prefer-stable true
composer require drupal/familyspace:1.0.x-dev
```

On Drupal 12, some contrib modules of the space have no Drupal 12 release
yet: take them as the Website project template does, with Composer Drupal
Lenient and Webship Patches, before the `composer require` above:

```bash
composer config --json extra.drupal-lenient.allowed-list '["drupal/ai_provider_anthropic","drupal/ai_provider_openai","drupal/field_group","drupal/gemini_provider","drupal/grok","drupal/smart_trim","drupal/webform"]'
composer require mglaman/composer-drupal-lenient webship/patches
```

Then install Drupal with the Minimal profile (in the browser, or on Drupal
11.5 with Drush 13: `composer require drush/drush:^13` and
`vendor/bin/drush site:install minimal`) and apply the template with
Drupal's own command line:

```bash
vendor/bin/dr recipe:apply ../recipes/familyspace
```

On Website, choose **Family Space** among the site templates of the Webship
installer, or install it from the command line:

```bash
composer create-project drupal/website my-space
cd my-space
composer require drupal/familyspace:1.0.x-dev
vendor/bin/drush site:install webship installer_site_template_form.add_ons=familyspace
```

The recipe path of `recipe:apply` is relative to the Drupal root (`web/`).

The site opens in Default Admin, Drupal core's administration theme, front
and back, in the family's colors and logo, with the Navigation sidebar and the Family helper's chat docked beside it on
every page (on a phone, in the page).

## The Family helper

The Family helper is the face, voice and eyes of the Drupal AI chatbot (DeepChat
with the Avatar chat processor of [AI Avatar](https://www.drupal.org/project/ai_avatar)).
Its mind is the site's default Drupal AI chat model: choose a provider and a
model in *Configuration » AI » AI Settings* (or pick one on the avatar's page
at *Structure » Avatars*). It talks to children as a children's helper: it explains homework, asks questions and gives hints, and never does the homework for them.

- It speaks its answers with a browser voice, listens when the person holds
  the microphone button, and can see through a camera only when the person
  turns it on and presses *Look*; nothing is recorded.
- Its chat is a panel docked on the left: things to ask first, the
  categories as topics, quick replies (Yes, No, Tell me more), and a menu to
  start a new chat or show the panel wide, floating or hidden. The starters,
  replies and topics are the chat block's *Conversation* settings.
- It can fly over the page and point at a menu link or a heading it talks
  about.
- It keeps short notes about the people it knows; they wait for review at
  *Content » Avatar memories* before it uses them, and they expire.

## Demo content

The template comes with a family to try it with: its members, the tasks of the week and the coming events.

Test users, with no password: log in as one with `vendor/bin/dr user:login --name=NAME`, or set a
password first. Delete them, or block them, before the site goes live.

- Children: `leo`, `mia`
- Parents and grandparents: `daniel`, `grandma.rose`, `sofia`

## AI providers

The guide's chat needs one chat provider of Drupal AI. The template brings
these with Composer, and installs none of them, so pick one under
*Extend* (or `vendor/bin/dr ex:install <module>`), add its key under *Configuration > System >
Keys*, and choose its models under *Configuration > AI > AI Default Settings*:

- amazee.io (`ai_provider_amazeeio`)
- Anthropic (`ai_provider_anthropic`)
- OpenAI (`ai_provider_openai`)
- Google Gemini (`gemini_provider`)
- Grok from xAI (`grok`)
- A command line tool on the server, such as Claude Code, Codex or Gemini CLI
  (`ai_provider_cli`), for a local or private site

## Requirements

Drupal core 11.5 or 12, or the [Website](https://www.drupal.org/project/website) project template;
[Drupal AI](https://www.drupal.org/project/ai),
[Avatar](https://www.drupal.org/project/avatar), [AI Avatar](https://www.drupal.org/project/ai_avatar),
[Avatar Space](https://www.drupal.org/project/avatar_space), [Web Dashboard](https://www.drupal.org/project/webdashboard)
and [Display Builder](https://www.drupal.org/project/display_builder).

## Sponsor

This project is free and open source. If it helps your team, please [sponsor Webship](https://webship.co/sponsor). Sponsorship keeps the Webship projects working with every new Drupal release.
