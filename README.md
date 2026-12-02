# sloop-dev

Shared development and test dependencies for Stableloop applications.

## Installation

Add the gem to the host application's `Gemfile` inside the development and test groups:

```ruby
group :development, :test do
  gem "sloop-dev", path: "../sloop-dev", require: "sloop/dev"
end
```

Then run:

```bash
bundle install
```

## Initialization

From the root of the host application, run:

```bash
bundle exec sloop-dev init
```

This copies the shared Guard and RSpec templates and runs `rubocop --auto-gen-config`:

- `Guardfile`
- `.rspec`
- `spec/rails_helper.rb`
- `spec/spec_helper.rb`
- `spec/support/`

Existing template files are overwritten with the shared templates. RuboCop uses the host application's existing `.rubocop.yml` to generate its TODO configuration.
