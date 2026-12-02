# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'resulang/version'

Gem::Specification.new do |spec|
  spec.name          = "resulang"
  spec.version       = Resulang::VERSION
  spec.authors       = ["Peter Brindisi"]
  spec.email         = ["peter.brindisi+resulang@gmail.com"]
  spec.summary       = %q{Resulang is a simple tool to help create html resumes.}
  spec.homepage      = "https://github.com/npj/resulang"
  spec.license       = "MIT"

  spec.files         = `git ls-files -z`.split("\x0")
  spec.executables   = spec.files.grep(%r{^bin/}) { |f| File.basename(f) }
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.2"

  spec.add_dependency "thor",               "~> 1.5"
  spec.add_dependency "activesupport",      ">= 7.1", "< 9"
  spec.add_dependency "rack",               "~> 3.2"
  spec.add_dependency "rackup",             "~> 2.3"
  spec.add_dependency "webrick",            "~> 1.9"
  spec.add_dependency "mime-types",         "~> 3.7"
  spec.add_dependency "ostruct",            "~> 0.6"

  spec.add_development_dependency "rake",       "~> 13.4"
  spec.add_development_dependency "rspec",      "~> 3.13"
  spec.add_development_dependency "pry",        "~> 0.16"
end
