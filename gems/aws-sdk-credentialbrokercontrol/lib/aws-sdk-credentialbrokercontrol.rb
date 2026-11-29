# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:credentialbrokercontrol)

# This module provides support for AWS IAM CredentialBroker Control. This module is available in the
# `aws-sdk-credentialbrokercontrol` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     credential_broker_control = Aws::CredentialBrokerControl::Client.new
#     resp = credential_broker_control.create_credential_provider(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS IAM CredentialBroker Control are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::CredentialBrokerControl::Errors::ServiceError
#       # rescues all AWS IAM CredentialBroker Control API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::CredentialBrokerControl
  autoload :Types, 'aws-sdk-credentialbrokercontrol/types'
  autoload :ClientApi, 'aws-sdk-credentialbrokercontrol/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-credentialbrokercontrol/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-credentialbrokercontrol/client'
  autoload :Errors, 'aws-sdk-credentialbrokercontrol/errors'
  autoload :Waiters, 'aws-sdk-credentialbrokercontrol/waiters'
  autoload :Resource, 'aws-sdk-credentialbrokercontrol/resource'
  autoload :EndpointParameters, 'aws-sdk-credentialbrokercontrol/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-credentialbrokercontrol/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-credentialbrokercontrol/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-credentialbrokercontrol/customizations'
