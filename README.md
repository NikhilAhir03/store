# Store

A small store app built by following the
[Rails Getting Started guide](https://guides.rubyonrails.org/getting_started.html) up to section
10.7, for The Odin Project's [Store App](https://www.theodinproject.com/lessons/ruby-on-rails-store-app)
project.

## What it does

- Lists every product on the home page, each linking to its own page.
- Creates, edits and deletes products through one shared form partial.
- Validates that a product has a name. If it is missing, the form is shown again with the error and
  an `422 Unprocessable Entity` status.
- Uses strong parameters (`params.expect`) and a `before_action` to load the product.

## Run it

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

Then open http://localhost:3000.

## Tests

```bash
bin/rails test
```

The model and controller tests and RuboCop run on GitHub Actions after every push.
