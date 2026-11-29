# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for AppMonetization

  @appmonetization @smoke
  Scenario: GetAppNotFound
    Given I create a 'Aws::AppMonetization' client with config:
      """
{"region":"us-east-2","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_app' with params:
      """
{"app_id":"00000000-0000-0000-0000-000000000000"}
      """
    Then I expect a 'Aws::AppMonetization::Errors::ResourceNotFoundException' was raised
