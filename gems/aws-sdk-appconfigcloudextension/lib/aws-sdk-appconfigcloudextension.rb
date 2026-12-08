# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:appconfigcloudextension)

# This module provides support for AWS AppConfig Cloud Extension. This module is available in the
# `aws-sdk-appconfigcloudextension` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     app_config_cloud_extension = Aws::AppConfigCloudExtension::Client.new
#     resp = app_config_cloud_extension.get_configuration(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS AppConfig Cloud Extension are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::AppConfigCloudExtension::Errors::ServiceError
#       # rescues all AWS AppConfig Cloud Extension API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::AppConfigCloudExtension
  autoload :Types, 'aws-sdk-appconfigcloudextension/types'
  autoload :ClientApi, 'aws-sdk-appconfigcloudextension/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-appconfigcloudextension/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-appconfigcloudextension/client'
  autoload :Errors, 'aws-sdk-appconfigcloudextension/errors'
  autoload :Resource, 'aws-sdk-appconfigcloudextension/resource'
  autoload :EndpointParameters, 'aws-sdk-appconfigcloudextension/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-appconfigcloudextension/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-appconfigcloudextension/endpoints'

  GEM_VERSION = '1.1.0'

end

require_relative 'aws-sdk-appconfigcloudextension/customizations'
