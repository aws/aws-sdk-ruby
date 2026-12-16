# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE


module Aws::Startups
  # @api private
  module ClientApi

    include Seahorse::Model

    AccessDeniedException = Shapes::StructureShape.new(name: 'AccessDeniedException')
    CurrencyAmount = Shapes::StringShape.new(name: 'CurrencyAmount')
    CurrencyUnit = Shapes::StringShape.new(name: 'CurrencyUnit')
    GetSpendSummaryOutput = Shapes::StructureShape.new(name: 'GetSpendSummaryOutput')
    Integer = Shapes::IntegerShape.new(name: 'Integer')
    InternalServerException = Shapes::StructureShape.new(name: 'InternalServerException')
    Iso8601Date = Shapes::StringShape.new(name: 'Iso8601Date')
    SpendSummaryCost = Shapes::UnionShape.new(name: 'SpendSummaryCost')
    SpendSummaryCostBreakdownEntry = Shapes::StructureShape.new(name: 'SpendSummaryCostBreakdownEntry')
    SpendSummaryCostBreakdownEntryServicesMap = Shapes::MapShape.new(name: 'SpendSummaryCostBreakdownEntryServicesMap')
    SpendSummaryCostResult = Shapes::StructureShape.new(name: 'SpendSummaryCostResult')
    SpendSummaryCostResultLastThirtyDayServiceBreakdownMap = Shapes::MapShape.new(name: 'SpendSummaryCostResultLastThirtyDayServiceBreakdownMap')
    SpendSummaryCostResultWeeklyBreakdownList = Shapes::ListShape.new(name: 'SpendSummaryCostResultWeeklyBreakdownList')
    SpendSummaryCredits = Shapes::UnionShape.new(name: 'SpendSummaryCredits')
    SpendSummaryCreditsResult = Shapes::StructureShape.new(name: 'SpendSummaryCreditsResult')
    SpendSummaryError = Shapes::StructureShape.new(name: 'SpendSummaryError')
    SpendSummaryErrorCode = Shapes::StringShape.new(name: 'SpendSummaryErrorCode')
    SpendSummaryErrorMessage = Shapes::StringShape.new(name: 'SpendSummaryErrorMessage')
    SpendSummaryForecast = Shapes::UnionShape.new(name: 'SpendSummaryForecast')
    SpendSummaryForecastResult = Shapes::StructureShape.new(name: 'SpendSummaryForecastResult')
    SpendSummaryServiceName = Shapes::StringShape.new(name: 'SpendSummaryServiceName')
    String = Shapes::StringShape.new(name: 'String')
    ThrottlingException = Shapes::StructureShape.new(name: 'ThrottlingException')

    AccessDeniedException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    AccessDeniedException.struct_class = Types::AccessDeniedException

    GetSpendSummaryOutput.add_member(:currency_unit, Shapes::ShapeRef.new(shape: CurrencyUnit, required: true, location_name: "currencyUnit"))
    GetSpendSummaryOutput.add_member(:as_of_date, Shapes::ShapeRef.new(shape: Iso8601Date, required: true, location_name: "asOfDate"))
    GetSpendSummaryOutput.add_member(:credits, Shapes::ShapeRef.new(shape: SpendSummaryCredits, required: true, location_name: "credits"))
    GetSpendSummaryOutput.add_member(:cost, Shapes::ShapeRef.new(shape: SpendSummaryCost, required: true, location_name: "cost"))
    GetSpendSummaryOutput.add_member(:forecast, Shapes::ShapeRef.new(shape: SpendSummaryForecast, required: true, location_name: "forecast"))
    GetSpendSummaryOutput.struct_class = Types::GetSpendSummaryOutput

    InternalServerException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    InternalServerException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "retryAfterSeconds"))
    InternalServerException.struct_class = Types::InternalServerException

    SpendSummaryCost.add_member(:result, Shapes::ShapeRef.new(shape: SpendSummaryCostResult, location_name: "result"))
    SpendSummaryCost.add_member(:error, Shapes::ShapeRef.new(shape: SpendSummaryError, location_name: "error"))
    SpendSummaryCost.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SpendSummaryCost.add_member_subclass(:result, Types::SpendSummaryCost::Result)
    SpendSummaryCost.add_member_subclass(:error, Types::SpendSummaryCost::Error)
    SpendSummaryCost.add_member_subclass(:unknown, Types::SpendSummaryCost::Unknown)
    SpendSummaryCost.struct_class = Types::SpendSummaryCost

    SpendSummaryCostBreakdownEntry.add_member(:start, Shapes::ShapeRef.new(shape: Iso8601Date, required: true, location_name: "start"))
    SpendSummaryCostBreakdownEntry.add_member(:end, Shapes::ShapeRef.new(shape: Iso8601Date, required: true, location_name: "end"))
    SpendSummaryCostBreakdownEntry.add_member(:services, Shapes::ShapeRef.new(shape: SpendSummaryCostBreakdownEntryServicesMap, required: true, location_name: "services"))
    SpendSummaryCostBreakdownEntry.struct_class = Types::SpendSummaryCostBreakdownEntry

    SpendSummaryCostBreakdownEntryServicesMap.key = Shapes::ShapeRef.new(shape: SpendSummaryServiceName)
    SpendSummaryCostBreakdownEntryServicesMap.value = Shapes::ShapeRef.new(shape: CurrencyAmount)

    SpendSummaryCostResult.add_member(:last_month, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "lastMonth"))
    SpendSummaryCostResult.add_member(:last_thirty_day_average, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "lastThirtyDayAverage"))
    SpendSummaryCostResult.add_member(:last_thirty_day_service_breakdown, Shapes::ShapeRef.new(shape: SpendSummaryCostResultLastThirtyDayServiceBreakdownMap, required: true, location_name: "lastThirtyDayServiceBreakdown"))
    SpendSummaryCostResult.add_member(:month_to_date, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "monthToDate"))
    SpendSummaryCostResult.add_member(:weekly_breakdown, Shapes::ShapeRef.new(shape: SpendSummaryCostResultWeeklyBreakdownList, required: true, location_name: "weeklyBreakdown"))
    SpendSummaryCostResult.struct_class = Types::SpendSummaryCostResult

    SpendSummaryCostResultLastThirtyDayServiceBreakdownMap.key = Shapes::ShapeRef.new(shape: SpendSummaryServiceName)
    SpendSummaryCostResultLastThirtyDayServiceBreakdownMap.value = Shapes::ShapeRef.new(shape: CurrencyAmount)

    SpendSummaryCostResultWeeklyBreakdownList.member = Shapes::ShapeRef.new(shape: SpendSummaryCostBreakdownEntry)

    SpendSummaryCredits.add_member(:result, Shapes::ShapeRef.new(shape: SpendSummaryCreditsResult, location_name: "result"))
    SpendSummaryCredits.add_member(:error, Shapes::ShapeRef.new(shape: SpendSummaryError, location_name: "error"))
    SpendSummaryCredits.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SpendSummaryCredits.add_member_subclass(:result, Types::SpendSummaryCredits::Result)
    SpendSummaryCredits.add_member_subclass(:error, Types::SpendSummaryCredits::Error)
    SpendSummaryCredits.add_member_subclass(:unknown, Types::SpendSummaryCredits::Unknown)
    SpendSummaryCredits.struct_class = Types::SpendSummaryCredits

    SpendSummaryCreditsResult.add_member(:balance, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "balance"))
    SpendSummaryCreditsResult.add_member(:estimated_exhaustion_date, Shapes::ShapeRef.new(shape: Iso8601Date, location_name: "estimatedExhaustionDate"))
    SpendSummaryCreditsResult.struct_class = Types::SpendSummaryCreditsResult

    SpendSummaryError.add_member(:code, Shapes::ShapeRef.new(shape: SpendSummaryErrorCode, required: true, location_name: "code"))
    SpendSummaryError.add_member(:message, Shapes::ShapeRef.new(shape: SpendSummaryErrorMessage, required: true, location_name: "message"))
    SpendSummaryError.struct_class = Types::SpendSummaryError

    SpendSummaryForecast.add_member(:result, Shapes::ShapeRef.new(shape: SpendSummaryForecastResult, location_name: "result"))
    SpendSummaryForecast.add_member(:error, Shapes::ShapeRef.new(shape: SpendSummaryError, location_name: "error"))
    SpendSummaryForecast.add_member(:unknown, Shapes::ShapeRef.new(shape: nil, location_name: 'unknown'))
    SpendSummaryForecast.add_member_subclass(:result, Types::SpendSummaryForecast::Result)
    SpendSummaryForecast.add_member_subclass(:error, Types::SpendSummaryForecast::Error)
    SpendSummaryForecast.add_member_subclass(:unknown, Types::SpendSummaryForecast::Unknown)
    SpendSummaryForecast.struct_class = Types::SpendSummaryForecast

    SpendSummaryForecastResult.add_member(:current_month, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "currentMonth"))
    SpendSummaryForecastResult.add_member(:next_month, Shapes::ShapeRef.new(shape: CurrencyAmount, required: true, location_name: "nextMonth"))
    SpendSummaryForecastResult.struct_class = Types::SpendSummaryForecastResult

    ThrottlingException.add_member(:message, Shapes::ShapeRef.new(shape: String, required: true, location_name: "message"))
    ThrottlingException.add_member(:retry_after_seconds, Shapes::ShapeRef.new(shape: Integer, location_name: "retryAfterSeconds"))
    ThrottlingException.struct_class = Types::ThrottlingException


    # @api private
    API = Seahorse::Model::Api.new.tap do |api|

      api.version = "2026-05-15"

      api.metadata = {
        "apiVersion" => "2026-05-15",
        "auth" => ["aws.auth#sigv4"],
        "endpointPrefix" => "startups",
        "protocol" => "smithy-rpc-v2-cbor",
        "protocols" => ["smithy-rpc-v2-cbor"],
        "serviceFullName" => "Startups",
        "serviceId" => "Startups",
        "signatureVersion" => "v4",
        "signingName" => "startups",
        "targetPrefix" => "Startups",
        "uid" => "startups-2026-05-15",
      }

      api.add_operation(:get_spend_summary, Seahorse::Model::Operation.new.tap do |o|
        o.name = "GetSpendSummary"
        o.http_method = "POST"
        o.http_request_uri = "/"
        o.input = Shapes::ShapeRef.new(shape: Shapes::StructureShape.new(struct_class: Aws::EmptyStructure))
        o.output = Shapes::ShapeRef.new(shape: GetSpendSummaryOutput)
        o.errors << Shapes::ShapeRef.new(shape: ThrottlingException)
        o.errors << Shapes::ShapeRef.new(shape: AccessDeniedException)
        o.errors << Shapes::ShapeRef.new(shape: InternalServerException)
      end)
    end

  end
end
