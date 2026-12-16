# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for PartnerCentralAnalytics

  @partnercentralanalytics @smoke
  Scenario: DeleteDataSubscriptionUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'delete_data_subscription' with params:
      """
{"catalog":"AWS","data_subscription_identifier":"arn:aws:partnercentral::021234567890:catalog/AWS/ReportingData/Opportunity_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: ListDataSubscriptionsUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_data_subscriptions' with params:
      """
{"catalog":"AWS"}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: UntagResourceUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'untag_resource' with params:
      """
{"catalog":"AWS","resource_arn":"arn:aws:partnercentral::021234567890:catalog/AWS/ReportingData/Opportunity_V1/DataSubscription/ds-0123456789abcde","tag_keys":["team"]}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: TagResourceUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'tag_resource' with params:
      """
{"catalog":"AWS","resource_arn":"arn:aws:partnercentral::021234567890:catalog/AWS/ReportingData/Opportunity_V1/DataSubscription/ds-0123456789abcde","tags":{"team":"analytics"}}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: CreateDataSubscriptionUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'create_data_subscription' with params:
      """
{"catalog":"AWS","dataset_name":"Opportunity_V1","delivery_method":"S3","s3_arn":"arn:aws:s3:::example-partner-analytics-bucket","kms_key_arn":"arn:aws:kms:us-east-1:021234567890:key/12345678-1234-1234-1234-123456789012"}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: GetDataSubscriptionUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_data_subscription' with params:
      """
{"catalog":"AWS","data_subscription_identifier":"arn:aws:partnercentral::021234567890:catalog/AWS/ReportingData/Opportunity_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised

  @partnercentralanalytics @smoke
  Scenario: ListTagsForResourceUnauthorized
    Given I create a 'Aws::PartnerCentralAnalytics' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_tags_for_resource' with params:
      """
{"catalog":"AWS","resource_arn":"arn:aws:partnercentral::021234567890:catalog/AWS/ReportingData/Opportunity_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised
