# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:partnercentralanalytics)

# This module provides support for Partner Central Analytics API. This module is available in the
# `aws-sdk-partnercentralanalytics` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     partner_central_analytics = Aws::PartnerCentralAnalytics::Client.new
#     resp = partner_central_analytics.create_data_subscription(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from Partner Central Analytics API are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::PartnerCentralAnalytics::Errors::ServiceError
#       # rescues all Partner Central Analytics API API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::PartnerCentralAnalytics
  autoload :Types, 'aws-sdk-partnercentralanalytics/types'
  autoload :ClientApi, 'aws-sdk-partnercentralanalytics/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-partnercentralanalytics/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-partnercentralanalytics/client'
  autoload :Errors, 'aws-sdk-partnercentralanalytics/errors'
  autoload :Waiters, 'aws-sdk-partnercentralanalytics/waiters'
  autoload :Resource, 'aws-sdk-partnercentralanalytics/resource'
  autoload :EndpointParameters, 'aws-sdk-partnercentralanalytics/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-partnercentralanalytics/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-partnercentralanalytics/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-partnercentralanalytics/customizations'
