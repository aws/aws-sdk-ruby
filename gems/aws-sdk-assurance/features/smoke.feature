# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for Assurance

  @assurance @smoke
  Scenario: GetEnvironmentNotFound
    Given I create a 'Aws::Assurance' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_environment' with params:
      """
{"lookup":{"environment_arn":"00000000-0000-0000-0000-000000000000"}}
      """
    Then I expect a 'Aws::Assurance::Errors::ResourceNotFoundException' was raised

  @assurance @smoke
  Scenario: ListEnvironmentsSuccess
    Given I create a 'Aws::Assurance' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_environments' with params:
      """
{}
      """
    Then I expect an error was not raised
