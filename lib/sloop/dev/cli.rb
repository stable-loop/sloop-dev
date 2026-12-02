# frozen_string_literal: true

require "fileutils"

module Sloop
  module Dev
    class CLI
      TEMPLATES = {
        "Guardfile" => "Guardfile",
        ".rspec" => ".rspec",
        "spec/rails_helper.rb" => "spec/rails_helper.rb",
        "spec/spec_helper.rb" => "spec/spec_helper.rb"
      }.freeze
      TEMPLATE_DIRECTORIES = {
        "spec/support" => "spec/support"
      }.freeze

      def self.run(args)
        return usage unless args == ["init"]

        target = Dir.pwd
        TEMPLATES.each do |source, destination|
          destination_path = File.join(target, destination)
          FileUtils.mkdir_p(File.dirname(destination_path))
          FileUtils.cp(File.join(__dir__, "../../../templates", source), destination_path)
          puts "Copied #{destination_path}"
        end
        TEMPLATE_DIRECTORIES.each do |source, destination|
          source_path = File.join(__dir__, "../../../templates", source)
          destination_path = File.join(target, destination)
          FileUtils.mkdir_p(destination_path)
          Dir.children(source_path).each do |entry|
            FileUtils.cp_r(File.join(source_path, entry), destination_path)
          end
          puts "Copied #{destination_path}"
        end

        unless system("rubocop", "--auto-gen-config", chdir: target)
          status = $?
          if status
            exit_status = status.exitstatus || 1
            warn "Error: rubocop --auto-gen-config failed with exit status #{exit_status}"
            return exit_status
          end

          warn "Error: could not execute rubocop --auto-gen-config"
          return 1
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
