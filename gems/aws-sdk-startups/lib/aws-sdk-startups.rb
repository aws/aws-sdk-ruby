# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:startups)

# This module provides support for Startups. This module is available in the
# `aws-sdk-startups` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     startups = Aws::Startups::Client.new
#     resp = startups.get_spend_summary(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from Startups are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::Startups::Errors::ServiceError
#       # rescues all Startups API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::Startups
  autoload :Types, 'aws-sdk-startups/types'
  autoload :ClientApi, 'aws-sdk-startups/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-startups/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-startups/client'
  autoload :Errors, 'aws-sdk-startups/errors'
  autoload :Resource, 'aws-sdk-startups/resource'
  autoload :EndpointParameters, 'aws-sdk-startups/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-startups/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-startups/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-startups/customizations'
