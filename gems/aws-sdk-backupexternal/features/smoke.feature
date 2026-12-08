# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for BackupExternal

  @backupexternal @smoke
  Scenario: ListResourceProvidersSuccess
    Given I create a 'Aws::BackupExternal' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_resource_providers' with params:
      """
{}
      """
    Then I expect an error was not raised
