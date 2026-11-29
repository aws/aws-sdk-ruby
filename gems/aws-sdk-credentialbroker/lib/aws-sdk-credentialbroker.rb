# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:credentialbroker)

# This module provides support for AWS IAM CredentialBroker. This module is available in the
# `aws-sdk-credentialbroker` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     credential_broker = Aws::CredentialBroker::Client.new
#     resp = credential_broker.complete_o_auth_session_binding(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS IAM CredentialBroker are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::CredentialBroker::Errors::ServiceError
#       # rescues all AWS IAM CredentialBroker API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::CredentialBroker
  autoload :Types, 'aws-sdk-credentialbroker/types'
  autoload :ClientApi, 'aws-sdk-credentialbroker/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-credentialbroker/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-credentialbroker/client'
  autoload :Errors, 'aws-sdk-credentialbroker/errors'
  autoload :Waiters, 'aws-sdk-credentialbroker/waiters'
  autoload :Resource, 'aws-sdk-credentialbroker/resource'
  autoload :EndpointParameters, 'aws-sdk-credentialbroker/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-credentialbroker/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-credentialbroker/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-credentialbroker/customizations'
