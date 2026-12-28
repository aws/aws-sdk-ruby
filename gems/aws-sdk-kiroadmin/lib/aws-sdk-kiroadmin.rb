# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:kiroadmin)

# This module provides support for Kiro Admin. This module is available in the
# `aws-sdk-kiroadmin` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     kiro_admin = Aws::KiroAdmin::Client.new
#     resp = kiro_admin.batch_describe_groups(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from Kiro Admin are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::KiroAdmin::Errors::ServiceError
#       # rescues all Kiro Admin API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::KiroAdmin
  autoload :Types, 'aws-sdk-kiroadmin/types'
  autoload :ClientApi, 'aws-sdk-kiroadmin/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-kiroadmin/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-kiroadmin/client'
  autoload :Errors, 'aws-sdk-kiroadmin/errors'
  autoload :Waiters, 'aws-sdk-kiroadmin/waiters'
  autoload :Resource, 'aws-sdk-kiroadmin/resource'
  autoload :EndpointParameters, 'aws-sdk-kiroadmin/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-kiroadmin/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-kiroadmin/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-kiroadmin/customizations'
