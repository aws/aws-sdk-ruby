# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for Context

  @context @smoke
  Scenario: GetAgentContextOtherAccountFails
    Given I create a 'Aws::Context' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_agent_context' with params:
      """
{"agent_context_id":"arn:aws:context:us-east-1:123456789012:agent-context/acsmoketest"}
      """
    Then I expect an error was raised

  @context @smoke
  Scenario: GetConnectionOtherAccountFails
    Given I create a 'Aws::Context' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_connection' with params:
      """
{"connection_id":"arn:aws:context:us-east-1:123456789012:connection/consmoketest"}
      """
    Then I expect an error was raised
