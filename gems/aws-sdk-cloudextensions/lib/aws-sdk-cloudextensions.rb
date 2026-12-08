# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:cloudextensions)

# This module provides support for AWS Cloud Extensions. This module is available in the
# `aws-sdk-cloudextensions` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     cloud_extensions = Aws::CloudExtensions::Client.new
#     resp = cloud_extensions.create_profile(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS Cloud Extensions are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::CloudExtensions::Errors::ServiceError
#       # rescues all AWS Cloud Extensions API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::CloudExtensions
  autoload :Types, 'aws-sdk-cloudextensions/types'
  autoload :ClientApi, 'aws-sdk-cloudextensions/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-cloudextensions/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-cloudextensions/client'
  autoload :Errors, 'aws-sdk-cloudextensions/errors'
  autoload :Resource, 'aws-sdk-cloudextensions/resource'
  autoload :EndpointParameters, 'aws-sdk-cloudextensions/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-cloudextensions/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-cloudextensions/endpoints'

  GEM_VERSION = '1.1.0'

end

require_relative 'aws-sdk-cloudextensions/customizations'
