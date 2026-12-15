# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::CostExplorer
  module Types

    # Details about the analysis.
    #
    # @!attribute [rw] savings_plans_purchase_analysis_details
    #   Details about the Savings Plans purchase analysis.
    #   @return [Types::SavingsPlansPurchaseAnalysisDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnalysisDetails AWS API Documentation
    #
    class AnalysisDetails < Struct.new(
      :savings_plans_purchase_analysis_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested analysis can't be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnalysisNotFoundException AWS API Documentation
    #
    class AnalysisNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of the analysis.
    #
    # @!attribute [rw] estimated_completion_time
    #   The estimated time for when the analysis will complete.
    #   @return [String]
    #
    # @!attribute [rw] analysis_completion_time
    #   The completion time of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_started_time
    #   The start time of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_status
    #   The status of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code used for the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_id
    #   The analysis ID that's associated with the commitment purchase
    #   analysis.
    #   @return [String]
    #
    # @!attribute [rw] commitment_purchase_analysis_configuration
    #   The configuration for the commitment purchase analysis.
    #   @return [Types::CommitmentPurchaseAnalysisConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnalysisSummary AWS API Documentation
    #
    class AnalysisSummary < Struct.new(
      :estimated_completion_time,
      :analysis_completion_time,
      :analysis_started_time,
      :analysis_status,
      :error_code,
      :analysis_id,
      :commitment_purchase_analysis_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # An unusual cost pattern. This consists of the detailed metadata and
    # the current status of the anomaly object.
    #
    # @!attribute [rw] anomaly_id
    #   The unique identifier for the anomaly.
    #   @return [String]
    #
    # @!attribute [rw] anomaly_start_date
    #   The first day the anomaly is detected.
    #   @return [String]
    #
    # @!attribute [rw] anomaly_end_date
    #   The last day the anomaly is detected.
    #   @return [String]
    #
    # @!attribute [rw] dimension_value
    #   The dimension for the anomaly (for example, an Amazon Web Services
    #   service in a service monitor).
    #   @return [String]
    #
    # @!attribute [rw] root_causes
    #   The list of identified root causes for the anomaly.
    #   @return [Array<Types::RootCause>]
    #
    # @!attribute [rw] anomaly_score
    #   The latest and maximum score for the anomaly.
    #   @return [Types::AnomalyScore]
    #
    # @!attribute [rw] impact
    #   The dollar impact for the anomaly.
    #   @return [Types::Impact]
    #
    # @!attribute [rw] monitor_arn
    #   The Amazon Resource Name (ARN) for the cost monitor that generated
    #   this anomaly.
    #   @return [String]
    #
    # @!attribute [rw] feedback
    #   The feedback value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Anomaly AWS API Documentation
    #
    class Anomaly < Struct.new(
      :anomaly_id,
      :anomaly_start_date,
      :anomaly_end_date,
      :dimension_value,
      :root_causes,
      :anomaly_score,
      :impact,
      :monitor_arn,
      :feedback)
      SENSITIVE = []
      include Aws::Structure
    end

    # The time period for an anomaly.
    #
    # @!attribute [rw] start_date
    #   The first date an anomaly was observed.
    #   @return [String]
    #
    # @!attribute [rw] end_date
    #   The last date an anomaly was observed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnomalyDateInterval AWS API Documentation
    #
    class AnomalyDateInterval < Struct.new(
      :start_date,
      :end_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # This object continuously inspects your account's cost data for
    # anomalies. It's based on `MonitorType` and `MonitorSpecification`.
    # The content consists of detailed metadata and the current status of
    # the monitor object.
    #
    # @!attribute [rw] monitor_arn
    #   The Amazon Resource Name (ARN) value.
    #   @return [String]
    #
    # @!attribute [rw] monitor_name
    #   The name of the monitor.
    #   @return [String]
    #
    # @!attribute [rw] creation_date
    #   The date when the monitor was created.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_date
    #   The date when the monitor was last updated.
    #   @return [String]
    #
    # @!attribute [rw] last_evaluated_date
    #   The date when the monitor last evaluated for anomalies.
    #   @return [String]
    #
    # @!attribute [rw] monitor_type
    #   The type of the monitor.
    #
    #   Set this to `DIMENSIONAL` for an Amazon Web Services managed
    #   monitor. Amazon Web Services managed monitors automatically track up
    #   to the top 5,000 values by cost within a dimension of your choosing.
    #   Each dimension value is evaluated independently. If you start
    #   incurring cost in a new value of your chosen dimension, it will
    #   automatically be analyzed by an Amazon Web Services managed monitor.
    #
    #   Set this to `CUSTOM` for a customer managed monitor. Customer
    #   managed monitors let you select specific dimension values that get
    #   monitored in aggregate.
    #
    #   For more information about monitor types, see [Monitor types][1] in
    #   the *Billing and Cost Management User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/cost-management/latest/userguide/getting-started-ad.html#monitor-type-def
    #   @return [String]
    #
    # @!attribute [rw] monitor_dimension
    #   For customer managed monitors, do not specify this field.
    #
    #   For Amazon Web Services managed monitors, this field controls which
    #   cost dimension is automatically analyzed by the monitor. For `TAG`
    #   and `COST_CATEGORY ` dimensions, you must also specify
    #   MonitorSpecification to configure the specific tag or cost category
    #   key to analyze.
    #   @return [String]
    #
    # @!attribute [rw] monitor_specification
    #   An [Expression][1] object used to control what costs the monitor
    #   analyzes for anomalies.
    #
    #   For Amazon Web Services managed monitors:
    #
    #   * If MonitorDimension is `SERVICE` or `LINKED_ACCOUNT`, do not
    #     specify this field
    #
    #   * If MonitorDimension is `TAG`, set this field to `{ "Tags": {
    #     "Key": "your tag key" } }`
    #
    #   * If MonitorDimension is `COST_CATEGORY`, set this field to `{
    #     "CostCategories": { "Key": "your cost category key" } }`
    #
    #   For customer managed monitors:
    #
    #   * To track linked accounts, set this field to `{ "Dimensions": {
    #     "Key": "LINKED_ACCOUNT", "Values": [ "your list of up to 10
    #     account IDs" ] } } `
    #
    #   * To track cost allocation tags, set this field to `{ "Tags": {
    #     "Key": "your tag key", "Values": [ "your list of up to 10 tag
    #     values" ] } } `
    #
    #   * To track cost categories, set this field to`{ "CostCategories": {
    #     "Key": "your cost category key", "Values": [ "your cost category
    #     value" ] } } `
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] dimensional_value_count
    #   The value for evaluated dimensions.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnomalyMonitor AWS API Documentation
    #
    class AnomalyMonitor < Struct.new(
      :monitor_arn,
      :monitor_name,
      :creation_date,
      :last_updated_date,
      :last_evaluated_date,
      :monitor_type,
      :monitor_dimension,
      :monitor_specification,
      :dimensional_value_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Quantifies the anomaly. The higher score means that it's more
    # anomalous.
    #
    # @!attribute [rw] max_score
    #   The maximum score that's observed during the `AnomalyDateInterval`.
    #   @return [Float]
    #
    # @!attribute [rw] current_score
    #   The last observed score.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnomalyScore AWS API Documentation
    #
    class AnomalyScore < Struct.new(
      :max_score,
      :current_score)
      SENSITIVE = []
      include Aws::Structure
    end

    # An `AnomalySubscription` resource (also referred to as an alert
    # subscription) sends notifications about specific anomalies that meet
    # an alerting criteria defined by you.
    #
    # You can specify the frequency of the alerts and the subscribers to
    # notify.
    #
    # Anomaly subscriptions can be associated with one or more [
    # `AnomalyMonitor` ][1] resources, and they only send notifications
    # about anomalies detected by those associated monitors. You can also
    # configure a threshold to further control which anomalies are included
    # in the notifications.
    #
    # Anomalies that don’t exceed the chosen threshold and therefore don’t
    # trigger notifications from an anomaly subscription will still be
    # available on the console and from the [ `GetAnomalies` ][2] API.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html
    # [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetAnomalies.html
    #
    # @!attribute [rw] subscription_arn
    #   The `AnomalySubscription` Amazon Resource Name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Your unique account identifier.
    #   @return [String]
    #
    # @!attribute [rw] monitor_arn_list
    #   A list of cost anomaly monitors.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subscribers
    #   A list of subscribers to notify.
    #   @return [Array<Types::Subscriber>]
    #
    # @!attribute [rw] threshold
    #   (deprecated)
    #
    #   An absolute dollar value that must be exceeded by the anomaly's
    #   total impact (see [Impact][1] for more details) for an anomaly
    #   notification to be generated.
    #
    #   This field has been deprecated. To specify a threshold, use
    #   ThresholdExpression. Continued use of Threshold will be treated as
    #   shorthand syntax for a ThresholdExpression.
    #
    #   One of Threshold or ThresholdExpression is required for this
    #   resource. You cannot specify both.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html
    #   @return [Float]
    #
    # @!attribute [rw] frequency
    #   The frequency that anomaly notifications are sent. Notifications are
    #   sent either over email (for DAILY and WEEKLY frequencies) or SNS
    #   (for IMMEDIATE frequency). For more information, see [Creating an
    #   Amazon SNS topic for anomaly notifications][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/cost-management/latest/userguide/ad-SNS.html
    #   @return [String]
    #
    # @!attribute [rw] subscription_name
    #   The name for the subscription.
    #   @return [String]
    #
    # @!attribute [rw] threshold_expression
    #   An [Expression][1] object used to specify the anomalies that you
    #   want to generate alerts for. This supports dimensions and nested
    #   expressions. The supported dimensions are
    #   `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and
    #   `ANOMALY_TOTAL_IMPACT_PERCENTAGE`, corresponding to an anomaly’s
    #   TotalImpact and TotalImpactPercentage, respectively (see [Impact][2]
    #   for more details). The supported nested expression types are `AND`
    #   and `OR`. The match option `GREATER_THAN_OR_EQUAL` is required.
    #   Values must be numbers between 0 and 10,000,000,000 in string
    #   format.
    #
    #   One of Threshold or ThresholdExpression is required for this
    #   resource. You cannot specify both.
    #
    #   The following are examples of valid ThresholdExpressions:
    #
    #   * Absolute threshold: `{ "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    #
    #   * Percentage threshold: `{ "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    #
    #   * `AND` two thresholds together: `{ "And": [ { "Dimensions": {
    #     "Key": "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, {
    #     "Dimensions": { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE",
    #     "MatchOptions": [ "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] }
    #     } ] }`
    #
    #   * `OR` two thresholds together: `{ "Or": [ { "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, {
    #     "Dimensions": { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE",
    #     "MatchOptions": [ "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] }
    #     } ] }`
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html
    #   @return [Types::Expression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/AnomalySubscription AWS API Documentation
    #
    class AnomalySubscription < Struct.new(
      :subscription_arn,
      :account_id,
      :monitor_arn_list,
      :subscribers,
      :threshold,
      :frequency,
      :subscription_name,
      :threshold_expression)
      SENSITIVE = []
      include Aws::Structure
    end

    # The error that's returned when a backfill request is already in
    # progress or was made less than 24 hours ago. Wait until the current
    # request finishes and 24 hours have passed since your last request,
    # then try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/BackfillLimitExceededException AWS API Documentation
    #
    class BackfillLimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested report expired. Update the date interval and try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/BillExpirationException AWS API Documentation
    #
    class BillExpirationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The billing view status must be `HEALTHY` to perform this action. Try
    # again when the status is `HEALTHY`.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/BillingViewHealthStatusException AWS API Documentation
    #
    class BillingViewHealthStatusException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for the commitment purchase analysis.
    #
    # @!attribute [rw] savings_plans_purchase_analysis_configuration
    #   The configuration for the Savings Plans purchase analysis.
    #   @return [Types::SavingsPlansPurchaseAnalysisConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CommitmentPurchaseAnalysisConfiguration AWS API Documentation
    #
    class CommitmentPurchaseAnalysisConfiguration < Struct.new(
      :savings_plans_purchase_analysis_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains cost or usage metric values for comparing two time periods.
    # Each value includes amounts for the baseline and comparison time
    # periods, their difference, and the unit of measurement.
    #
    # @!attribute [rw] baseline_time_period_amount
    #   The numeric value for the baseline time period measurement.
    #   @return [String]
    #
    # @!attribute [rw] comparison_time_period_amount
    #   The numeric value for the comparison time period measurement.
    #   @return [String]
    #
    # @!attribute [rw] difference
    #   The calculated difference between `ComparisonTimePeriodAmount` and
    #   `BaselineTimePeriodAmount`.
    #   @return [String]
    #
    # @!attribute [rw] unit
    #   The unit of measurement applicable to all numeric values in this
    #   comparison.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ComparisonMetricValue AWS API Documentation
    #
    class ComparisonMetricValue < Struct.new(
      :baseline_time_period_amount,
      :comparison_time_period_amount,
      :difference,
      :unit)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost allocation tag structure. This includes detailed metadata for
    # the `CostAllocationTag` object.
    #
    # @!attribute [rw] tag_key
    #   The key for the cost allocation tag.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The tag type depends on the key:
    #
    #   AWSGenerated
    #
    #   : The key starts with `aws:`. Amazon Web Services defines and
    #     applies these tags to supported Amazon Web Services resources for
    #     cost allocation purposes.
    #
    #   UserDefined
    #
    #   : The key doesn't start with `aws:`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of a cost allocation tag.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_date
    #   The tag status last changed on this date. This field is empty if the
    #   tag status has never changed.
    #   @return [String]
    #
    # @!attribute [rw] last_used_date
    #   The last month that the tag was used on an Amazon Web Services
    #   resource.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostAllocationTag AWS API Documentation
    #
    class CostAllocationTag < Struct.new(
      :tag_key,
      :type,
      :status,
      :last_updated_date,
      :last_used_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost allocation tag backfill request structure that contains
    # metadata and details of a certain backfill.
    #
    # @!attribute [rw] backfill_from
    #   The date the backfill starts from.
    #   @return [String]
    #
    # @!attribute [rw] requested_at
    #   The time when the backfill was requested.
    #   @return [String]
    #
    # @!attribute [rw] completed_at
    #   The backfill completion time.
    #   @return [String]
    #
    # @!attribute [rw] backfill_status
    #   The status of the cost allocation tag backfill request.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_at
    #   The time when the backfill status was last updated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostAllocationTagBackfillRequest AWS API Documentation
    #
    class CostAllocationTagBackfillRequest < Struct.new(
      :backfill_from,
      :requested_at,
      :completed_at,
      :backfill_status,
      :last_updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost allocation tag status. The status of a key can either be
    # active or inactive.
    #
    # @!attribute [rw] tag_key
    #   The key identifies the cost allocation tag. Use the key exactly as
    #   `ListCostAllocationTags` returns it. Tag keys are case sensitive,
    #   and some tag types have a prefix in the key.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of a cost allocation tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostAllocationTagStatusEntry AWS API Documentation
    #
    class CostAllocationTagStatusEntry < Struct.new(
      :tag_key,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a comparison of cost and usage metrics between two time
    # periods.
    #
    # @!attribute [rw] cost_and_usage_selector
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   A mapping of metric names to their comparison values.
    #   @return [Hash<String,Types::ComparisonMetricValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostAndUsageComparison AWS API Documentation
    #
    class CostAndUsageComparison < Struct.new(
      :cost_and_usage_selector,
      :metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # The structure of Cost Categories. This includes detailed metadata and
    # the set of rules for the `CostCategory` object.
    #
    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The effective start date of your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_end
    #   The effective end date of your cost category.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] rule_version
    #   The rule schema version in this particular cost category.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   The rules are processed in order. If there are multiple rules that
    #   match the line item, then the first rule to match is used to
    #   determine that cost category value.
    #   @return [Array<Types::CostCategoryRule>]
    #
    # @!attribute [rw] split_charge_rules
    #   The split charge rules that are used to allocate your charges
    #   between your cost category values.
    #   @return [Array<Types::CostCategorySplitChargeRule>]
    #
    # @!attribute [rw] processing_status
    #   The list of processing statuses for Cost Management products for a
    #   specific cost category.
    #   @return [Array<Types::CostCategoryProcessingStatus>]
    #
    # @!attribute [rw] default_value
    #   The default value for the cost category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategory AWS API Documentation
    #
    class CostCategory < Struct.new(
      :cost_category_arn,
      :effective_start,
      :effective_end,
      :name,
      :rule_version,
      :rules,
      :split_charge_rules,
      :processing_status,
      :default_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # When you create or update a cost category, you can define the
    # `CostCategoryRule` rule type as `INHERITED_VALUE`. This rule type adds
    # the flexibility to define a rule that dynamically inherits the cost
    # category value from the dimension value that's defined by
    # `CostCategoryInheritedValueDimension`. For example, suppose that you
    # want to dynamically group costs that are based on the value of a
    # specific tag key. First, choose an inherited value rule type, and then
    # choose the tag dimension and specify the tag key to use.
    #
    # @!attribute [rw] dimension_name
    #   The name of the dimension that's used to group costs.
    #
    #   If you specify `LINKED_ACCOUNT_NAME`, the cost category value is
    #   based on account name. If you specify `TAG`, the cost category value
    #   is based on the value of the specified tag key.
    #   @return [String]
    #
    # @!attribute [rw] dimension_key
    #   The key to extract cost category values. When `DimensionName` is
    #   `TAG`, you must specify `DimensionKey` as the tag key. The tag key
    #   can be up to 128 characters. Don't specify `DimensionKey` when
    #   `DimensionName` is `LINKED_ACCOUNT_NAME`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryInheritedValueDimension AWS API Documentation
    #
    class CostCategoryInheritedValueDimension < Struct.new(
      :dimension_name,
      :dimension_key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The list of processing statuses for Cost Management products for a
    # specific cost category.
    #
    # @!attribute [rw] component
    #   The Cost Management product name of the applied status.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The process status for a specific cost category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryProcessingStatus AWS API Documentation
    #
    class CostCategoryProcessingStatus < Struct.new(
      :component,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reference to a cost category containing only enough information to
    # identify the Cost Category.
    #
    # You can use this information to retrieve the full cost category
    # information using `DescribeCostCategoryDefinition`.
    #
    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The cost category's effective start date.
    #   @return [String]
    #
    # @!attribute [rw] effective_end
    #   The cost category's effective end date.
    #   @return [String]
    #
    # @!attribute [rw] number_of_rules
    #   The number of rules that are associated with a specific cost
    #   category.
    #   @return [Integer]
    #
    # @!attribute [rw] processing_status
    #   The list of processing statuses for Cost Management products for a
    #   specific cost category.
    #   @return [Array<Types::CostCategoryProcessingStatus>]
    #
    # @!attribute [rw] values
    #   A list of unique cost category values in a specific cost category.
    #   @return [Array<String>]
    #
    # @!attribute [rw] default_value
    #   The default value for the cost category.
    #   @return [String]
    #
    # @!attribute [rw] supported_resource_types
    #   The resource types supported by a specific cost category. The valid
    #   values are `billing:rispgroupsharing`, `billing:billingview`,
    #   `billing:creditsharing`, `billing:benefitlevelsharing`, and
    #   `billing:benefitgroupsharing`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryReference AWS API Documentation
    #
    class CostCategoryReference < Struct.new(
      :cost_category_arn,
      :name,
      :effective_start,
      :effective_end,
      :number_of_rules,
      :processing_status,
      :values,
      :default_value,
      :supported_resource_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # A reference to a cost category association that contains information
    # on an associated resource.
    #
    # @!attribute [rw] resource_arn
    #   The unique identifier for an associated resource. For benefit level
    #   sharing, the ARN is
    #   `arn:aws:billing::<accountId>:benefitlevelsharing/<ri|sp>/<benefitId>/<prioritized|restricted>`
    #   or
    #   `arn:aws:billing::<payerAccountId>:benefitlevelsharing/credit/<creditId>`.
    #   For a Reserved Instance, `<accountId>` is the management account.
    #   For a Savings Plan, it's the account that owns the Savings Plan.
    #   For benefit group sharing, the ARN is
    #   `arn:aws:billing::<payerAccountId>:benefitgroupsharing/<risp|credit>/<payerAccountId>`.
    #   @return [String]
    #
    # @!attribute [rw] cost_category_name
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryResourceAssociation AWS API Documentation
    #
    class CostCategoryResourceAssociation < Struct.new(
      :resource_arn,
      :cost_category_name,
      :cost_category_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Rules are processed in order. If there are multiple rules that match
    # the line item, then the first rule to match is used to determine that
    # cost category value.
    #
    # @!attribute [rw] value
    #   The cost category value that Amazon Web Services assigns to a cost
    #   when the cost matches the `Rule` expression. You must specify
    #   `Value` for `REGULAR` rules. Don't specify it for `INHERITED_VALUE`
    #   rules. These rules take their value from `InheritedValue`.
    #   @return [String]
    #
    # @!attribute [rw] rule
    #   An [Expression][1] object used to categorize costs. This supports
    #   dimensions, tags, cost categories, product attributes, and nested
    #   expressions. You must specify `Rule` for `REGULAR` rules. Don't
    #   specify it for `INHERITED_VALUE` rules.
    #
    #   The supported dimensions are `LINKED_ACCOUNT`,
    #   `LINKED_ACCOUNT_NAME`, `SERVICE`, `SERVICE_CODE`, `RECORD_TYPE`,
    #   `REGION`, `USAGE_TYPE`, and `BILLING_ENTITY`.
    #
    #   `SERVICE` is the service name that Amazon Web Services Cost Explorer
    #   shows, such as `EC2 - Other`. `SERVICE_CODE` is the product code as
    #   shown in the Amazon Web Services Cost and Usage Report, such as
    #   `AmazonEC2`. They are separate dimensions.
    #
    #   Tags, cost categories, product attributes, and the
    #   `LINKED_ACCOUNT_NAME`, `SERVICE`, and `USAGE_TYPE` dimensions
    #   support the `CONTAINS`, `STARTS_WITH`, and `ENDS_WITH` match
    #   options. Only tags support the `ABSENT` match option.
    #
    #   For the product attribute keys and how product attribute conditions
    #   match, see [Product attributes][2] in the *Billing and Cost
    #   Management User Guide*.
    #
    #   For more information about supported dimensions and operations, see
    #   [Supported dimensions][3] and [Supported operations][4] in the
    #   *Billing and Cost Management User Guide*.
    #
    #   `RECORD_TYPE` is a dimension used for Cost Explorer APIs, and is
    #   also supported for cost category expressions. This dimension uses
    #   different terms, depending on whether you're using the console or
    #   API/JSON editor. For a detailed comparison, see [Term
    #   Comparisons][5] in the *Billing and Cost Management User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   [2]: https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-product-attributes
    #   [3]: https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-dimensions
    #   [4]: https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-ops
    #   [5]: https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html#cost-categories-terms
    #   @return [Types::Expression]
    #
    # @!attribute [rw] inherited_value
    #   The value the line item is categorized as if the line item contains
    #   the matched dimension.
    #   @return [Types::CostCategoryInheritedValueDimension]
    #
    # @!attribute [rw] type
    #   You can define the `CostCategoryRule` rule type as either `REGULAR`
    #   or `INHERITED_VALUE`. The `INHERITED_VALUE` rule type adds the
    #   flexibility to define a rule that dynamically inherits the cost
    #   category value. This value is from the dimension value that's
    #   defined by `CostCategoryInheritedValueDimension`. For example,
    #   suppose that you want to costs to be dynamically grouped based on
    #   the value of a specific tag key. First, choose an inherited value
    #   rule type, and then choose the tag dimension and specify the tag key
    #   to use.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryRule AWS API Documentation
    #
    class CostCategoryRule < Struct.new(
      :value,
      :rule,
      :inherited_value,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Use the split charge rule to split the cost of one cost category value
    # across several other target values.
    #
    # @!attribute [rw] source
    #   The cost category value that you want to split. That value can't be
    #   used as a source or a target in other split charge rules. To
    #   indicate uncategorized costs, you can use an empty string as the
    #   source.
    #   @return [String]
    #
    # @!attribute [rw] targets
    #   The cost category values that you want to split costs across. These
    #   values can't be used as a source in other split charge rules.
    #   @return [Array<String>]
    #
    # @!attribute [rw] method
    #   The method that's used to define how to split your source costs
    #   across your targets.
    #
    #   `Proportional` – Allocates charges across your targets based on the
    #   proportional weighted cost of each target.
    #
    #   `Fixed` – Allocates charges across your targets based on your
    #   defined allocation percentage.
    #
    #   `Even` – Allocates costs evenly across all targets.
    #   @return [String]
    #
    # @!attribute [rw] parameters
    #   The parameters for a split charge method. This is only required for
    #   the `FIXED` method.
    #
    #   For the `FIXED` method, specify one `ALLOCATION_PERCENTAGES`
    #   parameter with one value for each target, in the same order as
    #   `Targets`. Each value must be a positive number, and the values must
    #   add up to 100. Use `ALLOCATION_PERCENTAGES` only with the `FIXED`
    #   method.
    #   @return [Array<Types::CostCategorySplitChargeRuleParameter>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategorySplitChargeRule AWS API Documentation
    #
    class CostCategorySplitChargeRule < Struct.new(
      :source,
      :targets,
      :method,
      :parameters)
      SENSITIVE = []
      include Aws::Structure
    end

    # The parameters for a split charge method.
    #
    # @!attribute [rw] type
    #   The parameter type.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The parameter values. For `ALLOCATION_PERCENTAGES`, specify one
    #   percentage for each target, in the same order as `Targets`. The
    #   percentages must add up to 100.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategorySplitChargeRuleParameter AWS API Documentation
    #
    class CostCategorySplitChargeRuleParameter < Struct.new(
      :type,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Cost Categories values used for filtering the costs.
    #
    # In operations that support `ABSENT`, such as `GetCostAndUsage`, you
    # can filter on resources that aren't mapped to any Cost Categories.
    # Set `MatchOptions` to `ABSENT` and omit `Key` and `Values`. Not all
    # operations support `ABSENT`. For example, `GetReservationCoverage`,
    # `GetSavingsPlansCoverage`, and cost category rules don't.
    #
    # To filter on resources without a given Cost Categories key, set
    # `MatchOptions` to `ABSENT`, specify the `Key`, and omit `Values`.
    #
    # A `Key` without `Values` doesn't apply `ABSENT`. In Cost Explorer
    # operations such as `GetCostAndUsage`, unless `MatchOptions` includes
    # `ABSENT`, you must specify both `Key` and `Values`, or the request
    # fails with a `ValidationException`.
    #
    # If `MatchOptions` includes `ABSENT` and you also specify `Values`, the
    # request fails with a `ValidationException`.
    #
    # @!attribute [rw] key
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The specific value of the cost category.
    #   @return [Array<String>]
    #
    # @!attribute [rw] match_options
    #   The match options that you can use to filter your results. The
    #   supported values depend on the operation. Refer to the documentation
    #   for each specific API to see what is supported. For example,
    #   `GetCostAndUsage` supports the following values:
    #
    #   * `EQUALS` - Matches values exactly.
    #
    #   * `ABSENT` - Matches costs that don't have a value for the key.
    #
    #   * `CASE_SENSITIVE` - Matches values with case sensitivity.
    #
    #   The default values for `MatchOptions` are `EQUALS` and
    #   `CASE_SENSITIVE`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostCategoryValues AWS API Documentation
    #
    class CostCategoryValues < Struct.new(
      :key,
      :values,
      :match_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a collection of cost drivers and their associated metrics
    # for cost comparison analysis.
    #
    # @!attribute [rw] cost_selector
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   A mapping of metric names to their comparison values.
    #   @return [Hash<String,Types::ComparisonMetricValue>]
    #
    # @!attribute [rw] cost_drivers
    #   An array of cost drivers, each representing a cost difference
    #   between the baseline and comparison time periods. Each entry also
    #   includes a metric delta (for example, usage change) that contributed
    #   to the cost variance, along with the identifier and type of change.
    #   @return [Array<Types::CostDriver>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostComparisonDriver AWS API Documentation
    #
    class CostComparisonDriver < Struct.new(
      :cost_selector,
      :metrics,
      :cost_drivers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents factors that contribute to cost variations between the
    # baseline and comparison time periods, including the type of driver, an
    # identifier of the driver, and associated metrics.
    #
    # @!attribute [rw] type
    #   The category or classification of the cost driver.
    #
    #   Values include: BUNDLED\_DISCOUNT, CREDIT, OUT\_OF\_CYCLE\_CHARGE,
    #   REFUND, RECURRING\_RESERVATION\_FEE, RESERVATION\_USAGE,
    #   RI\_VOLUME\_DISCOUNT, SAVINGS\_PLAN\_USAGE,
    #   SAVINGS\_PLAN\_RECURRING\_FEE, SUPPORT\_FEE, TAX,
    #   UPFRONT\_RESERVATION\_FEE, USAGE\_CHANGE, COMMITMENT
    #   @return [String]
    #
    # @!attribute [rw] name
    #   The specific identifier of the cost driver.
    #   @return [String]
    #
    # @!attribute [rw] metrics
    #   A mapping of metric names to their comparison values, measuring the
    #   impact of this cost driver.
    #   @return [Hash<String,Types::ComparisonMetricValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CostDriver AWS API Documentation
    #
    class CostDriver < Struct.new(
      :type,
      :name,
      :metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of instance usage that a reservation covered.
    #
    # @!attribute [rw] coverage_hours
    #   The amount of instance usage that the reservation covered, in hours.
    #   @return [Types::CoverageHours]
    #
    # @!attribute [rw] coverage_normalized_units
    #   The amount of instance usage that the reservation covered, in
    #   normalized units.
    #   @return [Types::CoverageNormalizedUnits]
    #
    # @!attribute [rw] coverage_cost
    #   The cost of the On-Demand Instance usage that reservations didn't
    #   cover, at public On-Demand rates.
    #   @return [Types::CoverageCost]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Coverage AWS API Documentation
    #
    class Coverage < Struct.new(
      :coverage_hours,
      :coverage_normalized_units,
      :coverage_cost)
      SENSITIVE = []
      include Aws::Structure
    end

    # Reservation coverage for a specified period, in hours.
    #
    # @!attribute [rw] time_period
    #   The period that this coverage was used over.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] groups
    #   The groups of instances that the reservation covered.
    #   @return [Array<Types::ReservationCoverageGroup>]
    #
    # @!attribute [rw] total
    #   The total reservation coverage, in hours.
    #   @return [Types::Coverage]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CoverageByTime AWS API Documentation
    #
    class CoverageByTime < Struct.new(
      :time_period,
      :groups,
      :total)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost of the On-Demand Instance usage that reservations didn't
    # cover.
    #
    # @!attribute [rw] on_demand_cost
    #   The cost of the On-Demand Instance usage that reservations didn't
    #   cover (the usage in `OnDemandHours`), at public On-Demand rates. It
    #   doesn't include Spot usage or usage that Savings Plans covered.
    #   This isn't your billed cost. It's 0 for usage that has no public
    #   On-Demand rate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CoverageCost AWS API Documentation
    #
    class CoverageCost < Struct.new(
      :on_demand_cost)
      SENSITIVE = []
      include Aws::Structure
    end

    # How long a running instance either used a reservation or was
    # On-Demand.
    #
    # @!attribute [rw] on_demand_hours
    #   The number of instance running hours that On-Demand Instances
    #   covered.
    #   @return [String]
    #
    # @!attribute [rw] reserved_hours
    #   The number of instance running hours that reservations covered.
    #   @return [String]
    #
    # @!attribute [rw] total_running_hours
    #   The total instance usage, in hours.
    #   @return [String]
    #
    # @!attribute [rw] coverage_hours_percentage
    #   The percentage of instance hours that a reservation covered.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CoverageHours AWS API Documentation
    #
    class CoverageHours < Struct.new(
      :on_demand_hours,
      :reserved_hours,
      :total_running_hours,
      :coverage_hours_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of instance usage, in normalized units. You can use
    # normalized units to see your EC2 usage for multiple sizes of instances
    # in a uniform way. For example, suppose that you run an xlarge instance
    # and a 2xlarge instance. If you run both instances for the same amount
    # of time, the 2xlarge instance uses twice as much of your reservation
    # as the xlarge instance, even though both instances show only one
    # instance-hour. When you use normalized units instead of
    # instance-hours, the xlarge instance used 8 normalized units, and the
    # 2xlarge instance used 16 normalized units.
    #
    # For more information, see [Modifying Reserved Instances][1] in the
    # *Amazon Elastic Compute Cloud User Guide for Linux Instances*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ri-modifying.html
    #
    # @!attribute [rw] on_demand_normalized_units
    #   The number of normalized units that are covered by On-Demand
    #   Instances instead of a reservation.
    #   @return [String]
    #
    # @!attribute [rw] reserved_normalized_units
    #   The number of normalized units that a reservation covers.
    #   @return [String]
    #
    # @!attribute [rw] total_running_normalized_units
    #   The total number of normalized units that you used.
    #   @return [String]
    #
    # @!attribute [rw] coverage_normalized_units_percentage
    #   The percentage of your used instance normalized units that a
    #   reservation covers.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CoverageNormalizedUnits AWS API Documentation
    #
    class CoverageNormalizedUnits < Struct.new(
      :on_demand_normalized_units,
      :reserved_normalized_units,
      :total_running_normalized_units,
      :coverage_normalized_units_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_monitor
    #   The cost anomaly detection monitor object that you want to create.
    #   @return [Types::AnomalyMonitor]
    #
    # @!attribute [rw] resource_tags
    #   An optional list of tags to associate with the specified [
    #   `AnomalyMonitor` ][1]. You can use resource tags to control access
    #   to your `monitor` using IAM policies.
    #
    #   Each tag consists of a key and a value, and each key must be unique
    #   for the resource. The following restrictions apply to resource tags:
    #
    #   * Although the maximum number of array members is 200, you can
    #     assign a maximum of 50 user-tags to one resource. The remaining
    #     are reserved for Amazon Web Services use
    #
    #   * The maximum length of a key is 128 characters
    #
    #   * The maximum length of a value is 256 characters
    #
    #   * Keys and values can only contain alphanumeric characters, spaces,
    #     and any of the following: `_.:/=+@-`
    #
    #   * Keys and values are case sensitive
    #
    #   * Keys and values are trimmed for any leading or trailing
    #     whitespaces
    #
    #   * Don’t use `aws:` as a prefix for your keys. This prefix is
    #     reserved for Amazon Web Services use
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html
    #   @return [Array<Types::ResourceTag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateAnomalyMonitorRequest AWS API Documentation
    #
    class CreateAnomalyMonitorRequest < Struct.new(
      :anomaly_monitor,
      :resource_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] monitor_arn
    #   The unique identifier of your newly created cost anomaly detection
    #   monitor.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateAnomalyMonitorResponse AWS API Documentation
    #
    class CreateAnomalyMonitorResponse < Struct.new(
      :monitor_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_subscription
    #   The cost anomaly subscription object that you want to create.
    #   @return [Types::AnomalySubscription]
    #
    # @!attribute [rw] resource_tags
    #   An optional list of tags to associate with the specified [
    #   `AnomalySubscription` ][1]. You can use resource tags to control
    #   access to your `subscription` using IAM policies.
    #
    #   Each tag consists of a key and a value, and each key must be unique
    #   for the resource. The following restrictions apply to resource tags:
    #
    #   * Although the maximum number of array members is 200, you can
    #     assign a maximum of 50 user-tags to one resource. The remaining
    #     are reserved for Amazon Web Services use
    #
    #   * The maximum length of a key is 128 characters
    #
    #   * The maximum length of a value is 256 characters
    #
    #   * Keys and values can only contain alphanumeric characters, spaces,
    #     and any of the following: `_.:/=+@-`
    #
    #   * Keys and values are case sensitive
    #
    #   * Keys and values are trimmed for any leading or trailing
    #     whitespaces
    #
    #   * Don’t use `aws:` as a prefix for your keys. This prefix is
    #     reserved for Amazon Web Services use
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html
    #   @return [Array<Types::ResourceTag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateAnomalySubscriptionRequest AWS API Documentation
    #
    class CreateAnomalySubscriptionRequest < Struct.new(
      :anomaly_subscription,
      :resource_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] subscription_arn
    #   The unique identifier of your newly created cost anomaly
    #   subscription.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateAnomalySubscriptionResponse AWS API Documentation
    #
    class CreateAnomalySubscriptionResponse < Struct.new(
      :subscription_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] name
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The cost category's effective start date. It can only be a billing
    #   start date (first day of the month). If the date isn't provided,
    #   it's the first day of the current month. Dates can't be before the
    #   previous twelve months, or in the future.
    #   @return [String]
    #
    # @!attribute [rw] rule_version
    #   The rule schema version in this particular cost category.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   The cost category rules used to categorize costs. For more
    #   information, see [CostCategoryRule][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html
    #   @return [Array<Types::CostCategoryRule>]
    #
    # @!attribute [rw] default_value
    #   The default value for the cost category.
    #   @return [String]
    #
    # @!attribute [rw] split_charge_rules
    #   The split charge rules used to allocate your charges between your
    #   cost category values.
    #   @return [Array<Types::CostCategorySplitChargeRule>]
    #
    # @!attribute [rw] resource_tags
    #   An optional list of tags to associate with the specified [
    #   `CostCategory` ][1]. You can use resource tags to control access to
    #   your `cost category` using IAM policies.
    #
    #   Each tag consists of a key and a value, and each key must be unique
    #   for the resource. The following restrictions apply to resource tags:
    #
    #   * Although the maximum number of array members is 200, you can
    #     assign a maximum of 50 user-tags to one resource. The remaining
    #     are reserved for Amazon Web Services use
    #
    #   * The maximum length of a key is 128 characters
    #
    #   * The maximum length of a value is 256 characters
    #
    #   * Keys and values can only contain alphanumeric characters, spaces,
    #     and any of the following: `_.:/=+@-`
    #
    #   * Keys and values are case sensitive
    #
    #   * Keys and values are trimmed for any leading or trailing
    #     whitespaces
    #
    #   * Don’t use `aws:` as a prefix for your keys. This prefix is
    #     reserved for Amazon Web Services use
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html
    #   @return [Array<Types::ResourceTag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateCostCategoryDefinitionRequest AWS API Documentation
    #
    class CreateCostCategoryDefinitionRequest < Struct.new(
      :name,
      :effective_start,
      :rule_version,
      :rules,
      :default_value,
      :split_charge_rules,
      :resource_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your newly created cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The cost category's effective start date. It can only be a billing
    #   start date (first day of the month).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CreateCostCategoryDefinitionResponse AWS API Documentation
    #
    class CreateCostCategoryDefinitionResponse < Struct.new(
      :cost_category_arn,
      :effective_start)
      SENSITIVE = []
      include Aws::Structure
    end

    # Context about the current instance.
    #
    # @!attribute [rw] resource_id
    #   Resource ID of the current instance.
    #   @return [String]
    #
    # @!attribute [rw] instance_name
    #   The name that you given an instance. This field shows as blank if
    #   you haven't given the instance a name.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Cost allocation resource tags that are applied to the instance.
    #   @return [Array<Types::TagValues>]
    #
    # @!attribute [rw] resource_details
    #   Details about the resource and utilization.
    #   @return [Types::ResourceDetails]
    #
    # @!attribute [rw] resource_utilization
    #   Utilization information of the current instance during the lookback
    #   period.
    #   @return [Types::ResourceUtilization]
    #
    # @!attribute [rw] reservation_covered_hours_in_lookback_period
    #   The number of hours during the lookback period that's covered by
    #   reservations.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_covered_hours_in_lookback_period
    #   The number of hours during the lookback period that's covered by
    #   Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] on_demand_hours_in_lookback_period
    #   The number of hours during the lookback period that's billed at
    #   On-Demand rates.
    #   @return [String]
    #
    # @!attribute [rw] total_running_hours_in_lookback_period
    #   The total number of hours that the instance ran during the lookback
    #   period.
    #   @return [String]
    #
    # @!attribute [rw] monthly_cost
    #   The current On-Demand cost of operating this instance on a monthly
    #   basis.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to calculate the
    #   costs for this instance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/CurrentInstance AWS API Documentation
    #
    class CurrentInstance < Struct.new(
      :resource_id,
      :instance_name,
      :tags,
      :resource_details,
      :resource_utilization,
      :reservation_covered_hours_in_lookback_period,
      :savings_plans_covered_hours_in_lookback_period,
      :on_demand_hours_in_lookback_period,
      :total_running_hours_in_lookback_period,
      :monthly_cost,
      :currency_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested data is unavailable.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DataUnavailableException AWS API Documentation
    #
    class DataUnavailableException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The time period of the request.
    #
    # @!attribute [rw] start
    #   The beginning of the time period. The start date is inclusive. For
    #   example, if `start` is `2017-01-01`, Amazon Web Services retrieves
    #   cost and usage data starting at `2017-01-01` up to the end date. The
    #   start date must be equal to or no later than the current date to
    #   avoid a validation error.
    #   @return [String]
    #
    # @!attribute [rw] end
    #   The end of the time period. The end date is exclusive. For example,
    #   if `end` is `2017-05-01`, Amazon Web Services retrieves cost and
    #   usage data from the start date up to, but not including,
    #   `2017-05-01`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DateInterval AWS API Documentation
    #
    class DateInterval < Struct.new(
      :start,
      :end)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] monitor_arn
    #   The unique identifier of the cost anomaly monitor that you want to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteAnomalyMonitorRequest AWS API Documentation
    #
    class DeleteAnomalyMonitorRequest < Struct.new(
      :monitor_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteAnomalyMonitorResponse AWS API Documentation
    #
    class DeleteAnomalyMonitorResponse < Aws::EmptyStructure; end

    # @!attribute [rw] subscription_arn
    #   The unique identifier of the cost anomaly subscription that you want
    #   to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteAnomalySubscriptionRequest AWS API Documentation
    #
    class DeleteAnomalySubscriptionRequest < Struct.new(
      :subscription_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteAnomalySubscriptionResponse AWS API Documentation
    #
    class DeleteAnomalySubscriptionResponse < Aws::EmptyStructure; end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteCostCategoryDefinitionRequest AWS API Documentation
    #
    class DeleteCostCategoryDefinitionRequest < Struct.new(
      :cost_category_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_end
    #   The effective end date of the cost category after you delete it. The
    #   deleted cost category doesn't categorize costs after this date.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DeleteCostCategoryDefinitionResponse AWS API Documentation
    #
    class DeleteCostCategoryDefinitionResponse < Struct.new(
      :cost_category_arn,
      :effective_end)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_on
    #   The date when the cost category was effective.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DescribeCostCategoryDefinitionRequest AWS API Documentation
    #
    class DescribeCostCategoryDefinitionRequest < Struct.new(
      :cost_category_arn,
      :effective_on)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category
    #   The structure of Cost Categories. This includes detailed metadata
    #   and the set of rules for the `CostCategory` object.
    #   @return [Types::CostCategory]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DescribeCostCategoryDefinitionResponse AWS API Documentation
    #
    class DescribeCostCategoryDefinitionResponse < Struct.new(
      :cost_category)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata that you can use to filter and group your results. You
    # can use `GetDimensionValues` to find specific values.
    #
    # @!attribute [rw] key
    #   The names of the metadata types that you can use to filter and group
    #   your results. For example, `AZ` returns a list of Availability
    #   Zones.
    #
    #   Not all dimensions are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   `LINKED_ACCOUNT_NAME` and `SERVICE_CODE` can only be used in
    #   [CostCategoryRule][1].
    #
    #   `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and
    #   `ANOMALY_TOTAL_IMPACT_PERCENTAGE` can only be used in
    #   [AnomalySubscriptions][2].
    #
    #   Use `PRODUCT_ATTRIBUTE` only as the `Dimension` in
    #   `GetDimensionValues`. To filter or group by product attributes, use
    #   the `ProductAttributes` field of `Expression` or the
    #   `PRODUCT_ATTRIBUTE` group type.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The metadata values that you can use to filter and group your
    #   results. You can use `GetDimensionValues` to find specific values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] match_options
    #   The match options that you can use to filter your results.
    #
    #   The supported `MatchOptions` values depend on the operation. Refer
    #   to the documentation for each specific API to see what is supported.
    #   For example, for `Dimensions` filters, `GetCostAndUsage` supports
    #   only `EQUALS` and `CASE_SENSITIVE`. Other match options are
    #   supported only by specific operations, such as cost category rules
    #   and anomaly subscriptions.
    #
    #   The default values for `MatchOptions` are `EQUALS` and
    #   `CASE_SENSITIVE`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DimensionValues AWS API Documentation
    #
    class DimensionValues < Struct.new(
      :key,
      :values,
      :match_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # The metadata of a specific type that you can use to filter and group
    # your results. You can use `GetDimensionValues` to find specific
    # values.
    #
    # @!attribute [rw] value
    #   The value of a dimension with a specific attribute.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attribute that applies to a specific `Dimension`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DimensionValuesWithAttributes AWS API Documentation
    #
    class DimensionValuesWithAttributes < Struct.new(
      :value,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The field that contains a list of disk (local storage) metrics that
    # are associated with the current instance.
    #
    # @!attribute [rw] disk_read_ops_per_second
    #   The maximum number of read operations per second.
    #   @return [String]
    #
    # @!attribute [rw] disk_write_ops_per_second
    #   The maximum number of write operations per second.
    #   @return [String]
    #
    # @!attribute [rw] disk_read_bytes_per_second
    #   The maximum read throughput operations per second.
    #   @return [String]
    #
    # @!attribute [rw] disk_write_bytes_per_second
    #   The maximum write throughput operations per second.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DiskResourceUtilization AWS API Documentation
    #
    class DiskResourceUtilization < Struct.new(
      :disk_read_ops_per_second,
      :disk_write_ops_per_second,
      :disk_read_bytes_per_second,
      :disk_write_bytes_per_second)
      SENSITIVE = []
      include Aws::Structure
    end

    # The DynamoDB reservations that Amazon Web Services recommends that you
    # purchase.
    #
    # @!attribute [rw] capacity_units
    #   The capacity unit of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/DynamoDBCapacityDetails AWS API Documentation
    #
    class DynamoDBCapacityDetails < Struct.new(
      :capacity_units,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # The EBS field that contains a list of EBS metrics that are associated
    # with the current instance.
    #
    # @!attribute [rw] ebs_read_ops_per_second
    #   The maximum number of read operations per second.
    #   @return [String]
    #
    # @!attribute [rw] ebs_write_ops_per_second
    #   The maximum number of write operations per second.
    #   @return [String]
    #
    # @!attribute [rw] ebs_read_bytes_per_second
    #   The maximum size of read operations per second
    #   @return [String]
    #
    # @!attribute [rw] ebs_write_bytes_per_second
    #   The maximum size of write operations per second.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/EBSResourceUtilization AWS API Documentation
    #
    class EBSResourceUtilization < Struct.new(
      :ebs_read_ops_per_second,
      :ebs_write_ops_per_second,
      :ebs_read_bytes_per_second,
      :ebs_write_bytes_per_second)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Amazon EC2 reservations that Amazon Web Services
    # recommends that you purchase.
    #
    # @!attribute [rw] family
    #   The instance family of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The type of instance that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] availability_zone
    #   The Availability Zone of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the recommended reservation. The platform is the
    #   specific combination of operating system, license model, and
    #   software on an instance.
    #   @return [String]
    #
    # @!attribute [rw] tenancy
    #   Determines whether the recommended reservation is dedicated or
    #   shared.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current-generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/EC2InstanceDetails AWS API Documentation
    #
    class EC2InstanceDetails < Struct.new(
      :family,
      :instance_type,
      :region,
      :availability_zone,
      :platform,
      :tenancy,
      :current_generation,
      :size_flex_eligible)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details on the Amazon EC2 Resource.
    #
    # @!attribute [rw] hourly_on_demand_rate
    #   The hourly public On-Demand rate for the instance type.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The type of Amazon Web Services instance.
    #   @return [String]
    #
    # @!attribute [rw] platform
    #   The platform of the Amazon Web Services instance. The platform is
    #   the specific combination of operating system, license model, and
    #   software on an instance.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the instance.
    #   @return [String]
    #
    # @!attribute [rw] sku
    #   The SKU of the product.
    #   @return [String]
    #
    # @!attribute [rw] memory
    #   The memory capacity of the Amazon Web Services instance.
    #   @return [String]
    #
    # @!attribute [rw] network_performance
    #   The network performance capacity of the Amazon Web Services
    #   instance.
    #   @return [String]
    #
    # @!attribute [rw] storage
    #   The disk storage of the Amazon Web Services instance. This doesn't
    #   include EBS storage.
    #   @return [String]
    #
    # @!attribute [rw] vcpu
    #   The number of VCPU cores in the Amazon Web Services instance type.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/EC2ResourceDetails AWS API Documentation
    #
    class EC2ResourceDetails < Struct.new(
      :hourly_on_demand_rate,
      :instance_type,
      :platform,
      :region,
      :sku,
      :memory,
      :network_performance,
      :storage,
      :vcpu)
      SENSITIVE = []
      include Aws::Structure
    end

    # Utilization metrics for the instance.
    #
    # @!attribute [rw] max_cpu_utilization_percentage
    #   The maximum observed or expected CPU utilization of the instance.
    #   @return [String]
    #
    # @!attribute [rw] max_memory_utilization_percentage
    #   The maximum observed or expected memory utilization of the instance.
    #   @return [String]
    #
    # @!attribute [rw] max_storage_utilization_percentage
    #   The maximum observed or expected storage utilization of the
    #   instance. This doesn't include EBS storage.
    #   @return [String]
    #
    # @!attribute [rw] ebs_resource_utilization
    #   The EBS field that contains a list of EBS metrics that are
    #   associated with the current instance.
    #   @return [Types::EBSResourceUtilization]
    #
    # @!attribute [rw] disk_resource_utilization
    #   The field that contains a list of disk (local storage) metrics that
    #   are associated with the current instance.
    #   @return [Types::DiskResourceUtilization]
    #
    # @!attribute [rw] network_resource_utilization
    #   The network field that contains a list of network metrics that are
    #   associated with the current instance.
    #   @return [Types::NetworkResourceUtilization]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/EC2ResourceUtilization AWS API Documentation
    #
    class EC2ResourceUtilization < Struct.new(
      :max_cpu_utilization_percentage,
      :max_memory_utilization_percentage,
      :max_storage_utilization_percentage,
      :ebs_resource_utilization,
      :disk_resource_utilization,
      :network_resource_utilization)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Amazon EC2 hardware specifications that you want Amazon Web
    # Services to provide recommendations for.
    #
    # @!attribute [rw] offering_class
    #   Indicates whether you want a recommendation for standard or
    #   convertible reservations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/EC2Specification AWS API Documentation
    #
    class EC2Specification < Struct.new(
      :offering_class)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Amazon OpenSearch Service reservations that Amazon
    # Web Services recommends that you purchase.
    #
    # @!attribute [rw] instance_class
    #   The class of instance that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] instance_size
    #   The size of instance that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current-generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ESInstanceDetails AWS API Documentation
    #
    class ESInstanceDetails < Struct.new(
      :instance_class,
      :instance_size,
      :region,
      :current_generation,
      :size_flex_eligible)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Amazon ElastiCache reservations that Amazon Web
    # Services recommends that you purchase.
    #
    # @!attribute [rw] family
    #   The instance family of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   The type of node that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] product_description
    #   The description of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ElastiCacheInstanceDetails AWS API Documentation
    #
    class ElastiCacheInstanceDetails < Struct.new(
      :family,
      :node_type,
      :region,
      :product_description,
      :current_generation,
      :size_flex_eligible)
      SENSITIVE = []
      include Aws::Structure
    end

    # Use `Expression` to filter in various Cost Explorer APIs.
    #
    # Not all `Expression` types are supported in each API. Refer to the
    # documentation for each specific API to see what is supported.
    #
    # There are two patterns:
    #
    # * Simple dimension values.
    #
    #   * There are four types of simple dimension values: `CostCategories`,
    #     `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #     * Specify the `CostCategories` field to define a filter that acts
    #       on Cost Categories.
    #
    #     * Specify the `Tags` field to define a filter that acts on Cost
    #       Allocation Tags.
    #
    #     * Specify the `Dimensions` field to define a filter that acts on
    #       the [ `DimensionValues` ][1].
    #
    #     * Specify the `ProductAttributes` field to define a filter that
    #       acts on the product attributes of supported services, such as
    #       Amazon Bedrock. Only `GetCostAndUsage`,
    #       `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #       `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #       `CostCategoryRule` support `ProductAttributes`. For the
    #       supported services, keys and `SERVICE` filter rules, see [
    #       `ProductAttributeValues` ][2].
    #   * For each filter type, you can set the dimension name and values
    #     for the filters that you plan to use.
    #
    #     * For example, you can filter for `REGION==us-east-1 OR
    #       REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #       Region is a full name (for example, `REGION==US East (N.
    #       Virginia)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #       "us-west-1" ] } }`
    #
    #     * As shown in the previous example, lists of dimension values are
    #       combined with `OR` when applying the filter.
    #   * You can also set different match options to further control how
    #     the filter behaves. Not all APIs support match options. Refer to
    #     the documentation for each specific API to see what is supported.
    #
    #     * For example, you can filter for linked account names that start
    #       with "a".
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME", "MatchOptions":
    #       [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    # * Compound `Expression` types with logical operations.
    #
    #   * You can use multiple `Expression` types and the logical operators
    #     `AND/OR/NOT` to create a list of one or more `Expression` objects.
    #     By doing this, you can filter by more advanced options.
    #
    #   * For example, you can filter by `((REGION == us-east-1 OR REGION ==
    #     us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #     DataTransfer)`.
    #
    #   * The corresponding `Expression` for this example is as follows: `{
    #     "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values": [
    #     "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #     "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #     "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #   <note markdown="1"> Because each `Expression` can have only one operator, the service
    #   returns an error if more than one is specified. The following
    #   example shows an `Expression` object that creates an error: ` {
    #   "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #   "DataTransfer" ] } } `
    #
    #    The following is an example of the corresponding error message:
    #   `"Expression has more than one roots. Only one root operator is
    #   allowed for each expression: And, Or, Not, Dimensions, Tags,
    #   CostCategories"`
    #
    #    </note>
    #
    # <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR and
    # NOT isn't supported. OR isn't supported between different
    # dimensions, or dimensions and tags. NOT operators aren't supported.
    # Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    # `RIGHTSIZING_TYPE`.
    #
    #  For the `GetReservationPurchaseRecommendation` action, only NOT is
    # supported. AND and OR aren't supported. Dimensions are limited to
    # `LINKED_ACCOUNT`.
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    # [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #
    # @!attribute [rw] or
    #   Return results that match either `Dimension` object.
    #   @return [Array<Types::Expression>]
    #
    # @!attribute [rw] and
    #   Return results that match both `Dimension` objects.
    #   @return [Array<Types::Expression>]
    #
    # @!attribute [rw] not
    #   Return results that don't match a `Dimension` object.
    #   @return [Types::Expression]
    #
    # @!attribute [rw] dimensions
    #   The specific `Dimension` to use for `Expression`.
    #   @return [Types::DimensionValues]
    #
    # @!attribute [rw] tags
    #   The specific `Tag` to use for `Expression`.
    #   @return [Types::TagValues]
    #
    # @!attribute [rw] cost_categories
    #   The filter that's based on `CostCategory` values.
    #   @return [Types::CostCategoryValues]
    #
    # @!attribute [rw] product_attributes
    #   The filter that's based on `ProductAttributeValues`. Use it to
    #   filter the costs of supported services, such as Amazon Bedrock, by
    #   product attributes. The following operations support this filter:
    #   `GetCostAndUsage`, `GetCostAndUsageWithResources`,
    #   `GetDimensionValues` (in the `COST_AND_USAGE` context), `GetTags`,
    #   and `GetCostCategories`. Cost category rules also support product
    #   attributes. For more information, see [CostCategoryRule][1]. For the
    #   supported services and keys, see [ `ProductAttributeValues` ][2].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::ProductAttributeValues]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Expression AWS API Documentation
    #
    class Expression < Struct.new(
      :or,
      :and,
      :not,
      :dimensions,
      :tags,
      :cost_categories,
      :product_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # The forecast that's created for your query.
    #
    # @!attribute [rw] time_period
    #   The period of time that the forecast covers.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] mean_value
    #   The mean value of the forecast.
    #   @return [String]
    #
    # @!attribute [rw] prediction_interval_lower_bound
    #   The lower limit for the prediction interval.
    #   @return [String]
    #
    # @!attribute [rw] prediction_interval_upper_bound
    #   The upper limit for the prediction interval.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ForecastResult AWS API Documentation
    #
    class ForecastResult < Struct.new(
      :time_period,
      :mean_value,
      :prediction_interval_lower_bound,
      :prediction_interval_upper_bound)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to generate a recommendation or analysis is already in
    # progress.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GenerationExistsException AWS API Documentation
    #
    class GenerationExistsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The summary of the Savings Plans recommendation generation.
    #
    # @!attribute [rw] recommendation_id
    #   Indicates the ID for this specific recommendation.
    #   @return [String]
    #
    # @!attribute [rw] generation_status
    #   Indicates whether the recommendation generation succeeded, is
    #   processing, or failed.
    #   @return [String]
    #
    # @!attribute [rw] generation_started_time
    #   Indicates the start time of the recommendation generation.
    #   @return [String]
    #
    # @!attribute [rw] generation_completion_time
    #   Indicates the completion time of the recommendation generation.
    #   @return [String]
    #
    # @!attribute [rw] estimated_completion_time
    #   Indicates the estimated time for when the recommendation generation
    #   will complete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GenerationSummary AWS API Documentation
    #
    class GenerationSummary < Struct.new(
      :recommendation_id,
      :generation_status,
      :generation_started_time,
      :generation_completion_time,
      :estimated_completion_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] monitor_arn
    #   Retrieves all of the cost anomalies detected for a specific cost
    #   anomaly monitor Amazon Resource Name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] date_interval
    #   Assigns the start and end dates for retrieving cost anomalies. The
    #   returned anomaly object will have an `AnomalyEndDate` in the
    #   specified time range.
    #   @return [Types::AnomalyDateInterval]
    #
    # @!attribute [rw] feedback
    #   Filters anomaly results by the feedback field on the anomaly object.
    #   @return [String]
    #
    # @!attribute [rw] total_impact
    #   Filters anomaly results by the total impact field on the anomaly
    #   object. For example, you can filter anomalies `GREATER_THAN 200.00`
    #   to retrieve anomalies, with an estimated dollar impact greater than
    #   200.
    #   @return [Types::TotalImpactFilter]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of entries a paginated response contains.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomaliesRequest AWS API Documentation
    #
    class GetAnomaliesRequest < Struct.new(
      :monitor_arn,
      :date_interval,
      :feedback,
      :total_impact,
      :next_page_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomalies
    #   A list of cost anomalies.
    #   @return [Array<Types::Anomaly>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomaliesResponse AWS API Documentation
    #
    class GetAnomaliesResponse < Struct.new(
      :anomalies,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] monitor_arn_list
    #   A list of cost anomaly monitor ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of entries that a paginated response contains.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomalyMonitorsRequest AWS API Documentation
    #
    class GetAnomalyMonitorsRequest < Struct.new(
      :monitor_arn_list,
      :next_page_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_monitors
    #   A list of cost anomaly monitors that includes the detailed metadata
    #   for each monitor.
    #   @return [Array<Types::AnomalyMonitor>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomalyMonitorsResponse AWS API Documentation
    #
    class GetAnomalyMonitorsResponse < Struct.new(
      :anomaly_monitors,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] subscription_arn_list
    #   A list of cost anomaly subscription ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] monitor_arn
    #   Cost anomaly monitor ARNs.
    #   @return [String]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of entries a paginated response contains.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomalySubscriptionsRequest AWS API Documentation
    #
    class GetAnomalySubscriptionsRequest < Struct.new(
      :subscription_arn_list,
      :monitor_arn,
      :next_page_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_subscriptions
    #   A list of cost anomaly subscriptions that includes the detailed
    #   metadata for each one.
    #   @return [Array<Types::AnomalySubscription>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetAnomalySubscriptionsResponse AWS API Documentation
    #
    class GetAnomalySubscriptionsResponse < Struct.new(
      :anomaly_subscriptions,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] granularity
    #   How granular you want the data to be. You can enable data at hourly
    #   or daily granularity.
    #   @return [String]
    #
    # @!attribute [rw] services
    #   The service metadata for the service or services you want to query.
    #   If not specified, all elements are returned.
    #   @return [Array<String>]
    #
    # @!attribute [rw] approximation_dimension
    #   The service to evaluate for the usage records. You can choose
    #   resource-level data at daily granularity, or hourly granularity with
    #   or without resource-level data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetApproximateUsageRecordsRequest AWS API Documentation
    #
    class GetApproximateUsageRecordsRequest < Struct.new(
      :granularity,
      :services,
      :approximation_dimension)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] services
    #   The service metadata for the service or services in the response.
    #   @return [Hash<String,Integer>]
    #
    # @!attribute [rw] total_records
    #   The total number of usage records for all services in the services
    #   list.
    #   @return [Integer]
    #
    # @!attribute [rw] lookback_period
    #   The lookback period that's used for the estimation.
    #   @return [Types::DateInterval]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetApproximateUsageRecordsResponse AWS API Documentation
    #
    class GetApproximateUsageRecordsResponse < Struct.new(
      :services,
      :total_records,
      :lookback_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] analysis_id
    #   The analysis ID that's associated with the commitment purchase
    #   analysis.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCommitmentPurchaseAnalysisRequest AWS API Documentation
    #
    class GetCommitmentPurchaseAnalysisRequest < Struct.new(
      :analysis_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] estimated_completion_time
    #   The estimated time for when the analysis will complete.
    #   @return [String]
    #
    # @!attribute [rw] analysis_completion_time
    #   The completion time of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_started_time
    #   The start time of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_id
    #   The analysis ID that's associated with the commitment purchase
    #   analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_status
    #   The status of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] error_code
    #   The error code used for the analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_details
    #   Details about the analysis.
    #   @return [Types::AnalysisDetails]
    #
    # @!attribute [rw] commitment_purchase_analysis_configuration
    #   The configuration for the commitment purchase analysis.
    #   @return [Types::CommitmentPurchaseAnalysisConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCommitmentPurchaseAnalysisResponse AWS API Documentation
    #
    class GetCommitmentPurchaseAnalysisResponse < Struct.new(
      :estimated_completion_time,
      :analysis_completion_time,
      :analysis_started_time,
      :analysis_id,
      :analysis_status,
      :error_code,
      :analysis_details,
      :commitment_purchase_analysis_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] baseline_time_period
    #   The reference time period for comparison. This time period serves as
    #   the baseline against which other cost and usage data will be
    #   compared. The interval must start and end on the first day of a
    #   month, with a duration of exactly one month.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] comparison_time_period
    #   The comparison time period for analysis. This time period's cost
    #   and usage data will be compared against the baseline time period.
    #   The interval must start and end on the first day of a month, with a
    #   duration of exactly one month.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] metric_for_comparison
    #   The cost and usage metric to compare. Valid values are
    #   `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    #   `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`, and
    #   `UsageQuantity`.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] group_by
    #   You can group results using the attributes `DIMENSION`, `TAG`, and
    #   `COST_CATEGORY`.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that are returned for the request.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of paginated results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageComparisonsRequest AWS API Documentation
    #
    class GetCostAndUsageComparisonsRequest < Struct.new(
      :billing_view_arn,
      :baseline_time_period,
      :comparison_time_period,
      :metric_for_comparison,
      :filter,
      :group_by,
      :max_results,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_and_usage_comparisons
    #   An array of comparison results showing cost and usage metrics
    #   between `BaselineTimePeriod` and `ComparisonTimePeriod`.
    #   @return [Array<Types::CostAndUsageComparison>]
    #
    # @!attribute [rw] total_cost_and_usage
    #   A summary of the total cost and usage, comparing amounts between
    #   `BaselineTimePeriod` and `ComparisonTimePeriod` and their
    #   differences. This total represents the aggregate total across all
    #   paginated results, if the response spans multiple pages.
    #   @return [Hash<String,Types::ComparisonMetricValue>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of paginated results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageComparisonsResponse AWS API Documentation
    #
    class GetCostAndUsageComparisonsResponse < Struct.new(
      :cost_and_usage_comparisons,
      :total_cost_and_usage,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   Sets the start date and end date for retrieving Amazon Web Services
    #   costs. The start date is inclusive, but the end date is exclusive.
    #   For example, if `start` is `2017-01-01` and `end` is `2017-05-01`,
    #   then the cost and usage data is retrieved from `2017-01-01` up to
    #   and including `2017-04-30` but not including `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] granularity
    #   Sets the Amazon Web Services cost granularity to `MONTHLY` or
    #   `DAILY`, or `HOURLY`. If `Granularity` isn't set, the response
    #   object doesn't include the `Granularity`, either `MONTHLY` or
    #   `DAILY`, or `HOURLY`.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters Amazon Web Services costs by different dimensions. For
    #   example, you can specify `SERVICE` and `LINKED_ACCOUNT` and get the
    #   costs that are associated with that account's usage of that
    #   service. You can nest `Expression` objects to define any combination
    #   of dimension filters. For more information, see [Expression][1].
    #
    #   Valid values for `MatchOptions` for `Dimensions` are `EQUALS` and
    #   `CASE_SENSITIVE`.
    #
    #   Valid values for `MatchOptions` for `CostCategories`, `Tags`, and
    #   `ProductAttributes` are `EQUALS`, `ABSENT`, and `CASE_SENSITIVE`.
    #   Default values are `EQUALS` and `CASE_SENSITIVE`.
    #
    #   You can filter by product attributes with or without grouping by
    #   them. If you filter or group by product attributes, the results
    #   include only the costs of supported services, and a `SERVICE` filter
    #   is optional. For more information, see [ProductAttributeValues][2].
    #
    #   If you include a `SERVICE` filter, it must apply to the whole
    #   request: combine it with other filters by using `And`, and include
    #   it in every branch of an `Or`. A `SERVICE` filter inside `Not`
    #   doesn't meet this requirement, and the request fails with a
    #   `ValidationException`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   Which metrics are returned in the query. For more information about
    #   blended and unblended rates, see [Why does the "blended"
    #   annotation appear on some line items in my bill?][1].
    #
    #   Valid values are `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    #   `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`,
    #   `UsageQuantity`, `BilledCost`, `ContractedCost`, `ListCost`,
    #   `PublicEquivalentBilledCost`, `PublicOnDemandCost`, and
    #   `EstimatedContractedCost`.
    #
    #   `BilledCost`, `ContractedCost`, `ListCost`,
    #   `PublicEquivalentBilledCost`, and `PublicOnDemandCost` are cost
    #   analytics metrics. They use the same definitions as the cost
    #   analytics columns in Cost and Usage Report (CUR) 2.0.
    #
    #   `EstimatedContractedCost` is supported only in requests that filter
    #   on an artificial intelligence (AI) usage type group with the
    #   `USAGE_TYPE_GROUP` dimension, such as `Bedrock: Inference Model
    #   (Token)`. These requests can use only the `PublicOnDemandCost`,
    #   `EstimatedContractedCost`, and `UsageQuantity` metrics.
    #
    #   <note markdown="1"> If you return the `UsageQuantity` metric, the service aggregates all
    #   usage numbers without taking into account the units. For example, if
    #   you aggregate `usageQuantity` across all of Amazon EC2, the results
    #   aren't meaningful because Amazon EC2 compute hours and data
    #   transfer are measured in different units (for example, hours and
    #   GB). To get more meaningful `UsageQuantity` metrics, filter by
    #   `UsageType` or `UsageTypeGroups`.
    #
    #    </note>
    #
    #   `Metrics` is required for `GetCostAndUsage` requests.
    #
    #
    #
    #   [1]: http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/
    #   @return [Array<String>]
    #
    # @!attribute [rw] group_by
    #   You can group Amazon Web Services costs using up to two different
    #   groups, either dimensions, tag keys, cost categories, product
    #   attributes, or any two group by types.
    #
    #   Valid values for the `DIMENSION` type are `AZ`, `INSTANCE_TYPE`,
    #   `LEGAL_ENTITY_NAME`, `INVOICING_ENTITY`, `LINKED_ACCOUNT`,
    #   `OPERATION`, `PLATFORM`, `PURCHASE_TYPE`, `SERVICE`, `TENANCY`,
    #   `RECORD_TYPE`, and `USAGE_TYPE`.
    #
    #   In requests that filter on an AI usage type group, the `DIMENSION`
    #   type also accepts the following values:
    #
    #   * IAM\_PRINCIPAL – The IAM principal that made your AI requests.
    #
    #   * IDENTITY\_CENTER\_GROUP – The IAM Identity Center group ID on your
    #     AI usage.
    #
    #   * IDENTITY\_CENTER\_USER – The IAM Identity Center user ID on your
    #     AI usage.
    #
    #   These requests support only one group. For more information about
    #   these values, see `Context` in [GetDimensionValues][1].
    #
    #   When you group by the `TAG` type and include a valid tag key, you
    #   get all tag values, including empty strings.
    #
    #   To group by the `PRODUCT_ATTRIBUTE` type, set `Key` to a product
    #   attribute key, such as `model`. For the keys of each supported
    #   service, see [ProductAttributeValues][2]. The results include only
    #   the costs of supported services, and if you have no such costs, the
    #   response contains no groups.
    #
    #   In the response, each group key has the format `key$value`, for
    #   example, `model$Claude Sonnet 5`. Costs that have no value for the
    #   key are in the group `key$`, for example, `model$`. Remove the
    #   `key$` prefix before you use a value in a `ProductAttributes`
    #   filter. Keys are case-sensitive: if you group by a key that doesn't
    #   exist, such as `Model`, all of your costs of supported services are
    #   in the group `Model$`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetDimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageRequest AWS API Documentation
    #
    class GetCostAndUsageRequest < Struct.new(
      :time_period,
      :granularity,
      :filter,
      :metrics,
      :group_by,
      :billing_view_arn,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] group_definitions
    #   The groups that are specified by the `Filter` or `GroupBy`
    #   parameters in the request.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] results_by_time
    #   The time period that's covered by the results in the response.
    #   @return [Array<Types::ResultByTime>]
    #
    # @!attribute [rw] dimension_value_attributes
    #   The attributes that apply to a specific dimension value. For
    #   example, if the value is a linked account, the attribute is that
    #   account name.
    #   @return [Array<Types::DimensionValuesWithAttributes>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageResponse AWS API Documentation
    #
    class GetCostAndUsageResponse < Struct.new(
      :next_page_token,
      :group_definitions,
      :results_by_time,
      :dimension_value_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   Sets the start and end dates for retrieving Amazon Web Services
    #   costs. The range must be within the last 14 days (the start date
    #   cannot be earlier than 14 days ago). The start date is inclusive,
    #   but the end date is exclusive. For example, if `start` is
    #   `2017-01-01` and `end` is `2017-05-01`, then the cost and usage data
    #   is retrieved from `2017-01-01` up to and including `2017-04-30` but
    #   not including `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] granularity
    #   Sets the Amazon Web Services cost granularity to `MONTHLY`, `DAILY`,
    #   or `HOURLY`. If `Granularity` isn't set, the response object
    #   doesn't include the `Granularity`, `MONTHLY`, `DAILY`, or `HOURLY`.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters Amazon Web Services costs by different dimensions. For
    #   example, you can specify `SERVICE` and `LINKED_ACCOUNT` and get the
    #   costs that are associated with that account's usage of that
    #   service. You can nest `Expression` objects to define any combination
    #   of dimension filters. For more information, see [Expression][1].
    #
    #   The `GetCostAndUsageWithResources` operation requires that you
    #   either group by or filter by a `ResourceId`. Resource-level data is
    #   available for the services that you opt in to in Cost Management
    #   Console preferences.
    #
    #   Valid values for `MatchOptions` for `Dimensions` are `EQUALS` and
    #   `CASE_SENSITIVE`.
    #
    #   Valid values for `MatchOptions` for `CostCategories`, `Tags`, and
    #   `ProductAttributes` are `EQUALS`, `ABSENT`, and `CASE_SENSITIVE`.
    #   Default values are `EQUALS` and `CASE_SENSITIVE`.
    #
    #   If you filter or group by product attributes, the `SERVICE` filter
    #   rules are the same as for [GetCostAndUsage][2].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetCostAndUsage.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   Which metrics are returned in the query. For more information about
    #   blended and unblended rates, see [Why does the "blended"
    #   annotation appear on some line items in my bill?][1].
    #
    #   Valid values are `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    #   `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`,
    #   `UsageQuantity`, `BilledCost`, `ContractedCost`, `ListCost`,
    #   `PublicEquivalentBilledCost`, and `PublicOnDemandCost`.
    #
    #   `BilledCost`, `ContractedCost`, `ListCost`,
    #   `PublicEquivalentBilledCost`, and `PublicOnDemandCost` are cost
    #   analytics metrics. They use the same definitions as the cost
    #   analytics columns in Cost and Usage Report (CUR) 2.0.
    #
    #   <note markdown="1"> If you return the `UsageQuantity` metric, the service aggregates all
    #   usage numbers without taking the units into account. For example, if
    #   you aggregate `usageQuantity` across all of Amazon EC2, the results
    #   aren't meaningful because Amazon EC2 compute hours and data
    #   transfer are measured in different units (for example, hour or GB).
    #   To get more meaningful `UsageQuantity` metrics, filter by
    #   `UsageType` or `UsageTypeGroups`.
    #
    #    </note>
    #
    #   `Metrics` is required for `GetCostAndUsageWithResources` requests.
    #
    #
    #
    #   [1]: http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/
    #   @return [Array<String>]
    #
    # @!attribute [rw] group_by
    #   You can group Amazon Web Services costs using up to two different
    #   groups: `DIMENSION`, `TAG`, `COST_CATEGORY`, and
    #   `PRODUCT_ATTRIBUTE`.
    #
    #   `PRODUCT_ATTRIBUTE` groups work the same way as in
    #   [GetCostAndUsage][1]. A `PRODUCT_ATTRIBUTE` group or a
    #   `ProductAttributes` filter doesn't meet the requirement to group by
    #   or filter by a `ResourceId`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_GetCostAndUsage.html
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageWithResourcesRequest AWS API Documentation
    #
    class GetCostAndUsageWithResourcesRequest < Struct.new(
      :time_period,
      :granularity,
      :filter,
      :metrics,
      :group_by,
      :billing_view_arn,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] group_definitions
    #   The groups that are specified by the `Filter` or `GroupBy`
    #   parameters in the request.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] results_by_time
    #   The time period that's covered by the results in the response.
    #   @return [Array<Types::ResultByTime>]
    #
    # @!attribute [rw] dimension_value_attributes
    #   The attributes that apply to a specific dimension value. For
    #   example, if the value is a linked account, the attribute is that
    #   account name.
    #   @return [Array<Types::DimensionValuesWithAttributes>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostAndUsageWithResourcesResponse AWS API Documentation
    #
    class GetCostAndUsageWithResourcesResponse < Struct.new(
      :next_page_token,
      :group_definitions,
      :results_by_time,
      :dimension_value_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] search_string
    #   The value that you want to search the filter values for.
    #
    #   If you don't specify a `CostCategoryName`, `SearchString` is used
    #   to filter cost category names that match the `SearchString` pattern.
    #   If you specify a `CostCategoryName`, `SearchString` is used to
    #   filter cost category values that match the `SearchString` pattern.
    #   @return [String]
    #
    # @!attribute [rw] time_period
    #   The time period of the request.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] cost_category_name
    #   The unique name of the cost category.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] sort_by
    #   The value that you sort the data by.
    #
    #   The key represents the cost and usage metrics. The following values
    #   are supported:
    #
    #   * `BlendedCost`
    #
    #   * `UnblendedCost`
    #
    #   * `AmortizedCost`
    #
    #   * `NetAmortizedCost`
    #
    #   * `NetUnblendedCost`
    #
    #   * `UsageQuantity`
    #
    #   * `NormalizedUsageAmount`
    #
    #   * `BilledCost`
    #
    #   * `ContractedCost`
    #
    #   * `ListCost`
    #
    #   * `PublicEquivalentBilledCost`
    #
    #   * `PublicOnDemandCost`
    #
    #   The supported key values for the `SortOrder` value are `ASCENDING`
    #   and `DESCENDING`.
    #
    #   When you use the `SortBy` value, the `NextPageToken` and
    #   `SearchString` key values aren't supported.
    #   @return [Array<Types::SortDefinition>]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that are returned for this request. If
    #   `MaxResults` isn't specified with the `SortBy` value, the request
    #   returns 1000 results as the default value for this parameter.
    #
    #   You can use this field only when you specify the `SortBy` value in
    #   the request. If you specify a nonzero `MaxResults` without `SortBy`,
    #   the request fails with a `ValidationException`.
    #
    #   For `GetCostCategories`, MaxResults has an upper quota of 1000.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   If the number of objects that are still available for retrieval
    #   exceeds the quota, Amazon Web Services returns a NextPageToken value
    #   in the response. To retrieve the next batch of objects, provide the
    #   NextPageToken from the previous call in your next request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostCategoriesRequest AWS API Documentation
    #
    class GetCostCategoriesRequest < Struct.new(
      :search_string,
      :time_period,
      :cost_category_name,
      :filter,
      :sort_by,
      :billing_view_arn,
      :max_results,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_page_token
    #   If the number of objects that are still available for retrieval
    #   exceeds the quota, Amazon Web Services returns a NextPageToken value
    #   in the response. To retrieve the next batch of objects, provide the
    #   marker from the prior call in your next request.
    #   @return [String]
    #
    # @!attribute [rw] cost_category_names
    #   The names of the cost categories.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cost_category_values
    #   The cost category values.
    #
    #   If the `CostCategoryName` key isn't specified in the request, the
    #   `CostCategoryValues` fields aren't returned.
    #   @return [Array<String>]
    #
    # @!attribute [rw] return_size
    #   The number of objects that are returned.
    #   @return [Integer]
    #
    # @!attribute [rw] total_size
    #   The total number of objects. When you specify `SortBy`, `TotalSize`
    #   equals `ReturnSize`: the number of values that Cost Explorer returns
    #   after it applies the `MaxResults` limit, not the number of values
    #   that match the request. Without `SortBy`, `TotalSize` can be greater
    #   than `ReturnSize`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostCategoriesResponse AWS API Documentation
    #
    class GetCostCategoriesResponse < Struct.new(
      :next_page_token,
      :cost_category_names,
      :cost_category_values,
      :return_size,
      :total_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] baseline_time_period
    #   The reference time period for comparison. This time period serves as
    #   the baseline against which other cost and usage data will be
    #   compared. The interval must start and end on the first day of a
    #   month, with a duration of exactly one month.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] comparison_time_period
    #   The comparison time period for analysis. This time period's cost
    #   and usage data will be compared against the baseline time period.
    #   The interval must start and end on the first day of a month, with a
    #   duration of exactly one month.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] metric_for_comparison
    #   The cost and usage metric to compare. Valid values are
    #   `AmortizedCost`, `BlendedCost`, `NetAmortizedCost`,
    #   `NetUnblendedCost`, `NormalizedUsageAmount`, `UnblendedCost`, and
    #   `UsageQuantity`.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] group_by
    #   You can group results using the attributes `DIMENSION`, `TAG`, and
    #   `COST_CATEGORY`. Note that `SERVICE` and `USAGE_TYPE` dimensions are
    #   automatically included in the cost comparison drivers analysis.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results that are returned for the request.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of paginated results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostComparisonDriversRequest AWS API Documentation
    #
    class GetCostComparisonDriversRequest < Struct.new(
      :billing_view_arn,
      :baseline_time_period,
      :comparison_time_period,
      :metric_for_comparison,
      :filter,
      :group_by,
      :max_results,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_comparison_drivers
    #   An array of comparison results showing factors that drive
    #   significant cost differences between `BaselineTimePeriod` and
    #   `ComparisonTimePeriod`.
    #   @return [Array<Types::CostComparisonDriver>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of paginated results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostComparisonDriversResponse AWS API Documentation
    #
    class GetCostComparisonDriversResponse < Struct.new(
      :cost_comparison_drivers,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   The period of time that you want the forecast to cover. The start
    #   date must be equal to or no later than the current date to avoid a
    #   validation error.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] metric
    #   Which metric Cost Explorer uses to create your forecast. For more
    #   information about blended and unblended rates, see [Why does the
    #   "blended" annotation appear on some line items in my bill?][1].
    #
    #   Valid values for a `GetCostForecast` call are the following:
    #
    #   * AMORTIZED\_COST
    #
    #   * BLENDED\_COST
    #
    #   * NET\_AMORTIZED\_COST
    #
    #   * NET\_UNBLENDED\_COST
    #
    #   * UNBLENDED\_COST
    #
    #
    #
    #   [1]: http://aws.amazon.com/premiumsupport/knowledge-center/blended-rates-intro/
    #   @return [String]
    #
    # @!attribute [rw] granularity
    #   How granular you want the forecast to be. You can get 3 months of
    #   `DAILY` forecasts or 18 months of `MONTHLY` forecasts.
    #
    #   The `GetCostForecast` operation supports only `DAILY` and `MONTHLY`
    #   granularities.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   The filters that you want to use to filter your forecast. The
    #   `GetCostForecast` API supports filtering by the following
    #   dimensions:
    #
    #   * `AZ`
    #
    #   * `INSTANCE_TYPE`
    #
    #   * `LINKED_ACCOUNT`
    #
    #   * `OPERATION`
    #
    #   * `PURCHASE_TYPE`
    #
    #   * `REGION`
    #
    #   * `SERVICE`
    #
    #   * `USAGE_TYPE`
    #
    #   * `USAGE_TYPE_GROUP`
    #
    #   * `RECORD_TYPE`
    #
    #   * `OPERATING_SYSTEM`
    #
    #   * `TENANCY`
    #
    #   * `SCOPE`
    #
    #   * `PLATFORM`
    #
    #   * `SUBSCRIPTION_ID`
    #
    #   * `LEGAL_ENTITY_NAME`
    #
    #   * `DEPLOYMENT_OPTION`
    #
    #   * `DATABASE_ENGINE`
    #
    #   * `INSTANCE_TYPE_FAMILY`
    #
    #   * `BILLING_ENTITY`
    #
    #   * `RESERVATION_ID`
    #
    #   * `SAVINGS_PLAN_ARN`
    #   @return [Types::Expression]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] prediction_interval_level
    #   Cost Explorer always returns the mean forecast as a single point.
    #   You can request a prediction interval around the mean by specifying
    #   a confidence level. The higher the confidence level, the more
    #   confident Cost Explorer is about the actual value falling in the
    #   prediction interval. Higher confidence levels result in wider
    #   prediction intervals.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostForecastRequest AWS API Documentation
    #
    class GetCostForecastRequest < Struct.new(
      :time_period,
      :metric,
      :granularity,
      :filter,
      :billing_view_arn,
      :prediction_interval_level)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] total
    #   How much you are forecasted to spend over the forecast period, in
    #   `USD`.
    #   @return [Types::MetricValue]
    #
    # @!attribute [rw] forecast_results_by_time
    #   The forecasts for your query, in order. For `DAILY` forecasts, this
    #   is a list of days. For `MONTHLY` forecasts, this is a list of
    #   months.
    #   @return [Array<Types::ForecastResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetCostForecastResponse AWS API Documentation
    #
    class GetCostForecastResponse < Struct.new(
      :total,
      :forecast_results_by_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] search_string
    #   The value that you want to search the filter values for.
    #   @return [String]
    #
    # @!attribute [rw] time_period
    #   The start date and end date for retrieving the dimension values. The
    #   start date is inclusive, but the end date is exclusive. For example,
    #   if `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost
    #   and usage data is retrieved from `2017-01-01` up to and including
    #   `2017-04-30` but not including `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] dimension
    #   The name of the dimension. Each `Dimension` is available for a
    #   different `Context`. For more information, see `Context`.
    #   `LINK_ACCOUNT_NAME` and `SERVICE_CODE` can only be used in
    #   [CostCategoryRule][1].
    #
    #   `PRODUCT_ATTRIBUTE` returns the product attribute keys that are
    #   available for your costs of supported services, or the values of the
    #   key that you specify in `DimensionKey`. `PRODUCT_ATTRIBUTE` is
    #   supported only in the `COST_AND_USAGE` context.
    #
    #   `IAM_PRINCIPAL`, `IDENTITY_CENTER_GROUP`, and `IDENTITY_CENTER_USER`
    #   return values from your artificial intelligence (AI) usage only.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/AAPI_CostCategoryRule.html
    #   @return [String]
    #
    # @!attribute [rw] dimension_key
    #   The product attribute key to return values for, such as `model`. If
    #   you omit `DimensionKey` or set it to an empty string, the response
    #   lists the product attribute keys that are available for your costs
    #   of supported services instead. For the supported services, see
    #   [ProductAttributeValues][1].
    #
    #   If you specify a key, the response lists the values of that key. If
    #   some of your costs have no value for the key, the response includes
    #   an empty-string value. Keys are case-sensitive, and a key that
    #   doesn't exist returns no values other than an empty string.
    #
    #   You can specify `DimensionKey` only when `Dimension` is
    #   `PRODUCT_ATTRIBUTE`. If you also specify `SortBy`, `DimensionKey` is
    #   required. As a result, you can't list product attribute keys when
    #   you use `SortBy`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [String]
    #
    # @!attribute [rw] context
    #   The context for the call to `GetDimensionValues`. This can be
    #   `COST_AND_USAGE`, `RESERVATIONS`, or `SAVINGS_PLANS`. The default
    #   value is `COST_AND_USAGE`. If the context is set to `RESERVATIONS`,
    #   the resulting dimension values can be used in the
    #   `GetReservationUtilization` operation. `GetReservationCoverage`
    #   filters match cost and usage data, so use `COST_AND_USAGE` values
    #   for them. If the context is set to `SAVINGS_PLANS`, the resulting
    #   dimension values can be used in the `GetSavingsPlansUtilization` and
    #   `GetSavingsPlansUtilizationDetails` operations. If the context is
    #   set to `COST_AND_USAGE`, the resulting dimension values can be used
    #   in the `GetCostAndUsage` operation.
    #
    #   If you set the context to `COST_AND_USAGE`, you can use the
    #   following dimensions for searching:
    #
    #   * AZ - The Availability Zone. An example is `us-east-1a`.
    #
    #   * BILLING\_ENTITY - The Amazon Web Services seller that your account
    #     is with. Possible values are the following:
    #
    #     \- Amazon Web Services(Amazon Web Services): The entity that sells
    #     Amazon Web Services services.
    #
    #     \- AISPL (Amazon Internet Services Pvt. Ltd.): The local Indian
    #     entity that's an acting reseller for Amazon Web Services services
    #     in India.
    #
    #     \- Amazon Web Services Marketplace: The entity that supports the
    #     sale of solutions that are built on Amazon Web Services by
    #     third-party software providers.
    #
    #   * CACHE\_ENGINE - The Amazon ElastiCache engine. Examples are
    #     `Redis`, `Valkey`, and `Memcached`.
    #
    #   * DEPLOYMENT\_OPTION - The scope of Amazon Relational Database
    #     Service deployments. Examples are `Single-AZ` and `Multi-AZ`.
    #
    #   * DATABASE\_ENGINE - The Amazon Relational Database Service database
    #     engine. Examples are `Aurora MySQL`, `Aurora PostgreSQL`, and
    #     `MySQL`.
    #
    #   * INSTANCE\_TYPE - The type of Amazon EC2 instance. An example is
    #     `m4.xlarge`.
    #
    #   * INSTANCE\_TYPE\_FAMILY - A family of instance types optimized to
    #     fit different use cases. The value is the family code, such as
    #     `m5` or `c6g` for Amazon EC2. The casing of the code follows each
    #     service's product catalog, for example `R6G` for Amazon
    #     Relational Database Service.
    #
    #   * INVOICING\_ENTITY - The name of the entity that issues the Amazon
    #     Web Services invoice.
    #
    #   * LEGAL\_ENTITY\_NAME - The name of the organization that sells you
    #     Amazon Web Services services, such as Amazon Web Services.
    #
    #   * LINKED\_ACCOUNT - The description in the attribute map that
    #     includes the full name of the member account. The value field
    #     contains the Amazon Web Services ID of the member account.
    #
    #   * OPERATING\_SYSTEM - The operating system. Examples are
    #     `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #     Linux`.
    #
    #   * OPERATION - The action performed. Examples include `RunInstance`
    #     and `CreateBucket`.
    #
    #   * PLATFORM - The operating system or platform of the usage. Examples
    #     are `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #     Linux`.
    #
    #   * PRODUCT\_ATTRIBUTE - The product attributes of supported services,
    #     such as the model provider or the model for Amazon Bedrock.
    #
    #   * PURCHASE\_TYPE - The reservation type of the purchase that this
    #     usage is related to. Examples include `On Demand Instances`,
    #     `Standard Reserved Instances`, `Spot Instances`, and `Savings
    #     Plans`.
    #
    #   * RESERVATION\_ID - The unique identifier for an Amazon Web Services
    #     Reservation Instance.
    #
    #   * SAVINGS\_PLAN\_ARN - The unique identifier for your Savings Plans.
    #
    #   * SAVINGS\_PLANS\_TYPE - Type of Savings Plans. Examples are
    #     `ComputeSavingsPlans` and `EC2InstanceSavingsPlans`.
    #
    #   * SERVICE - The Amazon Web Services service such as Amazon DynamoDB.
    #
    #   * TENANCY - The tenancy of a resource. Examples are `Shared`,
    #     `Dedicated`, and `Host`.
    #
    #   * USAGE\_TYPE - The type of usage. An example is
    #     DataTransfer-In-Bytes. The response for the `GetDimensionValues`
    #     operation includes a unit attribute. Examples include GB and Hrs.
    #
    #   * USAGE\_TYPE\_GROUP - The grouping of common usage types. An
    #     example is Amazon EC2: CloudWatch – Alarms. The response for this
    #     operation includes a unit attribute.
    #
    #   * REGION - The Amazon Web Services Region.
    #
    #   * RECORD\_TYPE - The different types of charges such as Reserved
    #     Instance (RI) fees, usage costs, tax refunds, and credits.
    #     Examples include `Usage`, `Credit`, `Tax`, `Recurring`, `Upfront`,
    #     and `Support`.
    #
    #   * RESOURCE\_ID - The unique identifier of the resource. ResourceId
    #     is an opt-in feature that is available for the last 14 days, for
    #     the services that you opt in to in Cost Management Console
    #     preferences.
    #
    #   * IAM\_PRINCIPAL – The IAM principal that made your AI requests.
    #     Cost Explorer removes the session name from an assumed role, and
    #     keeps it for an IAM Identity Center session.
    #
    #   * IDENTITY\_CENTER\_GROUP – The IAM Identity Center group ID on your
    #     AI usage. Your usage counts under every group that its IAM
    #     Identity Center user belongs to.
    #
    #   * IDENTITY\_CENTER\_USER – The IAM Identity Center user ID on your
    #     AI usage.
    #
    #   Dimension values are case-sensitive and must match exactly when you
    #   use them in a filter. Use `GetDimensionValues` to list the values
    #   that are available for your account.
    #
    #   If you set the context to `RESERVATIONS`, you can use the following
    #   dimensions for searching:
    #
    #   * AZ - The Availability Zone. An example is `us-east-1a`.
    #
    #   * INSTANCE\_TYPE - The type of Amazon EC2 instance. An example is
    #     `m4.xlarge`.
    #
    #   * INSTANCE\_TYPE\_FAMILY - The family of the instance type. An
    #     example is `m5`.
    #
    #   * LINKED\_ACCOUNT - The Amazon Web Services ID of the member
    #     account. The `name` attribute contains the full name of the member
    #     account.
    #
    #   * PLATFORM - The platform of the reservation. For Amazon EC2,
    #     examples are `Linux/UNIX`, `Windows`, and `Red Hat Enterprise
    #     Linux`. For Amazon Relational Database Service and Amazon
    #     ElastiCache, the value is the engine, such as `MySQL` or `Redis`.
    #     These values can differ from the `COST_AND_USAGE` values, for
    #     example `Windows` instead of `Windows (Amazon VPC)`.
    #
    #   * REGION - The Amazon Web Services Region.
    #
    #   * SCOPE (Utilization only) - The scope of a Reserved Instance (RI).
    #     Values are `Region` and `Availability Zone`.
    #
    #   * SERVICE - The Amazon Web Services service of the reservation, such
    #     as Amazon Relational Database Service.
    #
    #   * TENANCY - The tenancy of the reservation. Values are `Shared` and
    #     `Dedicated`.
    #
    #   If you set the context to `SAVINGS_PLANS`, you can use the following
    #   dimensions for searching:
    #
    #   * SAVINGS\_PLANS\_TYPE - Type of Savings Plans. Examples are
    #     `ComputeSavingsPlans`, `EC2InstanceSavingsPlans`,
    #     `SageMakerSavingsPlans`, and `DatabaseSavingsPlans`.
    #
    #   * PAYMENT\_OPTION - The payment option for the given Savings Plans
    #     (for example, All Upfront)
    #
    #   * REGION - The Amazon Web Services Region.
    #
    #   * INSTANCE\_TYPE\_FAMILY - The family of instances (For example,
    #     `m5`)
    #
    #   * LINKED\_ACCOUNT - The Amazon Web Services ID of the member
    #     account. The `name` attribute contains the full name of the member
    #     account.
    #
    #   * SAVINGS\_PLAN\_ARN - The unique identifier for your Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   To filter your results, use an [Expression][1] object.
    #
    #   The supported filter shapes depend on `Context` and on whether you
    #   specify `SortBy`:
    #
    #   * `COST_AND_USAGE` without `SortBy`: a single `Dimensions`, `Tags`,
    #     or `CostCategories` expression, or one `And` of such expressions.
    #     `Or`, `Not`, and an `And` inside another `And` aren't supported.
    #
    #   * `COST_AND_USAGE` with `SortBy`: `And`, `Or`, and `Not` are
    #     supported, nested up to four levels.
    #
    #   * `RESERVATIONS` and `SAVINGS_PLANS`: a single `Dimensions`
    #     expression, a `Not` expression that contains one `Dimensions`
    #     expression, or one `And` of such expressions. Each dimension can
    #     appear only once. `Or`, `Tags`, `CostCategories`, and an `And`
    #     inside another `And` aren't supported. For `RESERVATIONS`, don't
    #     specify `MatchOptions`. For `SAVINGS_PLANS`, `MatchOptions` can be
    #     only `EQUALS`, or `EQUALS` and `CASE_SENSITIVE`. `SortBy` isn't
    #     supported in these contexts.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The key represents cost and usage metrics. The following values are
    #   supported:
    #
    #   * `BlendedCost`
    #
    #   * `UnblendedCost`
    #
    #   * `AmortizedCost`
    #
    #   * `NetAmortizedCost`
    #
    #   * `NetUnblendedCost`
    #
    #   * `UsageQuantity`
    #
    #   * `NormalizedUsageAmount`
    #
    #   * `BilledCost`
    #
    #   * `ContractedCost`
    #
    #   * `ListCost`
    #
    #   * `PublicEquivalentBilledCost`
    #
    #   * `PublicOnDemandCost`
    #
    #   The supported values for the `SortOrder` key are `ASCENDING` or
    #   `DESCENDING`.
    #
    #   When you specify a `SortBy` paramater, the context must be
    #   `COST_AND_USAGE`. Further, when using `SortBy`, `NextPageToken` and
    #   `SearchString` aren't supported.
    #   @return [Array<Types::SortDefinition>]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that are returned for this request. If
    #   MaxResults isn't specified with SortBy, the request returns 1000
    #   results as the default value for this parameter. This field takes
    #   effect only when you specify SortBy in the request. If you don't
    #   specify SortBy, Cost Explorer ignores MaxResults.
    #
    #   For `GetDimensionValues`, MaxResults has an upper limit of 1000.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetDimensionValuesRequest AWS API Documentation
    #
    class GetDimensionValuesRequest < Struct.new(
      :search_string,
      :time_period,
      :dimension,
      :dimension_key,
      :context,
      :filter,
      :sort_by,
      :billing_view_arn,
      :max_results,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] dimension_values
    #   The dimension values that match your request. Some dimensions are
    #   available only for a specific context.
    #
    #   If you set the context to `COST_AND_USAGE`, you can use the
    #   following dimensions for searching:
    #
    #   * AZ - The Availability Zone. An example is `us-east-1a`.
    #
    #   * DATABASE\_ENGINE - The Amazon Relational Database Service database
    #     engine. Examples are `Aurora MySQL`, `Aurora PostgreSQL`, and
    #     `MySQL`.
    #
    #   * INSTANCE\_TYPE - The type of Amazon EC2 instance. An example is
    #     `m4.xlarge`.
    #
    #   * LEGAL\_ENTITY\_NAME - The name of the organization that sells you
    #     Amazon Web Services services, such as Amazon Web Services.
    #
    #   * LINKED\_ACCOUNT - The description in the attribute map that
    #     includes the full name of the member account. The value field
    #     contains the Amazon Web Services ID of the member account.
    #
    #   * OPERATING\_SYSTEM - The operating system. Examples are
    #     `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #     Linux`.
    #
    #   * OPERATION - The action performed. Examples include `RunInstance`
    #     and `CreateBucket`.
    #
    #   * PLATFORM - The operating system or platform of the usage. Examples
    #     are `Linux/UNIX`, `Windows (Amazon VPC)`, and `Red Hat Enterprise
    #     Linux`.
    #
    #   * PURCHASE\_TYPE - The reservation type of the purchase to which
    #     this usage is related. Examples include `On Demand Instances`,
    #     `Standard Reserved Instances`, `Spot Instances`, and `Savings
    #     Plans`.
    #
    #   * SERVICE - The Amazon Web Services service such as Amazon DynamoDB.
    #
    #   * USAGE\_TYPE - The type of usage. An example is
    #     DataTransfer-In-Bytes. The response for the `GetDimensionValues`
    #     operation includes a unit attribute. Examples include GB and Hrs.
    #
    #   * USAGE\_TYPE\_GROUP - The grouping of common usage types. An
    #     example is Amazon EC2: CloudWatch – Alarms. The response for this
    #     operation includes a unit attribute.
    #
    #   * RECORD\_TYPE - The different types of charges such as RI fees,
    #     usage costs, tax refunds, and credits. Examples include `Usage`,
    #     `Credit`, `Tax`, `Recurring`, `Upfront`, and `Support`.
    #
    #   * RESOURCE\_ID - The unique identifier of the resource. ResourceId
    #     is an opt-in feature that is available for the last 14 days. You
    #     can opt in by enabling resource-level data for the services that
    #     you want in Cost Management Console preferences.
    #
    #   If you set the context to `RESERVATIONS`, you can use the following
    #   dimensions for searching:
    #
    #   * AZ - The Availability Zone. An example is `us-east-1a`.
    #
    #   * INSTANCE\_TYPE - The type of Amazon EC2 instance. An example is
    #     `m4.xlarge`.
    #
    #   * INSTANCE\_TYPE\_FAMILY - The family of the instance type. An
    #     example is `m5`.
    #
    #   * LINKED\_ACCOUNT - The Amazon Web Services ID of the member
    #     account. The `name` attribute contains the full name of the member
    #     account.
    #
    #   * PLATFORM - The platform of the reservation. For Amazon EC2,
    #     examples are `Linux/UNIX`, `Windows`, and `Red Hat Enterprise
    #     Linux`. For Amazon Relational Database Service and Amazon
    #     ElastiCache, the value is the engine, such as `MySQL` or `Redis`.
    #     These values can differ from the `COST_AND_USAGE` values, for
    #     example `Windows` instead of `Windows (Amazon VPC)`.
    #
    #   * REGION - The Amazon Web Services Region.
    #
    #   * SCOPE (Utilization only) - The scope of a Reserved Instance (RI).
    #     Values are `Region` and `Availability Zone`.
    #
    #   * SERVICE - The Amazon Web Services service of the reservation, such
    #     as Amazon Relational Database Service.
    #
    #   * TENANCY - The tenancy of the reservation. Values are `Shared` and
    #     `Dedicated`.
    #
    #   If you set the context to `SAVINGS_PLANS`, you can use the following
    #   dimensions for searching:
    #
    #   * SAVINGS\_PLANS\_TYPE - Type of Savings Plans. Examples are
    #     `ComputeSavingsPlans`, `EC2InstanceSavingsPlans`,
    #     `SageMakerSavingsPlans`, and `DatabaseSavingsPlans`.
    #
    #   * PAYMENT\_OPTION - Payment option for the given Savings Plans (for
    #     example, All Upfront)
    #
    #   * REGION - The Amazon Web Services Region.
    #
    #   * INSTANCE\_TYPE\_FAMILY - The family of instances (For example,
    #     `m5`)
    #
    #   * LINKED\_ACCOUNT - The Amazon Web Services ID of the member
    #     account. The `name` attribute contains the full name of the member
    #     account.
    #
    #   * SAVINGS\_PLAN\_ARN - The unique identifier for your Savings Plan
    #   @return [Array<Types::DimensionValuesWithAttributes>]
    #
    # @!attribute [rw] return_size
    #   The number of results that Amazon Web Services returned at one time.
    #   @return [Integer]
    #
    # @!attribute [rw] total_size
    #   The total number of search results. When you specify `SortBy`,
    #   `TotalSize` equals `ReturnSize`: the number of values that Cost
    #   Explorer returns after it applies the `MaxResults` limit, not the
    #   number of values that match the request. In the `COST_AND_USAGE`
    #   context without `SortBy`, `TotalSize` can be greater than
    #   `ReturnSize`.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetDimensionValuesResponse AWS API Documentation
    #
    class GetDimensionValuesResponse < Struct.new(
      :dimension_values,
      :return_size,
      :total_size,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # You can use the following request parameters to query for how much of
    # your instance usage a reservation covered.
    #
    # @!attribute [rw] time_period
    #   The start and end dates of the period that you want to retrieve data
    #   about reservation coverage for. You can retrieve data for a maximum
    #   of 13 months: the last 12 months and the current month. The start
    #   date is inclusive, but the end date is exclusive. For example, if
    #   `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost and
    #   usage data is retrieved from `2017-01-01` up to and including
    #   `2017-04-30` but not including `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] group_by
    #   You can group the data by the following attributes. The attributes
    #   that you can use depend on the service in the `SERVICE` filter. If
    #   you don't provide a `SERVICE` filter, Cost Explorer uses Amazon
    #   Elastic Compute Cloud - Compute.
    #
    #   * Amazon Elastic Compute Cloud - Compute: `AZ`, `INSTANCE_TYPE`,
    #     `INSTANCE_TYPE_FAMILY`, `LINKED_ACCOUNT`, `PLATFORM`, `REGION`,
    #     and `TENANCY`
    #
    #   * Amazon Relational Database Service: `AZ`, `DATABASE_ENGINE`,
    #     `DEPLOYMENT_OPTION`, `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and
    #     `REGION`
    #
    #   * Amazon ElastiCache and Amazon MemoryDB: `AZ`, `CACHE_ENGINE`,
    #     `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and `REGION`
    #
    #   * Amazon Redshift, Amazon Elasticsearch Service, and Amazon
    #     OpenSearch Service: `AZ`, `INSTANCE_TYPE`, `LINKED_ACCOUNT`, and
    #     `REGION`
    #
    #   If you specify two `SERVICE` values, use only attributes that both
    #   services support. You can specify up to four attributes, and only
    #   the `DIMENSION` type is supported.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] granularity
    #   The granularity of the Amazon Web Services cost data for the
    #   reservation. Valid values are `MONTHLY` and `DAILY`.
    #
    #   If `GroupBy` is set, `Granularity` can't be set. If `Granularity`
    #   isn't set, the response object doesn't include `Granularity`,
    #   either `MONTHLY` or `DAILY`.
    #
    #   The `GetReservationCoverage` operation supports only `DAILY` and
    #   `MONTHLY` granularities.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters coverage data by dimensions. You can filter by the following
    #   dimensions:
    #
    #   * AZ
    #
    #   * CACHE\_ENGINE
    #
    #   * DATABASE\_ENGINE
    #
    #   * DEPLOYMENT\_OPTION
    #
    #   * INSTANCE\_TYPE
    #
    #   * INSTANCE\_TYPE\_FAMILY
    #
    #   * LINKED\_ACCOUNT
    #
    #   * PLATFORM
    #
    #   * REGION
    #
    #   * SERVICE
    #
    #     <note markdown="1"> Supported values for `SERVICE` are Amazon Elastic Compute Cloud -
    #     Compute, Amazon Relational Database Service, Amazon ElastiCache,
    #     Amazon MemoryDB, Amazon Redshift, Amazon Elasticsearch Service,
    #     and Amazon OpenSearch Service. You can specify up to two `SERVICE`
    #     values.
    #
    #      </note>
    #
    #   * TAG
    #
    #   * TENANCY
    #
    #   The dimensions that you can use depend on the service in the
    #   `SERVICE` filter. `CACHE_ENGINE` applies only to Amazon ElastiCache
    #   and Amazon MemoryDB. `DATABASE_ENGINE` and `DEPLOYMENT_OPTION` apply
    #   only to Amazon Relational Database Service. `INSTANCE_TYPE_FAMILY`,
    #   `PLATFORM`, and `TENANCY` apply only to Amazon Elastic Compute Cloud
    #   - Compute. If you specify two `SERVICE` values, use only dimensions
    #   that both services support.
    #
    #   `GetReservationCoverage` uses the same [Expression][1] object as the
    #   other operations, with the following limits. `Filter` accepts one
    #   `Dimensions`, `Tags`, or `CostCategories` expression, a `Not` of one
    #   of these expressions, or one `And` of two or more of these. The
    #   operation doesn't support `Or`, an `And` inside an `And`, or a
    #   `Not` around any other expression.
    #
    #   Each dimension can appear only once in a filter, including inside a
    #   `Not`. `Tags` is the only exception: you can filter on more than one
    #   tag key. You can use only one `CostCategories` expression. To filter
    #   on several values of a dimension, put them in one expression. The
    #   operation ORs multiple values for a dimension together.
    #
    #   If you don't provide a `SERVICE` filter, Cost Explorer defaults to
    #   EC2.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   The measurement that you want your reservation coverage reported in.
    #
    #   Valid values are `Hour`, `Unit`, and `Cost`. You can use multiple
    #   values in a request. `Hour` returns `CoverageHours`, `Unit` returns
    #   `CoverageNormalizedUnits`, and `Cost` returns `CoverageCost`. `Unit`
    #   is supported only for Amazon Elastic Compute Cloud - Compute. If you
    #   don't specify `Metrics`, the response includes only
    #   `CoverageHours`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] sort_by
    #   The value by which you want to sort the data.
    #
    #   The following values are supported for `Key`:
    #
    #   * `OnDemandCost`
    #
    #   * `CoverageHoursPercentage`
    #
    #   * `OnDemandHours`
    #
    #   * `ReservedHours`
    #
    #   * `TotalRunningHours`
    #
    #   * `CoverageNormalizedUnitsPercentage`
    #
    #   * `OnDemandNormalizedUnits`
    #
    #   * `ReservedNormalizedUnits`
    #
    #   * `TotalRunningNormalizedUnits`
    #
    #   * `Time`
    #
    #   If you specify `SortBy`, you must also specify `SortOrder`. There is
    #   no default. Supported values for `SortOrder` are `ASCENDING` or
    #   `DESCENDING`.
    #   @return [Types::SortDefinition]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that you returned for this request. If
    #   more objects are available, in the response, Amazon Web Services
    #   provides a NextPageToken value that you can use in a subsequent call
    #   to get the next batch of objects.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationCoverageRequest AWS API Documentation
    #
    class GetReservationCoverageRequest < Struct.new(
      :time_period,
      :group_by,
      :granularity,
      :filter,
      :metrics,
      :next_page_token,
      :sort_by,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] coverages_by_time
    #   The amount of time that your reservations covered.
    #   @return [Array<Types::CoverageByTime>]
    #
    # @!attribute [rw] total
    #   The total amount of instance usage that a reservation covered.
    #   @return [Types::Coverage]
    #
    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationCoverageResponse AWS API Documentation
    #
    class GetReservationCoverageResponse < Struct.new(
      :coverages_by_time,
      :total,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] account_id
    #   The account ID that's associated with the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] service
    #   The specific service that you want recommendations for.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] account_scope
    #   The account scope that you want your recommendations for. Amazon Web
    #   Services calculates recommendations including the management account
    #   and member accounts if the value is set to `PAYER`. If the value is
    #   `LINKED`, recommendations are calculated for individual member
    #   accounts only.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_days
    #   The number of previous days that you want Amazon Web Services to
    #   consider when it calculates your recommendations.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The reservation term that you want recommendations for.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The reservation purchase option that you want recommendations for.
    #   @return [String]
    #
    # @!attribute [rw] service_specification
    #   The hardware specifications for the service instances that you want
    #   recommendations for, such as standard or convertible Amazon EC2
    #   instances.
    #   @return [Types::ServiceSpecification]
    #
    # @!attribute [rw] page_size
    #   The number of recommendations that you want returned in a single
    #   response object.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The pagination token that indicates the next set of results that you
    #   want to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationPurchaseRecommendationRequest AWS API Documentation
    #
    class GetReservationPurchaseRecommendationRequest < Struct.new(
      :account_id,
      :service,
      :filter,
      :account_scope,
      :lookback_period_in_days,
      :term_in_years,
      :payment_option,
      :service_specification,
      :page_size,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] metadata
    #   Information about this specific recommendation call, such as the
    #   time stamp for when Cost Explorer generated this recommendation.
    #   @return [Types::ReservationPurchaseRecommendationMetadata]
    #
    # @!attribute [rw] recommendations
    #   Recommendations for reservations to purchase.
    #   @return [Array<Types::ReservationPurchaseRecommendation>]
    #
    # @!attribute [rw] next_page_token
    #   The pagination token for the next set of retrievable results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationPurchaseRecommendationResponse AWS API Documentation
    #
    class GetReservationPurchaseRecommendationResponse < Struct.new(
      :metadata,
      :recommendations,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   Sets the start and end dates for retrieving Reserved Instance (RI)
    #   utilization. The start date is inclusive, but the end date is
    #   exclusive. For example, if `start` is `2017-01-01` and `end` is
    #   `2017-05-01`, then the cost and usage data is retrieved from
    #   `2017-01-01` up to and including `2017-04-30` but not including
    #   `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] group_by
    #   Groups only by `SUBSCRIPTION_ID`. Metadata is included.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] granularity
    #   If `GroupBy` is set, `Granularity` can't be set. If `Granularity`
    #   isn't set, the response object doesn't include `Granularity`,
    #   either `MONTHLY` or `DAILY`. If both `GroupBy` and `Granularity`
    #   aren't set, `GetReservationUtilization` defaults to `DAILY`.
    #
    #   The `GetReservationUtilization` operation supports only `DAILY` and
    #   `MONTHLY` granularities.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters utilization data by dimensions. You can filter by the
    #   following dimensions:
    #
    #   * AZ
    #
    #   * INSTANCE\_TYPE
    #
    #   * INSTANCE\_TYPE\_FAMILY
    #
    #   * LINKED\_ACCOUNT
    #
    #   * PLATFORM
    #
    #   * REGION
    #
    #   * SERVICE
    #
    #     <note markdown="1"> If not specified, the `SERVICE` filter defaults to Amazon Elastic
    #     Compute Cloud - Compute. Supported values for `SERVICE` are Amazon
    #     Elastic Compute Cloud - Compute, Amazon Relational Database
    #     Service, Amazon ElastiCache, Amazon MemoryDB, Amazon Redshift,
    #     Amazon Elasticsearch Service, and Amazon OpenSearch Service.
    #
    #      </note>
    #
    #   * SCOPE
    #
    #     The valid values for `SCOPE` are the following. Use them exactly
    #     as shown, including capitalization.
    #
    #     * `Region` - Matches reservations that aren't tied to an
    #       Availability Zone.
    #
    #     * `Availability Zone` - Matches reservations for a specific
    #       Availability Zone.
    #   * SUBSCRIPTION\_ID
    #
    #     <note markdown="1"> Values for `SUBSCRIPTION_ID` must contain only digits.
    #
    #      </note>
    #
    #   * TENANCY
    #
    #   `GetReservationUtilization` uses the same [Expression][1] object as
    #   the other operations, with the following limits. `Filter` accepts
    #   one `Dimensions` expression, a `Not` of one `Dimensions` expression,
    #   or one `And` of two or more of these. The operation doesn't support
    #   `Or`, an `And` inside an `And`, a `Not` around any other expression,
    #   `Tags`, or `CostCategories`.
    #
    #   Each dimension can appear only once in a filter, including inside a
    #   `Not`. To filter on several values of a dimension, put them in one
    #   expression. The operation ORs multiple values for a dimension
    #   together.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The following values are supported for `Key`:
    #
    #   * `UtilizationPercentage`
    #
    #   * `UtilizationPercentageInUnits`
    #
    #   * `PurchasedHours`
    #
    #   * `PurchasedUnits`
    #
    #   * `TotalActualHours`
    #
    #   * `TotalActualUnits`
    #
    #   * `UnusedHours`
    #
    #   * `UnusedUnits`
    #
    #   * `OnDemandCostOfRIHoursUsed`
    #
    #   * `NetRISavings`
    #
    #   * `TotalPotentialRISavings`
    #
    #   * `AmortizedUpfrontFee`
    #
    #   * `AmortizedRecurringFee`
    #
    #   * `TotalAmortizedFee`
    #
    #   * `RICostForUnusedHours`
    #
    #   * `RealizedSavings`
    #
    #   * `UnrealizedSavings`
    #
    #   `SortBy` applies only when you set `GroupBy`. If you don't set
    #   `GroupBy`, the operation ignores `SortBy`, including its `Key`.
    #
    #   If you specify `SortBy` with `GroupBy`, you must also specify
    #   `SortOrder`. There is no default. The supported values for
    #   `SortOrder` are `ASCENDING` and `DESCENDING`.
    #   @return [Types::SortDefinition]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that you returned for this request. If
    #   more objects are available, in the response, Amazon Web Services
    #   provides a NextPageToken value that you can use in a subsequent call
    #   to get the next batch of objects.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationUtilizationRequest AWS API Documentation
    #
    class GetReservationUtilizationRequest < Struct.new(
      :time_period,
      :group_by,
      :granularity,
      :filter,
      :sort_by,
      :next_page_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] utilizations_by_time
    #   The amount of time that you used your Reserved Instances (RIs).
    #   @return [Array<Types::UtilizationByTime>]
    #
    # @!attribute [rw] total
    #   The total amount of time that you used your Reserved Instances
    #   (RIs).
    #   @return [Types::ReservationAggregates]
    #
    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetReservationUtilizationResponse AWS API Documentation
    #
    class GetReservationUtilizationResponse < Struct.new(
      :utilizations_by_time,
      :total,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] configuration
    #   You can use Configuration to customize recommendations across two
    #   attributes. You can choose to view recommendations for instances
    #   within the same instance families or across different instance
    #   families. You can also choose to view your estimated savings that
    #   are associated with recommendations with consideration of existing
    #   Savings Plans or RI benefits, or neither.
    #   @return [Types::RightsizingRecommendationConfiguration]
    #
    # @!attribute [rw] service
    #   The specific service that you want recommendations for. The only
    #   valid value for `GetRightsizingRecommendation` is "`AmazonEC2`".
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of recommendations that you want returned in a single
    #   response object.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The pagination token that indicates the next set of results that you
    #   want to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetRightsizingRecommendationRequest AWS API Documentation
    #
    class GetRightsizingRecommendationRequest < Struct.new(
      :filter,
      :configuration,
      :service,
      :page_size,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] metadata
    #   Information regarding this specific recommendation set.
    #   @return [Types::RightsizingRecommendationMetadata]
    #
    # @!attribute [rw] summary
    #   Summary of this recommendation set.
    #   @return [Types::RightsizingRecommendationSummary]
    #
    # @!attribute [rw] rightsizing_recommendations
    #   Recommendations to rightsize resources.
    #   @return [Array<Types::RightsizingRecommendation>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   You can use Configuration to customize recommendations across two
    #   attributes. You can choose to view recommendations for instances
    #   within the same instance families or across different instance
    #   families. You can also choose to view your estimated savings that
    #   are associated with recommendations with consideration of existing
    #   Savings Plans or RI benefits, or neither.
    #   @return [Types::RightsizingRecommendationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetRightsizingRecommendationResponse AWS API Documentation
    #
    class GetRightsizingRecommendationResponse < Struct.new(
      :metadata,
      :summary,
      :rightsizing_recommendations,
      :next_page_token,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recommendation_detail_id
    #   The ID that is associated with the Savings Plan recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlanPurchaseRecommendationDetailsRequest AWS API Documentation
    #
    class GetSavingsPlanPurchaseRecommendationDetailsRequest < Struct.new(
      :recommendation_detail_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] recommendation_detail_id
    #   The ID that is associated with the Savings Plan recommendation.
    #   @return [String]
    #
    # @!attribute [rw] recommendation_detail_data
    #   Contains detailed information about a specific Savings Plan
    #   recommendation.
    #   @return [Types::RecommendationDetailData]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlanPurchaseRecommendationDetailsResponse AWS API Documentation
    #
    class GetSavingsPlanPurchaseRecommendationDetailsResponse < Struct.new(
      :recommendation_detail_id,
      :recommendation_detail_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   The time period that you want the usage and costs for. The `Start`
    #   date must be within 13 months. The `End` date must be after the
    #   `Start` date, and before the current date. Future dates can't be
    #   used as an `End` date.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] group_by
    #   You can group the data using the attributes `INSTANCE_TYPE_FAMILY`,
    #   `REGION`, or `SERVICE`.
    #   @return [Array<Types::GroupDefinition>]
    #
    # @!attribute [rw] granularity
    #   The granularity of the Amazon Web Services cost data for your
    #   Savings Plans. `Granularity` can't be set if `GroupBy` is set.
    #
    #   The `GetSavingsPlansCoverage` operation supports only `DAILY` and
    #   `MONTHLY` granularities.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters Savings Plans coverage data by dimensions. You can filter
    #   data for Savings Plans usage with the following dimensions:
    #
    #   * `LINKED_ACCOUNT`
    #
    #   * `REGION`
    #
    #   * `SERVICE`
    #
    #   * `INSTANCE_TYPE_FAMILY`
    #
    #   `GetSavingsPlansCoverage` uses the same [Expression][1] object as
    #   the other operations. The filter must have one of the following
    #   shapes:
    #
    #   * A `Dimensions` or `CostCategories` expression.
    #
    #   * A `Not` expression that contains one `Dimensions` or
    #     `CostCategories` expression.
    #
    #   * An `And` expression with two or more operands, where each operand
    #     has one of the two shapes above.
    #
    #   `Or` and `Tags` expressions aren't supported. An `And` expression
    #   can't contain another `And`, and a `Not` expression can't contain
    #   an `And` or another `Not`.
    #
    #   Each dimension can appear only once in the filter, including inside
    #   `Not`, and you can use only one `CostCategories` expression. To
    #   filter on several values of a dimension, put all of the values in
    #   one expression. Cost Explorer combines the values in one expression
    #   with OR.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] metrics
    #   The measurement that you want your Savings Plans coverage reported
    #   in. The only valid value is `SpendCoveredBySavingsPlans`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of items to be returned in a response. The default is
    #   `20`, with a minimum value of `1`.
    #   @return [Integer]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The following values are supported for `Key`:
    #
    #   * `SpendCoveredBySavingsPlan`
    #
    #   * `OnDemandCost`
    #
    #   * `CoveragePercentage`
    #
    #   * `TotalCost`
    #
    #   * `InstanceFamily`
    #
    #   * `Region`
    #
    #   * `Service`
    #
    #   The supported values for `SortOrder` are `ASCENDING` and
    #   `DESCENDING`.
    #   @return [Types::SortDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansCoverageRequest AWS API Documentation
    #
    class GetSavingsPlansCoverageRequest < Struct.new(
      :time_period,
      :group_by,
      :granularity,
      :filter,
      :metrics,
      :next_token,
      :max_results,
      :sort_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] savings_plans_coverages
    #   The amount of spend that your Savings Plans covered.
    #   @return [Array<Types::SavingsPlansCoverage>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansCoverageResponse AWS API Documentation
    #
    class GetSavingsPlansCoverageResponse < Struct.new(
      :savings_plans_coverages,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] savings_plans_type
    #   The Savings Plans recommendation type that's requested.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The savings plan recommendation term that's used to generate these
    #   recommendations.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The payment option that's used to generate these recommendations.
    #   @return [String]
    #
    # @!attribute [rw] account_scope
    #   The account scope that you want your recommendations for. Amazon Web
    #   Services calculates recommendations including the management account
    #   and member accounts if the value is set to `PAYER`. If the value is
    #   `LINKED`, recommendations are calculated for individual member
    #   accounts only.
    #   @return [String]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of recommendations that you want returned in a single
    #   response object.
    #   @return [Integer]
    #
    # @!attribute [rw] lookback_period_in_days
    #   The lookback period that's used to generate the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   You can filter your recommendations by Account ID with the
    #   `LINKED_ACCOUNT` dimension. To filter your recommendations by
    #   Account ID, specify `Key` as `LINKED_ACCOUNT` and `Value` as the
    #   comma-separated Acount ID(s) that you want to see Savings Plans
    #   purchase recommendations for.
    #
    #   For GetSavingsPlansPurchaseRecommendation, the `Filter` doesn't
    #   include `CostCategories` or `Tags`. It only includes `Dimensions`.
    #   With `Dimensions`, `Key` must be `LINKED_ACCOUNT` and `Value` can be
    #   a single Account ID or multiple comma-separated Account IDs that you
    #   want to see Savings Plans Purchase Recommendations for. `AND` and
    #   `OR` operators are not supported.
    #   @return [Types::Expression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansPurchaseRecommendationRequest AWS API Documentation
    #
    class GetSavingsPlansPurchaseRecommendationRequest < Struct.new(
      :savings_plans_type,
      :term_in_years,
      :payment_option,
      :account_scope,
      :next_page_token,
      :page_size,
      :lookback_period_in_days,
      :filter)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] metadata
    #   Information that regards this specific recommendation set.
    #   @return [Types::SavingsPlansPurchaseRecommendationMetadata]
    #
    # @!attribute [rw] savings_plans_purchase_recommendation
    #   Contains your request parameters, Savings Plan Recommendations
    #   Summary, and Details.
    #   @return [Types::SavingsPlansPurchaseRecommendation]
    #
    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansPurchaseRecommendationResponse AWS API Documentation
    #
    class GetSavingsPlansPurchaseRecommendationResponse < Struct.new(
      :metadata,
      :savings_plans_purchase_recommendation,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   The time period that you want the usage and costs for. The `Start`
    #   date must be within 13 months. The `End` date must be after the
    #   `Start` date.
    #
    #   The `End` date is exclusive. If utilization data isn't complete for
    #   the whole period, Cost Explorer moves `End` earlier to the first day
    #   without complete data, unless `DataType` is only `ATTRIBUTES`. The
    #   response `TimePeriod` shows the period used.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] filter
    #   Filters Savings Plans utilization coverage data for active Savings
    #   Plans dimensions. You can filter data with the following dimensions:
    #
    #   * `LINKED_ACCOUNT`
    #
    #   * `SAVINGS_PLAN_ARN`
    #
    #   * `SAVINGS_PLANS_TYPE`
    #
    #   * `REGION`
    #
    #   * `PAYMENT_OPTION`
    #
    #   * `INSTANCE_TYPE_FAMILY`
    #
    #   `GetSavingsPlansUtilizationDetails` uses the same [Expression][1]
    #   object as the other operations. The filter must have one of the
    #   following shapes:
    #
    #   * A `Dimensions` expression.
    #
    #   * A `Not` expression that contains one `Dimensions` expression.
    #
    #   * An `And` expression with two or more operands, where each operand
    #     has one of the two shapes above.
    #
    #   `Or`, `Tags`, and `CostCategories` expressions aren't supported. An
    #   `And` expression can't contain another `And`, and a `Not`
    #   expression can't contain an `And` or another `Not`.
    #
    #   Each dimension can appear only once in the filter, including inside
    #   `Not`. To filter on several values of a dimension, put all of the
    #   values in one expression. Cost Explorer combines the values in one
    #   expression with OR.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] data_type
    #   The data type.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of items to be returned in a response. The default is
    #   `20`, with a minimum value of `1`.
    #   @return [Integer]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The following values are supported for `Key`:
    #
    #   * `UtilizationPercentage`
    #
    #   * `TotalCommitment`
    #
    #   * `UsedCommitment`
    #
    #   * `UnusedCommitment`
    #
    #   * `NetSavings`
    #
    #   * `AmortizedRecurringCommitment`
    #
    #   * `AmortizedUpfrontCommitment`
    #
    #   The supported values for `SortOrder` are `ASCENDING` and
    #   `DESCENDING`.
    #   @return [Types::SortDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansUtilizationDetailsRequest AWS API Documentation
    #
    class GetSavingsPlansUtilizationDetailsRequest < Struct.new(
      :time_period,
      :filter,
      :data_type,
      :next_token,
      :max_results,
      :sort_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] savings_plans_utilization_details
    #   Retrieves a single daily or monthly Savings Plans utilization rate
    #   and details for your account.
    #   @return [Array<Types::SavingsPlansUtilizationDetail>]
    #
    # @!attribute [rw] total
    #   The total Savings Plans utilization for the Savings Plans in this
    #   page of results. `Total` covers only the current page, not the whole
    #   query. If the response includes a `NextToken`, add `TotalCommitment`
    #   and `UsedCommitment` across all pages, and then compute the
    #   utilization percentage from those sums.
    #   @return [Types::SavingsPlansUtilizationAggregates]
    #
    # @!attribute [rw] time_period
    #   The time period that the response covers. `End` can be earlier than
    #   the `End` date in the request if utilization data isn't complete
    #   for the whole period.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansUtilizationDetailsResponse AWS API Documentation
    #
    class GetSavingsPlansUtilizationDetailsResponse < Struct.new(
      :savings_plans_utilization_details,
      :total,
      :time_period,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   The time period that you want the usage and costs for. The `Start`
    #   date must be within 13 months. The `End` date must be after the
    #   `Start` date, and before the current date. Future dates can't be
    #   used as an `End` date.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] granularity
    #   The granularity of the Amazon Web Services utilization data for your
    #   Savings Plans.
    #
    #   The `GetSavingsPlansUtilization` operation supports only `DAILY` and
    #   `MONTHLY` granularities.
    #
    #   With `MONTHLY`, each result's `TimePeriod` shows a full calendar
    #   month, but its amounts include only the days inside the requested
    #   `TimePeriod`. If `TimePeriod` doesn't start on the first day of a
    #   month, the first result covers only part of that month. The same
    #   applies to the last result if `TimePeriod` doesn't end on the first
    #   day of a month. For the current month, the result's `End` is the
    #   first day without complete data.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Filters Savings Plans utilization coverage data for active Savings
    #   Plans dimensions. You can filter data with the following dimensions:
    #
    #   * `LINKED_ACCOUNT`
    #
    #   * `SAVINGS_PLAN_ARN`
    #
    #   * `SAVINGS_PLANS_TYPE`
    #
    #   * `REGION`
    #
    #   * `PAYMENT_OPTION`
    #
    #   * `INSTANCE_TYPE_FAMILY`
    #
    #   `GetSavingsPlansUtilization` uses the same [Expression][1] object as
    #   the other operations. The filter must have one of the following
    #   shapes:
    #
    #   * A `Dimensions` expression.
    #
    #   * A `Not` expression that contains one `Dimensions` expression.
    #
    #   * An `And` expression with two or more operands, where each operand
    #     has one of the two shapes above.
    #
    #   `Or`, `Tags`, and `CostCategories` expressions aren't supported. An
    #   `And` expression can't contain another `And`, and a `Not`
    #   expression can't contain an `And` or another `Not`.
    #
    #   Each dimension can appear only once in the filter, including inside
    #   `Not`. To filter on several values of a dimension, put all of the
    #   values in one expression. Cost Explorer combines the values in one
    #   expression with OR.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The following values are supported for `Key`:
    #
    #   * `UtilizationPercentage`
    #
    #   * `TotalCommitment`
    #
    #   * `UsedCommitment`
    #
    #   * `UnusedCommitment`
    #
    #   * `NetSavings`
    #
    #   The supported values for `SortOrder` are `ASCENDING` and
    #   `DESCENDING`.
    #   @return [Types::SortDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansUtilizationRequest AWS API Documentation
    #
    class GetSavingsPlansUtilizationRequest < Struct.new(
      :time_period,
      :granularity,
      :filter,
      :sort_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] savings_plans_utilizations_by_time
    #   The amount of cost/commitment that you used your Savings Plans. You
    #   can use it to specify date ranges.
    #   @return [Array<Types::SavingsPlansUtilizationByTime>]
    #
    # @!attribute [rw] total
    #   The total amount of cost/commitment that you used your Savings
    #   Plans, regardless of date ranges.
    #   @return [Types::SavingsPlansUtilizationAggregates]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetSavingsPlansUtilizationResponse AWS API Documentation
    #
    class GetSavingsPlansUtilizationResponse < Struct.new(
      :savings_plans_utilizations_by_time,
      :total)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] search_string
    #   The value that you want to search for.
    #   @return [String]
    #
    # @!attribute [rw] time_period
    #   The start and end dates for retrieving the dimension values. The
    #   start date is inclusive, but the end date is exclusive. For example,
    #   if `start` is `2017-01-01` and `end` is `2017-05-01`, then the cost
    #   and usage data is retrieved from `2017-01-01` up to and including
    #   `2017-04-30` but not including `2017-05-01`.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] tag_key
    #   The key of the tag that you want to return values for.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   Use `Expression` to filter in various Cost Explorer APIs.
    #
    #   Not all `Expression` types are supported in each API. Refer to the
    #   documentation for each specific API to see what is supported.
    #
    #   There are two patterns:
    #
    #   * Simple dimension values.
    #
    #     * There are four types of simple dimension values:
    #       `CostCategories`, `Tags`, `Dimensions`, and `ProductAttributes`.
    #
    #       * Specify the `CostCategories` field to define a filter that
    #         acts on Cost Categories.
    #
    #       * Specify the `Tags` field to define a filter that acts on Cost
    #         Allocation Tags.
    #
    #       * Specify the `Dimensions` field to define a filter that acts on
    #         the [ `DimensionValues` ][1].
    #
    #       * Specify the `ProductAttributes` field to define a filter that
    #         acts on the product attributes of supported services, such as
    #         Amazon Bedrock. Only `GetCostAndUsage`,
    #         `GetCostAndUsageWithResources`, `GetDimensionValues` (in the
    #         `COST_AND_USAGE` context), `GetTags`, `GetCostCategories`, and
    #         `CostCategoryRule` support `ProductAttributes`. For the
    #         supported services, keys and `SERVICE` filter rules, see [
    #         `ProductAttributeValues` ][2].
    #     * For each filter type, you can set the dimension name and values
    #       for the filters that you plan to use.
    #
    #       * For example, you can filter for `REGION==us-east-1 OR
    #         REGION==us-west-1`. For `GetRightsizingRecommendation`, the
    #         Region is a full name (for example, `REGION==US East (N.
    #         Virginia)`.
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "REGION", "Values": [ "us-east-1",
    #         "us-west-1" ] } }`
    #
    #       * As shown in the previous example, lists of dimension values
    #         are combined with `OR` when applying the filter.
    #     * You can also set different match options to further control how
    #       the filter behaves. Not all APIs support match options. Refer to
    #       the documentation for each specific API to see what is
    #       supported.
    #
    #       * For example, you can filter for linked account names that
    #         start with "a".
    #
    #       * The corresponding `Expression` for this example is as follows:
    #         `{ "Dimensions": { "Key": "LINKED_ACCOUNT_NAME",
    #         "MatchOptions": [ "STARTS_WITH" ], "Values": [ "a" ] } }`
    #   * Compound `Expression` types with logical operations.
    #
    #     * You can use multiple `Expression` types and the logical
    #       operators `AND/OR/NOT` to create a list of one or more
    #       `Expression` objects. By doing this, you can filter by more
    #       advanced options.
    #
    #     * For example, you can filter by `((REGION == us-east-1 OR REGION
    #       == us-west-1) OR (TAG.Type == Type1)) AND (USAGE_TYPE !=
    #       DataTransfer)`.
    #
    #     * The corresponding `Expression` for this example is as follows:
    #       `{ "And": [ {"Or": [ {"Dimensions": { "Key": "REGION", "Values":
    #       [ "us-east-1", "us-west-1" ] }}, {"Tags": { "Key": "TagName",
    #       "Values": ["Value1"] } } ]}, {"Not": {"Dimensions": { "Key":
    #       "USAGE_TYPE", "Values": ["DataTransfer"] }}} ] } `
    #     <note markdown="1"> Because each `Expression` can have only one operator, the service
    #     returns an error if more than one is specified. The following
    #     example shows an `Expression` object that creates an error: ` {
    #     "And": [ ... ], "Dimensions": { "Key": "USAGE_TYPE", "Values": [
    #     "DataTransfer" ] } } `
    #
    #      The following is an example of the corresponding error message:
    #     `"Expression has more than one roots. Only one root operator is
    #     allowed for each expression: And, Or, Not, Dimensions, Tags,
    #     CostCategories"`
    #
    #      </note>
    #
    #   <note markdown="1"> For the `GetRightsizingRecommendation` action, a combination of OR
    #   and NOT isn't supported. OR isn't supported between different
    #   dimensions, or dimensions and tags. NOT operators aren't supported.
    #   Dimensions are also limited to `LINKED_ACCOUNT`, `REGION`, or
    #   `RIGHTSIZING_TYPE`.
    #
    #    For the `GetReservationPurchaseRecommendation` action, only NOT is
    #   supported. AND and OR aren't supported. Dimensions are limited to
    #   `LINKED_ACCOUNT`.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_DimensionValues.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [Types::Expression]
    #
    # @!attribute [rw] sort_by
    #   The value that you want to sort the data by.
    #
    #   The key represents cost and usage metrics. The following values are
    #   supported:
    #
    #   * `BlendedCost`
    #
    #   * `UnblendedCost`
    #
    #   * `AmortizedCost`
    #
    #   * `NetAmortizedCost`
    #
    #   * `NetUnblendedCost`
    #
    #   * `UsageQuantity`
    #
    #   * `NormalizedUsageAmount`
    #
    #   * `BilledCost`
    #
    #   * `ContractedCost`
    #
    #   * `ListCost`
    #
    #   * `PublicEquivalentBilledCost`
    #
    #   * `PublicOnDemandCost`
    #
    #   The supported values for `SortOrder` are `ASCENDING` and
    #   `DESCENDING`.
    #
    #   When you use `SortBy`, `NextPageToken` and `SearchString` aren't
    #   supported.
    #   @return [Array<Types::SortDefinition>]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that are returned for this request. If
    #   MaxResults isn't specified with SortBy, the request returns 1000
    #   results as the default value for this parameter. You can use this
    #   field only when you specify SortBy in the request. If you specify a
    #   nonzero MaxResults without SortBy, the request fails with a
    #   `ValidationException`.
    #
    #   For `GetTags`, MaxResults has an upper quota of 1000.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetTagsRequest AWS API Documentation
    #
    class GetTagsRequest < Struct.new(
      :search_string,
      :time_period,
      :tag_key,
      :filter,
      :sort_by,
      :billing_view_arn,
      :max_results,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_page_token
    #   The token for the next set of retrievable results. Amazon Web
    #   Services provides the token when the response from a previous call
    #   has more results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags that match your request.
    #   @return [Array<String>]
    #
    # @!attribute [rw] return_size
    #   The number of query results that Amazon Web Services returns at a
    #   time.
    #   @return [Integer]
    #
    # @!attribute [rw] total_size
    #   The total number of query results. When you specify `SortBy`,
    #   `TotalSize` equals `ReturnSize`: the number of values that Cost
    #   Explorer returns after it applies the `MaxResults` limit, not the
    #   number of values that match the request. Without `SortBy`,
    #   `TotalSize` can be greater than `ReturnSize`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetTagsResponse AWS API Documentation
    #
    class GetTagsResponse < Struct.new(
      :next_page_token,
      :tags,
      :return_size,
      :total_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] time_period
    #   The start and end dates of the period that you want to retrieve
    #   usage forecast for. The start date is included in the period, but
    #   the end date isn't included in the period. For example, if `start`
    #   is `2017-01-01` and `end` is `2017-05-01`, then the cost and usage
    #   data is retrieved from `2017-01-01` up to and including `2017-04-30`
    #   but not including `2017-05-01`. The start date must be equal to or
    #   later than the current date to avoid a validation error.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] metric
    #   Which metric Cost Explorer uses to create your forecast.
    #
    #   Valid values for a `GetUsageForecast` call are the following:
    #
    #   * USAGE\_QUANTITY
    #
    #   * NORMALIZED\_USAGE\_AMOUNT
    #   @return [String]
    #
    # @!attribute [rw] granularity
    #   How granular you want the forecast to be. You can get 3 months of
    #   `DAILY` forecasts or 18 months of `MONTHLY` forecasts.
    #
    #   The `GetUsageForecast` operation supports only `DAILY` and `MONTHLY`
    #   granularities.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   The filters that you want to use to filter your forecast. The
    #   `GetUsageForecast` API supports filtering by the following
    #   dimensions:
    #
    #   * `AZ`
    #
    #   * `INSTANCE_TYPE`
    #
    #   * `LINKED_ACCOUNT`
    #
    #   * `LINKED_ACCOUNT_NAME`
    #
    #   * `OPERATION`
    #
    #   * `PURCHASE_TYPE`
    #
    #   * `REGION`
    #
    #   * `SERVICE`
    #
    #   * `USAGE_TYPE`
    #
    #   * `USAGE_TYPE_GROUP`
    #
    #   * `RECORD_TYPE`
    #
    #   * `OPERATING_SYSTEM`
    #
    #   * `TENANCY`
    #
    #   * `SCOPE`
    #
    #   * `PLATFORM`
    #
    #   * `SUBSCRIPTION_ID`
    #
    #   * `LEGAL_ENTITY_NAME`
    #
    #   * `DEPLOYMENT_OPTION`
    #
    #   * `DATABASE_ENGINE`
    #
    #   * `INSTANCE_TYPE_FAMILY`
    #
    #   * `BILLING_ENTITY`
    #
    #   * `RESERVATION_ID`
    #
    #   * `SAVINGS_PLAN_ARN`
    #   @return [Types::Expression]
    #
    # @!attribute [rw] billing_view_arn
    #   The Amazon Resource Name (ARN) that uniquely identifies a specific
    #   billing view. The ARN is used to specify which particular billing
    #   view you want to interact with or retrieve information from when
    #   making API calls related to Amazon Web Services Billing and Cost
    #   Management features. The BillingViewArn can be retrieved by calling
    #   the ListBillingViews API.
    #   @return [String]
    #
    # @!attribute [rw] prediction_interval_level
    #   Amazon Web Services Cost Explorer always returns the mean forecast
    #   as a single point. You can request a prediction interval around the
    #   mean by specifying a confidence level. The higher the confidence
    #   level, the more confident Cost Explorer is about the actual value
    #   falling in the prediction interval. Higher confidence levels result
    #   in wider prediction intervals.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetUsageForecastRequest AWS API Documentation
    #
    class GetUsageForecastRequest < Struct.new(
      :time_period,
      :metric,
      :granularity,
      :filter,
      :billing_view_arn,
      :prediction_interval_level)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] total
    #   How much you're forecasted to use over the forecast period.
    #   @return [Types::MetricValue]
    #
    # @!attribute [rw] forecast_results_by_time
    #   The forecasts for your query, in order. For `DAILY` forecasts, this
    #   is a list of days. For `MONTHLY` forecasts, this is a list of
    #   months.
    #   @return [Array<Types::ForecastResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GetUsageForecastResponse AWS API Documentation
    #
    class GetUsageForecastResponse < Struct.new(
      :total,
      :forecast_results_by_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # One level of grouped data in the results.
    #
    # @!attribute [rw] keys
    #   The keys that are included in this group.
    #   @return [Array<String>]
    #
    # @!attribute [rw] metrics
    #   The metrics that are included in this group.
    #   @return [Hash<String,Types::MetricValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Group AWS API Documentation
    #
    class Group < Struct.new(
      :keys,
      :metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a group when you specify a group by criteria or in the
    # response to a query with a specific grouping.
    #
    # @!attribute [rw] type
    #   The string that represents the type of group.
    #   @return [String]
    #
    # @!attribute [rw] key
    #   The string that represents a key for a specified group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/GroupDefinition AWS API Documentation
    #
    class GroupDefinition < Struct.new(
      :type,
      :key)
      SENSITIVE = []
      include Aws::Structure
    end

    # The dollar value of the anomaly.
    #
    # @!attribute [rw] max_impact
    #   The maximum dollar value that's observed for an anomaly.
    #   @return [Float]
    #
    # @!attribute [rw] total_impact
    #   The cumulative dollar difference between the total actual spend and
    #   total expected spend. It is calculated as `TotalActualSpend -
    #   TotalExpectedSpend`.
    #   @return [Float]
    #
    # @!attribute [rw] total_actual_spend
    #   The cumulative dollar amount that was actually spent during the
    #   anomaly.
    #   @return [Float]
    #
    # @!attribute [rw] total_expected_spend
    #   The cumulative dollar amount that was expected to be spent during
    #   the anomaly. It is calculated using advanced machine learning models
    #   to determine the typical spending pattern based on historical data
    #   for a customer.
    #   @return [Float]
    #
    # @!attribute [rw] total_impact_percentage
    #   The cumulative percentage difference between the total actual spend
    #   and total expected spend. It is calculated as `(TotalImpact /
    #   TotalExpectedSpend) * 100`. When `TotalExpectedSpend` is zero, this
    #   field is omitted. Expected spend can be zero in situations such as
    #   when you start to use a service for the first time.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Impact AWS API Documentation
    #
    class Impact < Struct.new(
      :max_impact,
      :total_impact,
      :total_actual_spend,
      :total_expected_spend,
      :total_impact_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the reservations that Amazon Web Services recommends
    # that you purchase.
    #
    # @!attribute [rw] ec2_instance_details
    #   The Amazon EC2 reservations that Amazon Web Services recommends that
    #   you purchase.
    #   @return [Types::EC2InstanceDetails]
    #
    # @!attribute [rw] rds_instance_details
    #   The Amazon RDS reservations that Amazon Web Services recommends that
    #   you purchase.
    #   @return [Types::RDSInstanceDetails]
    #
    # @!attribute [rw] redshift_instance_details
    #   The Amazon Redshift reservations that Amazon Web Services recommends
    #   that you purchase.
    #   @return [Types::RedshiftInstanceDetails]
    #
    # @!attribute [rw] elasticache_instance_details
    #   The ElastiCache reservations that Amazon Web Services recommends
    #   that you purchase.
    #   @return [Types::ElastiCacheInstanceDetails]
    #
    # @!attribute [rw] es_instance_details
    #   The Amazon OpenSearch Service reservations that Amazon Web Services
    #   recommends that you purchase.
    #   @return [Types::ESInstanceDetails]
    #
    # @!attribute [rw] memory_db_instance_details
    #   The MemoryDB reservations that Amazon Web Services recommends that
    #   you purchase.
    #   @return [Types::MemoryDBInstanceDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/InstanceDetails AWS API Documentation
    #
    class InstanceDetails < Struct.new(
      :ec2_instance_details,
      :rds_instance_details,
      :redshift_instance_details,
      :elasticache_instance_details,
      :es_instance_details,
      :memory_db_instance_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The pagination token is invalid. Try again without a pagination token.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/InvalidNextTokenException AWS API Documentation
    #
    class InvalidNextTokenException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # You made too many calls in a short period of time. Try again later.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] analysis_status
    #   The status of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of analyses that you want returned in a single response
    #   object.
    #   @return [Integer]
    #
    # @!attribute [rw] analysis_ids
    #   The analysis IDs associated with the commitment purchase analyses.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCommitmentPurchaseAnalysesRequest AWS API Documentation
    #
    class ListCommitmentPurchaseAnalysesRequest < Struct.new(
      :analysis_status,
      :next_page_token,
      :page_size,
      :analysis_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] analysis_summary_list
    #   The list of analyses.
    #   @return [Array<Types::AnalysisSummary>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCommitmentPurchaseAnalysesResponse AWS API Documentation
    #
    class ListCommitmentPurchaseAnalysesResponse < Struct.new(
      :analysis_summary_list,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that are returned for this request.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostAllocationTagBackfillHistoryRequest AWS API Documentation
    #
    class ListCostAllocationTagBackfillHistoryRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] backfill_requests
    #   The list of historical cost allocation tag backfill requests.
    #   @return [Array<Types::CostAllocationTagBackfillRequest>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostAllocationTagBackfillHistoryResponse AWS API Documentation
    #
    class ListCostAllocationTagBackfillHistoryResponse < Struct.new(
      :backfill_requests,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] status
    #   The status of cost allocation tag keys that are returned for this
    #   request.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The request returns only the cost allocation tag keys in this list.
    #   Each key must match exactly, including case and any prefix. List
    #   each key only once. Otherwise, the request fails with a
    #   `ValidationException`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] type
    #   The request returns only `CostAllocationTag` objects of this type.
    #   The tag type depends on the key:
    #
    #   AWSGenerated
    #
    #   : The key starts with `aws:`. Amazon Web Services defines and
    #     applies these tags to supported Amazon Web Services resources for
    #     cost allocation purposes.
    #
    #   UserDefined
    #
    #   : The key doesn't start with `aws:`.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of objects that are returned for this request. By
    #   default, the request returns 100 results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostAllocationTagsRequest AWS API Documentation
    #
    class ListCostAllocationTagsRequest < Struct.new(
      :status,
      :tag_keys,
      :type,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_allocation_tags
    #   A list of cost allocation tags that includes the detailed metadata
    #   for each one.
    #   @return [Array<Types::CostAllocationTag>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostAllocationTagsResponse AWS API Documentation
    #
    class ListCostAllocationTagsResponse < Struct.new(
      :cost_allocation_tags,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] effective_on
    #   The date when the cost category was effective.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of entries a paginated response contains. The default is
    #   100. To get the next page of results, use `NextToken`.
    #   @return [Integer]
    #
    # @!attribute [rw] supported_resource_types
    #   Filter cost category definitions that are supported by given
    #   resource types based on the latest version. If the filter is
    #   present, the result only includes Cost Categories that supports
    #   input resource type. If the filter isn't provided, no filtering is
    #   applied. The valid values are `billing:rispgroupsharing`,
    #   `billing:billingview`, `billing:creditsharing`,
    #   `billing:benefitlevelsharing`, and `billing:benefitgroupsharing`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostCategoryDefinitionsRequest AWS API Documentation
    #
    class ListCostCategoryDefinitionsRequest < Struct.new(
      :effective_on,
      :next_token,
      :max_results,
      :supported_resource_types)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_references
    #   A reference to a cost category that contains enough information to
    #   identify the Cost Category.
    #   @return [Array<Types::CostCategoryReference>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostCategoryDefinitionsResponse AWS API Documentation
    #
    class ListCostCategoryDefinitionsResponse < Struct.new(
      :cost_category_references,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The number of entries a paginated response contains. The default is
    #   100. To get the next page of results, use `NextToken`.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostCategoryResourceAssociationsRequest AWS API Documentation
    #
    class ListCostCategoryResourceAssociationsRequest < Struct.new(
      :cost_category_arn,
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_resource_associations
    #   A reference to a cost category association that contains information
    #   on an associated resource.
    #   @return [Array<Types::CostCategoryResourceAssociation>]
    #
    # @!attribute [rw] next_token
    #   The token to retrieve the next set of results. Amazon Web Services
    #   provides the token when the response from a previous call has more
    #   results than the maximum page size.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListCostCategoryResourceAssociationsResponse AWS API Documentation
    #
    class ListCostCategoryResourceAssociationsResponse < Struct.new(
      :cost_category_resource_associations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] generation_status
    #   The status of the recommendation generation.
    #   @return [String]
    #
    # @!attribute [rw] recommendation_ids
    #   The IDs for each specific recommendation.
    #   @return [Array<String>]
    #
    # @!attribute [rw] page_size
    #   The number of recommendations that you want returned in a single
    #   response object.
    #   @return [Integer]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListSavingsPlansPurchaseRecommendationGenerationRequest AWS API Documentation
    #
    class ListSavingsPlansPurchaseRecommendationGenerationRequest < Struct.new(
      :generation_status,
      :recommendation_ids,
      :page_size,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] generation_summary_list
    #   The list of historical recommendation generations.
    #   @return [Array<Types::GenerationSummary>]
    #
    # @!attribute [rw] next_page_token
    #   The token to retrieve the next set of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListSavingsPlansPurchaseRecommendationGenerationResponse AWS API Documentation
    #
    class ListSavingsPlansPurchaseRecommendationGenerationResponse < Struct.new(
      :generation_summary_list,
      :next_page_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource. For a list of
    #   supported resources, see [ResourceTag][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_tags
    #   A list of tag key value pairs that are associated with the resource.
    #   @return [Array<Types::ResourceTag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :resource_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the MemoryDB reservations that Amazon Web Services
    # recommends that you purchase.
    #
    # @!attribute [rw] family
    #   The instance family of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   The node type of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/MemoryDBInstanceDetails AWS API Documentation
    #
    class MemoryDBInstanceDetails < Struct.new(
      :family,
      :node_type,
      :region,
      :current_generation,
      :size_flex_eligible)
      SENSITIVE = []
      include Aws::Structure
    end

    # The aggregated value for a metric.
    #
    # @!attribute [rw] amount
    #   The actual number that represents the metric.
    #   @return [String]
    #
    # @!attribute [rw] unit
    #   The unit that the metric is given in.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/MetricValue AWS API Documentation
    #
    class MetricValue < Struct.new(
      :amount,
      :unit)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details for the modification recommendation.
    #
    # @!attribute [rw] target_instances
    #   Determines whether this instance type is the Amazon Web Services
    #   default recommendation.
    #   @return [Array<Types::TargetInstance>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ModifyRecommendationDetail AWS API Documentation
    #
    class ModifyRecommendationDetail < Struct.new(
      :target_instances)
      SENSITIVE = []
      include Aws::Structure
    end

    # The network field that contains a list of network metrics that are
    # associated with the current instance.
    #
    # @!attribute [rw] network_in_bytes_per_second
    #   The network inbound throughput utilization measured in Bytes per
    #   second (Bps).
    #   @return [String]
    #
    # @!attribute [rw] network_out_bytes_per_second
    #   The network outbound throughput utilization measured in Bytes per
    #   second (Bps).
    #   @return [String]
    #
    # @!attribute [rw] network_packets_in_per_second
    #   The network inbound packets that are measured in packets per second.
    #   @return [String]
    #
    # @!attribute [rw] network_packets_out_per_second
    #   The network outbound packets that are measured in packets per
    #   second.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/NetworkResourceUtilization AWS API Documentation
    #
    class NetworkResourceUtilization < Struct.new(
      :network_in_bytes_per_second,
      :network_out_bytes_per_second,
      :network_packets_in_per_second,
      :network_packets_out_per_second)
      SENSITIVE = []
      include Aws::Structure
    end

    # The product attribute values that you can use to filter the costs of
    # supported services. Currently, Amazon Bedrock is the only supported
    # service.
    #
    # The following product attribute keys are available for each supported
    # service:
    #
    # * Amazon Bedrock
    #
    #   * `provider` - The model provider, such as `Anthropic`, `Cohere`, or
    #     `OpenAI`.
    #
    #   * `model` - The model, such as `Claude Sonnet 5` or `Claude Haiku
    #     4.5`.
    #
    #   * `inferenceType` - The type of inference usage, such as `Input
    #     tokens` or `Output tokens`.
    #
    #   * `feature` - The feature that was used, such as `On-demand
    #     Inference` or `Reranker`.
    #
    # The following operations support product attributes:
    # `GetCostAndUsage`, `GetCostAndUsageWithResources`,
    # `GetDimensionValues` (in the `COST_AND_USAGE` context), `GetTags`, and
    # `GetCostCategories`. Cost category rules also support product
    # attributes. For more information, see [CostCategoryRule][1].
    #
    # Product attribute data is available for time periods that start on or
    # after September 1, 2026. Requests for earlier time periods that use
    # product attributes fail with a `DataUnavailableException`.
    #
    # The `SERVICE` filter rules for product attributes depend on the
    # operation:
    #
    # * `GetCostAndUsage` and `GetCostAndUsageWithResources` - Optional.
    #
    # * `GetDimensionValues` - Required when the filter includes
    #   `ProductAttributes`, for any `Dimension`. Otherwise, optional.
    #
    # * `GetTags` and `GetCostCategories` - Required when the filter
    #   includes `ProductAttributes`.
    #
    # A `SERVICE` filter must contain only supported services, or the
    # request fails with a `ValidationException`. Service names are matched
    # exactly. To list them, use `GetDimensionValues` with `Dimension` set
    # to `SERVICE` and the same `TimePeriod`, for example with
    # `SearchString` set to `Bedrock`.
    #
    # The costs of a supported service can appear under multiple service
    # names. When the `SERVICE` filter is optional, omit it so that your
    # results include all of those costs.
    #
    # For example, the following `Expression` filters for the costs of one
    # model: `{ "ProductAttributes": { "Key": "model", "Values": [ "Claude
    # Sonnet 5" ], "MatchOptions": [ "EQUALS" ] } }`
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html
    #
    # @!attribute [rw] key
    #   The name of the product attribute, such as `model`. The keys that
    #   are available depend on the service. For the keys of each supported
    #   service, see [ `ProductAttributeValues` ][1].
    #
    #   Keys are case-sensitive. A key that doesn't exist doesn't return
    #   an error: `EQUALS` matches no costs, and `ABSENT` matches all costs
    #   of supported services.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ProductAttributeValues.html
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The specific values of the product attribute, such as `Claude Sonnet
    #   5` for the `model` key. Values are matched exactly, including case.
    #   To list the values of a key, use `GetDimensionValues` with
    #   `Dimension` set to `PRODUCT_ATTRIBUTE` and `DimensionKey` set to the
    #   key.
    #
    #   To match costs that have no value for the key, set `MatchOptions` to
    #   `ABSENT` and omit `Values`. Otherwise, `Values` is required.
    #   @return [Array<String>]
    #
    # @!attribute [rw] match_options
    #   The match options that you can use to filter your results. Valid
    #   values:
    #
    #   * `EQUALS` - Matches the values that you specify.
    #
    #   * `ABSENT` - Matches costs that have no value for the key. Omit
    #     `Values`.
    #
    #   * `CASE_SENSITIVE` - Use only with `EQUALS`. Values are always
    #     matched case-sensitively.
    #
    #   Default values are `EQUALS` and `CASE_SENSITIVE`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ProductAttributeValues AWS API Documentation
    #
    class ProductAttributeValues < Struct.new(
      :key,
      :values,
      :match_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_id
    #   A cost anomaly ID.
    #   @return [String]
    #
    # @!attribute [rw] feedback
    #   Describes whether the cost anomaly was a planned activity or you
    #   considered it an anomaly.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ProvideAnomalyFeedbackRequest AWS API Documentation
    #
    class ProvideAnomalyFeedbackRequest < Struct.new(
      :anomaly_id,
      :feedback)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] anomaly_id
    #   The ID of the modified cost anomaly.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ProvideAnomalyFeedbackResponse AWS API Documentation
    #
    class ProvideAnomalyFeedbackResponse < Struct.new(
      :anomaly_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Amazon RDS reservations that Amazon Web Services
    # recommends that you purchase.
    #
    # @!attribute [rw] family
    #   The instance family of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] instance_type
    #   The type of instance that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] database_engine
    #   The database engine that the recommended reservation supports.
    #   @return [String]
    #
    # @!attribute [rw] database_edition
    #   The database edition that the recommended reservation supports.
    #   @return [String]
    #
    # @!attribute [rw] deployment_option
    #   Determines whether the recommendation is for a reservation in a
    #   single Availability Zone or a reservation with a backup in a second
    #   Availability Zone.
    #   @return [String]
    #
    # @!attribute [rw] license_model
    #   The license model that the recommended reservation supports.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current-generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @!attribute [rw] deployment_model
    #   Determines whether the recommendation is for a reservation for RDS
    #   Custom.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RDSInstanceDetails AWS API Documentation
    #
    class RDSInstanceDetails < Struct.new(
      :family,
      :instance_type,
      :region,
      :database_engine,
      :database_edition,
      :deployment_option,
      :license_model,
      :current_generation,
      :size_flex_eligible,
      :deployment_model)
      SENSITIVE = []
      include Aws::Structure
    end

    # The details and metrics for the given recommendation.
    #
    # @!attribute [rw] account_scope
    #   The account scope that you want your recommendations for. Amazon Web
    #   Services calculates recommendations including the management account
    #   and member accounts if the value is set to PAYER. If the value is
    #   LINKED, recommendations are calculated for individual member
    #   accounts only.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_days
    #   How many days of previous usage that Amazon Web Services considers
    #   when making this recommendation.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_type
    #   The requested Savings Plan recommendation type.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The term of the commitment in years.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The payment option for the commitment (for example, All Upfront or
    #   No Upfront).
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The AccountID that the recommendation is generated for.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to generate the
    #   recommendation and present potential savings.
    #   @return [String]
    #
    # @!attribute [rw] instance_family
    #   The instance family of the recommended Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The region the recommendation is generated for.
    #   @return [String]
    #
    # @!attribute [rw] offering_id
    #   The unique ID that's used to distinguish Savings Plans from one
    #   another.
    #   @return [String]
    #
    # @!attribute [rw] generation_timestamp
    #   The period of time that you want the usage and costs for.
    #   @return [String]
    #
    # @!attribute [rw] latest_usage_timestamp
    #   The period of time that you want the usage and costs for.
    #   @return [String]
    #
    # @!attribute [rw] current_average_hourly_on_demand_spend
    #   The average value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] current_maximum_hourly_on_demand_spend
    #   The highest value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] current_minimum_hourly_on_demand_spend
    #   The lowest value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] estimated_average_utilization
    #   The estimated utilization of the recommended Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_amount
    #   The estimated monthly savings amount based on the recommended
    #   Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost
    #   The remaining On-Demand cost estimated to not be covered by the
    #   recommended Savings Plan, over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost_with_current_commitment
    #   The estimated On-Demand costs you expect with no additional
    #   commitment, based on your usage of the selected time period and the
    #   Savings Plan you own.
    #   @return [String]
    #
    # @!attribute [rw] estimated_roi
    #   The estimated return on investment that's based on the recommended
    #   Savings Plan that you purchased. This is calculated as
    #   estimatedSavingsAmount/estimatedSPCost*100.
    #   @return [String]
    #
    # @!attribute [rw] estimated_sp_cost
    #   The cost of the recommended Savings Plan over the length of the
    #   lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_amount
    #   The estimated savings amount that's based on the recommended
    #   Savings Plan over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_percentage
    #   The estimated savings percentage relative to the total cost of
    #   applicable On-Demand usage over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] existing_hourly_commitment
    #   The existing hourly commitment for the Savings Plan type.
    #   @return [String]
    #
    # @!attribute [rw] hourly_commitment_to_purchase
    #   The recommended hourly commitment level for the Savings Plan type
    #   and the configuration that's based on the usage during the lookback
    #   period.
    #   @return [String]
    #
    # @!attribute [rw] upfront_cost
    #   The upfront cost of the recommended Savings Plan, based on the
    #   selected payment option.
    #   @return [String]
    #
    # @!attribute [rw] current_average_coverage
    #   The average value of hourly coverage over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_average_coverage
    #   The estimated coverage of the recommended Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] metrics_over_lookback_period
    #   The related hourly cost, coverage, and utilization metrics over the
    #   lookback period.
    #   @return [Array<Types::RecommendationDetailHourlyMetrics>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RecommendationDetailData AWS API Documentation
    #
    class RecommendationDetailData < Struct.new(
      :account_scope,
      :lookback_period_in_days,
      :savings_plans_type,
      :term_in_years,
      :payment_option,
      :account_id,
      :currency_code,
      :instance_family,
      :region,
      :offering_id,
      :generation_timestamp,
      :latest_usage_timestamp,
      :current_average_hourly_on_demand_spend,
      :current_maximum_hourly_on_demand_spend,
      :current_minimum_hourly_on_demand_spend,
      :estimated_average_utilization,
      :estimated_monthly_savings_amount,
      :estimated_on_demand_cost,
      :estimated_on_demand_cost_with_current_commitment,
      :estimated_roi,
      :estimated_sp_cost,
      :estimated_savings_amount,
      :estimated_savings_percentage,
      :existing_hourly_commitment,
      :hourly_commitment_to_purchase,
      :upfront_cost,
      :current_average_coverage,
      :estimated_average_coverage,
      :metrics_over_lookback_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the hourly metrics for the given recommendation over the
    # lookback period.
    #
    # @!attribute [rw] start_time
    #   The period of time that you want the usage and costs for.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost
    #   The remaining On-Demand cost estimated to not be covered by the
    #   recommended Savings Plan, over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] current_coverage
    #   The current amount of Savings Plans eligible usage that the Savings
    #   Plan covered.
    #   @return [String]
    #
    # @!attribute [rw] estimated_coverage
    #   The estimated coverage amount based on the recommended Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_new_commitment_utilization
    #   The estimated utilization for the recommended Savings Plan.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RecommendationDetailHourlyMetrics AWS API Documentation
    #
    class RecommendationDetailHourlyMetrics < Struct.new(
      :start_time,
      :estimated_on_demand_cost,
      :current_coverage,
      :estimated_coverage,
      :estimated_new_commitment_utilization)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Amazon Redshift reservations that Amazon Web
    # Services recommends that you purchase.
    #
    # @!attribute [rw] family
    #   The instance family of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] node_type
    #   The type of node that Amazon Web Services recommends.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region of the recommended reservation.
    #   @return [String]
    #
    # @!attribute [rw] current_generation
    #   Determines whether the recommendation is for a current-generation
    #   instance.
    #   @return [Boolean]
    #
    # @!attribute [rw] size_flex_eligible
    #   Determines whether the recommended reservation is size flexible.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RedshiftInstanceDetails AWS API Documentation
    #
    class RedshiftInstanceDetails < Struct.new(
      :family,
      :node_type,
      :region,
      :current_generation,
      :size_flex_eligible)
      SENSITIVE = []
      include Aws::Structure
    end

    # Your request parameters changed between pages. Try again with the old
    # parameters or without a pagination token.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RequestChangedException AWS API Documentation
    #
    class RequestChangedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The aggregated numbers for your reservation usage.
    #
    # @!attribute [rw] utilization_percentage
    #   The percentage of reservation time that you used.
    #   @return [String]
    #
    # @!attribute [rw] utilization_percentage_in_units
    #   The percentage of Amazon EC2 reservation time that you used. It's
    #   converted to normalized units. Normalized units are available only
    #   for Amazon EC2 usage after November 11, 2017.
    #   @return [String]
    #
    # @!attribute [rw] purchased_hours
    #   How many reservation hours that you purchased.
    #   @return [String]
    #
    # @!attribute [rw] purchased_units
    #   The number of Amazon EC2 reservation hours that you purchased. It's
    #   converted to normalized units. Normalized units are available only
    #   for Amazon EC2 usage after November 11, 2017.
    #   @return [String]
    #
    # @!attribute [rw] total_actual_hours
    #   The total number of reservation hours that you used.
    #   @return [String]
    #
    # @!attribute [rw] total_actual_units
    #   The total number of Amazon EC2 reservation hours that you used.
    #   It's converted to normalized units. Normalized units are available
    #   only for Amazon EC2 usage after November 11, 2017.
    #   @return [String]
    #
    # @!attribute [rw] unused_hours
    #   The number of reservation hours that you didn't use.
    #   @return [String]
    #
    # @!attribute [rw] unused_units
    #   The number of Amazon EC2 reservation hours that you didn't use.
    #   It's converted to normalized units. Normalized units are available
    #   only for Amazon EC2 usage after November 11, 2017.
    #   @return [String]
    #
    # @!attribute [rw] on_demand_cost_of_ri_hours_used
    #   How much your reservation costs if charged On-Demand rates.
    #   @return [String]
    #
    # @!attribute [rw] net_ri_savings
    #   How much you saved due to purchasing and utilizing reservation.
    #   Amazon Web Services calculates this by subtracting
    #   `TotalAmortizedFee` from `OnDemandCostOfRIHoursUsed`.
    #   @return [String]
    #
    # @!attribute [rw] total_potential_ri_savings
    #   How much you might save if you use your entire reservation.
    #   @return [String]
    #
    # @!attribute [rw] amortized_upfront_fee
    #   The upfront cost of your reservation. It's amortized over the
    #   reservation period.
    #   @return [String]
    #
    # @!attribute [rw] amortized_recurring_fee
    #   The monthly cost of your reservation. It's amortized over the
    #   reservation period.
    #   @return [String]
    #
    # @!attribute [rw] total_amortized_fee
    #   The total cost of your reservation. It's amortized over the
    #   reservation period.
    #   @return [String]
    #
    # @!attribute [rw] ri_cost_for_unused_hours
    #   The cost of unused hours for your reservation.
    #   @return [String]
    #
    # @!attribute [rw] realized_savings
    #   The realized savings because of purchasing and using a reservation.
    #   @return [String]
    #
    # @!attribute [rw] unrealized_savings
    #   The unrealized savings because of purchasing and using a
    #   reservation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationAggregates AWS API Documentation
    #
    class ReservationAggregates < Struct.new(
      :utilization_percentage,
      :utilization_percentage_in_units,
      :purchased_hours,
      :purchased_units,
      :total_actual_hours,
      :total_actual_units,
      :unused_hours,
      :unused_units,
      :on_demand_cost_of_ri_hours_used,
      :net_ri_savings,
      :total_potential_ri_savings,
      :amortized_upfront_fee,
      :amortized_recurring_fee,
      :total_amortized_fee,
      :ri_cost_for_unused_hours,
      :realized_savings,
      :unrealized_savings)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group of reservations that share a set of attributes.
    #
    # @!attribute [rw] attributes
    #   The attributes for this group of reservations.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] coverage
    #   How much instance usage this group of reservations covered.
    #   @return [Types::Coverage]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationCoverageGroup AWS API Documentation
    #
    class ReservationCoverageGroup < Struct.new(
      :attributes,
      :coverage)
      SENSITIVE = []
      include Aws::Structure
    end

    # A specific reservation that Amazon Web Services recommends for
    # purchase.
    #
    # @!attribute [rw] account_scope
    #   The account scope that Amazon Web Services recommends that you
    #   purchase this instance for. For example, you can purchase this
    #   reservation for an entire organization in Amazon Web Services
    #   Organizations.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_days
    #   How many days of previous usage that Amazon Web Services considers
    #   when making this recommendation.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The term of the reservation that you want recommendations for, in
    #   years.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The payment option for the reservation (for example, `AllUpfront` or
    #   `NoUpfront`).
    #   @return [String]
    #
    # @!attribute [rw] service_specification
    #   Hardware specifications for the service that you want
    #   recommendations for.
    #   @return [Types::ServiceSpecification]
    #
    # @!attribute [rw] recommendation_details
    #   Details about the recommended purchases.
    #   @return [Array<Types::ReservationPurchaseRecommendationDetail>]
    #
    # @!attribute [rw] recommendation_summary
    #   A summary about the recommended purchase.
    #   @return [Types::ReservationPurchaseRecommendationSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationPurchaseRecommendation AWS API Documentation
    #
    class ReservationPurchaseRecommendation < Struct.new(
      :account_scope,
      :lookback_period_in_days,
      :term_in_years,
      :payment_option,
      :service_specification,
      :recommendation_details,
      :recommendation_summary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about your recommended reservation purchase.
    #
    # @!attribute [rw] account_id
    #   The account that this Reserved Instance (RI) recommendation is for.
    #   @return [String]
    #
    # @!attribute [rw] instance_details
    #   Details about the reservations that Amazon Web Services recommends
    #   that you purchase.
    #   @return [Types::InstanceDetails]
    #
    # @!attribute [rw] recommended_number_of_instances_to_purchase
    #   The number of instances that Amazon Web Services recommends that you
    #   purchase.
    #   @return [String]
    #
    # @!attribute [rw] recommended_normalized_units_to_purchase
    #   The number of normalized units that Amazon Web Services recommends
    #   that you purchase.
    #   @return [String]
    #
    # @!attribute [rw] minimum_number_of_instances_used_per_hour
    #   The minimum number of instances that you used in an hour during the
    #   historical period. Amazon Web Services uses this to calculate your
    #   recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] minimum_normalized_units_used_per_hour
    #   The minimum number of normalized units that you used in an hour
    #   during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] maximum_number_of_instances_used_per_hour
    #   The maximum number of instances that you used in an hour during the
    #   historical period. Amazon Web Services uses this to calculate your
    #   recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] maximum_normalized_units_used_per_hour
    #   The maximum number of normalized units that you used in an hour
    #   during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] average_number_of_instances_used_per_hour
    #   The average number of instances that you used in an hour during the
    #   historical period. Amazon Web Services uses this to calculate your
    #   recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] average_normalized_units_used_per_hour
    #   The average number of normalized units that you used in an hour
    #   during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] average_utilization
    #   The average utilization of your instances. Amazon Web Services uses
    #   this to calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] estimated_break_even_in_months
    #   How long Amazon Web Services estimates that it takes for this
    #   instance to start saving you money, in months.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to calculate the
    #   costs for this instance.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_amount
    #   How much Amazon Web Services estimates that this specific
    #   recommendation might save you in a month.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_percentage
    #   How much Amazon Web Services estimates that this specific
    #   recommendation might save you in a month, as a percentage of your
    #   overall costs.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_on_demand_cost
    #   How much Amazon Web Services estimates that you spend on On-Demand
    #   Instances in a month.
    #   @return [String]
    #
    # @!attribute [rw] estimated_reservation_cost_for_lookback_period
    #   How much Amazon Web Services estimates that you might spend for all
    #   usage during the specified historical period if you had a
    #   reservation.
    #   @return [String]
    #
    # @!attribute [rw] upfront_cost
    #   How much purchasing this instance costs you upfront.
    #   @return [String]
    #
    # @!attribute [rw] recurring_standard_monthly_cost
    #   How much purchasing this instance costs you on a monthly basis.
    #   @return [String]
    #
    # @!attribute [rw] reserved_capacity_details
    #   Details about the reservations that Amazon Web Services recommends
    #   that you purchase.
    #   @return [Types::ReservedCapacityDetails]
    #
    # @!attribute [rw] recommended_number_of_capacity_units_to_purchase
    #   The number of reserved capacity units that Amazon Web Services
    #   recommends that you purchase.
    #   @return [String]
    #
    # @!attribute [rw] minimum_number_of_capacity_units_used_per_hour
    #   The minimum number of provisioned capacity units that you used in an
    #   hour during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] maximum_number_of_capacity_units_used_per_hour
    #   The maximum number of provisioned capacity units that you used in an
    #   hour during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @!attribute [rw] average_number_of_capacity_units_used_per_hour
    #   The average number of provisioned capacity units that you used in an
    #   hour during the historical period. Amazon Web Services uses this to
    #   calculate your recommended reservation purchases.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationPurchaseRecommendationDetail AWS API Documentation
    #
    class ReservationPurchaseRecommendationDetail < Struct.new(
      :account_id,
      :instance_details,
      :recommended_number_of_instances_to_purchase,
      :recommended_normalized_units_to_purchase,
      :minimum_number_of_instances_used_per_hour,
      :minimum_normalized_units_used_per_hour,
      :maximum_number_of_instances_used_per_hour,
      :maximum_normalized_units_used_per_hour,
      :average_number_of_instances_used_per_hour,
      :average_normalized_units_used_per_hour,
      :average_utilization,
      :estimated_break_even_in_months,
      :currency_code,
      :estimated_monthly_savings_amount,
      :estimated_monthly_savings_percentage,
      :estimated_monthly_on_demand_cost,
      :estimated_reservation_cost_for_lookback_period,
      :upfront_cost,
      :recurring_standard_monthly_cost,
      :reserved_capacity_details,
      :recommended_number_of_capacity_units_to_purchase,
      :minimum_number_of_capacity_units_used_per_hour,
      :maximum_number_of_capacity_units_used_per_hour,
      :average_number_of_capacity_units_used_per_hour)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a recommendation, such as the timestamp for when
    # Amazon Web Services made a specific recommendation.
    #
    # @!attribute [rw] recommendation_id
    #   The ID for the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] generation_timestamp
    #   The timestamp for when Amazon Web Services made the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] additional_metadata
    #   Additional metadata that might be applicable to the recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationPurchaseRecommendationMetadata AWS API Documentation
    #
    class ReservationPurchaseRecommendationMetadata < Struct.new(
      :recommendation_id,
      :generation_timestamp,
      :additional_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary about this recommendation, such as the currency code, the
    # amount that Amazon Web Services estimates that you could save, and the
    # total amount of reservation to purchase.
    #
    # @!attribute [rw] total_estimated_monthly_savings_amount
    #   The total amount that Amazon Web Services estimates that this
    #   recommendation could save you in a month.
    #   @return [String]
    #
    # @!attribute [rw] total_estimated_monthly_savings_percentage
    #   The total amount that Amazon Web Services estimates that this
    #   recommendation could save you in a month, as a percentage of your
    #   costs.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code used for this recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationPurchaseRecommendationSummary AWS API Documentation
    #
    class ReservationPurchaseRecommendationSummary < Struct.new(
      :total_estimated_monthly_savings_amount,
      :total_estimated_monthly_savings_percentage,
      :currency_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group of reservations that share a set of attributes.
    #
    # @!attribute [rw] key
    #   The key for a specific reservation attribute.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of a specific reservation attribute.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attributes for this group of reservations.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] utilization
    #   How much you used this group of reservations.
    #   @return [Types::ReservationAggregates]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservationUtilizationGroup AWS API Documentation
    #
    class ReservationUtilizationGroup < Struct.new(
      :key,
      :value,
      :attributes,
      :utilization)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the reservations that Amazon Web Services recommends
    # that you purchase.
    #
    # @!attribute [rw] dynamo_db_capacity_details
    #   The DynamoDB reservations that Amazon Web Services recommends that
    #   you purchase.
    #   @return [Types::DynamoDBCapacityDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ReservedCapacityDetails AWS API Documentation
    #
    class ReservedCapacityDetails < Struct.new(
      :dynamo_db_capacity_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details for the resource.
    #
    # @!attribute [rw] ec2_resource_details
    #   Details for the Amazon EC2 resource.
    #   @return [Types::EC2ResourceDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ResourceDetails AWS API Documentation
    #
    class ResourceDetails < Struct.new(
      :ec2_resource_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified ARN in the request doesn't exist.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_name
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The tag structure that contains a tag key and value.
    #
    # <note markdown="1"> Tagging is supported only for the following Cost Explorer resource
    # types: [ `AnomalyMonitor` ][1], [ `AnomalySubscription` ][2], [
    # `CostCategory` ][3].
    #
    #  </note>
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalyMonitor.html
    # [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_AnomalySubscription.html
    # [3]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategory.html
    #
    # @!attribute [rw] key
    #   The key that's associated with the tag.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value that's associated with the tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ResourceTag AWS API Documentation
    #
    class ResourceTag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Resource utilization of current resource.
    #
    # @!attribute [rw] ec2_resource_utilization
    #   The utilization of current Amazon EC2 instance.
    #   @return [Types::EC2ResourceUtilization]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ResourceUtilization AWS API Documentation
    #
    class ResourceUtilization < Struct.new(
      :ec2_resource_utilization)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result that's associated with a time period.
    #
    # @!attribute [rw] time_period
    #   The time period that the result covers.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] total
    #   The total amount of cost or usage accrued during the time period.
    #   @return [Hash<String,Types::MetricValue>]
    #
    # @!attribute [rw] groups
    #   The groups that this time period includes.
    #   @return [Array<Types::Group>]
    #
    # @!attribute [rw] estimated
    #   Determines whether the result is estimated.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ResultByTime AWS API Documentation
    #
    class ResultByTime < Struct.new(
      :time_period,
      :total,
      :groups,
      :estimated)
      SENSITIVE = []
      include Aws::Structure
    end

    # Recommendations to rightsize resources.
    #
    # @!attribute [rw] account_id
    #   The account that this recommendation is for.
    #   @return [String]
    #
    # @!attribute [rw] current_instance
    #   Context regarding the current instance.
    #   @return [Types::CurrentInstance]
    #
    # @!attribute [rw] rightsizing_type
    #   A recommendation to either terminate or modify the resource.
    #   @return [String]
    #
    # @!attribute [rw] modify_recommendation_detail
    #   The details for the modification recommendations.
    #   @return [Types::ModifyRecommendationDetail]
    #
    # @!attribute [rw] terminate_recommendation_detail
    #   The details for termination recommendations.
    #   @return [Types::TerminateRecommendationDetail]
    #
    # @!attribute [rw] finding_reason_codes
    #   The list of possible reasons why the recommendation is generated,
    #   such as under- or over-utilization of specific metrics (for example,
    #   CPU, Memory, Network).
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RightsizingRecommendation AWS API Documentation
    #
    class RightsizingRecommendation < Struct.new(
      :account_id,
      :current_instance,
      :rightsizing_type,
      :modify_recommendation_detail,
      :terminate_recommendation_detail,
      :finding_reason_codes)
      SENSITIVE = []
      include Aws::Structure
    end

    # You can use `RightsizingRecommendationConfiguration` to customize
    # recommendations across two attributes. You can choose to view
    # recommendations for instances within the same instance families or
    # across different instance families. You can also choose to view your
    # estimated savings that are associated with recommendations with
    # consideration of existing Savings Plans or Reserved Instance (RI)
    # benefits, or neither.
    #
    # @!attribute [rw] recommendation_target
    #   The option to see recommendations within the same instance family or
    #   recommendations for instances across other families. The default
    #   value is `SAME_INSTANCE_FAMILY`.
    #   @return [String]
    #
    # @!attribute [rw] benefits_considered
    #   The option to consider RI or Savings Plans discount benefits in your
    #   savings calculation. The default value is `TRUE`.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RightsizingRecommendationConfiguration AWS API Documentation
    #
    class RightsizingRecommendationConfiguration < Struct.new(
      :recommendation_target,
      :benefits_considered)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata for a recommendation set.
    #
    # @!attribute [rw] recommendation_id
    #   The ID for the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] generation_timestamp
    #   The timestamp for when Amazon Web Services made the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_days
    #   The number of days of previous usage that Amazon Web Services
    #   considers when making the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] additional_metadata
    #   Additional metadata that might be applicable to the recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RightsizingRecommendationMetadata AWS API Documentation
    #
    class RightsizingRecommendationMetadata < Struct.new(
      :recommendation_id,
      :generation_timestamp,
      :lookback_period_in_days,
      :additional_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # The summary of rightsizing recommendations
    #
    # @!attribute [rw] total_recommendation_count
    #   The total number of instance recommendations.
    #   @return [String]
    #
    # @!attribute [rw] estimated_total_monthly_savings_amount
    #   The estimated total savings resulting from modifications, on a
    #   monthly basis.
    #   @return [String]
    #
    # @!attribute [rw] savings_currency_code
    #   The currency code that Amazon Web Services used to calculate the
    #   savings.
    #   @return [String]
    #
    # @!attribute [rw] savings_percentage
    #   The savings percentage based on the recommended modifications. It's
    #   relative to the total On-Demand costs that are associated with these
    #   instances.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RightsizingRecommendationSummary AWS API Documentation
    #
    class RightsizingRecommendationSummary < Struct.new(
      :total_recommendation_count,
      :estimated_total_monthly_savings_amount,
      :savings_currency_code,
      :savings_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The combination of Amazon Web Services service, linked account, linked
    # account name, Region, and usage type where a cost anomaly is observed,
    # along with the dollar and percentage amount of the anomaly impact. The
    # linked account name will only be available when the account name can
    # be identified.
    #
    # @!attribute [rw] service
    #   The Amazon Web Services service name that's associated with the
    #   cost anomaly.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Amazon Web Services Region that's associated with the cost
    #   anomaly.
    #   @return [String]
    #
    # @!attribute [rw] linked_account
    #   The member account value that's associated with the cost anomaly.
    #   @return [String]
    #
    # @!attribute [rw] linked_account_name
    #   The member account name value that's associated with the cost
    #   anomaly.
    #   @return [String]
    #
    # @!attribute [rw] usage_type
    #   The `UsageType` value that's associated with the cost anomaly.
    #   @return [String]
    #
    # @!attribute [rw] impact
    #   The dollar impact for the root cause.
    #   @return [Types::RootCauseImpact]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RootCause AWS API Documentation
    #
    class RootCause < Struct.new(
      :service,
      :region,
      :linked_account,
      :linked_account_name,
      :usage_type,
      :impact)
      SENSITIVE = []
      include Aws::Structure
    end

    # The dollar value of the root cause.
    #
    # @!attribute [rw] contribution
    #   The dollar amount that this root cause contributed to the anomaly's
    #   TotalImpact.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/RootCauseImpact AWS API Documentation
    #
    class RootCauseImpact < Struct.new(
      :contribution)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Savings Plans commitment details.
    #
    # @!attribute [rw] payment_option
    #   The payment option for the Savings Plans commitment.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_type
    #   The Savings Plans type.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region associated with the Savings Plans commitment.
    #   @return [String]
    #
    # @!attribute [rw] instance_family
    #   The instance family of the Savings Plans commitment.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The term that you want the Savings Plans commitment for.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_commitment
    #   The Savings Plans commitment.
    #   @return [Float]
    #
    # @!attribute [rw] offering_id
    #   The unique ID that's used to distinguish Savings Plans commitments
    #   from one another.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlans AWS API Documentation
    #
    class SavingsPlans < Struct.new(
      :payment_option,
      :savings_plans_type,
      :region,
      :instance_family,
      :term_in_years,
      :savings_plans_commitment,
      :offering_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amortized amount of Savings Plans purchased in a specific account
    # during a specific time interval.
    #
    # @!attribute [rw] amortized_recurring_commitment
    #   The amortized amount of your Savings Plans commitment that was
    #   purchased with either a `Partial` or a `NoUpfront`.
    #   @return [String]
    #
    # @!attribute [rw] amortized_upfront_commitment
    #   The amortized amount of your Savings Plans commitment that was
    #   purchased with an `Upfront` or `PartialUpfront` Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] total_amortized_commitment
    #   The total amortized amount of your Savings Plans commitment,
    #   regardless of your Savings Plans purchase method.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansAmortizedCommitment AWS API Documentation
    #
    class SavingsPlansAmortizedCommitment < Struct.new(
      :amortized_recurring_commitment,
      :amortized_upfront_commitment,
      :total_amortized_commitment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of Savings Plans eligible usage that's covered by Savings
    # Plans. All calculations consider the On-Demand equivalent of your
    # Savings Plans usage.
    #
    # @!attribute [rw] attributes
    #   The attribute that applies to a specific `Dimension`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] coverage
    #   The amount of Savings Plans eligible usage that the Savings Plans
    #   covered.
    #   @return [Types::SavingsPlansCoverageData]
    #
    # @!attribute [rw] time_period
    #   The time period of the request.
    #   @return [Types::DateInterval]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansCoverage AWS API Documentation
    #
    class SavingsPlansCoverage < Struct.new(
      :attributes,
      :coverage,
      :time_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specific coverage percentage, On-Demand costs, and spend covered by
    # Savings Plans, and total Savings Plans costs for an account.
    #
    # @!attribute [rw] spend_covered_by_savings_plans
    #   The amount of your Amazon Web Services usage that's covered by a
    #   Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] on_demand_cost
    #   The cost of your Amazon Web Services usage at the public On-Demand
    #   rate.
    #   @return [String]
    #
    # @!attribute [rw] total_cost
    #   The total cost of your Amazon Web Services usage, regardless of your
    #   purchase option.
    #   @return [String]
    #
    # @!attribute [rw] coverage_percentage
    #   The percentage of your existing Savings Plans covered usage, divided
    #   by all of your eligible Savings Plans usage in an account (or set of
    #   accounts).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansCoverageData AWS API Documentation
    #
    class SavingsPlansCoverageData < Struct.new(
      :spend_covered_by_savings_plans,
      :on_demand_cost,
      :total_cost,
      :coverage_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The attribute details on a specific Savings Plan.
    #
    # @!attribute [rw] region
    #   A collection of Amazon Web Services resources in a geographic area.
    #   Each Amazon Web Services Region is isolated and independent of the
    #   other Regions.
    #   @return [String]
    #
    # @!attribute [rw] instance_family
    #   A group of instance types that Savings Plans applies to.
    #   @return [String]
    #
    # @!attribute [rw] offering_id
    #   The unique ID that's used to distinguish Savings Plans from one
    #   another.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansDetails AWS API Documentation
    #
    class SavingsPlansDetails < Struct.new(
      :region,
      :instance_family,
      :offering_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The configuration for the Savings Plans purchase analysis.
    #
    # @!attribute [rw] account_scope
    #   The account scope that you want your analysis for.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The account that the analysis is for.
    #   @return [String]
    #
    # @!attribute [rw] analysis_type
    #   The type of analysis.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_to_add
    #   Savings Plans to include in the analysis.
    #   @return [Array<Types::SavingsPlans>]
    #
    # @!attribute [rw] savings_plans_to_exclude
    #   Savings Plans to exclude from the analysis.
    #   @return [Array<String>]
    #
    # @!attribute [rw] look_back_time_period
    #   The time period associated with the analysis.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] savings_plans_target_coverage
    #   Specifies the target Savings Plans coverage as a percentage from
    #   `10` to `100`. This field is required when `AnalysisType` is
    #   `TARGET_AVERAGE_COVERAGE`. It defines the target average hourly
    #   coverage that the recommended Savings Plans commitment should
    #   achieve over the lookback period.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseAnalysisConfiguration AWS API Documentation
    #
    class SavingsPlansPurchaseAnalysisConfiguration < Struct.new(
      :account_scope,
      :account_id,
      :analysis_type,
      :savings_plans_to_add,
      :savings_plans_to_exclude,
      :look_back_time_period,
      :savings_plans_target_coverage)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about the Savings Plans purchase analysis.
    #
    # @!attribute [rw] currency_code
    #   The currency code used for the analysis.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_hours
    #   The lookback period in hours that's used to generate the analysis.
    #   @return [String]
    #
    # @!attribute [rw] current_average_coverage
    #   The average value of hourly coverage over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] current_average_hourly_on_demand_spend
    #   The average value of hourly On-Demand spend over the lookback
    #   period.
    #   @return [String]
    #
    # @!attribute [rw] current_maximum_hourly_on_demand_spend
    #   The highest value of hourly On-Demand spend over the lookback
    #   period.
    #   @return [String]
    #
    # @!attribute [rw] current_minimum_hourly_on_demand_spend
    #   The lowest value of hourly On-Demand spend over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] current_on_demand_spend
    #   The current total On-Demand spend over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] existing_hourly_commitment
    #   The existing hourly commitment for the Savings Plan type.
    #   @return [String]
    #
    # @!attribute [rw] hourly_commitment_to_purchase
    #   The recommended or custom hourly commitment.
    #   @return [String]
    #
    # @!attribute [rw] estimated_average_coverage
    #   The estimated coverage of the Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_average_utilization
    #   The estimated utilization of the Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_amount
    #   The estimated monthly savings amount based on the Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost
    #   The remaining On-Demand cost estimated to not be covered by the
    #   Savings Plan over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost_with_current_commitment
    #   The estimated On-Demand cost you expect with no additional
    #   commitment based on your usage of the selected time period and the
    #   Savings Plan you own.
    #   @return [String]
    #
    # @!attribute [rw] estimated_roi
    #   The estimated return on investment that's based on the Savings Plan
    #   and estimated savings. This is calculated as
    #   estimatedSavingsAmount/estimatedSPCost*100.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_amount
    #   The estimated savings amount that's based on the Savings Plan over
    #   the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_percentage
    #   The estimated savings percentage relative to the total cost over the
    #   cost calculation lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_commitment_cost
    #   The estimated cost of the Savings Plan over the length of the
    #   lookback period.
    #   @return [String]
    #
    # @!attribute [rw] latest_usage_timestamp
    #   The date and time of the last hour that went into the analysis.
    #   @return [String]
    #
    # @!attribute [rw] upfront_cost
    #   The upfront cost of the Savings Plan based on the selected payment
    #   option.
    #   @return [String]
    #
    # @!attribute [rw] additional_metadata
    #   Additional metadata that might be applicable to the commitment.
    #   @return [String]
    #
    # @!attribute [rw] metrics_over_lookback_period
    #   The related hourly cost, coverage, and utilization metrics over the
    #   lookback period.
    #   @return [Array<Types::RecommendationDetailHourlyMetrics>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseAnalysisDetails AWS API Documentation
    #
    class SavingsPlansPurchaseAnalysisDetails < Struct.new(
      :currency_code,
      :lookback_period_in_hours,
      :current_average_coverage,
      :current_average_hourly_on_demand_spend,
      :current_maximum_hourly_on_demand_spend,
      :current_minimum_hourly_on_demand_spend,
      :current_on_demand_spend,
      :existing_hourly_commitment,
      :hourly_commitment_to_purchase,
      :estimated_average_coverage,
      :estimated_average_utilization,
      :estimated_monthly_savings_amount,
      :estimated_on_demand_cost,
      :estimated_on_demand_cost_with_current_commitment,
      :estimated_roi,
      :estimated_savings_amount,
      :estimated_savings_percentage,
      :estimated_commitment_cost,
      :latest_usage_timestamp,
      :upfront_cost,
      :additional_metadata,
      :metrics_over_lookback_period)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains your request parameters, Savings Plan Recommendations
    # Summary, and Details.
    #
    # @!attribute [rw] account_scope
    #   The account scope that you want your recommendations for. Amazon Web
    #   Services calculates recommendations that include the management
    #   account and member accounts if the value is set to `PAYER`. If the
    #   value is `LINKED`, recommendations are calculated for individual
    #   member accounts only.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_type
    #   The requested Savings Plans recommendation type.
    #   @return [String]
    #
    # @!attribute [rw] term_in_years
    #   The Savings Plans recommendation term in years. It's used to
    #   generate the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] payment_option
    #   The payment option that's used to generate the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] lookback_period_in_days
    #   The lookback period in days that's used to generate the
    #   recommendation.
    #   @return [String]
    #
    # @!attribute [rw] savings_plans_purchase_recommendation_details
    #   Details for the Savings Plans that we recommend that you purchase to
    #   cover existing Savings Plans eligible workloads.
    #   @return [Array<Types::SavingsPlansPurchaseRecommendationDetail>]
    #
    # @!attribute [rw] savings_plans_purchase_recommendation_summary
    #   Summary metrics for your Savings Plans Recommendations.
    #   @return [Types::SavingsPlansPurchaseRecommendationSummary]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseRecommendation AWS API Documentation
    #
    class SavingsPlansPurchaseRecommendation < Struct.new(
      :account_scope,
      :savings_plans_type,
      :term_in_years,
      :payment_option,
      :lookback_period_in_days,
      :savings_plans_purchase_recommendation_details,
      :savings_plans_purchase_recommendation_summary)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details for your recommended Savings Plans.
    #
    # @!attribute [rw] savings_plans_details
    #   Details for your recommended Savings Plans.
    #   @return [Types::SavingsPlansDetails]
    #
    # @!attribute [rw] account_id
    #   The `AccountID` the recommendation is generated for.
    #   @return [String]
    #
    # @!attribute [rw] upfront_cost
    #   The upfront cost of the recommended Savings Plans, based on the
    #   selected payment option.
    #   @return [String]
    #
    # @!attribute [rw] estimated_roi
    #   The estimated return on investment that's based on the recommended
    #   Savings Plans that you purchased. This is calculated as
    #   `estimatedSavingsAmount`/ `estimatedSPCost`*100.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to generate the
    #   recommendations and present potential savings.
    #   @return [String]
    #
    # @!attribute [rw] estimated_sp_cost
    #   The cost of the recommended Savings Plans over the length of the
    #   lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost
    #   The remaining On-Demand cost estimated to not be covered by the
    #   recommended Savings Plans, over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost_with_current_commitment
    #   The estimated On-Demand costs you expect with no additional
    #   commitment, based on your usage of the selected time period and the
    #   Savings Plans you own.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_amount
    #   The estimated savings amount that's based on the recommended
    #   Savings Plans over the length of the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_percentage
    #   The estimated savings percentage relative to the total cost of
    #   applicable On-Demand usage over the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] hourly_commitment_to_purchase
    #   The recommended hourly commitment level for the Savings Plans type
    #   and the configuration that's based on the usage during the lookback
    #   period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_average_utilization
    #   The estimated utilization of the recommended Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_amount
    #   The estimated monthly savings amount based on the recommended
    #   Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] current_minimum_hourly_on_demand_spend
    #   The lowest value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] current_maximum_hourly_on_demand_spend
    #   The highest value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] current_average_hourly_on_demand_spend
    #   The average value of hourly On-Demand spend over the lookback period
    #   of the applicable usage type.
    #   @return [String]
    #
    # @!attribute [rw] recommendation_detail_id
    #   Contains detailed information about a specific Savings Plan
    #   recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseRecommendationDetail AWS API Documentation
    #
    class SavingsPlansPurchaseRecommendationDetail < Struct.new(
      :savings_plans_details,
      :account_id,
      :upfront_cost,
      :estimated_roi,
      :currency_code,
      :estimated_sp_cost,
      :estimated_on_demand_cost,
      :estimated_on_demand_cost_with_current_commitment,
      :estimated_savings_amount,
      :estimated_savings_percentage,
      :hourly_commitment_to_purchase,
      :estimated_average_utilization,
      :estimated_monthly_savings_amount,
      :current_minimum_hourly_on_demand_spend,
      :current_maximum_hourly_on_demand_spend,
      :current_average_hourly_on_demand_spend,
      :recommendation_detail_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata about your Savings Plans Purchase Recommendations.
    #
    # @!attribute [rw] recommendation_id
    #   The unique identifier for the recommendation set.
    #   @return [String]
    #
    # @!attribute [rw] generation_timestamp
    #   The timestamp that shows when the recommendations were generated.
    #   @return [String]
    #
    # @!attribute [rw] additional_metadata
    #   Additional metadata that might be applicable to the recommendation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseRecommendationMetadata AWS API Documentation
    #
    class SavingsPlansPurchaseRecommendationMetadata < Struct.new(
      :recommendation_id,
      :generation_timestamp,
      :additional_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Summary metrics for your Savings Plans Purchase Recommendations.
    #
    # @!attribute [rw] estimated_roi
    #   The estimated return on investment that's based on the recommended
    #   Savings Plans and estimated savings.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to generate the
    #   recommendations and present potential savings.
    #   @return [String]
    #
    # @!attribute [rw] estimated_total_cost
    #   The estimated total cost of the usage after purchasing the
    #   recommended Savings Plans. This is a sum of the cost of Savings
    #   Plans during this term, and the remaining On-Demand usage.
    #   @return [String]
    #
    # @!attribute [rw] current_on_demand_spend
    #   The current total on demand spend of the applicable usage types over
    #   the lookback period.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_amount
    #   The estimated total savings over the lookback period, based on the
    #   purchase of the recommended Savings Plans.
    #   @return [String]
    #
    # @!attribute [rw] total_recommendation_count
    #   The aggregate number of Savings Plans recommendations that exist for
    #   your account.
    #   @return [String]
    #
    # @!attribute [rw] daily_commitment_to_purchase
    #   The recommended Savings Plans cost on a daily (24 hourly) basis.
    #   @return [String]
    #
    # @!attribute [rw] hourly_commitment_to_purchase
    #   The recommended hourly commitment that's based on the
    #   recommendation parameters.
    #   @return [String]
    #
    # @!attribute [rw] estimated_savings_percentage
    #   The estimated savings relative to the total cost of On-Demand usage,
    #   over the lookback period. This is calculated as
    #   `estimatedSavingsAmount`/ `CurrentOnDemandSpend`*100.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings_amount
    #   The estimated monthly savings amount that's based on the
    #   recommended Savings Plans purchase.
    #   @return [String]
    #
    # @!attribute [rw] estimated_on_demand_cost_with_current_commitment
    #   The estimated On-Demand costs you expect with no additional
    #   commitment. It's based on your usage of the selected time period
    #   and the Savings Plans you own.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansPurchaseRecommendationSummary AWS API Documentation
    #
    class SavingsPlansPurchaseRecommendationSummary < Struct.new(
      :estimated_roi,
      :currency_code,
      :estimated_total_cost,
      :current_on_demand_spend,
      :estimated_savings_amount,
      :total_recommendation_count,
      :daily_commitment_to_purchase,
      :hourly_commitment_to_purchase,
      :estimated_savings_percentage,
      :estimated_monthly_savings_amount,
      :estimated_on_demand_cost_with_current_commitment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of savings that you're accumulating, against the public
    # On-Demand rate of the usage accrued in an account.
    #
    # @!attribute [rw] net_savings
    #   The savings amount that you're accumulating for the usage that's
    #   covered by a Savings Plans, when compared to the On-Demand
    #   equivalent of the same usage.
    #   @return [String]
    #
    # @!attribute [rw] on_demand_cost_equivalent
    #   How much the amount that the usage would have cost if it was accrued
    #   at the On-Demand rate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansSavings AWS API Documentation
    #
    class SavingsPlansSavings < Struct.new(
      :net_savings,
      :on_demand_cost_equivalent)
      SENSITIVE = []
      include Aws::Structure
    end

    # The measurement of how well you're using your existing Savings Plans.
    #
    # @!attribute [rw] total_commitment
    #   The total amount of Savings Plans commitment that's been purchased
    #   in an account (or set of accounts).
    #   @return [String]
    #
    # @!attribute [rw] used_commitment
    #   The amount of your Savings Plans commitment that was consumed from
    #   Savings Plans eligible usage in a specific period.
    #   @return [String]
    #
    # @!attribute [rw] unused_commitment
    #   The amount of your Savings Plans commitment that wasn't consumed
    #   from Savings Plans eligible usage in a specific period.
    #   @return [String]
    #
    # @!attribute [rw] utilization_percentage
    #   The amount of `UsedCommitment` divided by the `TotalCommitment` for
    #   your Savings Plans.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansUtilization AWS API Documentation
    #
    class SavingsPlansUtilization < Struct.new(
      :total_commitment,
      :used_commitment,
      :unused_commitment,
      :utilization_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The aggregated utilization metrics for your Savings Plans usage.
    #
    # @!attribute [rw] utilization
    #   A ratio of your effectiveness of using existing Savings Plans to
    #   apply to workloads that are Savings Plans eligible.
    #   @return [Types::SavingsPlansUtilization]
    #
    # @!attribute [rw] savings
    #   The amount that's saved by using existing Savings Plans. Savings
    #   returns both net savings from Savings Plans and also the
    #   `onDemandCostEquivalent` of the Savings Plans when considering the
    #   utilization rate.
    #   @return [Types::SavingsPlansSavings]
    #
    # @!attribute [rw] amortized_commitment
    #   The total amortized commitment for a Savings Plans. This includes
    #   the sum of the upfront and recurring Savings Plans fees.
    #   @return [Types::SavingsPlansAmortizedCommitment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansUtilizationAggregates AWS API Documentation
    #
    class SavingsPlansUtilizationAggregates < Struct.new(
      :utilization,
      :savings,
      :amortized_commitment)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of Savings Plans utilization (in hours).
    #
    # @!attribute [rw] time_period
    #   The time period of the request.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] utilization
    #   A ratio of your effectiveness of using existing Savings Plans to
    #   apply to workloads that are Savings Plans eligible.
    #   @return [Types::SavingsPlansUtilization]
    #
    # @!attribute [rw] savings
    #   The amount that's saved by using existing Savings Plans. Savings
    #   returns both net savings from Savings Plans and also the
    #   `onDemandCostEquivalent` of the Savings Plans when considering the
    #   utilization rate.
    #   @return [Types::SavingsPlansSavings]
    #
    # @!attribute [rw] amortized_commitment
    #   The total amortized commitment for a Savings Plans. This includes
    #   the sum of the upfront and recurring Savings Plans fees.
    #   @return [Types::SavingsPlansAmortizedCommitment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansUtilizationByTime AWS API Documentation
    #
    class SavingsPlansUtilizationByTime < Struct.new(
      :time_period,
      :utilization,
      :savings,
      :amortized_commitment)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single daily or monthly Savings Plans utilization rate and details
    # for your account. A management account in an organization have access
    # to member accounts. You can use `GetDimensionValues` to determine the
    # possible dimension values.
    #
    # @!attribute [rw] savings_plan_arn
    #   The unique Amazon Resource Name (ARN) for a particular Savings Plan.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The attribute that applies to a specific `Dimension`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] utilization
    #   A ratio of your effectiveness of using existing Savings Plans to
    #   apply to workloads that are Savings Plans eligible.
    #   @return [Types::SavingsPlansUtilization]
    #
    # @!attribute [rw] savings
    #   The amount saved by using existing Savings Plans. Savings returns
    #   both net savings from savings plans and also the
    #   `onDemandCostEquivalent` of the Savings Plans when considering the
    #   utilization rate.
    #   @return [Types::SavingsPlansSavings]
    #
    # @!attribute [rw] amortized_commitment
    #   The total amortized commitment for a Savings Plans. Includes the sum
    #   of the upfront and recurring Savings Plans fees.
    #   @return [Types::SavingsPlansAmortizedCommitment]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SavingsPlansUtilizationDetail AWS API Documentation
    #
    class SavingsPlansUtilizationDetail < Struct.new(
      :savings_plan_arn,
      :attributes,
      :utilization,
      :savings,
      :amortized_commitment)
      SENSITIVE = []
      include Aws::Structure
    end

    # You've reached the limit on the number of resources you can create,
    # or exceeded the size of an individual resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Hardware specifications for the service that you want recommendations
    # for.
    #
    # @!attribute [rw] ec2_specification
    #   The Amazon EC2 hardware specifications that you want Amazon Web
    #   Services to provide recommendations for.
    #   @return [Types::EC2Specification]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/ServiceSpecification AWS API Documentation
    #
    class ServiceSpecification < Struct.new(
      :ec2_specification)
      SENSITIVE = []
      include Aws::Structure
    end

    # The details for how to sort the data.
    #
    # @!attribute [rw] key
    #   The key that's used to sort the data.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   The order that's used to sort the data.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/SortDefinition AWS API Documentation
    #
    class SortDefinition < Struct.new(
      :key,
      :sort_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] commitment_purchase_analysis_configuration
    #   The configuration for the commitment purchase analysis.
    #   @return [Types::CommitmentPurchaseAnalysisConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartCommitmentPurchaseAnalysisRequest AWS API Documentation
    #
    class StartCommitmentPurchaseAnalysisRequest < Struct.new(
      :commitment_purchase_analysis_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] analysis_id
    #   The analysis ID that's associated with the commitment purchase
    #   analysis.
    #   @return [String]
    #
    # @!attribute [rw] analysis_started_time
    #   The start time of the analysis.
    #   @return [String]
    #
    # @!attribute [rw] estimated_completion_time
    #   The estimated time for when the analysis will complete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartCommitmentPurchaseAnalysisResponse AWS API Documentation
    #
    class StartCommitmentPurchaseAnalysisResponse < Struct.new(
      :analysis_id,
      :analysis_started_time,
      :estimated_completion_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] backfill_from
    #   The date you want the backfill to start from. The date must be the
    #   first day of a month at 00:00:00 UTC, for example
    #   `2024-02-01T00:00:00Z`. You can choose the current month or any of
    #   the previous 12 months. You can't choose a future month.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartCostAllocationTagBackfillRequest AWS API Documentation
    #
    class StartCostAllocationTagBackfillRequest < Struct.new(
      :backfill_from)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] backfill_request
    #   An object containing detailed metadata of your new backfill request.
    #   @return [Types::CostAllocationTagBackfillRequest]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartCostAllocationTagBackfillResponse AWS API Documentation
    #
    class StartCostAllocationTagBackfillResponse < Struct.new(
      :backfill_request)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartSavingsPlansPurchaseRecommendationGenerationRequest AWS API Documentation
    #
    class StartSavingsPlansPurchaseRecommendationGenerationRequest < Aws::EmptyStructure; end

    # @!attribute [rw] recommendation_id
    #   The ID for this specific recommendation.
    #   @return [String]
    #
    # @!attribute [rw] generation_started_time
    #   The start time of the recommendation generation.
    #   @return [String]
    #
    # @!attribute [rw] estimated_completion_time
    #   The estimated time for when the recommendation generation will
    #   complete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/StartSavingsPlansPurchaseRecommendationGenerationResponse AWS API Documentation
    #
    class StartSavingsPlansPurchaseRecommendationGenerationResponse < Struct.new(
      :recommendation_id,
      :generation_started_time,
      :estimated_completion_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # The recipient of `AnomalySubscription` notifications.
    #
    # @!attribute [rw] address
    #   The email address or SNS Amazon Resource Name (ARN). This depends on
    #   the `Type`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The notification delivery channel.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Indicates if the subscriber accepts the notifications.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/Subscriber AWS API Documentation
    #
    class Subscriber < Struct.new(
      :address,
      :type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource. For a list of
    #   supported resources, see [ResourceTag][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html
    #   @return [String]
    #
    # @!attribute [rw] resource_tags
    #   A list of tag key-value pairs to be added to the resource.
    #
    #   Each tag consists of a key and a value, and each key must be unique
    #   for the resource. The following restrictions apply to resource tags:
    #
    #   * Although the maximum number of array members is 200, you can
    #     assign a maximum of 50 user-tags to one resource. The remaining
    #     are reserved for Amazon Web Services use
    #
    #   * The maximum length of a key is 128 characters
    #
    #   * The maximum length of a value is 256 characters
    #
    #   * Keys and values can only contain alphanumeric characters, spaces,
    #     and any of the following: `_.:/=+@-`
    #
    #   * Keys and values are case sensitive
    #
    #   * Keys and values are trimmed for any leading or trailing
    #     whitespaces
    #
    #   * Don’t use `aws:` as a prefix for your keys. This prefix is
    #     reserved for Amazon Web Services use
    #   @return [Array<Types::ResourceTag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :resource_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # The values that are available for a tag.
    #
    # In operations that support `ABSENT`, such as `GetCostAndUsage`, you
    # can filter on resources with no tags. Set `MatchOptions` to `ABSENT`
    # and omit `Key` and `Values`. Not all operations support `ABSENT`. For
    # example, `GetReservationCoverage` and `GetSavingsPlansCoverage`
    # don't.
    #
    # To filter on resources without a given tag key, set `MatchOptions` to
    # `ABSENT`, specify the `Key`, and omit `Values`.
    #
    # A `Key` without `Values` doesn't apply `ABSENT`. In Cost Explorer
    # operations such as `GetCostAndUsage`, unless `MatchOptions` includes
    # `ABSENT`, you must specify both `Key` and `Values`, or the request
    # fails with a `ValidationException`.
    #
    # If `MatchOptions` includes `ABSENT` and you also specify `Values`, the
    # request fails with a `ValidationException`.
    #
    # @!attribute [rw] key
    #   The key for the tag.
    #
    #   Specify user-defined tag keys without the `user:` prefix. For
    #   example, use `team`, not `user:team`. Tag keys that Amazon Web
    #   Services generates keep their `aws:` prefix.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The specific value of the tag.
    #   @return [Array<String>]
    #
    # @!attribute [rw] match_options
    #   The match options that you can use to filter your results. The
    #   supported values depend on the operation. Refer to the documentation
    #   for each specific API to see what is supported. For example,
    #   `GetCostAndUsage` supports the following values:
    #
    #   * `EQUALS` - Matches values exactly.
    #
    #   * `ABSENT` - Matches costs that don't have a value for the key.
    #
    #   * `CASE_SENSITIVE` - Matches values with case sensitivity.
    #
    #   The default values for `MatchOptions` are `EQUALS` and
    #   `CASE_SENSITIVE`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TagValues AWS API Documentation
    #
    class TagValues < Struct.new(
      :key,
      :values,
      :match_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details on recommended instance.
    #
    # @!attribute [rw] estimated_monthly_cost
    #   The expected cost to operate this instance type on a monthly basis.
    #   @return [String]
    #
    # @!attribute [rw] estimated_monthly_savings
    #   The estimated savings that result from modification, on a monthly
    #   basis.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to calculate the
    #   costs for this instance.
    #   @return [String]
    #
    # @!attribute [rw] default_target_instance
    #   Determines whether this recommendation is the defaulted Amazon Web
    #   Services recommendation.
    #   @return [Boolean]
    #
    # @!attribute [rw] resource_details
    #   Details on the target instance type.
    #   @return [Types::ResourceDetails]
    #
    # @!attribute [rw] expected_resource_utilization
    #   The expected utilization metrics for target instance type.
    #   @return [Types::ResourceUtilization]
    #
    # @!attribute [rw] platform_differences
    #   Explains the actions that you might need to take to successfully
    #   migrate your workloads from the current instance type to the
    #   recommended instance type.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TargetInstance AWS API Documentation
    #
    class TargetInstance < Struct.new(
      :estimated_monthly_cost,
      :estimated_monthly_savings,
      :currency_code,
      :default_target_instance,
      :resource_details,
      :expected_resource_utilization,
      :platform_differences)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details on termination recommendation.
    #
    # @!attribute [rw] estimated_monthly_savings
    #   The estimated savings that result from modification, on a monthly
    #   basis.
    #   @return [String]
    #
    # @!attribute [rw] currency_code
    #   The currency code that Amazon Web Services used to calculate the
    #   costs for this instance.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TerminateRecommendationDetail AWS API Documentation
    #
    class TerminateRecommendationDetail < Struct.new(
      :estimated_monthly_savings,
      :currency_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Can occur if you specify a number of tags for a resource greater than
    # the maximum 50 user tags per resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] resource_name
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TooManyTagsException AWS API Documentation
    #
    class TooManyTagsException < Struct.new(
      :message,
      :resource_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters cost anomalies based on the total impact.
    #
    # @!attribute [rw] numeric_operator
    #   The comparing value that's used in the filter.
    #   @return [String]
    #
    # @!attribute [rw] start_value
    #   The lower bound dollar value that's used in the filter.
    #   @return [Float]
    #
    # @!attribute [rw] end_value
    #   The upper bound dollar value that's used in the filter.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/TotalImpactFilter AWS API Documentation
    #
    class TotalImpactFilter < Struct.new(
      :numeric_operator,
      :start_value,
      :end_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost anomaly monitor does not exist for the account.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UnknownMonitorException AWS API Documentation
    #
    class UnknownMonitorException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The cost anomaly subscription does not exist for the account.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UnknownSubscriptionException AWS API Documentation
    #
    class UnknownSubscriptionException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Cost Explorer was unable to identify the usage unit. Provide
    # `UsageType/UsageTypeGroup` filter selections that contain matching
    # units, for example: `hours`.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UnresolvableUsageUnitException AWS API Documentation
    #
    class UnresolvableUsageUnitException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource. For a list of
    #   supported resources, see [ResourceTag][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_ResourceTag.html
    #   @return [String]
    #
    # @!attribute [rw] resource_tag_keys
    #   A list of tag keys associated with tags that need to be removed from
    #   the resource. If you specify a tag key that doesn't exist, it's
    #   ignored. Although the maximum number of array members is 200,
    #   user-tag maximum is 50. The remaining are reserved for Amazon Web
    #   Services use.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :resource_tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # @!attribute [rw] monitor_arn
    #   Cost anomaly monitor Amazon Resource Names (ARNs).
    #   @return [String]
    #
    # @!attribute [rw] monitor_name
    #   The new name for the cost anomaly monitor.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateAnomalyMonitorRequest AWS API Documentation
    #
    class UpdateAnomalyMonitorRequest < Struct.new(
      :monitor_arn,
      :monitor_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] monitor_arn
    #   A cost anomaly monitor ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateAnomalyMonitorResponse AWS API Documentation
    #
    class UpdateAnomalyMonitorResponse < Struct.new(
      :monitor_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] subscription_arn
    #   A cost anomaly subscription Amazon Resource Name (ARN).
    #   @return [String]
    #
    # @!attribute [rw] threshold
    #   (deprecated)
    #
    #   The update to the threshold value for receiving notifications.
    #
    #   This field has been deprecated. To update a threshold, use
    #   ThresholdExpression. Continued use of Threshold will be treated as
    #   shorthand syntax for a ThresholdExpression.
    #
    #   You can specify either Threshold or ThresholdExpression, but not
    #   both.
    #   @return [Float]
    #
    # @!attribute [rw] frequency
    #   The update to the frequency value that subscribers receive
    #   notifications.
    #   @return [String]
    #
    # @!attribute [rw] monitor_arn_list
    #   A list of cost anomaly monitor ARNs.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subscribers
    #   The update to the subscriber list.
    #   @return [Array<Types::Subscriber>]
    #
    # @!attribute [rw] subscription_name
    #   The new name of the subscription.
    #   @return [String]
    #
    # @!attribute [rw] threshold_expression
    #   The update to the [Expression][1] object used to specify the
    #   anomalies that you want to generate alerts for. This supports
    #   dimensions and nested expressions. The supported dimensions are
    #   `ANOMALY_TOTAL_IMPACT_ABSOLUTE` and
    #   `ANOMALY_TOTAL_IMPACT_PERCENTAGE`, corresponding to an anomaly’s
    #   TotalImpact and TotalImpactPercentage, respectively (see [Impact][2]
    #   for more details). The supported nested expression types are `AND`
    #   and `OR`. The match option `GREATER_THAN_OR_EQUAL` is required.
    #   Values must be numbers between 0 and 10,000,000,000 in string
    #   format.
    #
    #   You can specify either Threshold or ThresholdExpression, but not
    #   both.
    #
    #   The following are examples of valid ThresholdExpressions:
    #
    #   * Absolute threshold: `{ "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    #
    #   * Percentage threshold: `{ "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_PERCENTAGE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }`
    #
    #   * `AND` two thresholds together: `{ "And": [ { "Dimensions": {
    #     "Key": "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, {
    #     "Dimensions": { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE",
    #     "MatchOptions": [ "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] }
    #     } ] }`
    #
    #   * `OR` two thresholds together: `{ "Or": [ { "Dimensions": { "Key":
    #     "ANOMALY_TOTAL_IMPACT_ABSOLUTE", "MatchOptions": [
    #     "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] } }, {
    #     "Dimensions": { "Key": "ANOMALY_TOTAL_IMPACT_PERCENTAGE",
    #     "MatchOptions": [ "GREATER_THAN_OR_EQUAL" ], "Values": [ "100" ] }
    #     } ] }`
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Expression.html
    #   [2]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_Impact.html
    #   @return [Types::Expression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateAnomalySubscriptionRequest AWS API Documentation
    #
    class UpdateAnomalySubscriptionRequest < Struct.new(
      :subscription_arn,
      :threshold,
      :frequency,
      :monitor_arn_list,
      :subscribers,
      :subscription_name,
      :threshold_expression)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] subscription_arn
    #   A cost anomaly subscription ARN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateAnomalySubscriptionResponse AWS API Documentation
    #
    class UpdateAnomalySubscriptionResponse < Struct.new(
      :subscription_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Gives a detailed description of the result of an action. It's on each
    # cost allocation tag entry in the request.
    #
    # @!attribute [rw] tag_key
    #   The key for the cost allocation tag.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   An error code representing why the action failed on this entry.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message explaining why the action failed on this entry.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateCostAllocationTagsStatusError AWS API Documentation
    #
    class UpdateCostAllocationTagsStatusError < Struct.new(
      :tag_key,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_allocation_tags_status
    #   The list of `CostAllocationTagStatusEntry` objects that are used to
    #   update cost allocation tags status for this request.
    #   @return [Array<Types::CostAllocationTagStatusEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateCostAllocationTagsStatusRequest AWS API Documentation
    #
    class UpdateCostAllocationTagsStatusRequest < Struct.new(
      :cost_allocation_tags_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] errors
    #   A list of `UpdateCostAllocationTagsStatusError` objects with error
    #   details about each cost allocation tag that can't be updated. If
    #   there's no failure, an empty array returns.
    #   @return [Array<Types::UpdateCostAllocationTagsStatusError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateCostAllocationTagsStatusResponse AWS API Documentation
    #
    class UpdateCostAllocationTagsStatusResponse < Struct.new(
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The cost category's effective start date. It can only be a billing
    #   start date (first day of the month). If the date isn't provided,
    #   it's the first day of the current month. Dates can't be before the
    #   previous twelve months, or in the future.
    #   @return [String]
    #
    # @!attribute [rw] rule_version
    #   The rule schema version in this particular cost category.
    #   @return [String]
    #
    # @!attribute [rw] rules
    #   The `Expression` object used to categorize costs. For more
    #   information, see [CostCategoryRule ][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_CostCategoryRule.html
    #   @return [Array<Types::CostCategoryRule>]
    #
    # @!attribute [rw] default_value
    #   The default value for the cost category.
    #   @return [String]
    #
    # @!attribute [rw] split_charge_rules
    #   The split charge rules used to allocate your charges between your
    #   cost category values.
    #   @return [Array<Types::CostCategorySplitChargeRule>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateCostCategoryDefinitionRequest AWS API Documentation
    #
    class UpdateCostCategoryDefinitionRequest < Struct.new(
      :cost_category_arn,
      :effective_start,
      :rule_version,
      :rules,
      :default_value,
      :split_charge_rules)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] cost_category_arn
    #   The unique identifier for your cost category.
    #   @return [String]
    #
    # @!attribute [rw] effective_start
    #   The cost category's effective start date. It can only be a billing
    #   start date (first day of the month).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UpdateCostCategoryDefinitionResponse AWS API Documentation
    #
    class UpdateCostCategoryDefinitionResponse < Struct.new(
      :cost_category_arn,
      :effective_start)
      SENSITIVE = []
      include Aws::Structure
    end

    # The amount of utilization, in hours.
    #
    # @!attribute [rw] time_period
    #   The period of time that this utilization was used for.
    #   @return [Types::DateInterval]
    #
    # @!attribute [rw] groups
    #   The groups that this utilization result uses.
    #   @return [Array<Types::ReservationUtilizationGroup>]
    #
    # @!attribute [rw] total
    #   The total number of reservation hours that were used.
    #   @return [Types::ReservationAggregates]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/ce-2017-10-25/UtilizationByTime AWS API Documentation
    #
    class UtilizationByTime < Struct.new(
      :time_period,
      :groups,
      :total)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

