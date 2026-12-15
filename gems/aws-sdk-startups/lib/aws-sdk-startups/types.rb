# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::Startups
  module Types

    # The calling identity has insufficient permission to perform this
    # action.
    #
    # @!attribute [rw] message
    #   A human-readable explanation of the issue
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] currency_unit
    #   The unit that all currency values are expressed in
    #   @return [String]
    #
    # @!attribute [rw] as_of_date
    #   The UTC date all relative periods in this summary are calculated
    #   from.
    #
    #   Month-relative values refer to the calendar month containing this
    #   date, while day-relative values cover the days before this date.
    #   @return [String]
    #
    # @!attribute [rw] credits
    #   Summary of credits for your account
    #   @return [Types::SpendSummaryCredits]
    #
    # @!attribute [rw] cost
    #   Summary of costs incurred for your account
    #   @return [Types::SpendSummaryCost]
    #
    # @!attribute [rw] forecast
    #   Summary of forecasted costs for your account
    #   @return [Types::SpendSummaryForecast]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/GetSpendSummaryOutput AWS API Documentation
    #
    class GetSpendSummaryOutput < Struct.new(
      :currency_unit,
      :as_of_date,
      :credits,
      :cost,
      :forecast)
      SENSITIVE = []
      include Aws::Structure
    end

    # An internal service error occurred.
    #
    # @!attribute [rw] message
    #   A human-readable explanation of the issue
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The recommended number of seconds to wait before retrying
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # Either the summary of costs incurred for your account or the error
    # that prevented its generation
    #
    # @note SpendSummaryCost is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SpendSummaryCost corresponding to the set member.
    #
    # @!attribute [rw] result
    #   The successfully generated summary of costs incurred for your
    #   account
    #   @return [Types::SpendSummaryCostResult]
    #
    # @!attribute [rw] error
    #   The error that occurred when attempting to generate a summary
    #   section
    #   @return [Types::SpendSummaryError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryCost AWS API Documentation
    #
    class SpendSummaryCost < Struct.new(
      :result,
      :error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Result < SpendSummaryCost; end
      class Error < SpendSummaryCost; end
      class Unknown < SpendSummaryCost; end
    end

    # Which services contributed costs over a range of dates
    #
    # @!attribute [rw] start
    #   The first day this entry represents, inclusive
    #   @return [String]
    #
    # @!attribute [rw] end
    #   The last day this entry represents, inclusive
    #   @return [String]
    #
    # @!attribute [rw] services
    #   The per-service contribution
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryCostBreakdownEntry AWS API Documentation
    #
    class SpendSummaryCostBreakdownEntry < Struct.new(
      :start,
      :end,
      :services)
      SENSITIVE = []
      include Aws::Structure
    end

    # The successfully generated summary of costs incurred for your account
    #
    # @!attribute [rw] last_month
    #   The total amount spent last month
    #   @return [String]
    #
    # @!attribute [rw] last_thirty_day_average
    #   Average daily amount for the last 30 days
    #   @return [String]
    #
    # @!attribute [rw] last_thirty_day_service_breakdown
    #   Breakdown of the last 30 days of cost by service
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] month_to_date
    #   The total amount spent so far this month
    #   @return [String]
    #
    # @!attribute [rw] weekly_breakdown
    #   Breakdown of the last 4 weeks of cost
    #   @return [Array<Types::SpendSummaryCostBreakdownEntry>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryCostResult AWS API Documentation
    #
    class SpendSummaryCostResult < Struct.new(
      :last_month,
      :last_thirty_day_average,
      :last_thirty_day_service_breakdown,
      :month_to_date,
      :weekly_breakdown)
      SENSITIVE = []
      include Aws::Structure
    end

    # Either the summary of credits for your account or the error that
    # prevented its generation
    #
    # @note SpendSummaryCredits is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SpendSummaryCredits corresponding to the set member.
    #
    # @!attribute [rw] result
    #   The successfully generated summary of credits for your account
    #   @return [Types::SpendSummaryCreditsResult]
    #
    # @!attribute [rw] error
    #   The error that occurred when attempting to generate a summary
    #   section
    #   @return [Types::SpendSummaryError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryCredits AWS API Documentation
    #
    class SpendSummaryCredits < Struct.new(
      :result,
      :error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Result < SpendSummaryCredits; end
      class Error < SpendSummaryCredits; end
      class Unknown < SpendSummaryCredits; end
    end

    # The successfully generated summary of credits for your account
    #
    # @!attribute [rw] balance
    #   Total credit balance
    #   @return [String]
    #
    # @!attribute [rw] estimated_exhaustion_date
    #   Projected exhaustion date based on current balance and forecasted
    #   costs
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryCreditsResult AWS API Documentation
    #
    class SpendSummaryCreditsResult < Struct.new(
      :balance,
      :estimated_exhaustion_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # The error that occurred when attempting to generate a summary section
    #
    # @!attribute [rw] code
    #   A logical representation of the type of issue that occurred when
    #   attempting to access the underlying data
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The human-readable explanation of the issue encountered and any
    #   diagnostic information needed to address it
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryError AWS API Documentation
    #
    class SpendSummaryError < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Either the summary of forecasted costs for your account or the error
    # that prevented its generation
    #
    # @note SpendSummaryForecast is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SpendSummaryForecast corresponding to the set member.
    #
    # @!attribute [rw] result
    #   The successfully generated summary of forecasted costs for your
    #   account
    #   @return [Types::SpendSummaryForecastResult]
    #
    # @!attribute [rw] error
    #   The error that occurred when attempting to generate a summary
    #   section
    #   @return [Types::SpendSummaryError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryForecast AWS API Documentation
    #
    class SpendSummaryForecast < Struct.new(
      :result,
      :error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Result < SpendSummaryForecast; end
      class Error < SpendSummaryForecast; end
      class Unknown < SpendSummaryForecast; end
    end

    # The successfully generated summary of forecasted costs for your
    # account
    #
    # @!attribute [rw] current_month
    #   The total amount expected to be spent through the end of the current
    #   month
    #   @return [String]
    #
    # @!attribute [rw] next_month
    #   The total amount expected to be spent next month
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/SpendSummaryForecastResult AWS API Documentation
    #
    class SpendSummaryForecastResult < Struct.new(
      :current_month,
      :next_month)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was throttled and should be retried.
    #
    # @!attribute [rw] message
    #   A human-readable explanation of the issue
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   The recommended number of seconds to wait before retrying
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/startups-2026-05-15/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

