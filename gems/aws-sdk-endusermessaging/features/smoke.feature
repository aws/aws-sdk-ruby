# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for EndUserMessaging

  @endusermessaging @smoke
  Scenario: GetBrandProfileNotFoundSmokeTest
    Given I create a 'Aws::EndUserMessaging' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_brand_profile' with params:
      """
{"brand_profile_id":"bp-00000000000000000"}
      """
    Then I expect a 'Aws::EndUserMessaging::Errors::ResourceNotFoundException' was raised
