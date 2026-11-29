# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


require 'aws-sdk-core'
require 'aws-sigv4'

Aws::Plugins::GlobalConfiguration.add_identifier(:backupexternal)

# This module provides support for AWS Backup External. This module is available in the
# `aws-sdk-backupexternal` gem.
#
# # Client
#
# The {Client} class provides one method for each API operation. Operation
# methods each accept a hash of request parameters and return a response
# structure.
#
#     backup_external = Aws::BackupExternal::Client.new
#     resp = backup_external.associate_disk(params)
#
# See {Client} for more information.
#
# # Errors
#
# Errors returned from AWS Backup External are defined in the
# {Errors} module and all extend {Errors::ServiceError}.
#
#     begin
#       # do stuff
#     rescue Aws::BackupExternal::Errors::ServiceError
#       # rescues all AWS Backup External API errors
#     end
#
# See {Errors} for more information.
#
# @!group service
module Aws::BackupExternal
  autoload :Types, 'aws-sdk-backupexternal/types'
  autoload :ClientApi, 'aws-sdk-backupexternal/client_api'
  module Plugins
    autoload :Endpoints, 'aws-sdk-backupexternal/plugins/endpoints.rb'
  end
  autoload :Client, 'aws-sdk-backupexternal/client'
  autoload :Errors, 'aws-sdk-backupexternal/errors'
  autoload :Resource, 'aws-sdk-backupexternal/resource'
  autoload :EndpointParameters, 'aws-sdk-backupexternal/endpoint_parameters'
  autoload :EndpointProvider, 'aws-sdk-backupexternal/endpoint_provider'
  autoload :Endpoints, 'aws-sdk-backupexternal/endpoints'

  GEM_VERSION = '1.0.0'

end

require_relative 'aws-sdk-backupexternal/customizations'
