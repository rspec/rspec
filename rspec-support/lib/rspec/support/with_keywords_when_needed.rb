# frozen_string_literal: true

RSpec::Support.require_rspec_support("method_signature_verifier")

module RSpec
  module Support
    module WithKeywordsWhenNeeded
      # This module adds keyword sensitive support for core ruby methods
      # where a positional hash may need to be forwarded as keyword arguments.

      module_function

      def class_exec(klass, *args, &block)
        if MethodSignature.new(block).has_kw_args_in?(args)
          kwargs = args.pop
          klass.class_exec(*args, **kwargs, &block)
        else
          klass.class_exec(*args, &block)
        end
      end
    end
  end
end
