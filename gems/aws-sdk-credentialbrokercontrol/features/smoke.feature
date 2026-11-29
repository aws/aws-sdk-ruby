# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for CredentialBrokerControl

  @credentialbrokercontrol @smoke
  Scenario: ListCredentialProviderPoolsSuccess
    Given I create a 'Aws::CredentialBrokerControl' client with config:
      """
{"region":"ap-northeast-3","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_credential_provider_pools' with params:
      """
{}
      """
    Then I expect an error was not raised

  @credentialbrokercontrol @smoke
  Scenario: GetCredentialProviderPoolNotFound
    Given I create a 'Aws::CredentialBrokerControl' client with config:
      """
{"region":"ap-northeast-3","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_credential_provider_pool' with params:
      """
{"credential_provider_pool_identifier":"aaaaaaaaaaaaaaaaaaaaaaaa"}
      """
    Then I expect a 'Aws::CredentialBrokerControl::Errors::ResourceNotFoundException' was raised
