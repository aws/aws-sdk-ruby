# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for CODAAccess

  @codaaccess @smoke
  Scenario: IssueGrantContextAccessDenied
    Given I create a 'Aws::CODAAccess' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'issue_grant_context' with params:
      """
{"access_group_arn":"arn:aws:coda::111122223333:access-group/aaaaaaaaaaaa","capability_grant_arn":"arn:aws:coda::111122223333:capability-grant/bbbbbbbbbbbb"}
      """
    Then I expect an error was raised
