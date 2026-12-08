# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

Feature: Smoke tests for MarketplaceReporting

  @marketplacereporting @smoke
  Scenario: ListTagsForResourceUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_tags_for_resource' with params:
      """
{"resource_arn":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: TagResourceUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'tag_resource' with params:
      """
{"resource_arn":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/DataSubscription/ds-0123456789abcde","tags":{"team":"analytics"}}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: ListDataSubscriptionsUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'list_data_subscriptions' with params:
      """
{}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: DeleteDataSubscriptionUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'delete_data_subscription' with params:
      """
{"data_subscription_identifier":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: GetDataSubscriptionUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_data_subscription' with params:
      """
{"data_subscription_identifier":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/DataSubscription/ds-0123456789abcde"}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: UntagResourceUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'untag_resource' with params:
      """
{"resource_arn":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/DataSubscription/ds-0123456789abcde","tag_keys":["team"]}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: CreateDataSubscriptionUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'create_data_subscription' with params:
      """
{"dataset_identifier":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/BillingEvent_V1/Dataset/BilledRevenue_V1","delivery_method":"S3","s3_arn":"arn:aws:s3:::example-seller-reporting-bucket","kms_key_arn":"arn:aws:kms:us-east-1:021234567890:key/12345678-1234-1234-1234-123456789012"}
      """
    Then I expect an error was raised

  @marketplacereporting @smoke
  Scenario: GetBuyerDashboardUnauthorized
    Given I create a 'Aws::MarketplaceReporting' client with config:
      """
{"region":"us-east-1","use_fips_endpoint":false,"use_dualstack_endpoint":false}
      """
    When I call the operation 'get_buyer_dashboard' with params:
      """
{"dashboard_identifier":"arn:aws:aws-marketplace::021234567890:AWSMarketplace/ReportingData/Agreement_V1/Dashboard/AgreementSummary_V1","embedding_domains":["https://localhost:8080"]}
      """
    Then I expect an error was raised
