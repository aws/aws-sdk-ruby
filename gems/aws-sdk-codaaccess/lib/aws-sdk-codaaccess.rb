# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:codaaccess)

# This module provides support for AWS IAM CODA Access. This module is available in the
# `aws-sdk-codaaccess` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     coda_access = Aws::CODAAccess::Client.new
#     resp = coda_access.issue_grant_context(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS IAM CODA Access are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::CODAAccess::Errors::ServiceError
#       # rescues all AWS IAM CODA Access API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::CODAAccess
  autoload :Types, 'aws-sdk-codaaccess/types'
  autoload :ClientApi, 'aws-sdk-codaaccess/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-codaaccess/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-codaaccess/client'
  autoload :Errors, 'aws-sdk-codaaccess/errors'
  autoload :Waiters, 'aws-sdk-codaaccess/waiters'
  autoload :Resource, 'aws-sdk-codaaccess/resource'
  autoload :EndpointParameters, 'aws-sdk-codaaccess/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-codaaccess/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-codaaccess/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-codaaccess/customizations'
