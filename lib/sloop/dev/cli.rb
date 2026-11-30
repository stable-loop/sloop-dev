# frozen_string_literal: true

require "fileutils"

module Sloop
  module Dev
    class CLI
      TEMPLATES = {
        "Guardfile" => "Guardfile",
        ".rspec" => ".rspec",
        ".rubocop.yml" => ".rubocop.yml",
        "spec/rails_helper.rb" => "spec/rails_helper.rb",
        "spec/spec_helper.rb" => "spec/spec_helper.rb"
      }.freeze

      def self.run(args)
        return usage unless args == ["init"]

        target = Dir.pwd
        destination_files = TEMPLATES.values.map { |path| File.join(target, path) }
        existing_files = destination_files.select { |path| File.exist?(path) || File.symlink?(path) }
        unless existing_files.empty?
          existing_files.each { |path| warn "Error: #{path} already exists" }
          return 1
        end

        TEMPLATES.each do |source, destination|
          destination_path = File.join(target, destination)
          FileUtils.mkdir_p(File.dirname(destination_path))
          FileUtils.cp(File.join(__dir__, "../../../templates", source), destination_path)
          puts "Created #{destination_path}"
        end

        0
      rescue SystemCallError => e
        warn "Error: #{e.message}"
        1
      end

      def self.usage
        warn "Usage: sloop-dev init"
        1
      end
      private_class_method :usage
    end
  end
end
