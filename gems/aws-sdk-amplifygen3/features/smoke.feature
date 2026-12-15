# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for AmplifyGen3

  @amplifygen3 @smoke
  Scenario: GetAppNotFound
    Given I create a 'Aws::AmplifyGen3' client with config:
      """
{"region":"us-east-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_app' with params:
      """
{"app_name":"amplifygen3-smoke-does-not-exist"}
      """
    Then I expect a 'Aws::AmplifyGen3::Errors::ResourceNotFoundException' was raised

  @amplifygen3 @smoke
  Scenario: ListAppsSuccess
    Given I create a 'Aws::AmplifyGen3' client with config:
      """
{"region":"us-east-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_apps' with params:
      """
{}
      """
    Then I expect an error was not raised
