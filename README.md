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
