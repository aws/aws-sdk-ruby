# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for CloudExtensions

  @cloudextensions @smoke
  Scenario: GetProfileNotFound
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_profile' with params:
      """
{"identifier":"00000000000"}
      """
    Then I expect a 'Aws::CloudExtensions::Errors::ResourceNotFoundException' was raised

  @cloudextensions @smoke
  Scenario: ListProfileEntriesProfileNotFound
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_profile_entries' with params:
      """
{"profile_identifier":"00000000000"}
      """
    Then I expect a 'Aws::CloudExtensions::Errors::ResourceNotFoundException' was raised

  @cloudextensions @smoke
  Scenario: ListExtensionVersionsNotFound
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_extension_versions' with params:
      """
{"identifier":"aws:smoke-test-missing"}
      """
    Then I expect a 'Aws::CloudExtensions::Errors::ResourceNotFoundException' was raised

  @cloudextensions @smoke
  Scenario: ListProfilesSuccess
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_profiles' with params:
      """
{}
      """
    Then I expect an error was not raised

  @cloudextensions @smoke
  Scenario: GetExtensionNotFound
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_extension' with params:
      """
{"identifier":"aws:smoke-test-missing"}
      """
    Then I expect a 'Aws::CloudExtensions::Errors::ResourceNotFoundException' was raised

  @cloudextensions @smoke
  Scenario: GetProfileEntryProfileNotFound
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_profile_entry' with params:
      """
{"profile_identifier":"00000000000","identifier":"00000000000"}
      """
    Then I expect a 'Aws::CloudExtensions::Errors::ResourceNotFoundException' was raised

  @cloudextensions @smoke
  Scenario: ListExtensionsSuccess
    Given I create a 'Aws::CloudExtensions' client with config:
      """
{"region":"us-west-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_extensions' with params:
      """
{}
      """
    Then I expect an error was not raised
