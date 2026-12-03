# frozen_string_literal: true

require 'mongoid'

Mongoid.load!(
  File.join(__dir__, 'mongoid.yml'),
  ENV.fetch('APP_ENV', 'development')
)
