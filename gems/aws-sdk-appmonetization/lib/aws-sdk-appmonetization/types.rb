# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AppMonetization
  module Types

    # The caller does not have sufficient permission to perform this action.
    #
    # @!attribute [rw] message
    #   Human-readable description of the access-denied condition.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # What customers could use instead of the app. Comparables that agree,
    # with `costs.source` LIVE or ACTUALS, are needed for HIGH confidence;
    # MEDIUM needs none.
    #
    # @!attribute [rw] comparables_opt_in
    #   The developer's explicit answer to whether comparable apps' public
    #   prices may be used. Required when `comparables` is sent. Absent
    #   otherwise: OPTED\_OUT. Never inferred as OPTED\_IN.
    #   @return [String]
    #
    # @!attribute [rw] comparables
    #   Comparable apps, each read from its public pricing page, used only
    #   when `comparablesOptIn` is OPTED\_IN. Each usable one becomes an
    #   alternative customers weigh against the app. At most 5 are used,
    #   best quality first; the rest, and any that cannot be used, are
    #   returned in `alternatives.comparablesDropped` with the reason. With
    #   OPTED\_OUT they are still validated, but not used and not listed
    #   there. Absent: no comparables.
    #   @return [Array<Types::Comparable>]
    #
    # @!attribute [rw] outside_options
    #   What customers do today without any product, such as doing the task
    #   by hand. Each one is an alternative customers weigh against the app,
    #   at its `monthlyCost`. These are not products, so they need no
    #   `comparablesOptIn`. Absent: none.
    #   @return [Array<Types::OutsideOption>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AlternativeInputs AWS API Documentation
    #
    class AlternativeInputs < Struct.new(
      :comparables_opt_in,
      :comparables,
      :outside_options)
      SENSITIVE = [:comparables, :outside_options]
      include Aws::Structure
    end

    # Which comparable apps were used and which were not.
    #
    # @!attribute [rw] comparables_used
    #   Names of the comparable apps whose prices were used.
    #   @return [Array<String>]
    #
    # @!attribute [rw] comparables_dropped
    #   Comparable apps that were not used, with the reason.
    #   @return [Array<Types::DroppedComparable>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AlternativesOutcome AWS API Documentation
    #
    class AlternativesOutcome < Struct.new(
      :comparables_used,
      :comparables_dropped)
      SENSITIVE = []
      include Aws::Structure
    end

    # A monetizable application. Apps are the top-level resource that own
    # plans, metrics, subscriptions, and usage data.
    #
    # @!attribute [rw] app_id
    #   The service-assigned identifier for the app.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A human-readable display name for the app.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A longer description of what the app does.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The lifecycle status of the app.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the app was created.
    #   @return [Time]
    #
    # @!attribute [rw] arn
    #   The resource ARN of this app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/App AWS API Documentation
    #
    class App < Struct.new(
      :app_id,
      :name,
      :description,
      :status,
      :created_at,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An app's seller payment and tax registration, including onboarding
    # status and the seller's legal, tax, and contact details. The seller
    # profile fields are personally identifiable information.
    #
    # @!attribute [rw] app_id
    #   The ID of the app this registration belongs to.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The onboarding status of the payment registration for this app
    #   (ACTIVE, PENDING, or FAILED).
    #   @return [String]
    #
    # @!attribute [rw] payment_registration_id
    #   The payment registration the app is bound to. Pass it to
    #   UpdateAppPaymentRegistration on another app to bind that app to the
    #   same registration. Absent if the app uses a payment registration
    #   created before registrations could be shared.
    #   @return [String]
    #
    # @!attribute [rw] payment_registration_status
    #   The onboarding status of this app's payment registration. It has
    #   the same value as `status`. Present exactly when
    #   `paymentRegistrationId` is.
    #   @return [String]
    #
    # @!attribute [rw] additional_app_eligibility
    #   Whether a further app may bind to the app's payment registration,
    #   and if not, why. Present exactly when paymentRegistrationId is.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   The seller's registered legal name.
    #   @return [String]
    #
    # @!attribute [rw] developer_address
    #   The seller's postal address.
    #   @return [Types::DeveloperAddress]
    #
    # @!attribute [rw] tax_registration_number
    #   The seller's tax registration number (for example, VAT, GST, or
    #   EIN).
    #   @return [String]
    #
    # @!attribute [rw] business_type
    #   Whether the seller registered as an individual or a registered
    #   business.
    #   @return [String]
    #
    # @!attribute [rw] email
    #   The seller's primary contact email, read from the seller profile.
    #   @return [String]
    #
    # @!attribute [rw] support_email
    #   The seller's support email address, displayed in the invoice
    #   footer.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   Customer-facing name (doing-business-as) shown to buyers on
    #   invoices, read from the seller profile.
    #   @return [String]
    #
    # @!attribute [rw] support_phone
    #   Customer-facing support phone number, read from the seller profile.
    #   @return [String]
    #
    # @!attribute [rw] tax_registrations
    #   The jurisdictions where the seller is registered to collect tax.
    #   @return [Array<Types::TaxRegistration>]
    #
    # @!attribute [rw] created_at
    #   The time the payment registration was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the payment registration was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AppPaymentRegistration AWS API Documentation
    #
    class AppPaymentRegistration < Struct.new(
      :app_id,
      :status,
      :payment_registration_id,
      :payment_registration_status,
      :additional_app_eligibility,
      :legal_name,
      :developer_address,
      :tax_registration_number,
      :business_type,
      :email,
      :support_email,
      :display_name,
      :support_phone,
      :tax_registrations,
      :created_at,
      :updated_at)
      SENSITIVE = [:legal_name, :tax_registration_number, :email, :support_email, :display_name, :support_phone]
      include Aws::Structure
    end

    # A flat metric grant on a plan: a free allowance plus an optional
    # overage policy for usage beyond it. The flat arm of AppQuotaConfig.
    #
    # @!attribute [rw] included_quantity
    #   The free allowance included with the plan for this metric.
    #   @return [Integer]
    #
    # @!attribute [rw] overage_policy
    #   How usage beyond the included allowance is handled.
    #   @return [String]
    #
    # @!attribute [rw] overage_price
    #   The per-unit price charged for usage beyond the included allowance
    #   under a fixed overage policy.
    #   @return [Types::Price]
    #
    # @!attribute [rw] tiered_overage
    #   The tiered overage schedule applied to usage beyond the included
    #   allowance under a tiered overage policy.
    #   @return [Types::TieredOverage]
    #
    # @!attribute [rw] max_quantity
    #   Usage at which further entitlement checks for this metric are
    #   denied, in whole units per billing period, counting the included
    #   allowance. Must be at least includedQuantity (equal is a hard stop
    #   at the allowance) and is allowed only on a grant that charges past
    #   its allowance. Checked at entitlement time against usage already
    #   recorded; one allowed action's quantity is not clamped. Prepaid
    #   usage-pack units sit outside it. One cap per billing period. Absent
    #   means no cap.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AppQuota AWS API Documentation
    #
    class AppQuota < Struct.new(
      :included_quantity,
      :overage_policy,
      :overage_price,
      :tiered_overage,
      :max_quantity)
      SENSITIVE = []
      include Aws::Structure
    end

    # How one metric is priced on a plan: exactly one of a flat grant or a
    # tiered-priced grant. Both arms carry the free allowance
    # (`includedQuantity`) with the same meaning.
    #
    # @note AppQuotaConfig is a union - when making an API calls you must set exactly one of the members.
    #
    # @note AppQuotaConfig is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AppQuotaConfig corresponding to the set member.
    #
    # @!attribute [rw] flat
    #   A flat grant: free allowance plus an optional overage policy.
    #   @return [Types::AppQuota]
    #
    # @!attribute [rw] tiered
    #   A tiered-priced grant: free allowance plus a tier-ladder price
    #   schedule.
    #   @return [Types::AppTieredQuota]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AppQuotaConfig AWS API Documentation
    #
    class AppQuotaConfig < Struct.new(
      :flat,
      :tiered,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Flat < AppQuotaConfig; end
      class Tiered < AppQuotaConfig; end
      class Unknown < AppQuotaConfig; end
    end

    # A metric grant priced by a tiered schedule (the `tiered` arm of
    # `AppQuotaConfig`). The free allowance (`includedQuantity`) is set
    # separately from the price schedule and may be 0 (tier-priced from the
    # first charged unit). Carries no overage members: a tiered grant is
    # priced by its tiers, never by an overage policy. See TieredPrice.
    #
    # @!attribute [rw] included_quantity
    #   The free allowance included with the plan for this metric. May be 0,
    #   in which case the metric is tier-priced from the first charged unit.
    #   @return [Integer]
    #
    # @!attribute [rw] tiered_price
    #   The tiered price schedule applied to charged usage for this metric.
    #   @return [Types::TieredPrice]
    #
    # @!attribute [rw] max_quantity
    #   Usage at which further entitlement checks for this metric are
    #   denied, in whole units per billing period, counting the included
    #   allowance. Must be at least includedQuantity (equal is a hard stop
    #   at the allowance) and is allowed only on a grant that charges past
    #   its allowance. Checked at entitlement time against usage already
    #   recorded; one allowed action's quantity is not clamped. Prepaid
    #   usage-pack units sit outside it. One cap per billing period. Absent
    #   means no cap.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/AppTieredQuota AWS API Documentation
    #
    class AppTieredQuota < Struct.new(
      :included_quantity,
      :tiered_price,
      :max_quantity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ArchiveMetric. This operation carries no scope selector:
    # metric authoring always addresses the live app. Metrics in the sandbox
    # are read-only through this API. Read them with GetMetric or
    # ListMetrics using scope=sandbox or stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   The ID of the metric to archive.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchiveMetricRequest AWS API Documentation
    #
    class ArchiveMetricRequest < Struct.new(
      :app_id,
      :metric_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ArchiveMetric. Echoes the archived metric's identifiers.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the archived metric belonged to.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   The ID of the archived metric.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchiveMetricResponse AWS API Documentation
    #
    class ArchiveMetricResponse < Struct.new(
      :app_id,
      :metric_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ArchivePlan. This operation carries no scope selector: plan
    # authoring always addresses the live app. Plans in the sandbox are
    # read-only through this API. Read them with GetPlan or ListPlans using
    # scope=sandbox or stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The identifier of the plan. We generate this value when you create
    #   the plan. It is unique within the app and is never reused. Treat it
    #   as opaque.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchivePlanRequest AWS API Documentation
    #
    class ArchivePlanRequest < Struct.new(
      :app_id,
      :plan_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ArchivePlan. Echoes the archived plan's identifiers.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the archived plan belonged to.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The server-generated identifier of the archived plan.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ArchivePlanResponse AWS API Documentation
    #
    class ArchivePlanResponse < Struct.new(
      :app_id,
      :plan_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # One billable action: something a user does that costs money to serve
    # and can be charged for.
    #
    # @!attribute [rw] name
    #   Action name, used as the metric key in `plans`, `unitPrices` and
    #   `creditPacks`. Unique within the request. Required when there is
    #   more than one action. Absent with exactly one action: `usage`.
    #   @return [String]
    #
    # @!attribute [rw] unit
    #   Unit the action is counted in, for example `lesson` or `report`.
    #   Defaults to `name`.
    #   @return [String]
    #
    # @!attribute [rw] unit_cost
    #   Cost to serve one unit, in USD. Give it on every action or on none:
    #   required when another action has `unitCost`, and when `costs.source`
    #   is ACTUALS, LIVE or ESTIMATE. Absent on every action: cost to serve
    #   is not checked (`costs.source` NONE). When any action's `unitCost`
    #   is 0, `costs.source` is required.
    #   @return [Float]
    #
    # @!attribute [rw] typical_monthly_usage
    #   Typical number of units one user consumes per month.
    #   @return [Float]
    #
    # @!attribute [rw] minutes_saved
    #   Minutes one unit saves a customer compared with doing the task by
    #   hand. Sets the value of one use, together with `hourlyRate`
    #   (required with it): `minutesSaved` / 60 x `hourlyRate` x the value
    #   share that `valueShare` describes. Give at most one of
    #   `minutesSaved`, `moneySaved` and `valuePerUse` per action: a request
    #   that gives two on the same action is rejected. Rejected with
    #   `valueKind` EXPERIENTIAL, as are `moneySaved` and `valuePerUse`.
    #   Absent: this action's value, if any, is `moneySaved` or
    #   `valuePerUse` (see `valuePerUse` for no value).
    #   @return [Float]
    #
    # @!attribute [rw] money_saved
    #   Money one use saves the buyer, in USD: what they would otherwise
    #   spend on it (a service, a contractor, compute or paid staff time).
    #   The server values one use at a share of it; the share is set
    #   server-side, not an input (`valueShare` does not apply). Give at
    #   most one of `minutesSaved`, `moneySaved` and `valuePerUse` per
    #   action: a request that gives two on the same action is rejected. Use
    #   `valuePerUse` when you have already worked out the dollar value of
    #   one use. Rejected with `valueKind` EXPERIENTIAL. Absent: this
    #   action's value, if any, is `minutesSaved` or `valuePerUse` (see
    #   `valuePerUse` for no value).
    #   @return [Float]
    #
    # @!attribute [rw] value_per_use
    #   Value of one unit to a typical customer, in USD: the final dollar
    #   value of one use (`valueShare` does not apply), for an action that
    #   saves no time or money but has a dollar value (for example a lead
    #   worth 2 USD). Give at most one of `minutesSaved`, `moneySaved` and
    #   `valuePerUse` per action: a request that gives two on the same
    #   action is rejected. One of them is required when another action has
    #   a value basis (0 is allowed). When no action has a value basis and
    #   there is no experiential estimate (see `valueKind`), the price is
    #   based on cost (and comparables, if opted in, or
    #   `planOptions.publishedPrice`) and the confidence is LOW. For an
    #   action whose value is the time it saves, give `minutesSaved`
    #   instead; say how the figures were worked out in
    #   `context.valueBasis`. Rejected with `valueKind` EXPERIENTIAL.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/BillableAction AWS API Documentation
    #
    class BillableAction < Struct.new(
      :name,
      :unit,
      :unit_cost,
      :typical_monthly_usage,
      :minutes_saved,
      :money_saved,
      :value_per_use)
      SENSITIVE = [:unit_cost, :money_saved, :value_per_use]
      include Aws::Structure
    end

    # Cost to serve one payer at one modeled scale.
    #
    # @!attribute [rw] cost_per_payer
    #   Monthly cost to serve one payer, including the payer's share of
    #   fixed cost and free users. Up to 4 decimal places.
    #   @return [Types::Price]
    #
    # @!attribute [rw] payers
    #   Modeled number of payers, as a whole number.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/BreakEvenPoint AWS API Documentation
    #
    class BreakEvenPoint < Struct.new(
      :cost_per_payer,
      :payers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Cost to serve one payer at the expected number of payers, at one tenth
    # and at ten times.
    #
    # @!attribute [rw] expected
    #   Cost to serve one payer at the expected number of payers.
    #   @return [Types::BreakEvenPoint]
    #
    # @!attribute [rw] low
    #   Cost to serve one payer at one tenth the expected number of payers.
    #   @return [Types::BreakEvenPoint]
    #
    # @!attribute [rw] high
    #   Cost to serve one payer at ten times the expected number of payers.
    #   @return [Types::BreakEvenPoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/BreakEvenRange AWS API Documentation
    #
    class BreakEvenRange < Struct.new(
      :expected,
      :low,
      :high)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CancelSubscription.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] effective_at
    #   The subscription's current effective time, as returned by
    #   GetSubscription, used as an optimistic-concurrency check. If
    #   GetSubscription returns a pending change, pass
    #   `pendingChange.effectiveAt`; otherwise pass
    #   `subscription.effectiveAt`. This value does not choose when the
    #   cancellation takes effect: a new cancellation takes effect at the
    #   end of the current billing period, returned as
    #   `cancellationEffectiveAt`. If the subscription's effective time has
    #   changed since you read it (for example, because another plan change
    #   was made), the value no longer matches and the request fails with
    #   ConflictException; call GetSubscription again and retry with the new
    #   value. If the subscription is already cancelled or a cancellation is
    #   already scheduled, the request returns its current state and does
    #   not compare this value.
    #   @return [Time]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CancelSubscriptionRequest AWS API Documentation
    #
    class CancelSubscriptionRequest < Struct.new(
      :app_id,
      :user_id,
      :effective_at,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CancelSubscription.
    #
    # @!attribute [rw] subscription
    #   The subscription as it stands after the cancellation is scheduled.
    #   @return [Types::Subscription]
    #
    # @!attribute [rw] cancellation_effective_at
    #   The time when the cancellation takes effect, at the end of the
    #   current billing period. The subscription remains active until this
    #   time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CancelSubscriptionResponse AWS API Documentation
    #
    class CancelSubscriptionResponse < Struct.new(
      :subscription,
      :cancellation_effective_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Replacement checkout drop-off rates, by pricing model: the share of
    # buyers who start a checkout but don't finish. Each member replaces
    # the service's benchmark for that pricing model.
    #
    # @!attribute [rw] free_plan
    #   Share of buyers who start signing up for a Free plan but don't
    #   finish. In \[0, 1); 1 is rejected. Absent: the service's benchmark
    #   for that pricing model.
    #   @return [Float]
    #
    # @!attribute [rw] flat
    #   Share of buyers who start a checkout for a flat plan but don't
    #   finish. In \[0, 1); 1 is rejected. Absent: the service's benchmark
    #   for that pricing model.
    #   @return [Float]
    #
    # @!attribute [rw] per_use
    #   Share of buyers who start a checkout for per-use pricing but don't
    #   finish. In \[0, 1); 1 is rejected. Absent: the service's benchmark
    #   for that pricing model.
    #   @return [Float]
    #
    # @!attribute [rw] tiered
    #   Share of buyers who start a checkout for a tiered plan but don't
    #   finish. In \[0, 1); 1 is rejected. Absent: the service's benchmark
    #   for that pricing model.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CheckoutDropOff AWS API Documentation
    #
    class CheckoutDropOff < Struct.new(
      :free_plan,
      :flat,
      :per_use,
      :tiered)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single line in a one-time purchase cart: the one-time price to buy
    # and how many units.
    #
    # @!attribute [rw] one_time_price_id
    #   The id of the one-time price to buy.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   The number of units of the one-time price to buy.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CheckoutItem AWS API Documentation
    #
    class CheckoutItem < Struct.new(
      :one_time_price_id,
      :quantity)
      SENSITIVE = []
      include Aws::Structure
    end

    # The outcome of a subscription checkout. Exactly one member is set.
    #
    # @note CheckoutOutcome is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CheckoutOutcome corresponding to the set member.
    #
    # @!attribute [rw] payment_required
    #   The money must be collected (an upgrade with an amount due now, or a
    #   paid target that needs a card captured). Redirect the buyer to
    #   checkoutUrl.
    #   @return [Types::CheckoutRedirect]
    #
    # @!attribute [rw] payment_not_required
    #   The plan change needs no payment: a scheduled downgrade (effectiveAt
    #   is the next period boundary) or a change applied immediately or a
    #   no-op (effectiveAt is now).
    #   @return [Types::SubscriptionChange]
    #
    # @!attribute [rw] plan_selection_required
    #   The buyer must select a plan on the hosted pricing page at
    #   pricingUrl before checkout can proceed, because no planId was
    #   supplied.
    #   @return [Types::PlanSelectionRedirect]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CheckoutOutcome AWS API Documentation
    #
    class CheckoutOutcome < Struct.new(
      :payment_required,
      :payment_not_required,
      :plan_selection_required,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PaymentRequired < CheckoutOutcome; end
      class PaymentNotRequired < CheckoutOutcome; end
      class PlanSelectionRequired < CheckoutOutcome; end
      class Unknown < CheckoutOutcome; end
    end

    # A hosted checkout the buyer must complete to pay for a plan.
    #
    # @!attribute [rw] checkout_url
    #   An absolute HTTP or HTTPS URL the buyer's browser is redirected to
    #   in order to complete payment.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the checkout session expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CheckoutRedirect AWS API Documentation
    #
    class CheckoutRedirect < Struct.new(
      :checkout_url,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A comparable app, read from its public pricing page. Give `quality` or
    # `features`: one of them is required.
    #
    # @!attribute [rw] name
    #   Short name of the comparable app. Absent: the host of `url`,
    #   lowercased, without a leading `www.`; when two comparables get the
    #   same name, the later ones get `(2)`, `(3)`.
    #   @return [String]
    #
    # @!attribute [rw] url
    #   The public pricing page the price was read from.
    #   @return [String]
    #
    # @!attribute [rw] mechanism
    #   How the comparable charges.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   Its price: per month for PAID\_SUB, per use for PER\_REQUEST, 0 for
    #   FREE\_CAPPED and FREEMIUM, the one-time price for ONE\_TIME. USD
    #   only: another currencyCode is rejected.
    #   @return [Types::Price]
    #
    # @!attribute [rw] cap
    #   Monthly usage cap of the free tier, for FREE\_CAPPED and FREEMIUM. A
    #   free tier without a cap is not used.
    #   @return [Float]
    #
    # @!attribute [rw] included_units
    #   For PAID\_SUB: units of this app's billable action the plan
    #   includes per month. With `overageRate`, a customer pays the plan
    #   price plus overage at their own usage; without it, the plan stops at
    #   this allowance. Absent: the plan price covers any usage.
    #   @return [Float]
    #
    # @!attribute [rw] overage_rate
    #   For PAID\_SUB with `includedUnits`: price per unit past the
    #   allowance, in USD. Absent: the plan stops at `includedUnits` (no
    #   overage).
    #   @return [Float]
    #
    # @!attribute [rw] quality
    #   How good it is compared with this app, where this app is 1.
    #   @return [Float]
    #
    # @!attribute [rw] features
    #   Its scores on the characteristics in `features`, instead of
    #   `quality`. Required when `quality` is absent.
    #   @return [Hash<String,Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/Comparable AWS API Documentation
    #
    class Comparable < Struct.new(
      :name,
      :url,
      :mechanism,
      :price,
      :cap,
      :included_units,
      :overage_rate,
      :quality,
      :features)
      SENSITIVE = [:overage_rate]
      include Aws::Structure
    end

    # The request conflicts with the current state of the resource, such as
    # a duplicate identifier or a version mismatch. Retrieve the current
    # state of the resource and retry the request.
    #
    # @!attribute [rw] message
    #   Human-readable description of the conflict.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Identifier of the resource in a conflicting state.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Type of the resource in a conflicting state.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The price that covers cost to serve at one margin.
    #
    # @!attribute [rw] margin
    #   The target margin this price covers.
    #   @return [Float]
    #
    # @!attribute [rw] price
    #   Up to 4 decimal places.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CostCover AWS API Documentation
    #
    class CostCover < Struct.new(
      :margin,
      :price)
      SENSITIVE = []
      include Aws::Structure
    end

    # A cost total for a single value of the groupBy dimension.
    #
    # @!attribute [rw] key
    #   The value of the groupBy dimension for this row.
    #   @return [String]
    #
    # @!attribute [rw] cost
    #   The cost attributed to this group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CostGroup AWS API Documentation
    #
    class CostGroup < Struct.new(
      :key,
      :cost)
      SENSITIVE = []
      include Aws::Structure
    end

    # Cost inputs beyond each action's `unitCost`. Couplings outside this
    # group: `margins` sets the lowest credit-pack and overage price per
    # unit; `fixedMonthlyCost` with `market.expectedUsers` sets the fixed
    # cost per payer; HIGH confidence needs `source` LIVE or ACTUALS plus
    # comparables in `alternatives` that agree.
    #
    # @!attribute [rw] source
    #   Where the cost figures came from. Required when any
    #   `actions[].unitCost` is 0. Absent: NONE when no action has
    #   `unitCost`, ESTIMATE when every action has it. ACTUALS, LIVE and
    #   ESTIMATE need `unitCost` on every action.
    #   @return [String]
    #
    # @!attribute [rw] unknown
    #   Costs the developer knows exist but could not price, for example
    #   `email provider`. Omitted: the costs count as complete but
    #   unconfirmed, and the rendered text asks the developer to add any
    #   that are missing. Empty (`[]`): the developer confirmed there are no
    #   other costs. One or more items: the costs are incomplete, so
    #   `costs.status` in the response is INCOMPLETE and the confidence is
    #   LOW, and the rendered text names each item. With `source` NONE the
    #   items are only shown.
    #   @return [Array<String>]
    #
    # @!attribute [rw] fixed_monthly_cost
    #   Fixed monthly cost to run the app in USD, including non-AWS fixed
    #   costs. Defaults to 0. It raises break-even (fixed cost per payer,
    #   with `market.expectedUsers`), so it can change the verdict and the
    #   price.
    #   @return [Float]
    #
    # @!attribute [rw] margins
    #   Margins the developer named, each in \[0, 1). `costs.coverPrices` in
    #   the response shows the price that covers cost to serve at each
    #   margin above 0. The lowest margin also sets the lowest overage and
    #   credit-pack price per unit; order does not matter. With no value
    #   basis and no experiential estimate (see `valueKind`) the price is
    #   cost to serve at the lowest margin; omitted means a default margin
    #   of 0, labelled as a default, which prices at cost, the same as
    #   `[0]`. Omitted, or only 0: `costs.coverPrices` in the response is
    #   empty.
    #   @return [Array<Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CostInputs AWS API Documentation
    #
    class CostInputs < Struct.new(
      :source,
      :unknown,
      :fixed_monthly_cost,
      :margins)
      SENSITIVE = [:unknown, :fixed_monthly_cost, :margins]
      include Aws::Structure
    end

    # How the recommended price relates to cost to serve.
    #
    # @!attribute [rw] status
    #   Whether the costs behind `verdict` and `costs.breakEven` are
    #   complete.
    #   @return [String]
    #
    # @!attribute [rw] cover_status
    #   Whether the recommended price covers cost to serve as modeled, was
    #   raised to cover it, or could not cover it at any price.
    #   @return [String]
    #
    # @!attribute [rw] cover_prices
    #   The price that covers cost to serve at each margin above 0 in the
    #   request's `costs.margins`. Reference only.
    #   @return [Array<Types::CostCover>]
    #
    # @!attribute [rw] break_even
    #   Cost to serve one payer at the expected number of payers, at one
    #   tenth and at ten times.
    #   @return [Types::BreakEvenRange]
    #
    # @!attribute [rw] implied_margin
    #   Share of revenue left after cost to serve at the recommended price
    #   and expected scale, to 2 decimal places.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CostOutcome AWS API Documentation
    #
    class CostOutcome < Struct.new(
      :status,
      :cover_status,
      :cover_prices,
      :break_even,
      :implied_margin)
      SENSITIVE = [:cover_prices, :break_even]
      include Aws::Structure
    end

    # Cost-tracking configuration sent on CreateApp or UpdateApp.
    #
    # @!attribute [rw] role_arn
    #   The ARN of an IAM role that AWS App Monetization assumes in your
    #   account to create and manage the AWS Data Exports export for this
    #   app. The role must be in your account and partition, and its name
    #   (after any path) must start with AppMonetizationCostTracking. You
    #   need iam:PassRole on it. Its trust policy must allow
    #   appmonetization.amazonaws.com to assume it, with conditions that pin
    #   aws:SourceAccount to your account ID and aws:SourceArn to your
    #   account's apps (arn:aws:appmonetization:<Region>:<account>:apps/*).
    #   The setup runs in the background after the call returns, and cost
    #   data starts arriving within 24-48 hours. Calling UpdateApp with a
    #   role again re-runs the setup. A CreateApp retry with the same
    #   clientToken must carry the same role: a different role, or a role
    #   added or dropped, fails with IdempotencyConflictException.</p>
    #   </account></Region>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CostTrackingConfiguration AWS API Documentation
    #
    class CostTrackingConfiguration < Struct.new(
      :role_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateAppPaymentRegistration. Carries the seller's legal,
    # tax, and contact details used to set up payment collection. Several
    # fields are personally identifiable.
    #
    # @!attribute [rw] app_id
    #   The ID of the app being registered for payment.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   Your registered legal name.
    #   @return [String]
    #
    # @!attribute [rw] developer_address
    #   Your business address.
    #   @return [Types::DeveloperAddress]
    #
    # @!attribute [rw] tax_registration_number
    #   Your tax registration number (for example, VAT, GST, or EIN).
    #   @return [String]
    #
    # @!attribute [rw] business_type
    #   Whether the seller is an individual or a registered business.
    #   @return [String]
    #
    # @!attribute [rw] email
    #   Your primary contact email for this registration, distinct from
    #   supportEmail (the address shown to customers). If you omit it, AWS
    #   App Monetization uses supportEmail.
    #   @return [String]
    #
    # @!attribute [rw] support_email
    #   Your support email address, displayed in the invoice footer.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   Customer-facing name (doing-business-as) shown to buyers on
    #   invoices, distinct from legalName.
    #   @return [String]
    #
    # @!attribute [rw] support_phone
    #   Customer-facing support phone number shown to buyers on invoices.
    #   @return [String]
    #
    # @!attribute [rw] invoice_logo
    #   Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    #   100 KiB. The image type is detected from the bytes. Write-only: the
    #   logo is not returned by GetAppPaymentRegistration.
    #   @return [String]
    #
    # @!attribute [rw] tax_registrations
    #   The jurisdictions where the seller is registered to collect tax.
    #   @return [Array<Types::TaxRegistration>]
    #
    # @!attribute [rw] return_url
    #   The URL the seller's browser is redirected to after completing
    #   hosted registration.
    #   @return [String]
    #
    # @!attribute [rw] refresh_url
    #   The URL the seller's browser is redirected to if the hosted
    #   registration session expires.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateAppPaymentRegistrationRequest AWS API Documentation
    #
    class CreateAppPaymentRegistrationRequest < Struct.new(
      :app_id,
      :legal_name,
      :developer_address,
      :tax_registration_number,
      :business_type,
      :email,
      :support_email,
      :display_name,
      :support_phone,
      :invoice_logo,
      :tax_registrations,
      :return_url,
      :refresh_url,
      :client_token,
      :scope)
      SENSITIVE = [:legal_name, :tax_registration_number, :email, :support_email, :display_name, :support_phone, :invoice_logo]
      include Aws::Structure
    end

    # Output for CreateAppPaymentRegistration.
    #
    # @!attribute [rw] registration_url
    #   The hosted URL the seller opens to finish entering payment and tax
    #   details.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time the registration URL expires.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateAppPaymentRegistrationResponse AWS API Documentation
    #
    class CreateAppPaymentRegistrationResponse < Struct.new(
      :registration_url,
      :expires_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateApp.
    #
    # @!attribute [rw] name
    #   A human-readable display name for the app.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A longer description of what the app does.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request, but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Optional tags to add to the app when it is created. To add tags when
    #   you create the app, you must also have permission for
    #   appmonetization:TagResource.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] cost_tracking
    #   Optional cost-tracking configuration: the IAM role AWS App
    #   Monetization uses to track this app's AWS costs. To pass a role,
    #   you must have permission for iam:PassRole on it.
    #   @return [Types::CostTrackingConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateAppRequest AWS API Documentation
    #
    class CreateAppRequest < Struct.new(
      :name,
      :description,
      :client_token,
      :tags,
      :cost_tracking)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateApp.
    #
    # @!attribute [rw] app
    #   The created app, carrying its service-assigned appId and initial
    #   status. On an idempotent replay with the same clientToken, this is
    #   the app the original call created.
    #   @return [Types::App]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateAppResponse AWS API Documentation
    #
    class CreateAppResponse < Struct.new(
      :app)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateBillingPortalSession.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the portal is for.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The ID of the end user the portal is for. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] return_url
    #   A URL in your app. A plan checkout started from the portal doesn't
    #   redirect here: after payment, the buyer returns to the portal's My
    #   subscription page. Bound into the session and reused for every
    #   checkout the buyer launches from the portal.
    #   @return [String]
    #
    # @!attribute [rw] refresh_url
    #   A URL in your app. A plan checkout started from the portal doesn't
    #   redirect here: if the buyer cancels, they return to the portal's
    #   plans page. Bound into the session alongside returnUrl.
    #   @return [String]
    #
    # @!attribute [rw] session_duration_seconds
    #   The lifetime of the hosted session, in seconds, counted from this
    #   call. Omit to use the service default. It does not set how long
    #   billingPortalUrl works; see expiresAt.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateBillingPortalSessionRequest AWS API Documentation
    #
    class CreateBillingPortalSessionRequest < Struct.new(
      :app_id,
      :user_id,
      :return_url,
      :refresh_url,
      :session_duration_seconds,
      :client_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateBillingPortalSession.
    #
    # @!attribute [rw] billing_portal_url
    #   The URL of the billing portal page to redirect the end user's
    #   browser to. The URL carries a short-lived session token or a
    #   single-use link in its fragment. The link works once, until
    #   expiresAt or the end of the session if sooner.
    #   @return [String]
    #
    # @!attribute [rw] session_token
    #   The billing portal session token carried in the fragment of
    #   billingPortalUrl. Absent when billingPortalUrl carries a single-use
    #   link instead.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the single-use link in `billingPortalUrl` expires, 10
    #   minutes after it was created. After this time the URL no longer
    #   works and you must create a new session.
    #   @return [Time]
    #
    # @!attribute [rw] manage_token
    #   A short-lived token that authorizes updates to the buyer profile
    #   from the billing portal. Returned only with sessionToken.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateBillingPortalSessionResponse AWS API Documentation
    #
    class CreateBillingPortalSessionResponse < Struct.new(
      :billing_portal_url,
      :session_token,
      :expires_at,
      :manage_token)
      SENSITIVE = [:billing_portal_url, :session_token, :manage_token]
      include Aws::Structure
    end

    # Input for CreateMetric. This operation carries no scope selector:
    # metric authoring always addresses the live app. The sandbox always
    # runs the live app's draft, so its metrics are read-only through this
    # API. Read them with GetMetric or ListMetrics using scope=sandbox or
    # stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the metric belongs to.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A human-readable display name for the metric (for example, `Riddles
    #   Solved`).
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of what the metric measures.
    #   @return [String]
    #
    # @!attribute [rw] event_type
    #   The event type this metric aggregates. Must match the eventType sent
    #   on PutEvent.
    #   @return [String]
    #
    # @!attribute [rw] unit_name
    #   The unit of measure for the metric (for example, "requests" or
    #   "tokens").
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The aggregation definition: filters, aggregation function, grouping,
    #   and period.
    #   @return [Types::MetricDefinition]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Optional tags to add to the metric when it is created. Tagging on
    #   create also requires permission for appmonetization:TagResource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateMetricRequest AWS API Documentation
    #
    class CreateMetricRequest < Struct.new(
      :app_id,
      :name,
      :description,
      :event_type,
      :unit_name,
      :definition,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateMetric.
    #
    # @!attribute [rw] metric
    #   The newly created metric, in the app's draft. It goes live on the
    #   next app-level PublishDraft.
    #   @return [Types::Metric]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateMetricResponse AWS API Documentation
    #
    class CreateMetricResponse < Struct.new(
      :metric)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateOneTimeCheckoutSession.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the purchase is for.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The ID of the end user making the purchase. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] items
    #   The purchasables to buy. Each line is a usage pack or add-on and the
    #   number of units to buy.
    #   @return [Array<Types::CheckoutItem>]
    #
    # @!attribute [rw] return_url
    #   The URL the buyer's browser is sent to after they complete payment
    #   at checkout (the checkout page's success-redirect target). A
    #   one-time purchase always requires payment, so there is no
    #   cancel-redirect field on this operation.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimeCheckoutSessionRequest AWS API Documentation
    #
    class CreateOneTimeCheckoutSessionRequest < Struct.new(
      :app_id,
      :user_id,
      :items,
      :return_url,
      :client_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateOneTimeCheckoutSession. A one-time purchase always
    # requires payment, so the response always carries a checkout URL.
    #
    # @!attribute [rw] checkout_url
    #   An absolute HTTP or HTTPS URL the buyer's browser is redirected to
    #   in order to complete payment.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the checkout session expires.
    #   @return [Time]
    #
    # @!attribute [rw] checkout_session_id
    #   The ID of the created checkout session.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimeCheckoutSessionResponse AWS API Documentation
    #
    class CreateOneTimeCheckoutSessionResponse < Struct.new(
      :checkout_url,
      :expires_at,
      :checkout_session_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateOneTimePrice.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the one-time price belongs to.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The definition of the one-time price to create, including its
    #   display name, price, metric, and credited capacity.
    #   @return [Types::OneTimePriceDefinition]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Optional tags to add to the one-time price when it is created.
    #   Tagging on create also requires permission for
    #   appmonetization:TagResource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimePriceRequest AWS API Documentation
    #
    class CreateOneTimePriceRequest < Struct.new(
      :app_id,
      :definition,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateOneTimePrice.
    #
    # @!attribute [rw] one_time_price
    #   The newly created one-time price.
    #   @return [Types::OneTimePrice]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateOneTimePriceResponse AWS API Documentation
    #
    class CreateOneTimePriceResponse < Struct.new(
      :one_time_price)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreatePlan. This operation carries no scope selector: plan
    # authoring always addresses the live app. The sandbox always runs the
    # live app's draft, so its plans are read-only through this API. Read
    # them with GetPlan or ListPlans using scope=sandbox or stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the plan belongs to.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The pricing and packaging definition for the plan. The plan's
    #   identifier is not supplied here: CreatePlan mints a server-generated
    #   planId and returns it on the created plan.
    #   @return [Types::PlanDefinition]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Optional tags to add to the plan when it is created. Tagging on
    #   create also requires permission for appmonetization:TagResource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreatePlanRequest AWS API Documentation
    #
    class CreatePlanRequest < Struct.new(
      :app_id,
      :definition,
      :client_token,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreatePlan.
    #
    # @!attribute [rw] plan
    #   The newly created plan, carrying its server-generated planId. It
    #   exists on the draft (DRAFT) offering until it is published.
    #   @return [Types::Plan]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreatePlanResponse AWS API Documentation
    #
    class CreatePlanResponse < Struct.new(
      :plan)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for CreateSubscriptionCheckoutSession.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the subscription is for.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The ID of the end user being subscribed. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The plan to subscribe to or change to. Absent to open the hosted
    #   pricing page for the buyer to choose; the response then carries
    #   planSelectionRequired.pricingUrl.
    #   @return [String]
    #
    # @!attribute [rw] return_url
    #   The URL the buyer's browser is sent to after they complete payment
    #   at checkout. If the buyer is sent to a hosted checkout page, this is
    #   that page's success-redirect target. If you omit `planId`, the
    #   buyer chooses a plan on a hosted pricing page. After that checkout,
    #   the buyer returns to the hosted pages, not to this URL.
    #   @return [String]
    #
    # @!attribute [rw] refresh_url
    #   The URL the buyer's browser is sent to if they cancel or abandon
    #   the hosted checkout page without completing payment (the checkout
    #   page's cancel-redirect target). Point it at a page where the buyer
    #   can retry. If you omit `planId`, the buyer chooses a plan on a
    #   hosted pricing page. After that checkout, the buyer returns to the
    #   hosted pages, not to this URL.
    #   @return [String]
    #
    # @!attribute [rw] session_duration_seconds
    #   The lifetime of the hosted session, in seconds, counted from this
    #   call. Omit to use the service default. It does not set how long
    #   pricingUrl works; see expiresAt.
    #   @return [Integer]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateSubscriptionCheckoutSessionRequest AWS API Documentation
    #
    class CreateSubscriptionCheckoutSessionRequest < Struct.new(
      :app_id,
      :user_id,
      :plan_id,
      :return_url,
      :refresh_url,
      :session_duration_seconds,
      :client_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for CreateSubscriptionCheckoutSession.
    #
    # @!attribute [rw] outcome
    #   The outcome of the request. Exactly one member of the union is set.
    #   @return [Types::CheckoutOutcome]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CreateSubscriptionCheckoutSessionResponse AWS API Documentation
    #
    class CreateSubscriptionCheckoutSessionResponse < Struct.new(
      :outcome)
      SENSITIVE = []
      include Aws::Structure
    end

    # One developer-computed charge.
    #
    # @!attribute [rw] charge_id
    #   Caller-chosen stable id for THIS charge. It is the idempotency and
    #   replace key: re-submitting the same chargeId within its assigned
    #   period upserts the charge in place. A chargeId is bound to the first
    #   period it is accepted into; re-submitting it after that period rolls
    #   over is refused (ConflictException) rather than billing it again, so
    #   it must be unique per charge for this user across all periods — use
    #   a UUID or your own invoice-line id (the caller does not know the
    #   billing period, so it cannot be encoded in the id).
    #   @return [String]
    #
    # @!attribute [rw] description
    #   Human-readable description, surfaced on the invoice line.
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The charge, as a decimal string in major currency units (for
    #   example, "12.50").
    #   @return [String]
    #
    # @!attribute [rw] currency
    #   The ISO 4217 currency of the amount. Only USD is supported; a
    #   non-USD value is rejected.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   Optional metric this charge derives from. Omitted for a charge not
    #   tied to a metric (a flat or custom fee).
    #   @return [String]
    #
    # @!attribute [rw] tax_code
    #   Optional product tax code; defaults to the service default when
    #   omitted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CustomCharge AWS API Documentation
    #
    class CustomCharge < Struct.new(
      :charge_id,
      :description,
      :amount,
      :currency,
      :metric_id,
      :tax_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # One type of customer. Usage and value per use are relative to an
    # ordinary user of the app, and independent of each other: a heavy user
    # can be worth less per use.
    #
    # @!attribute [rw] name
    #   Short name of the customer type, for example `solo devs`.
    #   @return [String]
    #
    # @!attribute [rw] share
    #   Share of users of this type. Shares are relative: they are scaled to
    #   sum to 100.
    #   @return [Float]
    #
    # @!attribute [rw] usage_multiplier
    #   Uses per month as a multiple of each action's `typicalMonthlyUsage`
    #   (2 = twice as many).
    #   @return [Float]
    #
    # @!attribute [rw] value_per_use_multiplier
    #   Value of one use as a multiple of an ordinary user's (0.5 = half, 2
    #   = twice).
    #   @return [Float]
    #
    # @!attribute [rw] usage_spread
    #   How similar customers of this type are in how much they use the app.
    #   Absent: the segment's default.
    #   @return [String]
    #
    # @!attribute [rw] feature_weights
    #   How much each characteristic in `features` matters to this type,
    #   when it differs from the shared `features.weights`. Absent:
    #   `features.weights` (equal weights when that is absent too). Used
    #   only when a comparable or an outside option in `alternatives` is
    #   scored by `features`; sent otherwise, it is rejected.
    #   @return [Hash<String,Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/CustomerType AWS API Documentation
    #
    class CustomerType < Struct.new(
      :name,
      :share,
      :usage_multiplier,
      :value_per_use_multiplier,
      :usage_spread,
      :feature_weights)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for DeleteApp.
    #
    # @!attribute [rw] app_id
    #   The ID of the app to delete. You can identify the app by either its
    #   ID or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app
    #   by either its ID or its ARN. If you provide both, they must refer to
    #   the same app. A sandbox ARN names the app's sandbox; if you also
    #   send scope, the two must name the same environment.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The environment to act on: live or sandbox. Optional. You can name
    #   the environment with this member, with a sandbox resource ARN, or
    #   both; if you send both they must name the same environment, or the
    #   request is rejected.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteAppRequest AWS API Documentation
    #
    class DeleteAppRequest < Struct.new(
      :app_id,
      :identifier,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for DeleteApp.
    #
    # @!attribute [rw] app_id
    #   The ID of the deleted app.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The resource status after deletion.
    #   @return [String]
    #
    # @!attribute [rw] arn
    #   The resource ARN of the deleted app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteAppResponse AWS API Documentation
    #
    class DeleteAppResponse < Struct.new(
      :app_id,
      :status,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for DeleteOneTimePrice.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the one-time price belongs to.
    #   @return [String]
    #
    # @!attribute [rw] one_time_price_id
    #   The ID of the one-time price to delete.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteOneTimePriceRequest AWS API Documentation
    #
    class DeleteOneTimePriceRequest < Struct.new(
      :app_id,
      :one_time_price_id,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for DeleteOneTimePrice.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteOneTimePriceResponse AWS API Documentation
    #
    class DeleteOneTimePriceResponse < Aws::EmptyStructure; end

    # Input for DeleteThirdPartyCost. This operation carries no scope
    # selector: it always addresses the live app. Third-party cost is
    # app-level configuration and is not scoped to the sandbox.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] cost_id
    #   The ID of the cost to remove.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteThirdPartyCostRequest AWS API Documentation
    #
    class DeleteThirdPartyCostRequest < Struct.new(
      :app_id,
      :cost_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for DeleteThirdPartyCost.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeleteThirdPartyCostResponse AWS API Documentation
    #
    class DeleteThirdPartyCostResponse < Aws::EmptyStructure; end

    # A seller's postal address. All street, city, state, and postal fields
    # are personally identifiable.
    #
    # @!attribute [rw] street1
    #   The first line of the street address.
    #   @return [String]
    #
    # @!attribute [rw] street2
    #   The second line of the street address.
    #   @return [String]
    #
    # @!attribute [rw] city
    #   The city of the street address.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state or province.
    #   @return [String]
    #
    # @!attribute [rw] postal_code
    #   The postal or ZIP code.
    #   @return [String]
    #
    # @!attribute [rw] country
    #   The ISO 3166-1 alpha-2 country code.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DeveloperAddress AWS API Documentation
    #
    class DeveloperAddress < Struct.new(
      :street1,
      :street2,
      :city,
      :state,
      :postal_code,
      :country)
      SENSITIVE = [:street1, :street2, :city, :state, :postal_code]
      include Aws::Structure
    end

    # A comparable app that was not used.
    #
    # @!attribute [rw] name
    #   Name of the comparable app.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   The comparable app's price.
    #   @return [Types::Price]
    #
    # @!attribute [rw] reason
    #   Why the comparable app was not used.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/DroppedComparable AWS API Documentation
    #
    class DroppedComparable < Struct.new(
      :name,
      :price,
      :reason)
      SENSITIVE = [:reason]
      include Aws::Structure
    end

    # The quota status of a single metric for the period.
    #
    # @!attribute [rw] metric_id
    #   The ID of the metric.
    #   @return [String]
    #
    # @!attribute [rw] used_quantity
    #   The quantity of the metric already used in the current period.
    #   @return [Integer]
    #
    # @!attribute [rw] included_quantity
    #   The quantity included for the period, prorated after a mid-period
    #   plan change. Only metrics with a limit are listed.
    #   @return [Integer]
    #
    # @!attribute [rw] remaining_quantity
    #   max(0, includedQuantity - usedQuantity).
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/EntitlementMetricStatus AWS API Documentation
    #
    class EntitlementMetricStatus < Struct.new(
      :metric_id,
      :used_quantity,
      :included_quantity,
      :remaining_quantity)
      SENSITIVE = []
      include Aws::Structure
    end

    # The reason behind an entitlement decision.
    #
    # @!attribute [rw] category
    #   The category of the reason for the decision.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   The specific reason code for the decision.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/EntitlementReason AWS API Documentation
    #
    class EntitlementReason < Struct.new(
      :category,
      :code)
      SENSITIVE = []
      include Aws::Structure
    end

    # Modeled monthly outcome of one price in the request's
    # `planOptions.planPrices`.
    #
    # @!attribute [rw] plan_code
    #   The plan code this price was evaluated for.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   The price evaluated: for `pay_as_you_go` with an `actionName` in the
    #   request, that action's rate.
    #   @return [Types::Price]
    #
    # @!attribute [rw] monthly_profit
    #   Modeled monthly profit at this price, which can be negative.
    #   @return [String]
    #
    # @!attribute [rw] paid_share
    #   Modeled share of potential customers who pay, to 2 decimal places.
    #   @return [Float]
    #
    # @!attribute [rw] verdict
    #   Viability verdict at this price.
    #   @return [String]
    #
    # @!attribute [rw] plans
    #   The recommended plans rebuilt at this price by the same rules, in
    #   the same form as the response's `plans`: a `pro` price sets Pro's
    #   overage rates and the annual plan, and a `pay_as_you_go` rate sets
    #   that action's rate. At the recommended price, equal to `plans`.
    #   @return [Array<Types::RecommendedPlan>]
    #
    # @!attribute [rw] credit_packs
    #   The credit packs at this price, in the same form as the response's
    #   `creditPacks`. At the recommended price, equal to `creditPacks`.
    #   @return [Array<Types::RecommendedCreditPack>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/EvaluatedPlanPrice AWS API Documentation
    #
    class EvaluatedPlanPrice < Struct.new(
      :plan_code,
      :price,
      :monthly_profit,
      :paid_share,
      :verdict,
      :plans,
      :credit_packs)
      SENSITIVE = []
      include Aws::Structure
    end

    # This app's scores on the characteristics customers decide on, and the
    # weight of each.
    #
    # @!attribute [rw] app_scores
    #   This app's score on each characteristic, from 0 to 1 against the
    #   best in class.
    #   @return [Hash<String,Float>]
    #
    # @!attribute [rw] weights
    #   How much each characteristic matters, shared by every customer type
    #   that has no `featureWeights` of its own; they also rank the
    #   comparables when more than 5 are usable. Weights are relative.
    #   Absent: equal weights.
    #   @return [Hash<String,Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/FeatureScores AWS API Documentation
    #
    class FeatureScores < Struct.new(
      :app_scores,
      :weights)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Free plan's modeled outcome. Absent when `plans` has no Free plan
    # and no free trial is suggested, for example when the request's
    # `planOptions.freeTierInclusion` is EXCLUDE, or is absent for
    # ENTERPRISE with no `planOptions.pricingModelPreference`, or absent
    # with a `pricingModelPreference` other than TIERED. One case is
    # NOT\_INCLUDED instead of absent: a per-use model the service chose,
    # with no `pricingModelPreference`, for a segment whose default
    # considers a Free plan (`statusSource` SEGMENT\_DEFAULT).
    # `planOptions.freeTierInclusion` INCLUDE never gives a per-use model:
    # with no preference it limits the choice to TIERED, and with a PER\_USE
    # or PER\_USE\_SPLIT preference it is rejected.
    #
    # @!attribute [rw] status
    #   Whether a Free plan is included, or what is suggested instead.
    #   @return [String]
    #
    # @!attribute [rw] status_source
    #   Whether `status` follows the request's
    #   `planOptions.freeTierInclusion` or the segment's default.
    #   @return [String]
    #
    # @!attribute [rw] trial_days
    #   Length of the suggested free trial. TRIAL\_SUGGESTED only.
    #   @return [Integer]
    #
    # @!attribute [rw] free_users
    #   Modeled number of free users, as a whole number. INCLUDED, or
    #   NOT\_INCLUDED with what a Free plan would cost.
    #   @return [Float]
    #
    # @!attribute [rw] conversion
    #   Modeled share of free users who convert to the paid plan. Not
    #   returned.
    #   @return [Float]
    #
    # @!attribute [rw] monthly_cost
    #   Monthly cost of serving the free users: for INCLUDED, the Free
    #   plan's cost; for TRIAL\_SUGGESTED and NOT\_INCLUDED, what a Free
    #   plan at the default quota would cost. Up to 4 decimal places.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/FreeTierOutcome AWS API Documentation
    #
    class FreeTierOutcome < Struct.new(
      :status,
      :status_source,
      :trial_days,
      :free_users,
      :conversion,
      :monthly_cost)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetAppInfraCostSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   Start of the reporting window.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   End of the reporting window. Must be after startedAt, at most 720
    #   hours after it, and not in the future.
    #   @return [Time]
    #
    # @!attribute [rw] cost_type
    #   Specifies which cost data to return.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The breakdown dimension. Defaults to SERVICE when omitted.
    #   @return [String]
    #
    # @!attribute [rw] filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppInfraCostSummaryRequest AWS API Documentation
    #
    class GetAppInfraCostSummaryRequest < Struct.new(
      :app_id,
      :started_at,
      :ended_at,
      :cost_type,
      :group_by,
      :filter_by,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetAppInfraCostSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] cost_type
    #   The cost data that this summary reflects (echoes the request).
    #   @return [String]
    #
    # @!attribute [rw] currency
    #   The ISO 4217 currency code of the cost amounts.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The dimension that the summary is grouped by.
    #   @return [String]
    #
    # @!attribute [rw] total
    #   The total cost for the window.
    #   @return [String]
    #
    # @!attribute [rw] groups
    #   One row per value of the groupBy dimension (cost per service, user,
    #   or UTC day).
    #   @return [Array<Types::CostGroup>]
    #
    # @!attribute [rw] started_at
    #   Start of the reporting window the summary covers.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   End of the reporting window the summary covers.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the summary was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppInfraCostSummaryResponse AWS API Documentation
    #
    class GetAppInfraCostSummaryResponse < Struct.new(
      :app_id,
      :cost_type,
      :currency,
      :group_by,
      :total,
      :groups,
      :started_at,
      :ended_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetAppPaymentRegistration.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppPaymentRegistrationRequest AWS API Documentation
    #
    class GetAppPaymentRegistrationRequest < Struct.new(
      :app_id,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetAppPaymentRegistration.
    #
    # @!attribute [rw] app_payment_registration
    #   The app's current payment registration.
    #   @return [Types::AppPaymentRegistration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppPaymentRegistrationResponse AWS API Documentation
    #
    class GetAppPaymentRegistrationResponse < Struct.new(
      :app_payment_registration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetApp.
    #
    # @!attribute [rw] app_id
    #   The ID of the app to read. You can identify the app by either its ID
    #   or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app
    #   by either its ID or its ARN. If you provide both, they must refer to
    #   the same app. A sandbox ARN names the app's sandbox; if you also
    #   send scope, the two must name the same environment.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The environment to act on: live or sandbox. Optional. You can name
    #   the environment with this member, with a sandbox resource ARN, or
    #   both; if you send both they must name the same environment, or the
    #   request is rejected.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppRequest AWS API Documentation
    #
    class GetAppRequest < Struct.new(
      :app_id,
      :identifier,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetApp.
    #
    # @!attribute [rw] app
    #   The requested app.
    #   @return [Types::App]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppResponse AWS API Documentation
    #
    class GetAppResponse < Struct.new(
      :app)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetAppRevenueSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] period
    #   The billing period, in "YYYY-MM" form. Defaults to the current month
    #   when omitted.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The breakdown dimension. Defaults to PLAN when omitted.
    #   @return [String]
    #
    # @!attribute [rw] filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppRevenueSummaryRequest AWS API Documentation
    #
    class GetAppRevenueSummaryRequest < Struct.new(
      :app_id,
      :period,
      :group_by,
      :filter_by,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetAppRevenueSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] period
    #   The billing period, in "YYYY-MM" form, that the summary covers.
    #   @return [String]
    #
    # @!attribute [rw] currency
    #   The ISO 4217 currency code of the revenue amounts.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The dimension that the summary is grouped by.
    #   @return [String]
    #
    # @!attribute [rw] total_revenue
    #   The total revenue for the period, as the sum of subscription and
    #   usage revenue.
    #   @return [String]
    #
    # @!attribute [rw] subscription_revenue
    #   The subscription revenue for the period.
    #   @return [String]
    #
    # @!attribute [rw] usage_revenue
    #   The usage-based revenue for the period.
    #   @return [String]
    #
    # @!attribute [rw] groups
    #   One row per value of the groupBy dimension (revenue per plan).
    #   @return [Array<Types::RevenueGroup>]
    #
    # @!attribute [rw] updated_at
    #   The time the summary was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppRevenueSummaryResponse AWS API Documentation
    #
    class GetAppRevenueSummaryResponse < Struct.new(
      :app_id,
      :period,
      :currency,
      :group_by,
      :total_revenue,
      :subscription_revenue,
      :usage_revenue,
      :groups,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetAppSubscriptionSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The breakdown dimension. Defaults to STATUS when omitted.
    #   @return [String]
    #
    # @!attribute [rw] filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppSubscriptionSummaryRequest AWS API Documentation
    #
    class GetAppSubscriptionSummaryRequest < Struct.new(
      :app_id,
      :group_by,
      :filter_by,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetAppSubscriptionSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The dimension that the summary is grouped by.
    #   @return [String]
    #
    # @!attribute [rw] total_subscribers
    #   The total number of subscribers across the app.
    #   @return [Integer]
    #
    # @!attribute [rw] groups
    #   One row per value of the groupBy dimension (subscriber count per
    #   status or per plan).
    #   @return [Array<Types::SubscriptionGroup>]
    #
    # @!attribute [rw] updated_at
    #   The time the summary was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppSubscriptionSummaryResponse AWS API Documentation
    #
    class GetAppSubscriptionSummaryResponse < Struct.new(
      :app_id,
      :group_by,
      :total_subscribers,
      :groups,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetAppUsageSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   Start of the reporting window.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   End of the reporting window. Must be after startedAt, at most 720
    #   hours after it, and not in the future.
    #   @return [Time]
    #
    # @!attribute [rw] group_by
    #   The breakdown dimension. Defaults to METRIC when omitted.
    #   @return [String]
    #
    # @!attribute [rw] filter_by
    #   Filter constraints keyed by dimension. A filter dimension may differ
    #   from groupBy.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppUsageSummaryRequest AWS API Documentation
    #
    class GetAppUsageSummaryRequest < Struct.new(
      :app_id,
      :started_at,
      :ended_at,
      :group_by,
      :filter_by,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetAppUsageSummary.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The dimension that the summary is grouped by.
    #   @return [String]
    #
    # @!attribute [rw] total_events
    #   The total number of usage events counted across the window.
    #   @return [Integer]
    #
    # @!attribute [rw] groups
    #   One row per value of the groupBy dimension (usage per metric, user,
    #   or UTC day).
    #   @return [Array<Types::UsageGroup>]
    #
    # @!attribute [rw] started_at
    #   Start of the reporting window the summary covers.
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   End of the reporting window the summary covers.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the summary was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetAppUsageSummaryResponse AWS API Documentation
    #
    class GetAppUsageSummaryResponse < Struct.new(
      :app_id,
      :group_by,
      :total_events,
      :groups,
      :started_at,
      :ended_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetEntitlementDecision.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] event_type
    #   The type of action the user is attempting, used to determine the
    #   applicable plan capability and quota. Use the same event type you
    #   will send on the event.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The environment of the app that this operation applies to. Specify
    #   live to use the live app, or sandbox to use the app's isolated test
    #   environment.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   The number of units the pending action will consume, as a
    #   non-negative decimal string (the same Quantity shape PutEvent uses).
    #   Send the real amount if known, otherwise your best upper estimate
    #   (for example a request's max tokens). Used when a metric counts
    #   events or sums or maxes the event quantity itself. The decision is
    #   DENY when usage already reached the limit, or when folding this
    #   event in would push it past (SUM and COUNT add the increment; MAX
    #   takes the larger of current usage and the increment).
    #   @return [String]
    #
    # @!attribute [rw] properties
    #   The same event properties you will send on the event. Each metric's
    #   filter is applied to them, and a summed or maxed field value is read
    #   from them. Omit them or send \{} when the event has none; a metric
    #   that sums or maxes a property then rejects the check, as PutEvent
    #   rejects the event. Do not include personally identifiable or
    #   otherwise sensitive data in these values.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetEntitlementDecisionRequest AWS API Documentation
    #
    class GetEntitlementDecisionRequest < Struct.new(
      :app_id,
      :user_id,
      :event_type,
      :scope,
      :quantity,
      :properties)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetEntitlementDecision.
    #
    # @!attribute [rw] decision
    #   The decision indicating whether the user may perform the action.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason behind the decision.
    #   @return [Types::EntitlementReason]
    #
    # @!attribute [rw] plan_id
    #   The ID of the plan the decision was evaluated against, when the user
    #   has a subscription.
    #   @return [String]
    #
    # @!attribute [rw] metrics
    #   The per-metric quota status relevant to the decision.
    #   @return [Array<Types::EntitlementMetricStatus>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetEntitlementDecisionResponse AWS API Documentation
    #
    class GetEntitlementDecisionResponse < Struct.new(
      :decision,
      :reason,
      :plan_id,
      :metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetMetric.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   The ID of the metric to retrieve.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The offering stage to read the metric from: DRAFT (the latest draft)
    #   or PUBLISHED (the offering customers see). Absent: PUBLISHED when
    #   scope=live, DRAFT when scope=sandbox.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetricRequest AWS API Documentation
    #
    class GetMetricRequest < Struct.new(
      :app_id,
      :metric_id,
      :stage,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetMetric.
    #
    # @!attribute [rw] metric
    #   The requested metric.
    #   @return [Types::Metric]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetricResponse AWS API Documentation
    #
    class GetMetricResponse < Struct.new(
      :metric)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetMetricUsage.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The end user whose usage is read. Do not include personally
    #   identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] started_at
    #   Inclusive start of the reporting window (half-open \[startedAt,
    #   endedAt)).
    #   @return [Time]
    #
    # @!attribute [rw] ended_at
    #   Exclusive end of the reporting window. Must be after startedAt; the
    #   window may span at most 744 hours (31 days, the longest monthly
    #   billing period). Must not be in the future beyond a small clock-skew
    #   allowance.
    #   @return [Time]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. sandbox reads the app's
    #   isolated test environment. Usage is kept separately per environment.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   Maximum number of per-metric usage entries to return in this page
    #   (1-25, default 25).
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token from a prior response. The window
    #   (startedAt/endedAt) must be unchanged across a pagination sequence.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetricUsageRequest AWS API Documentation
    #
    class GetMetricUsageRequest < Struct.new(
      :app_id,
      :user_id,
      :started_at,
      :ended_at,
      :scope,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetMetricUsage.
    #
    # @!attribute [rw] usage
    #   One entry per metric in this page, carrying its usage over the
    #   window. A metric with no events in the window is returned with usage
    #   = 0.
    #   @return [Array<Types::MetricUsage>]
    #
    # @!attribute [rw] next_token
    #   Opaque continuation token. Present when more metrics remain; pass it
    #   back (with the same window) to read the next page. Absent on the
    #   last page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetMetricUsageResponse AWS API Documentation
    #
    class GetMetricUsageResponse < Struct.new(
      :usage,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetOneTimePrice.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the one-time price belongs to.
    #   @return [String]
    #
    # @!attribute [rw] one_time_price_id
    #   The ID of the one-time price to return.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering; sandbox reads the app's draft (what the sandbox runs).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetOneTimePriceRequest AWS API Documentation
    #
    class GetOneTimePriceRequest < Struct.new(
      :app_id,
      :one_time_price_id,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetOneTimePrice.
    #
    # @!attribute [rw] one_time_price
    #   The requested one-time price.
    #   @return [Types::OneTimePrice]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetOneTimePriceResponse AWS API Documentation
    #
    class GetOneTimePriceResponse < Struct.new(
      :one_time_price)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetPlanRecommendation. Only `segment`, `appType` and
    # `actions` are required. The optional inputs are grouped by what they
    # describe: `costs`, `alternatives`, `market` and `planOptions`. Each
    # optional member's doc says what its absence means. The service checks
    # the inputs against each other itself and rejects, with a
    # ValidationException naming the member, the combinations stated on
    # `valueKind`, `hourlyRate`, `valueShare`, `features`, a customer
    # type's `featureWeights` and the `planOptions` inclusion members, each
    # an input the rest of the request leaves unused or contradicts. Members
    # this structure does not define are ignored. Smallest call that returns
    # MEDIUM confidence:
    # `{"segment":"CONSUMER","appType":"DAILY_WORKFLOW","actions":[{"unitCost":0.02,"typicalMonthlyUsage":30,"valuePerUse":0.40}]}`.
    #
    # @!attribute [rw] app_name
    #   Display name of the app, used in the rendered text. Absent: `your
    #   app`.
    #   @return [String]
    #
    # @!attribute [rw] segment
    #   Who buys the app.
    #   @return [String]
    #
    # @!attribute [rw] app_type
    #   Kind of app. It sets the service's usage and value benchmarks for
    #   this kind of app.
    #   @return [String]
    #
    # @!attribute [rw] value_kind
    #   What kind of value the app gives its users. Absent: PRODUCTIVITY. An
    #   experiential app has no time or money value, so with EXPERIENTIAL
    #   each of `actions[].minutesSaved`, `actions[].moneySaved`,
    #   `actions[].valuePerUse`, `hourlyRate` and `valueShare` that is sent
    #   is rejected. With EXPERIENTIAL, no `planOptions.publishedPrice` and
    #   no comparables used, a CONSUMER app is valued at the typical monthly
    #   price of public apps of its `appType` (there is none for
    #   API\_WRAPPER), shown as an estimate. That estimate is not used when
    #   it is too close to a typical user's usage cost, so the estimate
    #   alone never makes the verdict NOT\_MONETIZABLE. The estimate exists
    #   only for CONSUMER: a PROSUMER or ENTERPRISE experiential app with no
    #   `planOptions.publishedPrice` and no usable comparables is priced
    #   from cost (verdict COST\_ONLY, or COST\_NOT\_CHECKED when costs are
    #   not checked: no `unitCost`, or `costs.source` NONE; confidence LOW).
    #   @return [String]
    #
    # @!attribute [rw] actions
    #   The things that your app charges for, each with its cost to serve,
    #   typical usage, and value to a customer. Names must be unique. Give a
    #   value basis (`minutesSaved`, `moneySaved` or `valuePerUse`, one per
    #   action) on every action or on none: when no action has a value basis
    #   and there is no experiential estimate (see `valueKind`), the price
    #   is based on cost (and comparables, if opted in, or
    #   `planOptions.publishedPrice`) and the confidence is LOW. Give
    #   `unitCost` on every action or on none.
    #   @return [Array<Types::BillableAction>]
    #
    # @!attribute [rw] hourly_rate
    #   What one hour of a customer's time is worth, in USD: the hourly
    #   rate of the person whose time the app saves. Required when any
    #   action has `minutesSaved`. There is no default. It is used only with
    #   `actions[].minutesSaved`: sent when no action has `minutesSaved`, or
    #   with `valueKind` EXPERIENTIAL, it is rejected.
    #   @return [Float]
    #
    # @!attribute [rw] value_share
    #   The most a typical customer would pay for the app, as a share of the
    #   time value it saves them (`minutesSaved` / 60 times `hourlyRate`).
    #   Above 1 when the minutes understate the value. The value of one use
    #   of an action with `minutesSaved` is `minutesSaved` / 60 times
    #   `hourlyRate` times the share; the share does not apply to
    #   `moneySaved` or `valuePerUse`. When an action's value is above 0,
    #   each outside option's `monthlyCost` is also weighed at this share
    #   (see `OutsideOption`). Absent: the service's benchmark share. For
    #   PROSUMER this value scales the service's benchmark share instead of
    #   replacing it. With usable comparables the recommended price uses the
    #   service's benchmark share for comparables instead, but this value
    #   still sets the price from the app's value alone, which the
    #   confidence and the texts compare with. Rejected unless an action's
    #   `minutesSaved`, `moneySaved` or `valuePerUse` is above 0 and,
    #   besides, an action has `minutesSaved` (0 counts) or an outside
    #   option's `monthlyCost` is above 0: otherwise it changes nothing
    #   (with no value above 0 there is no value estimate, and an outside
    #   option counts in full). Rejected with `valueKind` EXPERIENTIAL.
    #   @return [Float]
    #
    # @!attribute [rw] features
    #   How this app scores on the characteristics customers decide on, and
    #   how much each one matters. Required when a comparable or an outside
    #   option in `alternatives` is scored by `features`, and used only
    #   then: sent when no comparable and no outside option is scored by
    #   `features`, it is rejected. A comparable with
    #   `alternatives.comparablesOptIn` OPTED\_OUT is validated but not
    #   used, so `features` scored only against such comparables is
    #   validated with them and changes nothing. Absent: every comparable
    #   and outside option is scored by its `quality`.
    #   @return [Types::FeatureScores]
    #
    # @!attribute [rw] costs
    #   Cost inputs beyond each action's `unitCost`: where the costs came
    #   from, any costs that could not be priced, fixed monthly cost and
    #   target margins. Absent: `costs.source` is inferred from
    #   `actions[].unitCost`, and the costs count as complete but
    #   unconfirmed (see `costs.unknown`).
    #   @return [Types::CostInputs]
    #
    # @!attribute [rw] alternatives
    #   What customers could use instead of the app: comparable apps and
    #   what they do without any product. Absent: no comparables
    #   (`comparablesOptIn` OPTED\_OUT) and no outside options.
    #   @return [Types::AlternativeInputs]
    #
    # @!attribute [rw] market
    #   Who the customers are, how many there are and, for a deployed app,
    #   how many pay today; and any checkout drop-off rates to use instead
    #   of the benchmarks. Absent: each member's default (see
    #   `MarketInputs`).
    #   @return [Types::MarketInputs]
    #
    # @!attribute [rw] plan_options
    #   The pricing model and optional plans to consider, prices to
    #   evaluate, and the developer's own price (`publishedPrice`). Absent:
    #   each member's default (see `PlanOptions`); the service chooses the
    #   pricing model and plans.
    #   @return [Types::PlanOptions]
    #
    # @!attribute [rw] context
    #   Where the inputs came from, and notes on them. Changes no price,
    #   plan, verdict or confidence label: only how `summary` and `details`
    #   label and word the inputs. Absent: the rendered text uses default
    #   labels.
    #   @return [Types::RequestContext]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlanRecommendationRequest AWS API Documentation
    #
    class GetPlanRecommendationRequest < Struct.new(
      :app_name,
      :segment,
      :app_type,
      :value_kind,
      :actions,
      :hourly_rate,
      :value_share,
      :features,
      :costs,
      :alternatives,
      :market,
      :plan_options,
      :context)
      SENSITIVE = [:actions, :hourly_rate, :value_share, :features, :context]
      include Aws::Structure
    end

    # Output for GetPlanRecommendation. The recommendation is at the top
    # level; `costs`, `alternatives`, `planOptions` and `analysis` hold what
    # backs it. `summary` and `details` are always returned.
    #
    # @!attribute [rw] pricing_model
    #   The recommended pricing model. Equals the request's
    #   `planOptions.pricingModelPreference` when
    #   `planOptions.preferenceOutcome` is HONORED.
    #   @return [String]
    #
    # @!attribute [rw] recommended_price
    #   Recommended monthly price of the main paid plan, for FLAT and
    #   TIERED. When an annual plan is recommended, it is in `plans` with
    #   `billingCycle` ANNUAL; this is still the monthly price.
    #   @return [Types::Price]
    #
    # @!attribute [rw] recommended_price_range
    #   Prices whose modeled profit is within a few percent of the best,
    #   when the profit curve is flat near its top. `recommendedPrice` is
    #   the middle of this range.
    #   @return [Types::PriceRange]
    #
    # @!attribute [rw] unit_prices
    #   Price per use of each action, for PER\_USE and PER\_USE\_SPLIT.
    #   @return [Array<Types::UnitPrice>]
    #
    # @!attribute [rw] plans
    #   The recommended plans. To create them, map each `actionName` to the
    #   app's metric ID.
    #   @return [Array<Types::RecommendedPlan>]
    #
    # @!attribute [rw] credit_packs
    #   One-time credit packs sold alongside the plans. Empty unless the
    #   request's `planOptions.creditPackInclusion` was INCLUDE.
    #   @return [Array<Types::RecommendedCreditPack>]
    #
    # @!attribute [rw] verdict
    #   Viability verdict.
    #   @return [String]
    #
    # @!attribute [rw] confidence
    #   Confidence in the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] confidence_reason
    #   Why the confidence is what it is.
    #   @return [String]
    #
    # @!attribute [rw] basis
    #   What the price is based on: modeled demand, or, without a value
    #   estimate, cost or comparables.
    #   @return [String]
    #
    # @!attribute [rw] costs
    #   How the recommended price relates to cost to serve.
    #   @return [Types::CostOutcome]
    #
    # @!attribute [rw] alternatives
    #   Which comparable apps were used and which were not.
    #   @return [Types::AlternativesOutcome]
    #
    # @!attribute [rw] plan_options
    #   What became of the request's `planOptions`: the pricing-model
    #   preference, the Free and Max plans and the evaluated plan prices.
    #   @return [Types::PlanOptionsOutcome]
    #
    # @!attribute [rw] analysis
    #   How the recommendation compares with other pricing models.
    #   @return [Types::PricingAnalysis]
    #
    # @!attribute [rw] recommendation_version
    #   Identifies the recommendation model and benchmark data behind this
    #   answer, for support. It changes when either changes.
    #   @return [String]
    #
    # @!attribute [rw] summary
    #   The recommendation as text for the developer: the price, the plans,
    #   the reasons and the assumptions behind them.
    #   @return [String]
    #
    # @!attribute [rw] details
    #   The same text as `summary` with a Details section on how the
    #   recommendation was worked out, for a developer who asks for details.
    #   Some figures appear only in `summary` and `details`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlanRecommendationResponse AWS API Documentation
    #
    class GetPlanRecommendationResponse < Struct.new(
      :pricing_model,
      :recommended_price,
      :recommended_price_range,
      :unit_prices,
      :plans,
      :credit_packs,
      :verdict,
      :confidence,
      :confidence_reason,
      :basis,
      :costs,
      :alternatives,
      :plan_options,
      :analysis,
      :recommendation_version,
      :summary,
      :details)
      SENSITIVE = [:confidence_reason, :basis, :costs, :alternatives, :plan_options, :analysis, :summary, :details]
      include Aws::Structure
    end

    # Input for GetPlan.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The identifier of the plan. AWS App Monetization generates this
    #   value when you create the plan. It is unique within the app and is
    #   never reused. Treat it as opaque.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The offering stage to read the plan from: DRAFT (the latest draft)
    #   or PUBLISHED (the offering customers see). Absent: PUBLISHED when
    #   scope=live, DRAFT when scope=sandbox.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the
    #   sandbox runs).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlanRequest AWS API Documentation
    #
    class GetPlanRequest < Struct.new(
      :app_id,
      :plan_id,
      :stage,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetPlan.
    #
    # @!attribute [rw] plan
    #   The requested plan.
    #   @return [Types::Plan]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetPlanResponse AWS API Documentation
    #
    class GetPlanResponse < Struct.new(
      :plan)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetSubscriptionHistory.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] effective_after
    #   Returns records whose effectiveDate is at or after this instant
    #   (inclusive).
    #   @return [Time]
    #
    # @!attribute [rw] effective_before
    #   Returns records whose effectiveDate is before this instant
    #   (exclusive).
    #   @return [Time]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscriptionHistoryRequest AWS API Documentation
    #
    class GetSubscriptionHistoryRequest < Struct.new(
      :app_id,
      :user_id,
      :effective_after,
      :effective_before,
      :max_results,
      :next_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetSubscriptionHistory.
    #
    # @!attribute [rw] items
    #   The page of historical subscription records for the user.
    #   @return [Array<Types::Subscription>]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscriptionHistoryResponse AWS API Documentation
    #
    class GetSubscriptionHistoryResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetSubscription.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscriptionRequest AWS API Documentation
    #
    class GetSubscriptionRequest < Struct.new(
      :app_id,
      :user_id,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetSubscription.
    #
    # @!attribute [rw] subscription
    #   The user's current subscription.
    #   @return [Types::Subscription]
    #
    # @!attribute [rw] pending_change
    #   The scheduled change to the subscription, if one is pending; null
    #   otherwise.
    #   @return [Types::PendingChange]
    #
    # @!attribute [rw] current_period_ends_at
    #   The time when the current billing period ends and the next begins.
    #   Pending changes take effect and usage quotas reset at this time.
    #   Null for one-time subscriptions.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetSubscriptionResponse AWS API Documentation
    #
    class GetSubscriptionResponse < Struct.new(
      :subscription,
      :pending_change,
      :current_period_ends_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for GetThirdPartyCost.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] cost_id
    #   The ID of the cost to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetThirdPartyCostRequest AWS API Documentation
    #
    class GetThirdPartyCostRequest < Struct.new(
      :app_id,
      :cost_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for GetThirdPartyCost.
    #
    # @!attribute [rw] item
    #   The requested third-party cost.
    #   @return [Types::ThirdPartyCostItem]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/GetThirdPartyCostResponse AWS API Documentation
    #
    class GetThirdPartyCostResponse < Struct.new(
      :item)
      SENSITIVE = []
      include Aws::Structure
    end

    # The clientToken was reused with a request that differs from the
    # original request. Retry the operation with a new clientToken.
    #
    # @!attribute [rw] message
    #   Human-readable description of the token conflict. Names clientToken
    #   as the field at fault.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/IdempotencyConflictException AWS API Documentation
    #
    class IdempotencyConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An unexpected error occurred while processing the request.
    #
    # @!attribute [rw] message
    #   Human-readable description of the server error.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Advice to clients on when the call can be safely retried.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested configuration is not valid.
    #
    # @!attribute [rw] message
    #   Human-readable description of the invalid configuration.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/InvalidConfigurationException AWS API Documentation
    #
    class InvalidConfigurationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListApps.
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page. Valid range:
    #   1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListAppsRequest AWS API Documentation
    #
    class ListAppsRequest < Struct.new(
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListApps.
    #
    # @!attribute [rw] apps
    #   The page of apps owned by the caller's account.
    #   @return [Array<Types::App>]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListAppsResponse AWS API Documentation
    #
    class ListAppsResponse < Struct.new(
      :apps,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListMetrics.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The offering stage to list metrics from: DRAFT (the latest authored
    #   draft) or PUBLISHED (the published offering customers see). Absent:
    #   PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    #   nothing published lists as empty.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page. Valid range
    #   is 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the
    #   sandbox runs).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListMetricsRequest AWS API Documentation
    #
    class ListMetricsRequest < Struct.new(
      :app_id,
      :stage,
      :max_results,
      :next_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListMetrics.
    #
    # @!attribute [rw] metrics
    #   A list of metrics.
    #   @return [Array<Types::Metric>]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListMetricsResponse AWS API Documentation
    #
    class ListMetricsResponse < Struct.new(
      :metrics,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListOneTimePrices.
    #
    # @!attribute [rw] app_id
    #   The ID of the app whose one-time prices are listed.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The offering stage to list one-time prices from: DRAFT (the latest
    #   authored draft) or PUBLISHED (the published offering customers see).
    #   Absent: PUBLISHED when scope=live, DRAFT when scope=sandbox.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of one-time prices to return in a single call. To
    #   retrieve the remaining results, make another call with the nextToken
    #   value that is returned in the response.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The pagination token that is returned by a previous call. Use it to
    #   retrieve the next page of results. Omit this parameter on the first
    #   call.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the
    #   sandbox runs).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListOneTimePricesRequest AWS API Documentation
    #
    class ListOneTimePricesRequest < Struct.new(
      :app_id,
      :stage,
      :max_results,
      :next_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListOneTimePrices.
    #
    # @!attribute [rw] one_time_prices
    #   The one-time prices for the app.
    #   @return [Array<Types::OneTimePrice>]
    #
    # @!attribute [rw] next_token
    #   The pagination token to use in a subsequent call to retrieve the
    #   next page of results. This value is absent when there are no more
    #   results to return.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListOneTimePricesResponse AWS API Documentation
    #
    class ListOneTimePricesResponse < Struct.new(
      :one_time_prices,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListPlans.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   Which offering stage to list plans from: DRAFT (the latest authored
    #   draft) or PUBLISHED (the published offering customers see). Absent:
    #   PUBLISHED when scope=live, DRAFT when scope=sandbox. A stage with
    #   nothing published yet lists as empty.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page. Valid range
    #   is 1 to 100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox. live reads the published
    #   offering by default; sandbox reads the app's draft (what the
    #   sandbox runs).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListPlansRequest AWS API Documentation
    #
    class ListPlansRequest < Struct.new(
      :app_id,
      :stage,
      :max_results,
      :next_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListPlans.
    #
    # @!attribute [rw] plans
    #   The page of plans for the app; each carries the stage it was read
    #   from.
    #   @return [Array<Types::Plan>]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListPlansResponse AWS API Documentation
    #
    class ListPlansResponse < Struct.new(
      :plans,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListSubscriptions.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListSubscriptionsRequest AWS API Documentation
    #
    class ListSubscriptionsRequest < Struct.new(
      :app_id,
      :max_results,
      :next_token,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListSubscriptions.
    #
    # @!attribute [rw] items
    #   The page of subscription summaries for the app.
    #   @return [Array<Types::SubscriptionSummary>]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListSubscriptionsResponse AWS API Documentation
    #
    class ListSubscriptionsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListTagsForResource.
    #
    # @!attribute [rw] resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price whose
    #   tags to list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListTagsForResource.
    #
    # @!attribute [rw] tags
    #   The tags on the resource.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for ListThirdPartyCosts.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of items to return in a single page. Valid range:
    #   1-100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   An opaque pagination token. Pass the value returned in a response
    #   back on the next request to retrieve the following page; absent when
    #   there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListThirdPartyCostsRequest AWS API Documentation
    #
    class ListThirdPartyCostsRequest < Struct.new(
      :app_id,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for ListThirdPartyCosts.
    #
    # @!attribute [rw] items
    #   The app's declared third-party costs.
    #   @return [Array<Types::ThirdPartyCostItem>]
    #
    # @!attribute [rw] next_token
    #   The pagination token; absent when there are no more results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ListThirdPartyCostsResponse AWS API Documentation
    #
    class ListThirdPartyCostsResponse < Struct.new(
      :items,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Who the customers are, how many there are, how many pay today and how
    # many drop out at checkout. Coupling outside this group:
    # `expectedUsers` with `costs.fixedMonthlyCost` sets the fixed cost per
    # payer. `measuredConversion` is used only without a value estimate, and
    # `checkoutDropOff` only with one (see each member).
    #
    # @!attribute [rw] expected_users
    #   Market size: the number of potential customers, meaning people who
    #   have the problem the app solves and would consider paying for a tool
    #   to solve it. Paying users are this number times the modeled paying
    #   share. Do not count installs, sign-ups or people who would only try
    #   the app. It changes paying users, cost to serve and the verdict, and
    #   the price only when fixed cost per paying user decides it. Defaults
    #   to the service's pre-launch benchmark.
    #   @return [Integer]
    #
    # @!attribute [rw] measured_conversion
    #   For a deployed app: how many of its users pay today. It takes effect
    #   when at least 30 users pay; with fewer, it is ignored with no error
    #   and the segment's benchmark conversion is used. `payingUsers` must
    #   not exceed `users`. Used only without a value estimate (no action
    #   has `minutesSaved`, `moneySaved` or `valuePerUse`, and there is no
    #   experiential estimate, see `valueKind`): then paying users are the
    #   market size (`expectedUsers`, or its benchmark) times `payingUsers`
    #   / `users` instead of times the segment's benchmark conversion,
    #   which sets the fixed and Free-plan cost per paying user behind the
    #   cost-based price, the Free plan's quota (or a trial instead), and
    #   the what-if results in `planOptions.evaluatedPlanPrices`. With a
    #   value estimate the modeled demand sets the paying share, and the
    #   measured conversion is shown in the rendered text but not used.
    #   Absent: the segment's benchmark conversion.
    #   @return [Types::MeasuredConversion]
    #
    # @!attribute [rw] customer_types
    #   The types of customer who use the app, from one to three, each with
    #   its share of users and how its usage and value per use differ from
    #   an ordinary user. Absent: one ordinary type.
    #   @return [Array<Types::CustomerType>]
    #
    # @!attribute [rw] checkout_drop_off
    #   The developer's own checkout drop-off rates, one per pricing model,
    #   in place of the service's benchmarks. A member that is absent keeps
    #   its benchmark; `{}` keeps all four. Used only with a value estimate;
    #   without one the price does not depend on them. Absent: every
    #   benchmark.
    #   @return [Types::CheckoutDropOff]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MarketInputs AWS API Documentation
    #
    class MarketInputs < Struct.new(
      :expected_users,
      :measured_conversion,
      :customer_types,
      :checkout_drop_off)
      SENSITIVE = [:expected_users, :measured_conversion, :customer_types, :checkout_drop_off]
      include Aws::Structure
    end

    # The Max plan's modeled outcome. Absent when the request's
    # `planOptions.maxTierInclusion` was EXCLUDE, when `segment` is
    # ENTERPRISE and `planOptions.maxTierInclusion` is not INCLUDE, when
    # there is no value estimate (no action has a value basis and there is
    # no experiential estimate, see `valueKind`; the price is then
    # cost-based), and when `pricingModel` is PER\_USE or PER\_USE\_SPLIT.
    # `planOptions.maxTierInclusion` INCLUDE with a PER\_USE or
    # PER\_USE\_SPLIT `planOptions.pricingModelPreference` is rejected; with
    # no preference, a per-use model the service chooses has no Max plan and
    # this is absent.
    #
    # @!attribute [rw] status
    #   Whether a Max plan is included, and why.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   The Max plan's price.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MaxTierOutcome AWS API Documentation
    #
    class MaxTierOutcome < Struct.new(
      :status,
      :price)
      SENSITIVE = []
      include Aws::Structure
    end

    # For a deployed app: how many of its users pay today.
    #
    # @!attribute [rw] paying_users
    #   Users who pay. At most `users`.
    #   @return [Integer]
    #
    # @!attribute [rw] users
    #   Users of the app.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MeasuredConversion AWS API Documentation
    #
    class MeasuredConversion < Struct.new(
      :paying_users,
      :users)
      SENSITIVE = []
      include Aws::Structure
    end

    # A usage metric definition for an app. Metrics aggregate raw usage
    # events (by event type) into a metered quantity used for quota
    # enforcement and usage-based billing.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the metric belongs to.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   The ID of the metric. We assign this value when you create the
    #   metric; it is unique within the app. Treat it as opaque.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A human-readable display name for the metric.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of what the metric measures.
    #   @return [String]
    #
    # @!attribute [rw] event_type
    #   The event type this metric aggregates.
    #   @return [String]
    #
    # @!attribute [rw] unit_name
    #   The unit of measure for the metric.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The aggregation definition: filters, aggregation function, grouping,
    #   and period.
    #   @return [Types::MetricDefinition]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the metric. Output only.
    #   @return [String]
    #
    # @!attribute [rw] stage
    #   The offering stage this metric was read from: DRAFT or PUBLISHED.
    #   Present on metric reads; absent on write responses.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/Metric AWS API Documentation
    #
    class Metric < Struct.new(
      :app_id,
      :metric_id,
      :name,
      :description,
      :event_type,
      :unit_name,
      :definition,
      :arn,
      :stage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The definition of how raw events are aggregated into a metric: which
    # events to include (filters), how to combine them (function and
    # functionField), how to group them, and over what period.
    #
    # @!attribute [rw] filters
    #   The predicates selecting which events contribute to the metric.
    #   Combined with logical AND.
    #   @return [Array<Types::MetricFilter>]
    #
    # @!attribute [rw] function
    #   The aggregation function applied to matching events (SUM, COUNT, or
    #   MAX).
    #   @return [String]
    #
    # @!attribute [rw] function_field
    #   The event property key the aggregation function operates on.
    #   Required for SUM and MAX; ignored for COUNT.
    #   @return [String]
    #
    # @!attribute [rw] group_by
    #   The event fields to group aggregated results by.
    #   @return [Array<String>]
    #
    # @!attribute [rw] period
    #   The reset or rollup period for the aggregation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MetricDefinition AWS API Documentation
    #
    class MetricDefinition < Struct.new(
      :filters,
      :function,
      :function_field,
      :group_by,
      :period)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single predicate that selects which events contribute to a metric.
    #
    # @!attribute [rw] field
    #   The event property key the filter is evaluated against.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The comparison operator (EQUALS, NOT\_EQUALS, IN, or NOT\_IN).
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values the field is compared against.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MetricFilter AWS API Documentation
    #
    class MetricFilter < Struct.new(
      :field,
      :operator,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # A single metric's raw usage over the window.
    #
    # @!attribute [rw] metric_id
    #   The metric this usage is for.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   The metric's usage over the window, as a plain decimal string (for
    #   example, "1500" or "12.5"). For a SUM or COUNT metric this is the
    #   total; for a MAX metric it is the largest value recorded. Within a
    #   fixed window the value can only grow, as late-arriving events are
    #   counted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/MetricUsage AWS API Documentation
    #
    class MetricUsage < Struct.new(
      :metric_id,
      :quantity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Modeled monthly outcome of one pricing model.
    #
    # @!attribute [rw] pricing_model
    #   The pricing model. With a value estimate a per-use model is listed
    #   as PER\_USE, also when `pricingModel` is PER\_USE\_SPLIT; without
    #   one the only row is `pricingModel`.
    #   @return [String]
    #
    # @!attribute [rw] monthly_profit
    #   Modeled monthly profit, which can be negative.
    #   @return [String]
    #
    # @!attribute [rw] monthly_revenue
    #   Modeled monthly revenue.
    #   @return [Types::Price]
    #
    # @!attribute [rw] margin
    #   Profit as a share of revenue, to 2 decimal places. Absent when
    #   revenue is zero.
    #   @return [Float]
    #
    # @!attribute [rw] paid_share
    #   Modeled share of potential customers who pay, to 2 decimal places.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ModelComparison AWS API Documentation
    #
    class ModelComparison < Struct.new(
      :pricing_model,
      :monthly_profit,
      :monthly_revenue,
      :margin,
      :paid_share)
      SENSITIVE = []
      include Aws::Structure
    end

    # A one-time price for an app: a usage pack a buyer can purchase once to
    # credit a metric.
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the one-time price.
    #   @return [String]
    #
    # @!attribute [rw] app_id
    #   The ID of the app the one-time price belongs to.
    #   @return [String]
    #
    # @!attribute [rw] one_time_price_id
    #   The service-assigned ID of the one-time price.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The definition of the one-time price, including its display name,
    #   price, metric, and credited capacity.
    #   @return [Types::OneTimePriceDefinition]
    #
    # @!attribute [rw] stage
    #   The offering stage the one-time price was read from.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/OneTimePrice AWS API Documentation
    #
    class OneTimePrice < Struct.new(
      :arn,
      :app_id,
      :one_time_price_id,
      :definition,
      :stage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The definition of a one-time price, including its display name, price,
    # and the metric capacity each purchase credits.
    #
    # @!attribute [rw] name
    #   A human-readable display name for the one-time price.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   The amount and currency charged for one purchase of the one-time
    #   price.
    #   @return [Types::Price]
    #
    # @!attribute [rw] metric_id
    #   The metric one purchase credits.
    #   @return [String]
    #
    # @!attribute [rw] capacity
    #   The units of metricId one purchase credits.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/OneTimePriceDefinition AWS API Documentation
    #
    class OneTimePriceDefinition < Struct.new(
      :name,
      :price,
      :metric_id,
      :capacity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Something customers do today without any product, such as doing the
    # task by hand. Give `quality` or `features`: one of them is required.
    #
    # @!attribute [rw] name
    #   Short name, for example `write it by hand`.
    #   @return [String]
    #
    # @!attribute [rw] monthly_cost
    #   What it costs a typical customer per month, in USD, for example the
    #   hours they spend on it times what an hour of their time is worth.
    #   Give the full cost: when an action's value is above 0, it is
    #   weighed at the value share (see `valueShare`), the same as the hours
    #   it stands for.
    #   @return [Float]
    #
    # @!attribute [rw] quality
    #   How good it is compared with this app, where this app is 1.
    #   @return [Float]
    #
    # @!attribute [rw] features
    #   Its scores on the characteristics in `features`, instead of
    #   `quality`.
    #   @return [Hash<String,Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/OutsideOption AWS API Documentation
    #
    class OutsideOption < Struct.new(
      :name,
      :monthly_cost,
      :quality,
      :features)
      SENSITIVE = [:monthly_cost]
      include Aws::Structure
    end

    # How a plan reacts to a failed recurring payment. Each member falls
    # back to the service-wide default when absent.
    #
    # @!attribute [rw] retry_attempts
    #   The total number of payment attempts for a failed recurring payment,
    #   including the first attempt, before the failure is final. For
    #   example, 3 means the first attempt and up to 2 retries.
    #   @return [Integer]
    #
    # @!attribute [rw] retry_window_days
    #   The number of days over which to retry a failed recurring payment.
    #   @return [Integer]
    #
    # @!attribute [rw] downgrade_to_plan_id
    #   Plan to move the subscriber to once the attempts are exhausted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PaymentFailurePolicy AWS API Documentation
    #
    class PaymentFailurePolicy < Struct.new(
      :retry_attempts,
      :retry_window_days,
      :downgrade_to_plan_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A scheduled change that has not taken effect yet.
    #
    # @!attribute [rw] plan_id
    #   The plan the subscription moves to. Absent for a cancellation.
    #   @return [String]
    #
    # @!attribute [rw] plan_name
    #   Display name of planId's plan, when known.
    #   @return [String]
    #
    # @!attribute [rw] effective_at
    #   The time when the pending change takes effect, at the end of the
    #   current billing period.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PendingChange AWS API Documentation
    #
    class PendingChange < Struct.new(
      :plan_id,
      :plan_name,
      :effective_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A pricing plan for an app. Users subscribe to published plans; a plan
    # bundles a subscription price and billing cycle with included usage
    # quotas.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the plan belongs to.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The identifier of the plan. AWS App Monetization generates this
    #   value when the plan is created. It is unique within the app and is
    #   never reused. Treat it as opaque.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The plan's pricing and packaging definition.
    #   @return [Types::PlanDefinition]
    #
    # @!attribute [rw] stage
    #   The offering stage the plan was read from.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the plan was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the plan was last updated.
    #   @return [Time]
    #
    # @!attribute [rw] arn
    #   The Amazon Resource Name (ARN) of the plan.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/Plan AWS API Documentation
    #
    class Plan < Struct.new(
      :app_id,
      :plan_id,
      :definition,
      :stage,
      :created_at,
      :updated_at,
      :arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # What a plan sells: its price, billing cycle and included usage. A plan
    # has no spend limit: overage past the included usage is billed without
    # a cap.
    #
    # @!attribute [rw] name
    #   A human-readable display name for the plan.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A human-readable description of the plan.
    #   @return [String]
    #
    # @!attribute [rw] billing_cycle
    #   How often the plan bills.
    #   @return [String]
    #
    # @!attribute [rw] subscription_price
    #   The recurring subscription price charged each billing cycle.
    #   @return [Types::Price]
    #
    # @!attribute [rw] included_quotas
    #   The usage quotas included with the plan, keyed by metric ID. Each
    #   entry prices one metric with either a flat grant or a tiered-priced
    #   grant.
    #   @return [Hash<String,Types::AppQuotaConfig>]
    #
    # @!attribute [rw] tax_code
    #   The product tax code for the plan's price. See ProductTaxCode.
    #   @return [String]
    #
    # @!attribute [rw] payment_failure_policy
    #   How the plan handles a failed recurring payment.
    #   @return [Types::PaymentFailurePolicy]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PlanDefinition AWS API Documentation
    #
    class PlanDefinition < Struct.new(
      :name,
      :description,
      :billing_cycle,
      :subscription_price,
      :included_quotas,
      :tax_code,
      :payment_failure_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # The pricing model and optional plans to consider, prices to evaluate,
    # and the developer's own price. The response's `planOptions.freeTier`
    # and `planOptions.maxTier` report the outcome of the inclusion members.
    # A per-use price has no Free, Max or Annual plan, so
    # `freeTierInclusion`, `maxTierInclusion` or `annualPlanInclusion`
    # INCLUDE together with a `pricingModelPreference` of PER\_USE or
    # PER\_USE\_SPLIT is rejected. A Free plan makes a flat price tiered, so
    # `freeTierInclusion` INCLUDE with FLAT is rejected too: TIERED with
    # `freeTierInclusion` INCLUDE asks for a Free plan.
    #
    # @!attribute [rw] pricing_model_preference
    #   Pricing model to use instead of letting the service choose.
    #   `planOptions.preferenceOutcome` in the response says whether it was
    #   used. Absent: the service chooses (`preferenceOutcome`
    #   NOT\_REQUESTED). PER\_USE\_SPLIT needs two or more actions. PER\_USE
    #   or PER\_USE\_SPLIT with `freeTierInclusion`, `maxTierInclusion` or
    #   `annualPlanInclusion` INCLUDE is rejected, and so is FLAT with
    #   `freeTierInclusion` INCLUDE.
    #   @return [String]
    #
    # @!attribute [rw] free_tier_inclusion
    #   Whether to include a Free plan. Absent: the segment's default,
    #   which considers a Free plan for CONSUMER and PROSUMER and not for
    #   ENTERPRISE; with a `pricingModelPreference`, a Free plan is
    #   considered only for TIERED. INCLUDE with no `pricingModelPreference`
    #   limits the choice to TIERED; INCLUDE with a PER\_USE,
    #   PER\_USE\_SPLIT or FLAT preference is rejected. The response's
    #   `planOptions.freeTier` gives the outcome.
    #   @return [String]
    #
    # @!attribute [rw] max_tier_inclusion
    #   Whether to include a Max plan for heavy users. On the default menu
    #   for CONSUMER and PROSUMER; for ENTERPRISE only when this is INCLUDE.
    #   Only with a value estimate: when no action has a value basis
    #   (`minutesSaved`, `moneySaved` or `valuePerUse`) and there is no
    #   experiential estimate (see `valueKind`), the price is cost-based and
    #   this is ignored, with no error: the response has no Max plan and no
    #   `planOptions.maxTier` outcome. A Max plan goes with a TIERED or FLAT
    #   model, never PER\_USE or PER\_USE\_SPLIT: INCLUDE with a PER\_USE or
    #   PER\_USE\_SPLIT preference is rejected, and a per-use model the
    #   service chooses has no Max plan. Absent, for CONSUMER and PROSUMER:
    #   a TIERED recommendation includes it unless it would clearly lower
    #   the modeled profit or almost no paying customer would move up to it;
    #   a FLAT one includes it only when it improves the recommendation.
    #   Absent, for ENTERPRISE: no Max plan. A TIERED Max is unlimited
    #   (`includedQuantity` 1,000,000,000 with NO\_OVERAGE\_THROTTLE) unless
    #   its buyers' usage would cost too much of the Max price; then it has
    #   an allowance and overage. A FLAT Max always has an allowance.
    #   @return [String]
    #
    # @!attribute [rw] annual_plan_inclusion
    #   Whether to add an annual plan (`Annual`). Absent: it is added when a
    #   subscription (FLAT or TIERED) is recommended, without changing the
    #   pricing model, unless every action is used less than once a month on
    #   average (`typicalMonthlyUsage` below 1). INCLUDE adds it at any
    #   usage and, when the request sends no `pricingModelPreference`, also
    #   limits the choice to subscriptions; INCLUDE with a PER\_USE or
    #   PER\_USE\_SPLIT preference is rejected. EXCLUDE leaves it out.
    #   @return [String]
    #
    # @!attribute [rw] credit_pack_inclusion
    #   Whether to add one-time credit packs alongside the plans, the
    #   response's `creditPacks`. Absent: EXCLUDE. INCLUDE is allowed with
    #   every pricing model, per-use included.
    #   @return [String]
    #
    # @!attribute [rw] plan_prices
    #   Prices to evaluate instead of the recommended ones, one per plan.
    #   Each is evaluated against the same modeled demand and returned in
    #   `planOptions.evaluatedPlanPrices`, with the recommended plans and
    #   credit packs rebuilt at that price; the recommendation itself does
    #   not change. A `pro` price is evaluated with the Max plan as
    #   recommended; when that Max would sit too close to the `pro` price,
    #   Max is re-priced or left out, as the recommendation does when it
    #   moves Pro, and the rendered text says which. A `max` price in the
    #   same request does not change this, so a `pro` item is the same as
    #   for that `pro` price alone. A `max` price must be above Pro's
    #   price, and is evaluated with this request's `pro` price if it has
    #   one. Absent: none, and `planOptions.evaluatedPlanPrices` is empty.
    #   @return [Array<Types::PlanPrice>]
    #
    # @!attribute [rw] published_price
    #   Your current or intended monthly price, in USD (another currencyCode
    #   is rejected). Shown for comparison, except when no action has a
    #   value basis and no comparables are used: then it is the recommended
    #   price, raised to cost to serve at the lowest margin in
    #   `costs.margins` (0, which is cost, when margins are omitted) when it
    #   is below that. Absent: no price is shown for comparison, and the
    #   price comes from the value estimate, comparables or cost.
    #   @return [Types::PublishedPrice]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PlanOptions AWS API Documentation
    #
    class PlanOptions < Struct.new(
      :pricing_model_preference,
      :free_tier_inclusion,
      :max_tier_inclusion,
      :annual_plan_inclusion,
      :credit_pack_inclusion,
      :plan_prices,
      :published_price)
      SENSITIVE = [:plan_prices, :published_price]
      include Aws::Structure
    end

    # What became of the request's `planOptions`.
    #
    # @!attribute [rw] preference_outcome
    #   Whether the request's `planOptions.pricingModelPreference` was
    #   used.
    #   @return [String]
    #
    # @!attribute [rw] free_tier
    #   The Free plan's modeled outcome, or the free trial suggested
    #   instead of it.
    #   @return [Types::FreeTierOutcome]
    #
    # @!attribute [rw] max_tier
    #   The Max plan's modeled outcome. On the default menu for CONSUMER
    #   and PROSUMER; for ENTERPRISE only when the request's
    #   `planOptions.maxTierInclusion` is INCLUDE.
    #   @return [Types::MaxTierOutcome]
    #
    # @!attribute [rw] evaluated_plan_prices
    #   Modeled outcome of each price in the request's
    #   `planOptions.planPrices`.
    #   @return [Array<Types::EvaluatedPlanPrice>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PlanOptionsOutcome AWS API Documentation
    #
    class PlanOptionsOutcome < Struct.new(
      :preference_outcome,
      :free_tier,
      :max_tier,
      :evaluated_plan_prices)
      SENSITIVE = []
      include Aws::Structure
    end

    # A price to evaluate for one recommended plan, or for one action's
    # rate on the pay-as-you-go plan.
    #
    # @!attribute [rw] plan_code
    #   Plan code as returned in `plans`, for example `pro`. Each plan code
    #   appears once.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   With `pay_as_you_go` only: the action this rate is for, one of
    #   `actions[].name`; the other actions keep their recommended rates.
    #   Absent on `pay_as_you_go`: one rate for every charged action,
    #   accepted only when `pricingModel` is PER\_USE.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   Price per billing cycle, or per use for `pay_as_you_go` (at least
    #   0.01). A whole number of cents. USD only: another currencyCode is
    #   rejected.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PlanPrice AWS API Documentation
    #
    class PlanPrice < Struct.new(
      :plan_code,
      :action_name,
      :price)
      SENSITIVE = []
      include Aws::Structure
    end

    # A redirect to the hosted pricing page for the buyer to select a plan.
    #
    # @!attribute [rw] pricing_url
    #   A hosted pricing page URL that carries a session token or a
    #   single-use link in its fragment. The link works once, until
    #   expiresAt or the end of the session if sooner.
    #   @return [String]
    #
    # @!attribute [rw] session_token
    #   The checkout session token carried in the fragment of pricingUrl.
    #   Absent when pricingUrl carries a single-use link instead.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time when the single-use link in `pricingUrl` expires, 10
    #   minutes after it was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PlanSelectionRedirect AWS API Documentation
    #
    class PlanSelectionRedirect < Struct.new(
      :pricing_url,
      :session_token,
      :expires_at)
      SENSITIVE = [:pricing_url, :session_token]
      include Aws::Structure
    end

    # A monetary amount in a single currency.
    #
    # @!attribute [rw] currency_code
    #   The ISO 4217 currency code (three uppercase letters, for example,
    #   "USD").
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   An arbitrary-precision decimal represented as a string (for example,
    #   "9.99").
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/Price AWS API Documentation
    #
    class Price < Struct.new(
      :currency_code,
      :amount)
      SENSITIVE = []
      include Aws::Structure
    end

    # Lowest and highest price in a range.
    #
    # @!attribute [rw] low
    #   The lowest price in the range.
    #   @return [Types::Price]
    #
    # @!attribute [rw] high
    #   The highest price in the range.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PriceRange AWS API Documentation
    #
    class PriceRange < Struct.new(
      :low,
      :high)
      SENSITIVE = []
      include Aws::Structure
    end

    # How the recommendation compares with other pricing models.
    #
    # @!attribute [rw] model_comparison
    #   Modeled outcome of each pricing model compared, under the same
    #   modeled demand.
    #   @return [Array<Types::ModelComparison>]
    #
    # @!attribute [rw] pricing_model_caveats
    #   Caveats on the comparison of pricing models by modeled profit. Empty
    #   when none applies or none was checked (see `PricingModelCaveat`).
    #   @return [Array<String>]
    #
    # @!attribute [rw] friction_alternative
    #   The pricing model the comparison would pick if every pricing model
    #   lost the same share of buyers at checkout. Present when
    #   `pricingModelCaveats` has CHECKOUT\_DROP\_OFF.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PricingAnalysis AWS API Documentation
    #
    class PricingAnalysis < Struct.new(
      :model_comparison,
      :pricing_model_caveats,
      :friction_alternative)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for PublishDraft. This operation carries no scope selector:
    # publishing is a lifecycle transition on the live app. The sandbox
    # always runs the app's draft and is never published to directly, so
    # publish always addresses the live app.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PublishDraftRequest AWS API Documentation
    #
    class PublishDraftRequest < Struct.new(
      :app_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for PublishDraft.
    #
    # @!attribute [rw] app
    #   The app after publish. The published draft is now live.
    #   @return [Types::App]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PublishDraftResponse AWS API Documentation
    #
    class PublishDraftResponse < Struct.new(
      :app)
      SENSITIVE = []
      include Aws::Structure
    end

    # The developer's current or intended monthly price.
    #
    # @!attribute [rw] currency_code
    #   The currency of the price. USD only: another currencyCode is
    #   rejected.
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The price amount.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PublishedPrice AWS API Documentation
    #
    class PublishedPrice < Struct.new(
      :currency_code,
      :amount)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for PutAwsServiceEvent.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request, but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   An opaque identifier that you assign to an end user. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] service
    #   The AWS service name that emitted the usage event.
    #   @return [String]
    #
    # @!attribute [rw] operation
    #   The AWS operation (API action) that produced the usage event.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   A non-negative decimal quantity represented as a string (for
    #   example, "1500" or "12.5").
    #   @return [String]
    #
    # @!attribute [rw] timestamp
    #   The time the event occurred, as an ISO-8601 date-time in UTC (for
    #   example, "2026-07-26T15:04:05Z").
    #   @return [Time]
    #
    # @!attribute [rw] aws_region
    #   The AWS Region in which the event occurred.
    #   @return [String]
    #
    # @!attribute [rw] properties
    #   The key/value properties carried on a usage event. Property values
    #   can be referenced by metric filters and grouping.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] scope
    #   The environment of the app that this operation applies to. Specify
    #   live to use the live app, or sandbox to use the app's isolated test
    #   environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutAwsServiceEventRequest AWS API Documentation
    #
    class PutAwsServiceEventRequest < Struct.new(
      :app_id,
      :client_token,
      :user_id,
      :service,
      :operation,
      :quantity,
      :timestamp,
      :aws_region,
      :properties,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for PutAwsServiceEvent.
    #
    # @!attribute [rw] event_id
    #   The ID assigned to the recorded event.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The processing status of the accepted event.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutAwsServiceEventResponse AWS API Documentation
    #
    class PutAwsServiceEventResponse < Struct.new(
      :event_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The end user these charges bill.
    #   @return [String]
    #
    # @!attribute [rw] charges
    #   The custom charges to add to this user's next invoice. Stored at
    #   the submitted grain; the service never splits a charge. Accepted
    #   all-or-nothing.
    #   @return [Array<Types::CustomCharge>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutCustomChargesRequest AWS API Documentation
    #
    class PutCustomChargesRequest < Struct.new(
      :app_id,
      :user_id,
      :charges,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] billing_period_start_at
    #   The billing period the service assigned these charges to, resolved
    #   from the user's current subscription. The caller supplies no
    #   window; this reports where the charges landed.
    #   @return [Time]
    #
    # @!attribute [rw] billing_period_end_at
    #   End of the assigned billing period.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutCustomChargesResponse AWS API Documentation
    #
    class PutCustomChargesResponse < Struct.new(
      :billing_period_start_at,
      :billing_period_end_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for PutEvent.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the event belongs to.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The ID of the end user the event is attributed to. Do not include
    #   personally identifiable or otherwise sensitive data in this value.
    #   @return [String]
    #
    # @!attribute [rw] event_type
    #   The event type. Correlates with the event type of the metrics that
    #   aggregate it.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   The amount of usage the event represents, as a non-negative decimal
    #   string (for example, "1" or "12.5").
    #   @return [String]
    #
    # @!attribute [rw] timestamp
    #   The time the event occurred.
    #   @return [Time]
    #
    # @!attribute [rw] properties
    #   The key/value properties carried on the event, usable in metric
    #   filters and grouping. When a metric sums or takes the max of a
    #   property, that property's value must be a plain non-negative
    #   decimal (up to 15 digits before the point and 6 after; no sign,
    #   exponent, spaces, or commas, for example "1200" or "12.5"), and
    #   events that break this are rejected.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] scope
    #   The environment of the app that this operation applies to: the live
    #   app or the app's isolated sandbox test environment.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutEventRequest AWS API Documentation
    #
    class PutEventRequest < Struct.new(
      :app_id,
      :client_token,
      :user_id,
      :event_type,
      :quantity,
      :timestamp,
      :properties,
      :scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for PutEvent.
    #
    # @!attribute [rw] event_id
    #   The server-assigned identifier for the recorded event.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the recorded event.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutEventResponse AWS API Documentation
    #
    class PutEventResponse < Struct.new(
      :event_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for PutThirdPartyCost. This operation carries no scope selector:
    # it always addresses the live app. Third-party cost is app-level
    # configuration and is not scoped to the sandbox.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the cost belongs to.
    #   @return [String]
    #
    # @!attribute [rw] cost_id
    #   The ID of the cost. Omit it to create a new cost, or supply an
    #   existing cost ID to update that cost in place.
    #   @return [String]
    #
    # @!attribute [rw] label
    #   A human-readable label for the cost (for example, "Anthropic API").
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   A flat monthly amount as a decimal string (for example, "12.50").
    #   @return [String]
    #
    # @!attribute [rw] frequency
    #   How often the cost recurs. MONTHLY is the only value today.
    #   @return [String]
    #
    # @!attribute [rw] currency
    #   The currency of the amount. Defaults to USD when omitted (USD is the
    #   only supported currency).
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A free-form description of the cost.
    #   @return [String]
    #
    # @!attribute [rw] effective_from
    #   First month (YYYY-MM) the cost applies in. Absent means the cost has
    #   no start month.
    #   @return [String]
    #
    # @!attribute [rw] effective_to
    #   Last month (YYYY-MM) the cost applies in. Absent means the cost has
    #   no end month. When both are present, effectiveFrom must not be after
    #   effectiveTo.
    #   @return [String]
    #
    # @!attribute [rw] client_token
    #   AWS App Monetization does not use this value for this operation. To
    #   retry without creating a duplicate cost, pass the `costId` returned
    #   by the first call.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutThirdPartyCostRequest AWS API Documentation
    #
    class PutThirdPartyCostRequest < Struct.new(
      :app_id,
      :cost_id,
      :label,
      :amount,
      :frequency,
      :currency,
      :description,
      :effective_from,
      :effective_to,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for PutThirdPartyCost.
    #
    # @!attribute [rw] item
    #   The third-party cost that was created or updated.
    #   @return [Types::ThirdPartyCostItem]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/PutThirdPartyCostResponse AWS API Documentation
    #
    class PutThirdPartyCostResponse < Struct.new(
      :item)
      SENSITIVE = []
      include Aws::Structure
    end

    # A one-time pack of units of one action.
    #
    # @!attribute [rw] name
    #   Pack name shown to buyers.
    #   @return [String]
    #
    # @!attribute [rw] action_name
    #   An action's key within the recommendation, used in `plans`,
    #   `unitPrices` and `creditPacks`: a `name` in the request's
    #   `actions`. The developer maps it to the app's metric.
    #   @return [String]
    #
    # @!attribute [rw] quantity
    #   Units in the pack.
    #   @return [Integer]
    #
    # @!attribute [rw] price
    #   The pack price.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RecommendedCreditPack AWS API Documentation
    #
    class RecommendedCreditPack < Struct.new(
      :name,
      :action_name,
      :quantity,
      :price)
      SENSITIVE = []
      include Aws::Structure
    end

    # One recommended plan.
    #
    # @!attribute [rw] plan_code
    #   This plan's key within the recommendation, for example `pro`. The
    #   request's `planOptions.planPrices`, and this plan's
    #   `upgradePlanCodes` and `downgradePlanCodes`, refer to plans by it.
    #   It is not a PlanId: CreatePlan assigns the PlanId when the plan is
    #   created.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   Plan name shown to buyers, for example `Pro` or `Annual`.
    #   @return [String]
    #
    # @!attribute [rw] billing_cycle
    #   How often the plan bills, as in CreatePlan's
    #   `definition.billingCycle`.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   Subscription price per billing cycle.
    #   @return [Types::Price]
    #
    # @!attribute [rw] included_quotas
    #   Units included per action, with what happens past them.
    #   @return [Array<Types::RecommendedQuota>]
    #
    # @!attribute [rw] upgrade_plan_codes
    #   Plan codes a subscriber can upgrade to, cheapest first.
    #   @return [Array<String>]
    #
    # @!attribute [rw] downgrade_plan_codes
    #   Plan codes a subscriber can downgrade to, cheapest first.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RecommendedPlan AWS API Documentation
    #
    class RecommendedPlan < Struct.new(
      :plan_code,
      :name,
      :billing_cycle,
      :price,
      :included_quotas,
      :upgrade_plan_codes,
      :downgrade_plan_codes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Included units of one action in a plan.
    #
    # @!attribute [rw] action_name
    #   An action's key within the recommendation, used in `plans`,
    #   `unitPrices` and `creditPacks`: a `name` in the request's
    #   `actions`. The developer maps it to the app's metric.
    #   @return [String]
    #
    # @!attribute [rw] included_quantity
    #   The number of units included.
    #   @return [Integer]
    #
    # @!attribute [rw] overage_policy
    #   What happens to usage past the included units.
    #   @return [String]
    #
    # @!attribute [rw] overage_price
    #   Price per unit past the included quantity. With
    #   APPLY\_FIXED\_OVERAGE only. Overage is not capped.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RecommendedQuota AWS API Documentation
    #
    class RecommendedQuota < Struct.new(
      :action_name,
      :included_quantity,
      :overage_policy,
      :overage_price)
      SENSITIVE = []
      include Aws::Structure
    end

    # Where the inputs came from, and notes on them. None of these members
    # changes a price, plan, verdict or confidence label; they only label
    # and word the inputs in `summary` and `details`.
    #
    # @!attribute [rw] non_aws_costs_note
    #   The developer's note on non-AWS costs. Absent: the rendered text
    #   says none were found (and names any `costs.unknown` items).
    #   @return [String]
    #
    # @!attribute [rw] value_basis
    #   How the value figures (`minutesSaved`, `moneySaved` or
    #   `valuePerUse`, and `valueShare`) were worked out, for example
    #   "drafting a reply by hand takes about 10 minutes". Shown on the
    #   Value row of `summary`, and with the value inputs in `details`.
    #   Absent: not shown.
    #   @return [String]
    #
    # @!attribute [rw] expected_users_basis
    #   Where `market.expectedUsers` came from. Absent: the rendered text
    #   labels it a rough guess from the app's category.
    #   @return [String]
    #
    # @!attribute [rw] usage_sources
    #   Whether each action's `typicalMonthlyUsage` is an estimate or was
    #   measured on a deployed app (the last 30 days' average per active
    #   user), by action name. Absent for an action: ESTIMATE.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] customer_type_descriptions
    #   One line on who each customer type is, by `market.customerTypes`
    #   name. Absent for a type: only its name is shown.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RequestContext AWS API Documentation
    #
    class RequestContext < Struct.new(
      :non_aws_costs_note,
      :value_basis,
      :expected_users_basis,
      :usage_sources,
      :customer_type_descriptions)
      SENSITIVE = [:non_aws_costs_note, :value_basis, :expected_users_basis, :customer_type_descriptions]
      include Aws::Structure
    end

    # The referenced resource does not exist.
    #
    # @!attribute [rw] message
    #   Human-readable description of the missing resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Identifier of the resource that was not found.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Type of the resource that was not found (for example, "App" or
    #   "Plan").
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message,
      :resource_id,
      :resource_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # A revenue breakdown for a single value of the groupBy dimension.
    #
    # @!attribute [rw] key
    #   The value of the groupBy dimension for this row.
    #   @return [String]
    #
    # @!attribute [rw] users
    #   The number of users attributed to this group.
    #   @return [Integer]
    #
    # @!attribute [rw] subscription_revenue
    #   The subscription revenue for this group.
    #   @return [String]
    #
    # @!attribute [rw] usage_revenue
    #   The usage-based revenue for this group.
    #   @return [String]
    #
    # @!attribute [rw] total_revenue
    #   The total revenue for this group.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RevenueGroup AWS API Documentation
    #
    class RevenueGroup < Struct.new(
      :key,
      :users,
      :subscription_revenue,
      :usage_revenue,
      :total_revenue)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request's revision does not match the resource's current
    # revision. Retry with the current revision.
    #
    # @!attribute [rw] message
    #   Human-readable description of the revision conflict.
    #   @return [String]
    #
    # @!attribute [rw] current_revision
    #   Current revision, so the client can retry without a separate read.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/RevisionConflictException AWS API Documentation
    #
    class RevisionConflictException < Struct.new(
      :message,
      :current_revision)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request would cause a service quota to be exceeded.
    #
    # @!attribute [rw] message
    #   Human-readable description of the exceeded quota.
    #   @return [String]
    #
    # @!attribute [rw] resource_id
    #   Identifier of the resource affected.
    #   @return [String]
    #
    # @!attribute [rw] resource_type
    #   Type of the resource affected.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Service Quotas identifier for the originating service.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   Service Quotas identifier for the exceeded quota.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message,
      :resource_id,
      :resource_type,
      :service_code,
      :quota_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # The service is temporarily unavailable. Retry the request after the
    # time in retryAfterSeconds.
    #
    # @!attribute [rw] message
    #   Human-readable description of the service-unavailable condition.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Advice to clients on when the call can be safely retried.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ServiceUnavailableException AWS API Documentation
    #
    class ServiceUnavailableException < Struct.new(
      :message,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # A user's subscription to a plan for an app.
    #
    # @!attribute [rw] app_id
    #   The ID of the app that the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The opaque end-user identifier that the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The ID of the plan that the user is subscribed to.
    #   @return [String]
    #
    # @!attribute [rw] effective_at
    #   The time when the subscription took effect.
    #   @return [Time]
    #
    # @!attribute [rw] billing_anchor_date
    #   The fixed reference instant the recurring billing cycle is measured
    #   from. It is set when the subscription first takes effect and stays
    #   fixed as periods roll forward, so it is normally an older date than
    #   the current period — not the start of the current period. For the
    #   end of the current cycle, use `currentPeriodEndsAt` on
    #   GetSubscriptionResponse (derived from this anchor and the billing
    #   cycle) rather than this value.
    #   @return [Time]
    #
    # @!attribute [rw] billing_cycle
    #   The billing cycle of the subscription, such as monthly or annual.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/Subscription AWS API Documentation
    #
    class Subscription < Struct.new(
      :app_id,
      :user_id,
      :plan_id,
      :effective_at,
      :billing_anchor_date,
      :billing_cycle)
      SENSITIVE = []
      include Aws::Structure
    end

    # A no-payment plan change and when it takes effect.
    #
    # @!attribute [rw] effective_at
    #   The instant the change takes effect: a future period boundary for a
    #   scheduled downgrade, or now for a change applied immediately or a
    #   no-op.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/SubscriptionChange AWS API Documentation
    #
    class SubscriptionChange < Struct.new(
      :effective_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A subscriber count for a single value of the groupBy dimension.
    #
    # @!attribute [rw] key
    #   The value of the groupBy dimension for this row.
    #   @return [String]
    #
    # @!attribute [rw] count
    #   The number of subscribers in this group.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/SubscriptionGroup AWS API Documentation
    #
    class SubscriptionGroup < Struct.new(
      :key,
      :count)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of a user's subscription to a plan for an app, read from
    # the user's latest subscription record. While a change is scheduled,
    # planId, effectiveAt and billingCycle describe the scheduled change.
    # Call GetSubscription for the subscription in effect.
    #
    # @!attribute [rw] app_id
    #   The ID of the app that the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] user_id
    #   The opaque end-user identifier that the subscription belongs to.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The ID of the plan on the user's latest subscription record. If a
    #   plan change is scheduled, this is the plan the subscription moves
    #   to; if a cancellation is scheduled or has taken effect, it is
    #   absent. Call GetSubscription for the plan in effect.
    #   @return [String]
    #
    # @!attribute [rw] effective_at
    #   The time when the subscription took effect.
    #   @return [Time]
    #
    # @!attribute [rw] billing_anchor_date
    #   The fixed reference instant the recurring billing cycle is measured
    #   from. It is set when the subscription first takes effect and stays
    #   fixed as periods roll forward, so it is normally an older date than
    #   the current period — not the start of the current period. The
    #   resolved current-period end (`currentPeriodEndsAt`) is available on
    #   GetSubscription for a single user; this summary carries only the
    #   anchor.
    #   @return [Time]
    #
    # @!attribute [rw] billing_cycle
    #   The billing cycle of the subscription, such as monthly or annual.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/SubscriptionSummary AWS API Documentation
    #
    class SubscriptionSummary < Struct.new(
      :app_id,
      :user_id,
      :plan_id,
      :effective_at,
      :billing_anchor_date,
      :billing_cycle)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for TagResource.
    #
    # @!attribute [rw] resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price to
    #   tag.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   Tags to add. A tag whose key already exists on the resource has its
    #   value overwritten.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for TagResource.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # A jurisdiction where the seller is registered to collect tax.
    #
    # @!attribute [rw] country_code
    #   The ISO 3166-1 alpha-2 country code.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state or province code (for example, "NY" or "CA"). Required for
    #   US and CA.
    #   @return [String]
    #
    # @!attribute [rw] collection_type
    #   The country-specific collection type (for example,
    #   "state\_sales\_tax", "standard", or "simplified").
    #   @return [String]
    #
    # @!attribute [rw] registration_type
    #   Which tax this registration is for, or which entity identifier it
    #   carries (for example SALES\_USE for a US state, VAT or GST
    #   elsewhere, FEDERAL\_EIN for a US employer identification number).
    #   Optional.
    #   @return [String]
    #
    # @!attribute [rw] registration_id
    #   The tax ID issued for this registration (permit number or tax
    #   registration number). Optional.
    #   @return [String]
    #
    # @!attribute [rw] locality
    #   Jurisdiction below the state, as a code rather than a name: a FIPS
    #   code in the US, an IBGE code in Brazil. Requires state. Optional.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TaxRegistration AWS API Documentation
    #
    class TaxRegistration < Struct.new(
      :country_code,
      :state,
      :collection_type,
      :registration_type,
      :registration_id,
      :locality)
      SENSITIVE = [:state, :registration_id]
      include Aws::Structure
    end

    # A seller-declared, non-AWS recurring cost for an app. A flat monthly
    # charge that stands until the developer updates or removes it (no
    # proration, no usage scaling).
    #
    # @!attribute [rw] app_id
    #   The ID of the app the cost belongs to.
    #   @return [String]
    #
    # @!attribute [rw] cost_id
    #   The ID of the cost.
    #   @return [String]
    #
    # @!attribute [rw] label
    #   A human-readable label for the cost (for example, "Anthropic API").
    #   @return [String]
    #
    # @!attribute [rw] amount
    #   The flat monthly amount as a decimal string (for example, "12.50").
    #   @return [String]
    #
    # @!attribute [rw] frequency
    #   How often the cost recurs. MONTHLY is the only value today.
    #   @return [String]
    #
    # @!attribute [rw] currency
    #   The currency of the amount. USD is the only supported currency.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A free-form description of the cost.
    #   @return [String]
    #
    # @!attribute [rw] effective_from
    #   First month (YYYY-MM) the cost applies in. Absent means the cost has
    #   no start month.
    #   @return [String]
    #
    # @!attribute [rw] effective_to
    #   Last month (YYYY-MM) the cost applies in. Absent means the cost has
    #   no end month.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time the cost was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time the cost was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ThirdPartyCostItem AWS API Documentation
    #
    class ThirdPartyCostItem < Struct.new(
      :app_id,
      :cost_id,
      :label,
      :amount,
      :frequency,
      :currency,
      :description,
      :effective_from,
      :effective_to,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied due to request throttling.
    #
    # @!attribute [rw] message
    #   Human-readable description of the throttling condition.
    #   @return [String]
    #
    # @!attribute [rw] service_code
    #   Service Quotas identifier for the originating service.
    #   @return [String]
    #
    # @!attribute [rw] quota_code
    #   Service Quotas identifier for the throttled quota.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Advice to clients on when the call can be safely retried.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :service_code,
      :quota_code,
      :retry_after_seconds)
      SENSITIVE = []
      include Aws::Structure
    end

    # One band of a tiered price or overage schedule: a unit range and the
    # per-unit price that applies within it.
    #
    # @!attribute [rw] first_unit
    #   The first unit covered by this band.
    #   @return [Integer]
    #
    # @!attribute [rw] last_unit
    #   The last unit covered by this band. Absent on the final, unbounded
    #   band.
    #   @return [Integer]
    #
    # @!attribute [rw] unit_price
    #   The per-unit price charged within this band.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TierBand AWS API Documentation
    #
    class TierBand < Struct.new(
      :first_unit,
      :last_unit,
      :unit_price)
      SENSITIVE = []
      include Aws::Structure
    end

    # A tiered overage schedule: how usage beyond a plan's included
    # allowance is priced across bands.
    #
    # @!attribute [rw] semantics
    #   Whether the bands price graduated (each band's units at its own
    #   rate, summed) or volume (all charged units at the rate of the band
    #   reached).
    #   @return [String]
    #
    # @!attribute [rw] tiers
    #   The ordered price bands, from lowest units to highest.
    #   @return [Array<Types::TierBand>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TieredOverage AWS API Documentation
    #
    class TieredOverage < Struct.new(
      :semantics,
      :tiers)
      SENSITIVE = []
      include Aws::Structure
    end

    # A tiered price schedule, selected by the `tiered` arm of
    # `AppQuotaConfig`. Bands count charged units past the free allowance,
    # as TieredOverage bands do. Unlike TieredOverage, which is an overage
    # policy on a flat grant, this is the metric's price model, and its
    # free allowance (includedQuantity) is set separately and may be 0
    # (tier-priced from the first unit). GRADUATED prices the units within
    # each band at that band's rate and sums; VOLUME prices every charged
    # unit at the rate of the highest band reached.
    #
    # @!attribute [rw] semantics
    #   Whether the bands price graduated (each band's units at its own
    #   rate, summed) or volume (all charged units at the rate of the band
    #   reached).
    #   @return [String]
    #
    # @!attribute [rw] tiers
    #   The ordered price bands, from lowest units to highest. Uses the same
    #   TierBand shape (firstUnit/lastUnit/unitPrice) as tiered overage
    #   bands.
    #   @return [Array<Types::TierBand>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/TieredPrice AWS API Documentation
    #
    class TieredPrice < Struct.new(
      :semantics,
      :tiers)
      SENSITIVE = []
      include Aws::Structure
    end

    # Price per use of one action.
    #
    # @!attribute [rw] action_name
    #   An action's key within the recommendation, used in `plans`,
    #   `unitPrices` and `creditPacks`: a `name` in the request's
    #   `actions`. The developer maps it to the app's metric.
    #   @return [String]
    #
    # @!attribute [rw] price
    #   The price per use.
    #   @return [Types::Price]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UnitPrice AWS API Documentation
    #
    class UnitPrice < Struct.new(
      :action_name,
      :price)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for UntagResource.
    #
    # @!attribute [rw] resource_arn
    #   ARN of the app, pricing plan, billing metric or one-time price to
    #   remove tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   Keys of the tags to remove. A key that is not on the resource is
    #   ignored.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for UntagResource.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # Updates mutable fields on a payment registration. All top-level fields
    # are optional — omitting a field leaves the existing value unchanged.
    # Supplying a sub-structure (for example, developerAddress) replaces it
    # entirely. Status is immutable via this operation. For an app bound to
    # a payment registration the edit applies to that registration and
    # therefore to every app bound to it. With paymentRegistrationId the
    # call instead binds the app to that registration, or rebinds it from
    # another one, and carries no legal details.
    #
    # @!attribute [rw] app_id
    #   The ID of the app whose payment registration is updated.
    #   @return [String]
    #
    # @!attribute [rw] payment_registration_id
    #   Binds the app to this payment registration, owned by the caller, or
    #   rebinds it from another one. Cannot be combined with legal-detail or
    #   contact members. Naming the registration the app already holds
    #   succeeds without a write.
    #   @return [String]
    #
    # @!attribute [rw] legal_name
    #   Your registered legal name.
    #   @return [String]
    #
    # @!attribute [rw] developer_address
    #   Your business address.
    #   @return [Types::DeveloperAddress]
    #
    # @!attribute [rw] tax_registration_number
    #   Your tax registration number (for example, VAT, GST, or EIN).
    #   @return [String]
    #
    # @!attribute [rw] email
    #   Your primary contact email for this registration, distinct from
    #   supportEmail (the address shown to customers).
    #   @return [String]
    #
    # @!attribute [rw] support_email
    #   Your support email address, displayed in the invoice footer.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   Customer-facing name (doing-business-as) shown to buyers on
    #   invoices, distinct from legalName.
    #   @return [String]
    #
    # @!attribute [rw] support_phone
    #   Customer-facing support phone number shown to buyers on invoices.
    #   @return [String]
    #
    # @!attribute [rw] invoice_logo
    #   Logo printed on the seller's invoices: raw PNG or JPEG bytes, up to
    #   100 KiB. The image type is detected from the bytes. Write-only: the
    #   logo is not returned by GetAppPaymentRegistration.
    #   @return [String]
    #
    # @!attribute [rw] tax_registrations
    #   The jurisdictions where the seller is registered to collect tax.
    #   @return [Array<Types::TaxRegistration>]
    #
    # @!attribute [rw] scope
    #   Required. The environment: live or sandbox.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateAppPaymentRegistrationRequest AWS API Documentation
    #
    class UpdateAppPaymentRegistrationRequest < Struct.new(
      :app_id,
      :payment_registration_id,
      :legal_name,
      :developer_address,
      :tax_registration_number,
      :email,
      :support_email,
      :display_name,
      :support_phone,
      :invoice_logo,
      :tax_registrations,
      :scope)
      SENSITIVE = [:legal_name, :tax_registration_number, :email, :support_email, :display_name, :support_phone, :invoice_logo]
      include Aws::Structure
    end

    # Output for UpdateAppPaymentRegistration.
    #
    # @!attribute [rw] app_payment_registration
    #   The app's updated payment registration.
    #   @return [Types::AppPaymentRegistration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateAppPaymentRegistrationResponse AWS API Documentation
    #
    class UpdateAppPaymentRegistrationResponse < Struct.new(
      :app_payment_registration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for UpdateApp.
    #
    # @!attribute [rw] app_id
    #   The ID of the app to update. You can identify the app by either its
    #   ID or its Amazon Resource Name (ARN). If you provide both, they must
    #   refer to the same app.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A human-readable display name for the app.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   The new description. An empty string clears it; omitting the member
    #   keeps the current one.
    #   @return [String]
    #
    # @!attribute [rw] identifier
    #   The Amazon Resource Name (ARN) of the app. You can identify the app
    #   by either its ID or its ARN. If you provide both, they must refer to
    #   the same app. A sandbox ARN names the app's sandbox; if you also
    #   send scope, the two must name the same environment.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   The environment to act on: live or sandbox. Optional. You can name
    #   the environment with this member, with a sandbox resource ARN, or
    #   both; if you send both they must name the same environment, or the
    #   request is rejected.
    #   @return [String]
    #
    # @!attribute [rw] cost_tracking
    #   Optional cost-tracking configuration: the IAM role AWS App
    #   Monetization uses to track this app's AWS costs. Passing a role
    #   also requires permission for iam:PassRole on it. You can send it
    #   with or without a new name or description.
    #   @return [Types::CostTrackingConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateAppRequest AWS API Documentation
    #
    class UpdateAppRequest < Struct.new(
      :app_id,
      :name,
      :description,
      :identifier,
      :scope,
      :cost_tracking)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for UpdateApp.
    #
    # @!attribute [rw] app
    #   The updated app.
    #   @return [Types::App]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateAppResponse AWS API Documentation
    #
    class UpdateAppResponse < Struct.new(
      :app)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for UpdateMetric. This operation carries no scope selector:
    # metric authoring always addresses the live app. The sandbox always
    # runs the live app's draft, so its metrics are read-only through this
    # API. Read them with GetMetric or ListMetrics using scope=sandbox or
    # stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] metric_id
    #   The ID of the metric to update.
    #   @return [String]
    #
    # @!attribute [rw] name
    #   A human-readable display name for the metric.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of what the metric measures.
    #   @return [String]
    #
    # @!attribute [rw] event_type
    #   The event type this metric aggregates.
    #   @return [String]
    #
    # @!attribute [rw] unit_name
    #   The unit of measure for the metric (for example, "requests"), in
    #   lowercase snake\_case.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The aggregation definition: filters, aggregation function, grouping,
    #   and period.
    #   @return [Types::MetricDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateMetricRequest AWS API Documentation
    #
    class UpdateMetricRequest < Struct.new(
      :app_id,
      :metric_id,
      :name,
      :description,
      :event_type,
      :unit_name,
      :definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for UpdateMetric.
    #
    # @!attribute [rw] metric
    #   The updated metric.
    #   @return [Types::Metric]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateMetricResponse AWS API Documentation
    #
    class UpdateMetricResponse < Struct.new(
      :metric)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for UpdateOneTimePrice.
    #
    # @!attribute [rw] app_id
    #   The ID of the app the one-time price belongs to.
    #   @return [String]
    #
    # @!attribute [rw] one_time_price_id
    #   The ID of the one-time price to update.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The new definition to apply to the one-time price, including its
    #   display name, price, metric, and credited capacity.
    #   @return [Types::OneTimePriceDefinition]
    #
    # @!attribute [rw] client_token
    #   A unique, case-sensitive identifier to ensure that the operation
    #   completes no more than one time. If this token matches a previous
    #   request, the service ignores the request but does not return an
    #   error.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateOneTimePriceRequest AWS API Documentation
    #
    class UpdateOneTimePriceRequest < Struct.new(
      :app_id,
      :one_time_price_id,
      :definition,
      :client_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for UpdateOneTimePrice.
    #
    # @!attribute [rw] one_time_price
    #   The updated one-time price.
    #   @return [Types::OneTimePrice]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdateOneTimePriceResponse AWS API Documentation
    #
    class UpdateOneTimePriceResponse < Struct.new(
      :one_time_price)
      SENSITIVE = []
      include Aws::Structure
    end

    # Input for UpdatePlan. This operation carries no scope selector: plan
    # authoring always addresses the live app. The sandbox always runs the
    # live app's draft, so its plans are read-only through this API. Read
    # them with GetPlan or ListPlans using scope=sandbox or stage=DRAFT.
    #
    # @!attribute [rw] app_id
    #   The ID of the app.
    #   @return [String]
    #
    # @!attribute [rw] plan_id
    #   The identifier of the plan. AWS App Monetization generates this
    #   value when you create the plan. It is unique within the app and is
    #   never reused. Treat it as opaque.
    #   @return [String]
    #
    # @!attribute [rw] definition
    #   The plan's updated pricing and packaging definition.
    #   @return [Types::PlanDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdatePlanRequest AWS API Documentation
    #
    class UpdatePlanRequest < Struct.new(
      :app_id,
      :plan_id,
      :definition)
      SENSITIVE = []
      include Aws::Structure
    end

    # Output for UpdatePlan.
    #
    # @!attribute [rw] plan
    #   The updated plan.
    #   @return [Types::Plan]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UpdatePlanResponse AWS API Documentation
    #
    class UpdatePlanResponse < Struct.new(
      :plan)
      SENSITIVE = []
      include Aws::Structure
    end

    # A usage total for a single value of the groupBy dimension.
    #
    # @!attribute [rw] key
    #   The value of the groupBy dimension for this row.
    #   @return [String]
    #
    # @!attribute [rw] metric_name
    #   The name of the metric, when the summary is grouped by metric.
    #   @return [String]
    #
    # @!attribute [rw] usage
    #   The number of usage events in this group.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/UsageGroup AWS API Documentation
    #
    class UsageGroup < Struct.new(
      :key,
      :metric_name,
      :usage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request failed input validation.
    #
    # @!attribute [rw] message
    #   Human-readable description of what failed validation.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Machine-readable reason the request failed validation, so callers
    #   act without parsing the message.
    #   @return [String]
    #
    # @!attribute [rw] field_list
    #   The specific input fields that failed validation, when applicable.
    #   @return [Array<Types::ValidationExceptionField>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :field_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # An input field that failed validation, with the reason it failed.
    #
    # @!attribute [rw] name
    #   The name of the input field that failed validation.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A human-readable description of why the field failed validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appmonetization-2022-07-26/ValidationExceptionField AWS API Documentation
    #
    class ValidationExceptionField < Struct.new(
      :name,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

