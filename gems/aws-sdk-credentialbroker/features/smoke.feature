# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for CredentialBroker

  @credentialbroker @smoke
  Scenario: GetOAuthTokenInvalidProviderArn
    Given I create a 'Aws::CredentialBroker' client with config:
      """
{"region":"ap-northeast-3","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_o_auth_token' with params:
      """
{"credential_provider_arn":"arn:aws:credentialbroker:ap-northeast-3:000000000000:credentialproviderpool/aaaaaaaaaaaaaaaa/credentialprovider/bbbbbbbbbbbbbbbb","grant_type":"CLIENT_CREDENTIALS","scopes":["openid"]}
      """
    Then I expect an error was raised
