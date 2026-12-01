# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:context)

# This module provides support for AWS Context. This module is available in the
# `aws-sdk-context` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     context = Aws::Context::Client.new
#     resp = context.accept_curation_proposal(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS Context are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::Context::Errors::ServiceError
#       # rescues all AWS Context API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::Context
  autoload :Types, 'aws-sdk-context/types'
  autoload :ClientApi, 'aws-sdk-context/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-context/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-context/client'
  autoload :Errors, 'aws-sdk-context/errors'
  autoload :Resource, 'aws-sdk-context/resource'
  autoload :EndpointParameters, 'aws-sdk-context/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-context/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-context/endpoints'
  autoload :EventStreams, 'aws-sdk-context/event_streams'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-context/customizations'
