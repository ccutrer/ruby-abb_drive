# frozen_string_literal: true

require_relative "lib/abb/drive/version"

Gem::Specification.new do |s|
  s.name = "abb_drive"
  s.version = ABB::Drive::VERSION
  s.platform = Gem::Platform::RUBY
  s.authors = ["Cody Cutrer"]
  s.email = "cody@cutrer.us'"
  s.homepage = "https://github.com/ccutrer/ruby-abb_drive"
  s.summary = "Library for communication with ABB ACS Drives via ModBus"
  s.license = "MIT"
  s.metadata = {
    "rubygems_mfa_required" => "true"
  }

  s.bindir = "exe"
  s.executables = Dir["exe/*"].map { |f| File.basename(f) }
  s.files = Dir["{exe,lib}/**/*"]

  s.required_ruby_version = ">= 3.3"

  s.add_dependency "ccutrer-serialport", "~> 1.0"
  s.add_dependency "mqtt-homeassistant", "~> 0.1", ">= 0.1.3"
  s.add_dependency "net-telnet-rfc2217", "~> 1.0", ">= 1.0.1"
  s.add_dependency "rmodbus", "~> 2.1"
end
