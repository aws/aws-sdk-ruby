# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::AppConfigCloudExtension
  module Types

    # Access was denied. The reason says whether AWS Cloud Extensions
    # couldn't authenticate the caller, or a service the Extension calls
    # denied it.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why access was denied.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # No usable answer came back: from the service AWS Cloud Extensions
    # retrieves its profile from, from the Extension, or from a service the
    # Extension calls. The reason says what to do, such as fixing the
    # profile or role, checking the Extension's settings, or using an
    # earlier version of the Extension.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why no usable answer came back, and so what to fix.
    #   @return [String]
    #
    # @!attribute [rw] extension
    #   The Extension the request is for, when the reason concerns one.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The Extension's version, when the reason concerns one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/BadGatewayException AWS API Documentation
    #
    class BadGatewayException < Struct.new(
      :message,
      :reason,
      :extension,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # The constraint a value failed, named for the Smithy trait or rule that
    # declares it, with what it allows.
    #
    # @!attribute [rw] required
    #   The member is @required and missing. Always true when set.
    #   @return [Boolean]
    #
    # @!attribute [rw] type
    #   The value is not the member's type.
    #   @return [Types::TypeConstraint]
    #
    # @!attribute [rw] length
    #   The value's length is outside @length.
    #   @return [Types::LengthConstraint]
    #
    # @!attribute [rw] range
    #   The value is outside @range.
    #   @return [Types::RangeConstraint]
    #
    # @!attribute [rw] pattern
    #   The value doesn't match @pattern.
    #   @return [Types::PatternConstraint]
    #
    # @!attribute [rw] enum
    #   The value is not one of the enum's values.
    #   @return [Types::EnumConstraint]
    #
    # @!attribute [rw] union
    #   The union sets no member or more than one. Always true when set.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/Constraint AWS API Documentation
    #
    class Constraint < Struct.new(
      :required,
      :type,
      :length,
      :range,
      :pattern,
      :enum,
      :union,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Required < Constraint; end
      class Type < Constraint; end
      class Length < Constraint; end
      class Range < Constraint; end
      class Pattern < Constraint; end
      class Enum < Constraint; end
      class Union < Constraint; end
      class Unknown < Constraint; end
    end

    # The value is not one of the allowed values.
    #
    # @!attribute [rw] allowed
    #   The values allowed.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/EnumConstraint AWS API Documentation
    #
    class EnumConstraint < Struct.new(
      :allowed)
      SENSITIVE = []
      include Aws::Structure
    end

    # A member whose value failed one of its constraints.
    #
    # @!attribute [rw] field
    #   The member's path from the input: a.b for a nested member, a\[0\]
    #   for a list element, a\[key\] for a map value.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value as sent. It is omitted for a missing member, a length or
    #   union failure, and a @sensitive member.
    #   @return [String]
    #
    # @!attribute [rw] constraint
    #   The constraint the value failed.
    #   @return [Types::Constraint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/FieldConstraint AWS API Documentation
    #
    class FieldConstraint < Struct.new(
      :field,
      :value,
      :constraint)
      SENSITIVE = []
      include Aws::Structure
    end

    # A flag attribute value. Exactly one member is set, according to the
    # attribute's type.
    #
    # @note FlagAttributeValue is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of FlagAttributeValue corresponding to the set member.
    #
    # @!attribute [rw] string
    #   A string attribute value.
    #   @return [String]
    #
    # @!attribute [rw] number
    #   A number attribute value.
    #   @return [Float]
    #
    # @!attribute [rw] boolean
    #   A boolean attribute value.
    #   @return [Boolean]
    #
    # @!attribute [rw] string_list
    #   A list of strings attribute value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] number_list
    #   A list of numbers attribute value.
    #   @return [Array<Float>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/FlagAttributeValue AWS API Documentation
    #
    class FlagAttributeValue < Struct.new(
      :string,
      :number,
      :boolean,
      :string_list,
      :number_list,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class String < FlagAttributeValue; end
      class Number < FlagAttributeValue; end
      class Boolean < FlagAttributeValue; end
      class StringList < FlagAttributeValue; end
      class NumberList < FlagAttributeValue; end
      class Unknown < FlagAttributeValue; end
    end

    # The input of GetConfiguration.
    #
    # @!attribute [rw] application
    #   The name or ID of the AWS AppConfig application.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The name or ID of the AWS AppConfig environment the configuration is
    #   deployed to.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The name or ID of the AWS AppConfig configuration profile.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/GetConfigurationRequest AWS API Documentation
    #
    class GetConfigurationRequest < Struct.new(
      :application,
      :environment,
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of GetConfiguration.
    #
    # @!attribute [rw] content
    #   The deployed configuration's content. For a feature flag profile,
    #   the flags rendered as JSON without request context.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The content type of the deployed configuration, such as
    #   application/json.
    #   @return [String]
    #
    # @!attribute [rw] revision
    #   A value that changes whenever the served content changes. Compare it
    #   with an earlier value to detect a change.
    #   @return [String]
    #
    # @!attribute [rw] version_label
    #   The label of the deployed configuration version, present only when
    #   the version has a label.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/GetConfigurationResponse AWS API Documentation
    #
    class GetConfigurationResponse < Struct.new(
      :content,
      :content_type,
      :revision,
      :version_label)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input of GetFlag.
    #
    # @!attribute [rw] application
    #   The name or ID of the AWS AppConfig application.
    #   @return [String]
    #
    # @!attribute [rw] environment
    #   The name or ID of the AWS AppConfig environment the configuration is
    #   deployed to.
    #   @return [String]
    #
    # @!attribute [rw] configuration
    #   The name or ID of the feature flag configuration profile.
    #   @return [String]
    #
    # @!attribute [rw] flag
    #   The key of the flag to return.
    #   @return [String]
    #
    # @!attribute [rw] context
    #   The request context that the flag's variant rules are evaluated
    #   against.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/GetFlagRequest AWS API Documentation
    #
    class GetFlagRequest < Struct.new(
      :application,
      :environment,
      :configuration,
      :flag,
      :context)
      SENSITIVE = []
      include Aws::Structure
    end

    # The output of GetFlag.
    #
    # @!attribute [rw] enabled
    #   Whether the flag is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] variant
    #   The name of the variant the request context matched, absent when the
    #   flag has no variants.
    #   @return [String]
    #
    # @!attribute [rw] attributes
    #   The flag's attribute values, by attribute key, absent when the flag
    #   has none.
    #   @return [Hash<String,Types::FlagAttributeValue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/GetFlagResponse AWS API Documentation
    #
    class GetFlagResponse < Struct.new(
      :enabled,
      :variant,
      :attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # An unexpected internal error occurred. Retry the request.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value's length is outside the allowed range.
    #
    # @!attribute [rw] min
    #   The shortest length allowed.
    #   @return [Integer]
    #
    # @!attribute [rw] max
    #   The longest length allowed.
    #   @return [Integer]
    #
    # @!attribute [rw] tested
    #   The value's length.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/LengthConstraint AWS API Documentation
    #
    class LengthConstraint < Struct.new(
      :min,
      :max,
      :tested)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request is part of a chain of calls that loops back through AWS
    # Cloud Extensions.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/LoopDetectedException AWS API Documentation
    #
    class LoopDetectedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value doesn't match the required pattern.
    #
    # @!attribute [rw] pattern
    #   The pattern the value must match.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/PatternConstraint AWS API Documentation
    #
    class PatternConstraint < Struct.new(
      :pattern)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value is outside the allowed range.
    #
    # @!attribute [rw] min
    #   The smallest value allowed.
    #   @return [Float]
    #
    # @!attribute [rw] max
    #   The largest value allowed.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/RangeConstraint AWS API Documentation
    #
    class RangeConstraint < Struct.new(
      :min,
      :max)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request body is larger than AWS Cloud Extensions accepts.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/RequestEntityTooLargeException AWS API Documentation
    #
    class RequestEntityTooLargeException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request the Extension refused for a reason of its own, named by
    # problem.
    #
    # @!attribute [rw] problem
    #   An UPPER\_SNAKE code for what was wrong.
    #   @return [String]
    #
    # @!attribute [rw] item
    #   The member or item the problem concerns.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value the problem concerns.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/SemanticError AWS API Documentation
    #
    class SemanticError < Struct.new(
      :problem,
      :item,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # AWS Cloud Extensions can't serve the request now. Retry it.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the request can't be served now.
    #   @return [String]
    #
    # @!attribute [rw] extension
    #   The Extension the request is for, when the reason concerns one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/ServiceUnavailableException AWS API Documentation
    #
    class ServiceUnavailableException < Struct.new(
      :message,
      :reason,
      :extension)
      SENSITIVE = []
      include Aws::Structure
    end

    # The call was throttled. Retry after the time Retry-After gives, when
    # it is set. The reason says what throttled it.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   What throttled the call.
    #   @return [String]
    #
    # @!attribute [rw] retry_after_seconds
    #   Not set by AWS SDK clients: AWS Cloud Extensions sends the retry
    #   delay, in seconds, only in the Retry-After response header.
    #   @return [Integer]
    #
    # @!attribute [rw] extension
    #   The Extension the call is for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :reason,
      :retry_after_seconds,
      :extension)
      SENSITIVE = []
      include Aws::Structure
    end

    # The value is not of the member's type.
    #
    # @!attribute [rw] expected
    #   The Smithy type the value must have, such as integer or timestamp.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/TypeConstraint AWS API Documentation
    #
    class TypeConstraint < Struct.new(
      :expected)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Extension needs a newer version of AWS Cloud Extensions. Upgrade
    # it, or use an earlier version of the Extension.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   What needs the newer version.
    #   @return [String]
    #
    # @!attribute [rw] extension
    #   The Extension the request is for.
    #   @return [String]
    #
    # @!attribute [rw] version
    #   The Extension's version.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/UpgradeRequiredException AWS API Documentation
    #
    class UpgradeRequiredException < Struct.new(
      :message,
      :reason,
      :extension,
      :version)
      SENSITIVE = []
      include Aws::Structure
    end

    # One validation failure: either a constraint a member failed, or a
    # semantic error.
    #
    # @!attribute [rw] field_constraint
    #   A member's value failed a constraint the model declares.
    #   @return [Types::FieldConstraint]
    #
    # @!attribute [rw] semantic_error
    #   A request the Extension refused for a reason of its own.
    #   @return [Types::SemanticError]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/ValidationError AWS API Documentation
    #
    class ValidationError < Struct.new(
      :field_constraint,
      :semantic_error,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class FieldConstraint < ValidationError; end
      class SemanticError < ValidationError; end
      class Unknown < ValidationError; end
    end

    # The request does not fit the operation's model. The message describes
    # every failure and may change; read reason and errors to act on them.
    #
    # @!attribute [rw] message
    #   A description of the error.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   Why the request is invalid.
    #   @return [String]
    #
    # @!attribute [rw] errors
    #   The failures, when reason is FIELD\_VALIDATION\_FAILED. A
    #   configuration or flag that doesn't exist is a semanticError with
    #   problem RESOURCE\_NOT\_FOUND or FLAG\_NOT\_FOUND.
    #   @return [Array<Types::ValidationError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/appconfigcloudextension-2024-10-09/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message,
      :reason,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

