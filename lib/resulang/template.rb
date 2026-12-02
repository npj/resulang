require 'erb'

module Resulang
  class Template
    include Rendering

    # Any 'attr_reader' attributes defined here will be
    # available in the template.
    attr_reader :template_path

    def initialize(resume:, path:)
      @template_path = path
      @resume        = resume
    end

    def process
      ERB.new(File.read(template_path)).result(binding)
    end

    # Delegate everything else to resume. This allows code within the template
    # to do things like <%= personal.name %> which is the equivalent of
    # <%= resume.personal.name %>.
    def method_missing(name, *args, **kwargs, &block)
      if @resume.respond_to?(name)
        @resume.public_send(name, *args, **kwargs, &block)
      else
        super
      end
    end

    def respond_to_missing?(name, include_private = false)
      @resume.respond_to?(name, include_private) || super
    end
  end
end
