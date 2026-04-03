# Reviewkit Documentation

This Rails application is the documentation and demo site for `reviewkit`.

Public site: https://reviewkit.dhairyagabhawala.com

In local development it defaults to the sibling workspace gem at
`../reviewkit`, so the docs app can track engine changes immediately.

For deployment, it can switch to the published gem with:

- `REVIEWKIT_GEM_SOURCE=rubygems`
- `REVIEWKIT_VERSION=0.1.0`

## Stack

- Ruby `4.0.2`
- Rails `8.1.3`
- Propshaft + importmap + Turbo + Stimulus
- TailwindCSS v4 via `tailwindcss-rails 4.x`
- RSpec + SimpleCov for verification
- Local path dependency in development, published gem support for deployment
- SQLite in development/test, PostgreSQL in production

## Setup

```bash
bundle install
bin/rails reviewkit:install:migrations
bin/setup --skip-server
bin/dev
```

The setup script prepares the database and seeds a sample review used by the
live demo pages.

## Render Deployment

The app is prepared for Render using [render.yaml](render.yaml).

Deployment shape:

- one Ruby web service
- one managed PostgreSQL database
- Starter web service plan so the pre-deploy database step is available
- `REVIEWKIT_GEM_SOURCE=rubygems` so Render installs the published gem instead of the sibling path
- asset compilation through `bin/render-build`
- `db:prepare db:seed` run as the pre-deploy step
- `WEB_CONCURRENCY=2` by default to avoid memory surprises on smaller instances
- health checks served from `/up`

Create a new Render Blueprint from the repository root and Render will pick up
`render.yaml` automatically.

If you deploy with a different Render service name or custom domain, update
`APP_HOST` and `REVIEWKIT_DOCS_URL` in `render.yaml` so generated URLs and
canonical metadata match the public hostname.

## Docs App Responsibilities

- Provide detailed guide pages for installing and integrating `reviewkit`
- Mount the actual engine at `/demo`
- Seed a realistic Rails-focused review so the live demo reflects the real UI
- Exercise the public engine API the same way a host application would
- Demonstrate both full-page and Turbo Frame embedded review rendering
- Stay intentionally lean instead of shipping unused mailer, job, PWA, or Minitest scaffolding

## Verification

```bash
bundle exec rspec
bundle exec rubocop --no-server --cache false
bundle exec bin/rails zeitwerk:check
bundle exec bin/rails tailwindcss:build
```

## Notes

- Local development assumes the sibling `../reviewkit` project exists unless `REVIEWKIT_GEM_SOURCE=rubygems` is set.
- Engine migrations must be installed into this app before running the demo.
