# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:appmonetization)

# This module provides support for AWS App Monetization. This module is available in the
# `aws-sdk-appmonetization` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     app_monetization = Aws::AppMonetization::Client.new
#     resp = app_monetization.archive_metric(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS App Monetization are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::AppMonetization::Errors::ServiceError
#       # rescues all AWS App Monetization API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::AppMonetization
  autoload :Types, 'aws-sdk-appmonetization/types'
  autoload :ClientApi, 'aws-sdk-appmonetization/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-appmonetization/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-appmonetization/client'
  autoload :Errors, 'aws-sdk-appmonetization/errors'
  autoload :Resource, 'aws-sdk-appmonetization/resource'
  autoload :EndpointParameters, 'aws-sdk-appmonetization/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-appmonetization/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-appmonetization/endpoints'

  GEM_VERSION = '1.1.0'

end

require_relative 'aws-sdk-appmonetization/customizations'
