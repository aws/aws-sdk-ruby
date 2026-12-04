# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:assurance)

# This module provides support for AWS Assurance. This module is available in the
# `aws-sdk-assurance` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     assurance = Aws::Assurance::Client.new
#     resp = assurance.accept_invitation(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS Assurance are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::Assurance::Errors::ServiceError
#       # rescues all AWS Assurance API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::Assurance
  autoload :Types, 'aws-sdk-assurance/types'
  autoload :ClientApi, 'aws-sdk-assurance/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-assurance/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-assurance/client'
  autoload :Errors, 'aws-sdk-assurance/errors'
  autoload :Resource, 'aws-sdk-assurance/resource'
  autoload :EndpointParameters, 'aws-sdk-assurance/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-assurance/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-assurance/endpoints'
  autoload :EventStreams, 'aws-sdk-assurance/event_streams'

  GEM_VERSION = '1.1.0'

end

require_relative 'aws-sdk-assurance/customizations'
