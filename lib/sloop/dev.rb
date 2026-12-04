# frozen_string_literal: true

require_relative "dev/version"
require "faker"
require "web_console" if defined?(Rails) && Rails.env.development?
require_relative "dev/cli"

module Sloop
  module Dev
  end
end
