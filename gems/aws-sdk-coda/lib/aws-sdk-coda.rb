# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:coda)

# This module provides support for AWS IAM CODA. This module is available in the
# `aws-sdk-coda` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     coda = Aws::CODA::Client.new
#     resp = coda.accept_delegation(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS IAM CODA are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::CODA::Errors::ServiceError
#       # rescues all AWS IAM CODA API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::CODA
  autoload :Types, 'aws-sdk-coda/types'
  autoload :ClientApi, 'aws-sdk-coda/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-coda/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-coda/client'
  autoload :Errors, 'aws-sdk-coda/errors'
  autoload :Waiters, 'aws-sdk-coda/waiters'
  autoload :Resource, 'aws-sdk-coda/resource'
  autoload :EndpointParameters, 'aws-sdk-coda/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-coda/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-coda/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-coda/customizations'
