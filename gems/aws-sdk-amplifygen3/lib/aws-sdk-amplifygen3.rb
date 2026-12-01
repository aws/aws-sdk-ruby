# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:amplifygen3)

# This module provides support for AWS Amplify Gen 3. This module is available in the
# `aws-sdk-amplifygen3` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     amplify_gen_3 = Aws::AmplifyGen3::Client.new
#     resp = amplify_gen_3.accept_fork_pull_request_deployment(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS Amplify Gen 3 are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::AmplifyGen3::Errors::ServiceError
#       # rescues all AWS Amplify Gen 3 API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::AmplifyGen3
  autoload :Types, 'aws-sdk-amplifygen3/types'
  autoload :ClientApi, 'aws-sdk-amplifygen3/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-amplifygen3/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-amplifygen3/client'
  autoload :Errors, 'aws-sdk-amplifygen3/errors'
  autoload :Waiters, 'aws-sdk-amplifygen3/waiters'
  autoload :Resource, 'aws-sdk-amplifygen3/resource'
  autoload :EndpointParameters, 'aws-sdk-amplifygen3/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-amplifygen3/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-amplifygen3/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-amplifygen3/customizations'
