# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::SESV2
  module Types

    # An object that contains information about your account details.
    #
    # @!attribute [rw] mail_type
    #   The type of email your account is sending. The mail type can be one
    #   of the following:
    #
    #   * `MARKETING` – Most of your sending traffic is to keep your
    #     customers informed of your latest offering.
    #
    #   * `TRANSACTIONAL` – Most of your sending traffic is to communicate
    #     during a transaction with a customer.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The URL of your website. This information helps us better understand
    #   the type of content that you plan to send.
    #   @return [String]
    #
    # @!attribute [rw] contact_language
    #   The language you would prefer for the case. The contact language can
    #   be one of `EN` or `JA`.
    #   @return [String]
    #
    # @!attribute [rw] use_case_description
    #   A description of the types of email that you plan to send.
    #   @return [String]
    #
    # @!attribute [rw] additional_contact_email_addresses
    #   Additional email addresses where updates are sent about your account
    #   review process.
    #   @return [Array<String>]
    #
    # @!attribute [rw] review_details
    #   Information about the review of the latest details you submitted.
    #   @return [Types::ReviewDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/AccountDetails AWS API Documentation
    #
    class AccountDetails < Struct.new(
      :mail_type,
      :website_url,
      :contact_language,
      :use_case_description,
      :additional_contact_email_addresses,
      :review_details)
      SENSITIVE = [:website_url, :use_case_description, :additional_contact_email_addresses]
      include Aws::Structure
    end

    # The message can't be sent because the account's ability to send
    # email has been permanently restricted.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/AccountSuspendedException AWS API Documentation
    #
    class AccountSuspendedException < Aws::EmptyStructure; end

    # The resource specified in your request already exists.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/AlreadyExistsException AWS API Documentation
    #
    class AlreadyExistsException < Aws::EmptyStructure; end

    # Used to associate a configuration set with a MailManager archive.
    #
    # @!attribute [rw] archive_arn
    #   The Amazon Resource Name (ARN) of the MailManager archive where the
    #   Amazon SES API v2 will archive sent emails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ArchivingOptions AWS API Documentation
    #
    class ArchivingOptions < Struct.new(
      :archive_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to associate an S/MIME certificate with an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity, either an email address or a domain, to
    #   associate the certificate with.
    #   @return [String]
    #
    # @!attribute [rw] from_address
    #   The email address that the certificate applies to. This value is
    #   required when the email identity is a domain, and the address must
    #   belong to that domain or one of its subdomains. When the email
    #   identity is an email address, this value is optional. If you specify
    #   it, it must exactly match the email identity.
    #   @return [String]
    #
    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the Certificate Manager (ACM)
    #   certificate to associate with the email identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/AssociateEmailIdentityCertificateRequest AWS API Documentation
    #
    class AssociateEmailIdentityCertificateRequest < Struct.new(
      :email_identity,
      :from_address,
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/AssociateEmailIdentityCertificateResponse AWS API Documentation
    #
    class AssociateEmailIdentityCertificateResponse < Aws::EmptyStructure; end

    # Contains metadata and attachment raw content.
    #
    # @!attribute [rw] raw_content
    #   The raw data of the attachment. It needs to be base64-encoded if you
    #   are accessing Amazon SES directly through the HTTPS interface. If
    #   you are accessing Amazon SES using an Amazon Web Services SDK, the
    #   SDK takes care of the base 64-encoding for you.
    #   @return [String]
    #
    # @!attribute [rw] content_disposition
    #   A standard descriptor indicating how the attachment should be
    #   rendered in the email. Supported values: `ATTACHMENT` or `INLINE`.
    #   @return [String]
    #
    # @!attribute [rw] file_name
    #   The file name for the attachment as it will appear in the email.
    #   Amazon SES restricts certain file extensions. To ensure attachments
    #   are accepted, check the [Unsupported attachment types][1] in the
    #   Amazon SES Developer Guide.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/dg/mime-types.html
    #   @return [String]
    #
    # @!attribute [rw] content_description
    #   A brief description of the attachment content.
    #   @return [String]
    #
    # @!attribute [rw] content_id
    #   Unique identifier for the attachment, used for referencing
    #   attachments with INLINE disposition in HTML content.
    #   @return [String]
    #
    # @!attribute [rw] content_transfer_encoding
    #   Specifies how the attachment is encoded. Supported values: `BASE64`,
    #   `QUOTED_PRINTABLE`, `SEVEN_BIT`.
    #   @return [String]
    #
    # @!attribute [rw] content_type
    #   The MIME type of the attachment.
    #
    #   <note markdown="1"> Example: `application/pdf`, `image/jpeg`
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Attachment AWS API Documentation
    #
    class Attachment < Struct.new(
      :raw_content,
      :content_disposition,
      :file_name,
      :content_description,
      :content_id,
      :content_transfer_encoding,
      :content_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The input you provided is invalid.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BadRequestException AWS API Documentation
    #
    class BadRequestException < Aws::EmptyStructure; end

    # Represents a single metric data query to include in a batch.
    #
    # @!attribute [rw] id
    #   The query identifier.
    #   @return [String]
    #
    # @!attribute [rw] namespace
    #   The query namespace - e.g. `VDM`
    #   @return [String]
    #
    # @!attribute [rw] metric
    #   The queried metric. This can be one of the following:
    #
    #   * `SEND` – Emails sent eligible for tracking in the VDM dashboard.
    #     This excludes emails sent to the mailbox simulator and emails
    #     addressed to more than one recipient.
    #
    #   * `COMPLAINT` – Complaints received for your account. This excludes
    #     complaints from the mailbox simulator, those originating from your
    #     account-level suppression list (if enabled), and those for emails
    #     addressed to more than one recipient
    #
    #   * `PERMANENT_BOUNCE` – Permanent bounces - i.e. feedback received
    #     for emails sent to non-existent mailboxes. Excludes bounces from
    #     the mailbox simulator, those originating from your account-level
    #     suppression list (if enabled), and those for emails addressed to
    #     more than one recipient.
    #
    #   * `TRANSIENT_BOUNCE` – Transient bounces - i.e. feedback received
    #     for delivery failures excluding issues with non-existent
    #     mailboxes. Excludes bounces from the mailbox simulator, and those
    #     for emails addressed to more than one recipient.
    #
    #   * `OPEN` – Unique open events for emails including open trackers.
    #     Excludes opens for emails addressed to more than one recipient.
    #
    #   * `CLICK` – Unique click events for emails including wrapped links.
    #     Excludes clicks for emails addressed to more than one recipient.
    #
    #   * `DELIVERY` – Successful deliveries for email sending attempts.
    #     Excludes deliveries to the mailbox simulator and for emails
    #     addressed to more than one recipient.
    #
    #   * `DELIVERY_OPEN` – Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails without open
    #     trackers.
    #
    #   * `DELIVERY_CLICK` – Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails without click
    #     trackers.
    #
    #   * `DELIVERY_COMPLAINT` – Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails addressed to
    #     recipients hosted by ISPs with which Amazon SES does not have a
    #     feedback loop agreement.
    #   @return [String]
    #
    # @!attribute [rw] dimensions
    #   An object that contains mapping between `MetricDimensionName` and
    #   `MetricDimensionValue` to filter metrics by.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] start_date
    #   Represents the start date for the query interval.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   Represents the end date for the query interval.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BatchGetMetricDataQuery AWS API Documentation
    #
    class BatchGetMetricDataQuery < Struct.new(
      :id,
      :namespace,
      :metric,
      :dimensions,
      :start_date,
      :end_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to retrieve a batch of metric data.
    #
    # @!attribute [rw] queries
    #   A list of queries for metrics to be retrieved.
    #   @return [Array<Types::BatchGetMetricDataQuery>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BatchGetMetricDataRequest AWS API Documentation
    #
    class BatchGetMetricDataRequest < Struct.new(
      :queries)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the result of processing your metric data batch request
    #
    # @!attribute [rw] results
    #   A list of successfully retrieved `MetricDataResult`.
    #   @return [Array<Types::MetricDataResult>]
    #
    # @!attribute [rw] errors
    #   A list of `MetricDataError` encountered while processing your metric
    #   data batch request.
    #   @return [Array<Types::MetricDataError>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BatchGetMetricDataResponse AWS API Documentation
    #
    class BatchGetMetricDataResponse < Struct.new(
      :results,
      :errors)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about a blacklisting event that
    # impacts one of the dedicated IP addresses that is associated with your
    # account.
    #
    # @!attribute [rw] rbl_name
    #   The name of the blacklist that the IP address appears on.
    #   @return [String]
    #
    # @!attribute [rw] listing_time
    #   The time when the blacklisting event occurred.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   Additional information about the blacklisting event, as provided by
    #   the blacklist maintainer.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BlacklistEntry AWS API Documentation
    #
    class BlacklistEntry < Struct.new(
      :rbl_name,
      :listing_time,
      :description)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the body of the email message.
    #
    # @!attribute [rw] text
    #   An object that represents the version of the message that is
    #   displayed in email clients that don't support HTML, or clients
    #   where the recipient has disabled HTML rendering.
    #   @return [Types::Content]
    #
    # @!attribute [rw] html
    #   An object that represents the version of the message that is
    #   displayed in email clients that support HTML. HTML messages can
    #   include formatted text, hyperlinks, images, and more.
    #   @return [Types::Content]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Body AWS API Documentation
    #
    class Body < Struct.new(
      :text,
      :html)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a `Bounce` event.
    #
    # @!attribute [rw] bounce_type
    #   The type of the bounce, as determined by SES. Can be one of
    #   `UNDETERMINED`, `TRANSIENT`, or `PERMANENT`
    #   @return [String]
    #
    # @!attribute [rw] bounce_sub_type
    #   The subtype of the bounce, as determined by SES.
    #   @return [String]
    #
    # @!attribute [rw] diagnostic_code
    #   The status code issued by the reporting Message Transfer Authority
    #   (MTA). This field only appears if a delivery status notification
    #   (DSN) was attached to the bounce and the `Diagnostic-Code` was
    #   provided in the DSN.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Bounce AWS API Documentation
    #
    class Bounce < Struct.new(
      :bounce_type,
      :bounce_sub_type,
      :diagnostic_code)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the body of the message. You can specify a
    # template message.
    #
    # @!attribute [rw] template
    #   The template to use for the bulk email message.
    #   @return [Types::Template]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BulkEmailContent AWS API Documentation
    #
    class BulkEmailContent < Struct.new(
      :template)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] destination
    #   Represents the destination of the message, consisting of To:, CC:,
    #   and BCC: fields.
    #
    #   <note markdown="1"> Amazon SES does not support the SMTPUTF8 extension, as described in
    #   [RFC6531][1]. For this reason, the local part of a destination email
    #   address (the part of the email address that precedes the @ sign) may
    #   only contain [7-bit ASCII characters][2]. If the domain part of an
    #   address (the part after the @ sign) contains non-ASCII characters,
    #   they must be encoded using Punycode, as described in [RFC3492][3].
    #
    #    </note>
    #
    #
    #
    #   [1]: https://tools.ietf.org/html/rfc6531
    #   [2]: https://en.wikipedia.org/wiki/Email_address#Local-part
    #   [3]: https://tools.ietf.org/html/rfc3492.html
    #   @return [Types::Destination]
    #
    # @!attribute [rw] replacement_tags
    #   A list of tags, in the form of name/value pairs, to apply to an
    #   email that you send using the `SendBulkEmail` operation. Tags
    #   correspond to characteristics of the email that you define, so that
    #   you can publish email sending events.
    #   @return [Array<Types::MessageTag>]
    #
    # @!attribute [rw] replacement_email_content
    #   The `ReplacementEmailContent` associated with a `BulkEmailEntry`.
    #   @return [Types::ReplacementEmailContent]
    #
    # @!attribute [rw] replacement_headers
    #   The list of message headers associated with the `BulkEmailEntry`
    #   data type.
    #
    #   * Headers Not Present in `BulkEmailEntry`: If a header is specified
    #     in [ `Template` ][1] but not in `BulkEmailEntry`, the header from
    #     `Template` will be added to the outgoing email.
    #
    #   * Headers Present in `BulkEmailEntry`: If a header is specified in
    #     `BulkEmailEntry`, it takes precedence over any header of the same
    #     name specified in [ `Template` ][1]:
    #
    #     * If the header is also defined within `Template`, the value from
    #       `BulkEmailEntry` will replace the header's value in the email.
    #
    #     * If the header is not defined within `Template`, it will simply
    #       be added to the email as specified in `BulkEmailEntry`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_Template.html
    #   @return [Array<Types::MessageHeader>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BulkEmailEntry AWS API Documentation
    #
    class BulkEmailEntry < Struct.new(
      :destination,
      :replacement_tags,
      :replacement_email_content,
      :replacement_headers)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of the `SendBulkEmail` operation of each specified
    # `BulkEmailEntry`.
    #
    # @!attribute [rw] status
    #   The status of a message sent using the `SendBulkEmail` operation.
    #
    #   Possible values for this parameter include:
    #
    #   * `SUCCESS` – Amazon SES accepted the message, and will attempt to
    #     deliver it to the recipients.
    #
    #   * `MESSAGE_REJECTED` – The message was rejected because it contained
    #     a virus.
    #
    #   * `MAIL_FROM_DOMAIN_NOT_VERIFIED` – The sender's email address or
    #     domain was not verified.
    #
    #   * `CONFIGURATION_SET_NOT_FOUND` – The configuration set you
    #     specified does not exist.
    #
    #   * `TEMPLATE_NOT_FOUND` – The template you specified does not exist.
    #
    #   * `ACCOUNT_SUSPENDED` – Your account has been shut down because of
    #     issues related to your email sending practices.
    #
    #   * `ACCOUNT_THROTTLED` – The number of emails you can send has been
    #     reduced because your account has exceeded its allocated sending
    #     limit.
    #
    #   * `ACCOUNT_DAILY_QUOTA_EXCEEDED` – You have reached or exceeded the
    #     maximum number of emails you can send from your account in a
    #     24-hour period.
    #
    #   * `INVALID_SENDING_POOL_NAME` – The configuration set you specified
    #     refers to an IP pool that does not exist.
    #
    #   * `ACCOUNT_SENDING_PAUSED` – Email sending for the Amazon SES
    #     account was disabled using the [PutAccountSendingAttributes][1]
    #     operation.
    #
    #   * `CONFIGURATION_SET_SENDING_PAUSED` – Email sending for this
    #     configuration set was disabled using the
    #     [PutConfigurationSetSendingOptions][2] operation.
    #
    #   * `INVALID_PARAMETER` – One or more of the parameters you specified
    #     when calling this operation was invalid. See the error message for
    #     additional information.
    #
    #   * `TRANSIENT_FAILURE` – Amazon SES was unable to process your
    #     request because of a temporary issue.
    #
    #   * `FAILED` – Amazon SES was unable to process your request. See the
    #     error message for additional information.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutAccountSendingAttributes.html
    #   [2]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutConfigurationSetSendingOptions.html
    #   @return [String]
    #
    # @!attribute [rw] error
    #   A description of an error that prevented a message being sent using
    #   the `SendBulkEmail` operation.
    #   @return [String]
    #
    # @!attribute [rw] message_id
    #   The unique message identifier returned from the `SendBulkEmail`
    #   operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/BulkEmailEntryResult AWS API Documentation
    #
    class BulkEmailEntryResult < Struct.new(
      :status,
      :error,
      :message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to cancel an export job using the export job ID.
    #
    # @!attribute [rw] job_id
    #   The export job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CancelExportJobRequest AWS API Documentation
    #
    class CancelExportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CancelExportJobResponse AWS API Documentation
    #
    class CancelExportJobResponse < Aws::EmptyStructure; end

    # An object that defines an Amazon CloudWatch destination for email
    # events. You can use Amazon CloudWatch to monitor and gain insights on
    # your email sending metrics.
    #
    # @!attribute [rw] dimension_configurations
    #   An array of objects that define the dimensions to use when you send
    #   email events to Amazon CloudWatch.
    #   @return [Array<Types::CloudWatchDimensionConfiguration>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CloudWatchDestination AWS API Documentation
    #
    class CloudWatchDestination < Struct.new(
      :dimension_configurations)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the dimension configuration to use when you
    # send email events to Amazon CloudWatch.
    #
    # @!attribute [rw] dimension_name
    #   The name of an Amazon CloudWatch dimension associated with an email
    #   sending metric. The name has to meet the following criteria:
    #
    #   * It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #     underscores (\_), or dashes (-).
    #
    #   * It can contain no more than 255 characters.
    #   @return [String]
    #
    # @!attribute [rw] dimension_value_source
    #   The location where the Amazon SES API v2 finds the value of a
    #   dimension to publish to Amazon CloudWatch. To use the message tags
    #   that you specify using an `X-SES-MESSAGE-TAGS` header or a parameter
    #   to the `SendEmail` or `SendBulkEmail` operation, choose
    #   `MESSAGE_TAG`. To use your own email headers, choose `EMAIL_HEADER`.
    #   To use link tags, choose `LINK_TAG`.
    #   @return [String]
    #
    # @!attribute [rw] default_dimension_value
    #   The default value of the dimension that is published to Amazon
    #   CloudWatch if you don't provide the value of the dimension when you
    #   send an email. This value has to meet the following criteria:
    #
    #   * Can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #     underscores (\_), or dashes (-), at signs (@), and periods (.).
    #
    #   * It can contain no more than 255 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CloudWatchDimensionConfiguration AWS API Documentation
    #
    class CloudWatchDimensionConfiguration < Struct.new(
      :dimension_name,
      :dimension_value_source,
      :default_dimension_value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a `Complaint` event.
    #
    # @!attribute [rw] complaint_sub_type
    #   Can either be `null` or `OnAccountSuppressionList`. If the value is
    #   `OnAccountSuppressionList`, SES accepted the message, but didn't
    #   attempt to send it because it was on the account-level suppression
    #   list.
    #   @return [String]
    #
    # @!attribute [rw] complaint_feedback_type
    #   The value of the `Feedback-Type` field from the feedback report
    #   received from the ISP.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Complaint AWS API Documentation
    #
    class Complaint < Struct.new(
      :complaint_sub_type,
      :complaint_feedback_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # The resource is being modified by another operation or thread.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ConcurrentModificationException AWS API Documentation
    #
    class ConcurrentModificationException < Aws::EmptyStructure; end

    # An object that overrides settings for a single email sending request.
    # An override applies only to the message or messages in the request
    # that contains it. It doesn't change your account-level settings, and
    # it doesn't change the configuration set that the request uses.
    #
    # A setting that you don't override keeps the value that would
    # otherwise apply to the message. Depending on the setting, that value
    # comes from the configuration set that the message uses, from your
    # account-level settings, or from the Amazon SES default.
    #
    # @!attribute [rw] tracking
    #   An object that overrides the open and click tracking settings that
    #   would otherwise apply to the message.
    #   @return [Types::TrackingConfigurationOverrides]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ConfigurationOverrides AWS API Documentation
    #
    class ConfigurationOverrides < Struct.new(
      :tracking)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the contact list, and optionally the topic,
    # that Amazon SES applies to emails that you send using a configuration
    # set. It has the same members as the `ListManagementOptions` of a send
    # request.
    #
    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] topic_name
    #   The name of the topic.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ConfigurationSetListManagementOptions AWS API Documentation
    #
    class ConfigurationSetListManagementOptions < Struct.new(
      :contact_list_name,
      :topic_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # If there is already an ongoing account details update under review.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ConflictException AWS API Documentation
    #
    class ConflictException < Aws::EmptyStructure; end

    # A contact is the end-user who is receiving the email.
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @!attribute [rw] topic_preferences
    #   The contact's preference for being opted-in to or opted-out of a
    #   topic. This list doesn't include topics whose
    #   `SubscriptionManagement` is `DISABLED`.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] topic_default_preferences
    #   The default topic preferences applied to the contact. This list
    #   doesn't include topics whose `SubscriptionManagement` is
    #   `DISABLED`.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] unsubscribe_all
    #   A boolean value status noting if the contact is unsubscribed from
    #   all contact list topics.
    #   @return [Boolean]
    #
    # @!attribute [rw] attributes_data
    #   The attribute data attached to the contact. In a `ListContacts`
    #   response, this value contains only the attributes that the request
    #   names in `AttributesToGet`. Without `AttributesToGet`,
    #   `ListContacts` doesn't return attribute data, even if the request
    #   contains an `AttributeFilter`.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_timestamp
    #   A timestamp noting the last time the contact's information was
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] contact_expiry_time
    #   The time at or after which Amazon SES deletes the contact, unless
    #   the contact opts in to a topic or you set
    #   `DefaultSubscriptionStatus` to `INHERIT`. `ListContacts` can omit
    #   this value, so a missing value doesn't mean that Amazon SES keeps
    #   the contact. To check, call `GetContact`.
    #   @return [Time]
    #
    # @!attribute [rw] default_subscription_status
    #   The default subscription status of the contact. `ListContacts` can
    #   omit this value. A missing value means that the value isn't known.
    #   It doesn't mean `INHERIT`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Contact AWS API Documentation
    #
    class Contact < Struct.new(
      :email_address,
      :topic_preferences,
      :topic_default_preferences,
      :unsubscribe_all,
      :attributes_data,
      :last_updated_timestamp,
      :contact_expiry_time,
      :default_subscription_status)
      SENSITIVE = [:attributes_data]
      include Aws::Structure
    end

    # An expression that tests the value of a boolean attribute.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator to apply. `IS_TRUE` matches contacts whose attribute is
    #   true. `IS_FALSE` matches contacts that have the attribute and whose
    #   attribute is false.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeBooleanExpression AWS API Documentation
    #
    class ContactAttributeBooleanExpression < Struct.new(
      :attribute_name,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # An expression that compares a date attribute with a timestamp.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator to apply. `BEFORE` matches contacts whose attribute is
    #   before `Value`. `AFTER` matches contacts whose attribute is after
    #   `Value`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The timestamp to compare the attribute with.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeDateExpression AWS API Documentation
    #
    class ContactAttributeDateExpression < Struct.new(
      :attribute_name,
      :operator,
      :value)
      SENSITIVE = [:value]
      include Aws::Structure
    end

    # An expression that tests whether a contact has an attribute.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator to apply. `EXISTS` matches contacts that have the
    #   attribute. `NOT_EXISTS` matches contacts that don't have the
    #   attribute.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeExistenceExpression AWS API Documentation
    #
    class ContactAttributeExistenceExpression < Struct.new(
      :attribute_name,
      :operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # An expression on one contact attribute. This is a union type, so you
    # specify exactly one of its members.
    #
    # Every `Operator` value except `NOT_EXISTS` matches only contacts that
    # have the attribute. This includes `NOT_EQUALS`, `NOT_CONTAINS`, and
    # `IS_FALSE`. To also match contacts that don't have the attribute, add
    # an `ExistenceExpression` whose `Operator` is `NOT_EXISTS` to the same
    # filter group, and set the `LogicalOperator` of the filter group to
    # `OR`.
    #
    # Amazon SES API v2 rejects the request with a `BadRequestException`,
    # and returns no contacts, if an expression names one of the following
    # attributes:
    #
    # * An attribute that isn't in the contact attributes schema of the
    #   contact list. If the contact list has no schema, this applies to
    #   every attribute.
    #
    # * An attribute whose status is `PENDING`.
    #
    # * An attribute whose type in the schema doesn't match the type of the
    #   expression. An `ExistenceExpression` accepts an attribute of any
    #   type.
    #
    # An attribute name that starts with `ses:` is an Amazon SES attribute,
    # and the preceding schema rules don't apply to it. The name must be a
    # supported Amazon SES attribute, the expression must match the type of
    # that attribute unless it is an `ExistenceExpression`, and the
    # attribute must support the `Operator` value. Otherwise, Amazon SES API
    # v2 rejects the request with a `BadRequestException`.
    #
    # @note ContactAttributeExpression is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] string_expression
    #   An expression on an attribute of type `STRING`.
    #   @return [Types::ContactAttributeStringExpression]
    #
    # @!attribute [rw] number_expression
    #   An expression on an attribute of type `NUMBER`.
    #   @return [Types::ContactAttributeNumberExpression]
    #
    # @!attribute [rw] boolean_expression
    #   An expression on an attribute of type `BOOLEAN`.
    #   @return [Types::ContactAttributeBooleanExpression]
    #
    # @!attribute [rw] date_expression
    #   An expression on an attribute of type `DATE`.
    #   @return [Types::ContactAttributeDateExpression]
    #
    # @!attribute [rw] existence_expression
    #   An expression that tests whether a contact has an attribute, for an
    #   attribute of any type.
    #   @return [Types::ContactAttributeExistenceExpression]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeExpression AWS API Documentation
    #
    class ContactAttributeExpression < Struct.new(
      :string_expression,
      :number_expression,
      :boolean_expression,
      :date_expression,
      :existence_expression,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class StringExpression < ContactAttributeExpression; end
      class NumberExpression < ContactAttributeExpression; end
      class BooleanExpression < ContactAttributeExpression; end
      class DateExpression < ContactAttributeExpression; end
      class ExistenceExpression < ContactAttributeExpression; end
      class Unknown < ContactAttributeExpression; end
    end

    # A filter that selects contacts by the values of their contact
    # attributes. The filter contains from 1 to 5 filter groups, and each
    # filter group contains from 1 to 30 expressions. If the filter contains
    # more than 30 expressions in total across all of its filter groups, or
    # more than 30 `CONTAINS` values in total, Amazon SES API v2 rejects the
    # request with a `BadRequestException`.
    #
    # @!attribute [rw] logical_operator
    #   The operator that combines the filter groups. If the value is `AND`,
    #   a contact must match every filter group. If the value is `OR`, a
    #   contact must match at least one filter group.
    #   @return [String]
    #
    # @!attribute [rw] filter_groups
    #   The filter groups of the filter. You can specify from 1 to 5 filter
    #   groups.
    #   @return [Array<Types::ContactAttributeFilterGroup>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeFilter AWS API Documentation
    #
    class ContactAttributeFilter < Struct.new(
      :logical_operator,
      :filter_groups)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group of expressions on contact attributes.
    #
    # @!attribute [rw] logical_operator
    #   The operator that combines the expressions of the filter group. If
    #   the value is `AND`, a contact must match every expression. If the
    #   value is `OR`, a contact must match at least one expression.
    #   @return [String]
    #
    # @!attribute [rw] expressions
    #   The expressions of the filter group. You can specify from 1 to 30
    #   expressions. The filter can have at most 30 expressions across all
    #   of its filter groups.
    #   @return [Array<Types::ContactAttributeExpression>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeFilterGroup AWS API Documentation
    #
    class ContactAttributeFilterGroup < Struct.new(
      :logical_operator,
      :expressions)
      SENSITIVE = []
      include Aws::Structure
    end

    # An expression that compares a number attribute with one or more
    # values.
    #
    # For the `EQUALS` and `NOT_EQUALS` operators, specify `Values` and not
    # `Value`. For the other operators, specify `Value` and not `Values`.
    # Amazon SES API v2 rejects any other combination with a
    # `BadRequestException`.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator to apply. The following are the possible values:
    #
    #   * `EQUALS` – The attribute equals at least one of the `Values`.
    #
    #   * `NOT_EQUALS` – The contact has the attribute, and the attribute
    #     equals none of the `Values`.
    #
    #   * `GREATER_THAN`, `GREATER_THAN_OR_EQUAL`, `LESS_THAN`, and
    #     `LESS_THAN_OR_EQUAL` – The attribute is greater than, greater than
    #     or equal to, less than, or less than or equal to `Value`,
    #     respectively.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to compare the attribute with, for the `EQUALS` and
    #   `NOT_EQUALS` operators. You can specify from 1 to 10 values.
    #   @return [Array<Float>]
    #
    # @!attribute [rw] value
    #   The value to compare the attribute with, for the `GREATER_THAN`,
    #   `GREATER_THAN_OR_EQUAL`, `LESS_THAN`, and `LESS_THAN_OR_EQUAL`
    #   operators.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeNumberExpression AWS API Documentation
    #
    class ContactAttributeNumberExpression < Struct.new(
      :attribute_name,
      :operator,
      :values,
      :value)
      SENSITIVE = [:values, :value]
      include Aws::Structure
    end

    # An expression that compares a string attribute with one or more
    # values.
    #
    # @!attribute [rw] attribute_name
    #   The name of the attribute.
    #   @return [String]
    #
    # @!attribute [rw] operator
    #   The operator to apply. The following are the possible values:
    #
    #   * `EQUALS` – The attribute equals at least one of the values.
    #
    #   * `NOT_EQUALS` – The contact has the attribute, and the attribute
    #     equals none of the values.
    #
    #   * `CONTAINS` – The attribute contains at least one of the values.
    #     Each value must have at least 3 characters, or Amazon SES API v2
    #     rejects the request with a `BadRequestException`.
    #
    #   * `NOT_CONTAINS` – The contact has the attribute, and the attribute
    #     contains none of the values.
    #   @return [String]
    #
    # @!attribute [rw] values
    #   The values to compare the attribute with. You can specify from 1 to
    #   10 values, and each value can have from 1 to 256 characters.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributeStringExpression AWS API Documentation
    #
    class ContactAttributeStringExpression < Struct.new(
      :attribute_name,
      :operator,
      :values)
      SENSITIVE = [:values]
      include Aws::Structure
    end

    # The details of an attribute in the contact attributes schema of a
    # contact list.
    #
    # @!attribute [rw] type
    #   The type of the attribute: `STRING`, `NUMBER`, `BOOLEAN`, or `DATE`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the attribute. The following are the possible values:
    #
    #   * `PENDING` – Amazon SES API v2 is indexing the existing contacts of
    #     the contact list for this attribute. You can't filter contacts by
    #     the attribute yet.
    #
    #   * `ACTIVE` – You can filter contacts by the attribute.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactAttributesSchemaDetail AWS API Documentation
    #
    class ContactAttributesSchemaDetail < Struct.new(
      :type,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list that contains contacts that have subscribed to a particular
    # topic or topics.
    #
    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_timestamp
    #   A timestamp noting the last time the contact list was updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactList AWS API Documentation
    #
    class ContactList < Struct.new(
      :contact_list_name,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the action of a contact list.
    #
    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] contact_list_import_action
    #   &gt;The type of action to perform on the addresses. The following
    #   are the possible values:
    #
    #   * PUT: add the addresses to the contact list. If the record already
    #     exists, it will override it with the new value.
    #
    #   * DELETE: remove the addresses from the contact list.
    #   @return [String]
    #
    # @!attribute [rw] email_address_validation
    #   The email address validation options for the import job. Use these
    #   options to import only the contacts whose email addresses meet a
    #   confidence threshold. You can specify these options only when
    #   `ContactListImportAction` is `PUT`. Otherwise, Amazon SES API v2
    #   rejects the request with a `BadRequestException`.
    #   @return [Types::EmailAddressValidation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactListDestination AWS API Documentation
    #
    class ContactListDestination < Struct.new(
      :contact_list_name,
      :contact_list_import_action,
      :email_address_validation)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the contact list, and optionally the topic, that Amazon SES
    # applies to emails that you send using a configuration set. This is a
    # union type, so you specify exactly one of its members.
    #
    # For each email that you send, the `SubscriptionManagement` setting of
    # the topic determines whether Amazon SES manages subscriptions for the
    # email.
    #
    # While a configuration set uses a contact list, a `DeleteContactList`
    # request for that list fails with a `BadRequestException`. While a
    # configuration set uses a topic, an `UpdateContactList` request that
    # removes that topic fails with a `BadRequestException`. To release the
    # list, set each configuration set that uses it to
    # `NoContactListOptions`, or delete the configuration set. To release
    # the topic, set each configuration set that uses it to
    # `NoContactListOptions` or to a different topic, or delete the
    # configuration set.
    #
    # @note ContactListOptions is a union - when making an API calls you must set exactly one of the members.
    #
    # @note ContactListOptions is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ContactListOptions corresponding to the set member.
    #
    # @!attribute [rw] no_contact_list_options
    #   Specifies that Amazon SES applies no contact list or topic to emails
    #   that you send using the configuration set.
    #   @return [Types::NoContactListOptions]
    #
    # @!attribute [rw] list_management_options
    #   The contact list, and optionally the topic, to apply to emails that
    #   you send using the configuration set.
    #   @return [Types::ConfigurationSetListManagementOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ContactListOptions AWS API Documentation
    #
    class ContactListOptions < Struct.new(
      :no_contact_list_options,
      :list_management_options,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class NoContactListOptions < ContactListOptions; end
      class ListManagementOptions < ContactListOptions; end
      class Unknown < ContactListOptions; end
    end

    # An object that represents the content of the email, and optionally a
    # character set specification.
    #
    # @!attribute [rw] data
    #   The content of the message itself.
    #   @return [String]
    #
    # @!attribute [rw] charset
    #   The character set for the content. Because of the constraints of the
    #   SMTP protocol, Amazon SES uses 7-bit ASCII by default. If the text
    #   includes characters outside of the ASCII range, you have to specify
    #   a character set. For example, you could specify `UTF-8`,
    #   `ISO-8859-1`, or `Shift_JIS`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Content AWS API Documentation
    #
    class Content < Struct.new(
      :data,
      :charset)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to add an event destination to a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set .
    #   @return [String]
    #
    # @!attribute [rw] event_destination_name
    #   A name that identifies the event destination within the
    #   configuration set.
    #   @return [String]
    #
    # @!attribute [rw] event_destination
    #   An object that defines the event destination.
    #   @return [Types::EventDestinationDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateConfigurationSetEventDestinationRequest AWS API Documentation
    #
    class CreateConfigurationSetEventDestinationRequest < Struct.new(
      :configuration_set_name,
      :event_destination_name,
      :event_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateConfigurationSetEventDestinationResponse AWS API Documentation
    #
    class CreateConfigurationSetEventDestinationResponse < Aws::EmptyStructure; end

    # A request to create a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set. The name can contain up to 64
    #   alphanumeric characters, including letters, numbers, hyphens (-) and
    #   underscores (\_) only.
    #   @return [String]
    #
    # @!attribute [rw] tracking_options
    #   An object that defines the open and click tracking options for
    #   emails that you send using the configuration set.
    #   @return [Types::TrackingOptions]
    #
    # @!attribute [rw] delivery_options
    #   An object that defines the dedicated IP pool that is used to send
    #   emails that you send using the configuration set.
    #   @return [Types::DeliveryOptions]
    #
    # @!attribute [rw] reputation_options
    #   An object that defines whether or not Amazon SES collects reputation
    #   metrics for the emails that you send that use the configuration set.
    #   @return [Types::ReputationOptions]
    #
    # @!attribute [rw] sending_options
    #   An object that defines whether or not Amazon SES can send email that
    #   you send using the configuration set.
    #   @return [Types::SendingOptions]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the configuration set.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] suppression_options
    #   An object that contains information about the suppression list
    #   preferences for the configuration set. You can optionally include a
    #   `SuppressionScope` to override the tenant or account suppression
    #   scope for emails sent using this configuration set.
    #   @return [Types::SuppressionOptions]
    #
    # @!attribute [rw] vdm_options
    #   An object that defines the VDM options for emails that you send
    #   using the configuration set.
    #   @return [Types::VdmOptions]
    #
    # @!attribute [rw] archiving_options
    #   An object that defines the MailManager archiving options for emails
    #   that you send using the configuration set.
    #   @return [Types::ArchivingOptions]
    #
    # @!attribute [rw] message_security_options
    #   The message security options to apply to the configuration set, such
    #   as the signing scheme used for messages that you send with the
    #   configuration set.
    #   @return [Types::MessageSecurityOptions]
    #
    # @!attribute [rw] contact_list_options
    #   An object that contains the contact list, and optionally the topic,
    #   that Amazon SES applies to emails that you send using the
    #   configuration set.
    #
    #   If the contact list or the topic that you specify doesn't exist,
    #   the request fails with a `NotFoundException`.
    #
    #   When you specify a contact list, Amazon SES API v2 authorizes the
    #   request against both the configuration set and the contact list.
    #   Your IAM policy must allow `ses:CreateConfigurationSet` on the
    #   contact list's ARN as well as on the configuration set's ARN.
    #   Otherwise, the request fails with an `AccessDeniedException`.
    #   @return [Types::ContactListOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateConfigurationSetRequest AWS API Documentation
    #
    class CreateConfigurationSetRequest < Struct.new(
      :configuration_set_name,
      :tracking_options,
      :delivery_options,
      :reputation_options,
      :sending_options,
      :tags,
      :suppression_options,
      :vdm_options,
      :archiving_options,
      :message_security_options,
      :contact_list_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateConfigurationSetResponse AWS API Documentation
    #
    class CreateConfigurationSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] topics
    #   An interest group, theme, or label within a list. A contact list can
    #   have multiple topics.
    #   @return [Array<Types::Topic>]
    #
    # @!attribute [rw] description
    #   A description of what the contact list is about.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The tags associated with a contact list.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] attributes_schema
    #   The contact attributes schema of the contact list. The schema maps
    #   each attribute name to its type. If you don't specify a schema, or
    #   you specify an empty map, the contact list has no schema. Each
    #   attribute that you declare is `ACTIVE` as soon as the contact list
    #   is created.
    #
    #   The schema can have a maximum of 20 attributes. An attribute name
    #   can have from 1 to 64 characters. It can't contain spaces or other
    #   separator characters, control or format characters, private-use or
    #   unassigned characters, or a dollar sign ($). It can't start with
    #   `ses:`. An attribute can't be named `*`, because `ListContacts`
    #   reserves that name in `AttributesToGet`. Each type must be `STRING`,
    #   `NUMBER`, `BOOLEAN`, or `DATE`. Amazon SES API v2 rejects a schema
    #   that doesn't meet these requirements with a `BadRequestException`.
    #
    #   In an attribute name, a period (.) separates nesting levels. For
    #   example, `address.city` names the `city` value inside `address`,
    #   written as `{"address": {"city": ...}}`. A name can have at most 5
    #   levels, a level can't be empty or contain `[`, `]`, or ``, and a
    #   level can't have whitespace at its start or end. In a schema, a
    #   name can't also be the parent of another name, such as `address`
    #   together with `address.city`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateContactListRequest AWS API Documentation
    #
    class CreateContactListRequest < Struct.new(
      :contact_list_name,
      :topics,
      :description,
      :tags,
      :attributes_schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateContactListResponse AWS API Documentation
    #
    class CreateContactListResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list to which the contact should be added.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @!attribute [rw] topic_preferences
    #   The contact's preferences for being opted-in to or opted-out of
    #   topics.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] unsubscribe_all
    #   A boolean value status noting if the contact is unsubscribed from
    #   all contact list topics.
    #   @return [Boolean]
    #
    # @!attribute [rw] attributes_data
    #   The attribute data attached to a contact. The value can have a
    #   maximum of 1,000 characters.
    #
    #   If the contact list has a non-empty contact attributes schema,
    #   Amazon SES API v2 rejects the request with a `BadRequestException`
    #   and doesn't create the contact in any of the following cases:
    #
    #   * The attribute data isn't a single JSON object. Amazon SES API v2
    #     rejects duplicate keys.
    #
    #   * The attribute data has a key, at any nesting level, that isn't in
    #     the schema.
    #
    #   * A schema attribute's value isn't of its declared type. Attribute
    #     values can't be arrays. To store several values, use separate
    #     attributes.
    #
    #   * A nested schema attribute is sent as one dotted key, such as
    #     `{"address.city": "Seattle"}` instead of `{"address": {"city":
    #     "Seattle"}}`.
    #
    #   Schema attributes are optional, and a null value counts as an absent
    #   attribute.
    #   @return [String]
    #
    # @!attribute [rw] default_subscription_status
    #   The default subscription status of the contact. If you don't
    #   specify a value, the contact uses `INHERIT`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateContactRequest AWS API Documentation
    #
    class CreateContactRequest < Struct.new(
      :contact_list_name,
      :email_address,
      :topic_preferences,
      :unsubscribe_all,
      :attributes_data,
      :default_subscription_status)
      SENSITIVE = [:attributes_data]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateContactResponse AWS API Documentation
    #
    class CreateContactResponse < Aws::EmptyStructure; end

    # Represents a request to create a custom verification email template.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the custom verification email is sent from.
    #   @return [String]
    #
    # @!attribute [rw] template_subject
    #   The subject line of the custom verification email.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the custom verification email. The total size of the
    #   email must be less than 10 MB. The message body may contain HTML,
    #   with some limitations. For more information, see [Custom
    #   verification email frequently asked questions][1] in the *Amazon SES
    #   Developer Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom-faq
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the custom verification email template.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] success_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is successfully verified.
    #   @return [String]
    #
    # @!attribute [rw] failure_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is not successfully verified.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateCustomVerificationEmailTemplateRequest AWS API Documentation
    #
    class CreateCustomVerificationEmailTemplateRequest < Struct.new(
      :template_name,
      :from_email_address,
      :template_subject,
      :template_content,
      :tags,
      :success_redirection_url,
      :failure_redirection_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateCustomVerificationEmailTemplateResponse AWS API Documentation
    #
    class CreateCustomVerificationEmailTemplateResponse < Aws::EmptyStructure; end

    # A request to create a new dedicated IP pool.
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An object that defines the tags (keys and values) that you want to
    #   associate with the pool.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] scaling_mode
    #   The type of scaling mode.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDedicatedIpPoolRequest AWS API Documentation
    #
    class CreateDedicatedIpPoolRequest < Struct.new(
      :pool_name,
      :tags,
      :scaling_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDedicatedIpPoolResponse AWS API Documentation
    #
    class CreateDedicatedIpPoolResponse < Aws::EmptyStructure; end

    # A request to perform a predictive inbox placement test. Predictive
    # inbox placement tests can help you predict how your messages will be
    # handled by various email providers around the world. When you perform
    # a predictive inbox placement test, you provide a sample message that
    # contains the content that you plan to send to your customers. We send
    # that message to special email addresses spread across several major
    # email providers around the world. The test takes about 24 hours to
    # complete. When the test is complete, you can use the
    # `GetDeliverabilityTestReport` operation to view the results of the
    # test.
    #
    # @!attribute [rw] report_name
    #   A unique name that helps you to identify the predictive inbox
    #   placement test when you retrieve the results.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the predictive inbox placement test email was
    #   sent from.
    #   @return [String]
    #
    # @!attribute [rw] content
    #   The HTML body of the message that you sent when you performed the
    #   predictive inbox placement test.
    #   @return [Types::EmailContent]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that you
    #   want to associate with the predictive inbox placement test.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDeliverabilityTestReportRequest AWS API Documentation
    #
    class CreateDeliverabilityTestReportRequest < Struct.new(
      :report_name,
      :from_email_address,
      :content,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the predictive inbox placement test that you
    # created.
    #
    # @!attribute [rw] report_id
    #   A unique string that identifies the predictive inbox placement test.
    #   @return [String]
    #
    # @!attribute [rw] deliverability_test_status
    #   The status of the predictive inbox placement test. If the status is
    #   `IN_PROGRESS`, then the predictive inbox placement test is currently
    #   running. Predictive inbox placement tests are usually complete
    #   within 24 hours of creating the test. If the status is `COMPLETED`,
    #   then the test is finished, and you can use the
    #   `GetDeliverabilityTestReport` operation to view the results of the
    #   test.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDeliverabilityTestReportResponse AWS API Documentation
    #
    class CreateDeliverabilityTestReportResponse < Struct.new(
      :report_id,
      :deliverability_test_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to create a DNS setup URL for a domain identity. Supply one
    # block for each Domain Name System (DNS) record set that you want to
    # request. You must supply at least one of `Dkim`, `MailFrom`, `Dmarc`,
    # `Tracking`, or `Bimi`. If you don't, the request returns a
    # `BadRequestException`. Every record uses a name at or below the domain
    # identity.
    #
    # @!attribute [rw] email_identity
    #   The domain identity that the DNS records apply to. This must be a
    #   domain identity in your account.
    #   @return [String]
    #
    # @!attribute [rw] dkim
    #   Include this block to request the Easy DKIM CNAME records for the
    #   identity.
    #   @return [Types::DnsSetupDkim]
    #
    # @!attribute [rw] mail_from
    #   Include this block to request the MX and Sender Policy Framework
    #   (SPF) records for the identity's custom MAIL FROM domain.
    #   @return [Types::DnsSetupMailFrom]
    #
    # @!attribute [rw] dmarc
    #   Include this block to request a Domain-based Message Authentication,
    #   Reporting, and Conformance (DMARC) record for the identity. Amazon
    #   SES leaves this record out when a DMARC record already exists at the
    #   identity, or at a parent domain whose DMARC policy a receiver would
    #   apply.
    #   @return [Types::DnsSetupDmarc]
    #
    # @!attribute [rw] tracking
    #   Include this block to request the open and click tracking CNAME
    #   record for the identity, at the subdomain that you specify.
    #   @return [Types::DnsSetupTracking]
    #
    # @!attribute [rw] bimi
    #   Include this block to request a Brand Indicators for Message
    #   Identification (BIMI) record for the identity, at `default._bimi`
    #   below the domain identity. Amazon SES leaves this record out when a
    #   BIMI record already exists there, or is inherited from the
    #   identity's organizational domain.
    #   @return [Types::DnsSetupBimi]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDnsSetupUrlRequest AWS API Documentation
    #
    class CreateDnsSetupUrlRequest < Struct.new(
      :email_identity,
      :dkim,
      :mail_from,
      :dmarc,
      :tracking,
      :bimi)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a `CreateDnsSetupUrl` request. The `SetupRecords` field
    # reports the outcome for each requested record set. The `SetupUrl`
    # field is present only when at least one record set is `INCLUDED`.
    #
    # @!attribute [rw] setup_url
    #   The setup URL to open at the DNS provider to approve the record
    #   updates. This field is present only when at least one requested
    #   record set is `INCLUDED`.
    #   @return [String]
    #
    # @!attribute [rw] setup_records
    #   The outcome for each requested record set. There is one entry for
    #   each block that you supplied in the request.
    #   @return [Types::DnsSetupRecords]
    #
    # @!attribute [rw] dns_provider
    #   This field contains the name of the DNS provider that Amazon SES
    #   identified for the domain.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateDnsSetupUrlResponse AWS API Documentation
    #
    class CreateDnsSetupUrlResponse < Struct.new(
      :setup_url,
      :setup_records,
      :dns_provider)
      SENSITIVE = [:setup_url]
      include Aws::Structure
    end

    # Represents a request to create a sending authorization policy for an
    # identity. Sending authorization is an Amazon SES feature that enables
    # you to authorize other senders to use your identities. For
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] policy_name
    #   The name of the policy.
    #
    #   The policy name cannot exceed 64 characters and can only include
    #   alphanumeric characters, dashes, and underscores.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The text of the policy in JSON format. The policy cannot exceed 4
    #   KB.
    #
    #   For information about the syntax of sending authorization policies,
    #   see the [Amazon SES Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-policies.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailIdentityPolicyRequest AWS API Documentation
    #
    class CreateEmailIdentityPolicyRequest < Struct.new(
      :email_identity,
      :policy_name,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailIdentityPolicyResponse AWS API Documentation
    #
    class CreateEmailIdentityPolicyResponse < Aws::EmptyStructure; end

    # A request to begin the verification process for an email identity (an
    # email address or domain).
    #
    # @!attribute [rw] email_identity
    #   The email address or domain to verify.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the email identity.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] dkim_signing_attributes
    #   If your request includes this object, Amazon SES configures the
    #   identity to use Bring Your Own DKIM (BYODKIM) for DKIM
    #   authentication purposes, or, configures the key length to be used
    #   for [Easy DKIM][1].
    #
    #   You can only specify this object if the email identity is a domain,
    #   as opposed to an address.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [Types::DkimSigningAttributes]
    #
    # @!attribute [rw] configuration_set_name
    #   The configuration set to use by default when sending from this
    #   identity. Note that any configuration set defined in the email
    #   sending request takes precedence.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailIdentityRequest AWS API Documentation
    #
    class CreateEmailIdentityRequest < Struct.new(
      :email_identity,
      :tags,
      :dkim_signing_attributes,
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the email identity is a domain, this object contains information
    # about the DKIM verification status for the domain.
    #
    # If the email identity is an email address, this object is empty.
    #
    # @!attribute [rw] identity_type
    #   The email identity type. Note: the `MANAGED_DOMAIN` identity type is
    #   not supported.
    #   @return [String]
    #
    # @!attribute [rw] verified_for_sending_status
    #   Specifies whether or not the identity is verified. You can only send
    #   email from verified email addresses or domains. For more information
    #   about verifying identities, see the [Amazon Pinpoint User Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html
    #   @return [Boolean]
    #
    # @!attribute [rw] dkim_attributes
    #   An object that contains information about the DKIM attributes for
    #   the identity.
    #   @return [Types::DkimAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailIdentityResponse AWS API Documentation
    #
    class CreateEmailIdentityResponse < Struct.new(
      :identity_type,
      :verified_for_sending_status,
      :dkim_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to create an email template. For more
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the email template, composed of a subject line, an
    #   HTML part, and a text-only part.
    #   @return [Types::EmailTemplateContent]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the email template.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailTemplateRequest AWS API Documentation
    #
    class CreateEmailTemplateRequest < Struct.new(
      :template_name,
      :template_content,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateEmailTemplateResponse AWS API Documentation
    #
    class CreateEmailTemplateResponse < Aws::EmptyStructure; end

    # Represents a request to create an export job from a data source to a
    # data destination.
    #
    # @!attribute [rw] export_data_source
    #   The data source for the export job.
    #   @return [Types::ExportDataSource]
    #
    # @!attribute [rw] export_destination
    #   The destination for the export job. Specify only `DataFormat`. Do
    #   not include `S3Url` in this request. SES writes the export file to a
    #   location that it manages and returns the download URL in
    #   `GetExportJob`.
    #   @return [Types::ExportDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateExportJobRequest AWS API Documentation
    #
    class CreateExportJobRequest < Struct.new(
      :export_data_source,
      :export_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] job_id
    #   A string that represents the export job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateExportJobResponse AWS API Documentation
    #
    class CreateExportJobResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to create an import job from a data source for a
    # data destination.
    #
    # @!attribute [rw] import_destination
    #   The destination for the import job.
    #   @return [Types::ImportDestination]
    #
    # @!attribute [rw] import_data_source
    #   The data source for the import job.
    #   @return [Types::ImportDataSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateImportJobRequest AWS API Documentation
    #
    class CreateImportJobRequest < Struct.new(
      :import_destination,
      :import_data_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] job_id
    #   A string that represents the import job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateImportJobResponse AWS API Documentation
    #
    class CreateImportJobResponse < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to create a multi-region endpoint
    # (global-endpoint).
    #
    # @!attribute [rw] endpoint_name
    #   The name of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] details
    #   Contains details of a multi-region endpoint (global-endpoint) being
    #   created.
    #   @return [Types::Details]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the multi-region endpoint (global-endpoint).
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateMultiRegionEndpointRequest AWS API Documentation
    #
    class CreateMultiRegionEndpointRequest < Struct.new(
      :endpoint_name,
      :details,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] status
    #   A status of the multi-region endpoint (global-endpoint) right after
    #   the create request.
    #
    #   * `CREATING` – The resource is being provisioned.
    #
    #   * `READY` – The resource is ready to use.
    #
    #   * `FAILED` – The resource failed to be provisioned.
    #
    #   * `DELETING` – The resource is being deleted as requested.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_id
    #   The ID of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateMultiRegionEndpointResponse AWS API Documentation
    #
    class CreateMultiRegionEndpointResponse < Struct.new(
      :status,
      :endpoint_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to create a tenant.
    #
    # *Tenants* are logical containers that group related SES resources
    # together. Each tenant can have its own set of resources like email
    # identities, configuration sets, and templates, along with reputation
    # metrics and sending status. This helps isolate and manage email
    # sending for different customers or business units within your Amazon
    # SES API v2 account.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to create. The name can contain up to 64
    #   alphanumeric characters, including letters, numbers, hyphens (-) and
    #   underscores (\_) only.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) to
    #   associate with the tenant
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] suppression_attributes
    #   An object that contains information about the suppression list
    #   preferences for the tenant. Use this to configure tenant-level
    #   suppression at creation time.
    #   @return [Types::TenantSuppressionAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateTenantRequest AWS API Documentation
    #
    class CreateTenantRequest < Struct.new(
      :tenant_name,
      :tags,
      :suppression_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to associate a resource with a tenant.
    #
    # Resources can be email identities, configuration sets, or email
    # templates. When you associate a resource with a tenant, you can use
    # that resource when sending emails on behalf of that tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to associate the resource with.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to associate with the
    #   tenant.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateTenantResourceAssociationRequest AWS API Documentation
    #
    class CreateTenantResourceAssociationRequest < Struct.new(
      :tenant_name,
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateTenantResourceAssociationResponse AWS API Documentation
    #
    class CreateTenantResourceAssociationResponse < Aws::EmptyStructure; end

    # Information about a newly created tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_id
    #   A unique identifier for the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_arn
    #   The Amazon Resource Name (ARN) of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The date and time when the tenant was created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values)
    #   associated with the tenant.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] sending_status
    #   The status of email sending capability for the tenant.
    #   @return [String]
    #
    # @!attribute [rw] suppression_attributes
    #   An object that contains the suppression list preferences for a
    #   tenant.
    #   @return [Types::TenantSuppressionAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CreateTenantResponse AWS API Documentation
    #
    class CreateTenantResponse < Struct.new(
      :tenant_name,
      :tenant_id,
      :tenant_arn,
      :created_timestamp,
      :tags,
      :sending_status,
      :suppression_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a custom verification email template.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the custom verification email is sent from.
    #   @return [String]
    #
    # @!attribute [rw] template_subject
    #   The subject line of the custom verification email.
    #   @return [String]
    #
    # @!attribute [rw] success_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is successfully verified.
    #   @return [String]
    #
    # @!attribute [rw] failure_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is not successfully verified.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/CustomVerificationEmailTemplateMetadata AWS API Documentation
    #
    class CustomVerificationEmailTemplateMetadata < Struct.new(
      :template_name,
      :from_email_address,
      :template_subject,
      :success_redirection_url,
      :failure_redirection_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the volume of email sent on
    # each day of the analysis period.
    #
    # @!attribute [rw] start_date
    #   The date that the DailyVolume metrics apply to, in Unix time.
    #   @return [Time]
    #
    # @!attribute [rw] volume_statistics
    #   An object that contains inbox placement metrics for a specific day
    #   in the analysis period.
    #   @return [Types::VolumeStatistics]
    #
    # @!attribute [rw] domain_isp_placements
    #   An object that contains inbox placement metrics for a specified day
    #   in the analysis period, broken out by the recipient's email
    #   provider.
    #   @return [Array<Types::DomainIspPlacement>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DailyVolume AWS API Documentation
    #
    class DailyVolume < Struct.new(
      :start_date,
      :volume_statistics,
      :domain_isp_placements)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing additional settings for your VDM configuration as
    # applicable to the Dashboard.
    #
    # @!attribute [rw] engagement_metrics
    #   Specifies the status of your VDM engagement metrics collection. Can
    #   be one of the following:
    #
    #   * `ENABLED` – Amazon SES enables engagement metrics for your
    #     account.
    #
    #   * `DISABLED` – Amazon SES disables engagement metrics for your
    #     account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DashboardAttributes AWS API Documentation
    #
    class DashboardAttributes < Struct.new(
      :engagement_metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing additional settings for your VDM configuration as
    # applicable to the Dashboard.
    #
    # @!attribute [rw] engagement_metrics
    #   Specifies the status of your VDM engagement metrics collection. Can
    #   be one of the following:
    #
    #   * `ENABLED` – Amazon SES enables engagement metrics for the
    #     configuration set.
    #
    #   * `DISABLED` – Amazon SES disables engagement metrics for the
    #     configuration set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DashboardOptions AWS API Documentation
    #
    class DashboardOptions < Struct.new(
      :engagement_metrics)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a dedicated IP address that is associated
    # with your Amazon SES account.
    #
    # To learn more about requesting dedicated IP addresses, see [Requesting
    # and Relinquishing Dedicated IP Addresses][1] in the *Amazon SES
    # Developer Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/dedicated-ip-case.html
    #
    # @!attribute [rw] ip
    #   An IPv4 address.
    #   @return [String]
    #
    # @!attribute [rw] warmup_status
    #   The warm-up status of a dedicated IP address. The status can have
    #   one of the following values:
    #
    #   * `IN_PROGRESS` – The IP address isn't ready to use because the
    #     dedicated IP warm-up process is ongoing.
    #
    #   * `DONE` – The dedicated IP warm-up process is complete, and the IP
    #     address is ready to use.
    #
    #   * `NOT_APPLICABLE` – The warm-up status doesn't apply to this IP
    #     address. This status is used for IP addresses in managed dedicated
    #     IP pools, where Amazon SES automatically handles the warm-up
    #     process.
    #   @return [String]
    #
    # @!attribute [rw] warmup_percentage
    #   Indicates the progress of your dedicated IP warm-up:
    #
    #   * `0-100` – For standard dedicated IP addresses, this shows the
    #     warm-up completion percentage. A value of 100 means the IP address
    #     is fully warmed up and ready for use.
    #
    #   * `-1` – Appears for IP addresses in managed dedicated pools where
    #     Amazon SES automatically handles the warm-up process, making the
    #     percentage not applicable.
    #   @return [Integer]
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool that the IP address is associated
    #   with.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DedicatedIp AWS API Documentation
    #
    class DedicatedIp < Struct.new(
      :ip,
      :warmup_status,
      :warmup_percentage,
      :pool_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a dedicated IP pool.
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool.
    #   @return [String]
    #
    # @!attribute [rw] scaling_mode
    #   The type of the dedicated IP pool.
    #
    #   * `STANDARD` – A dedicated IP pool where you can control which IPs
    #     are part of the pool.
    #
    #   * `MANAGED` – A dedicated IP pool where the reputation and number of
    #     IPs are automatically managed by Amazon SES.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DedicatedIpPool AWS API Documentation
    #
    class DedicatedIpPool < Struct.new(
      :pool_name,
      :scaling_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the default signing scheme, in which Amazon SES API v2
    # doesn't apply S/MIME signing to messages sent with the configuration
    # set.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DefaultSigningScheme AWS API Documentation
    #
    class DefaultSigningScheme < Aws::EmptyStructure; end

    # A request to delete an event destination from a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set that contains the event
    #   destination to delete.
    #   @return [String]
    #
    # @!attribute [rw] event_destination_name
    #   The name of the event destination to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteConfigurationSetEventDestinationRequest AWS API Documentation
    #
    class DeleteConfigurationSetEventDestinationRequest < Struct.new(
      :configuration_set_name,
      :event_destination_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteConfigurationSetEventDestinationResponse AWS API Documentation
    #
    class DeleteConfigurationSetEventDestinationResponse < Aws::EmptyStructure; end

    # A request to delete a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteConfigurationSetRequest AWS API Documentation
    #
    class DeleteConfigurationSetRequest < Struct.new(
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteConfigurationSetResponse AWS API Documentation
    #
    class DeleteConfigurationSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteContactListRequest AWS API Documentation
    #
    class DeleteContactListRequest < Struct.new(
      :contact_list_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteContactListResponse AWS API Documentation
    #
    class DeleteContactListResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list from which the contact should be
    #   removed.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteContactRequest AWS API Documentation
    #
    class DeleteContactRequest < Struct.new(
      :contact_list_name,
      :email_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteContactResponse AWS API Documentation
    #
    class DeleteContactResponse < Aws::EmptyStructure; end

    # Represents a request to delete an existing custom verification email
    # template.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template that you want to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteCustomVerificationEmailTemplateRequest AWS API Documentation
    #
    class DeleteCustomVerificationEmailTemplateRequest < Struct.new(
      :template_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteCustomVerificationEmailTemplateResponse AWS API Documentation
    #
    class DeleteCustomVerificationEmailTemplateResponse < Aws::EmptyStructure; end

    # A request to delete a dedicated IP pool.
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool that you want to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteDedicatedIpPoolRequest AWS API Documentation
    #
    class DeleteDedicatedIpPoolRequest < Struct.new(
      :pool_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteDedicatedIpPoolResponse AWS API Documentation
    #
    class DeleteDedicatedIpPoolResponse < Aws::EmptyStructure; end

    # Represents a request to delete a sending authorization policy for an
    # identity. Sending authorization is an Amazon SES feature that enables
    # you to authorize other senders to use your identities. For
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] policy_name
    #   The name of the policy.
    #
    #   The policy name cannot exceed 64 characters and can only include
    #   alphanumeric characters, dashes, and underscores.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailIdentityPolicyRequest AWS API Documentation
    #
    class DeleteEmailIdentityPolicyRequest < Struct.new(
      :email_identity,
      :policy_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailIdentityPolicyResponse AWS API Documentation
    #
    class DeleteEmailIdentityPolicyResponse < Aws::EmptyStructure; end

    # A request to delete an existing email identity. When you delete an
    # identity, you lose the ability to send email from that identity. You
    # can restore your ability to send email by completing the verification
    # process for the identity again.
    #
    # @!attribute [rw] email_identity
    #   The identity (that is, the email address or domain) to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailIdentityRequest AWS API Documentation
    #
    class DeleteEmailIdentityRequest < Struct.new(
      :email_identity)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailIdentityResponse AWS API Documentation
    #
    class DeleteEmailIdentityResponse < Aws::EmptyStructure; end

    # Represents a request to delete an email template. For more
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html
    #
    # @!attribute [rw] template_name
    #   The name of the template to be deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailTemplateRequest AWS API Documentation
    #
    class DeleteEmailTemplateRequest < Struct.new(
      :template_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteEmailTemplateResponse AWS API Documentation
    #
    class DeleteEmailTemplateResponse < Aws::EmptyStructure; end

    # Represents a request to delete a multi-region endpoint
    # (global-endpoint).
    #
    # @!attribute [rw] endpoint_name
    #   The name of the multi-region endpoint (global-endpoint) to be
    #   deleted.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteMultiRegionEndpointRequest AWS API Documentation
    #
    class DeleteMultiRegionEndpointRequest < Struct.new(
      :endpoint_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] status
    #   A status of the multi-region endpoint (global-endpoint) right after
    #   the delete request.
    #
    #   * `CREATING` – The resource is being provisioned.
    #
    #   * `READY` – The resource is ready to use.
    #
    #   * `FAILED` – The resource failed to be provisioned.
    #
    #   * `DELETING` – The resource is being deleted as requested.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteMultiRegionEndpointResponse AWS API Documentation
    #
    class DeleteMultiRegionEndpointResponse < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to remove an email address from the suppression list for
    # your account or for a specific tenant.
    #
    # @!attribute [rw] email_address
    #   The suppressed email destination to remove from the suppression list
    #   for your account or for the specified tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant whose suppression list you want to remove the
    #   address from. If you omit this parameter, the address is removed
    #   from the account-level suppression list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteSuppressedDestinationRequest AWS API Documentation
    #
    class DeleteSuppressedDestinationRequest < Struct.new(
      :email_address,
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteSuppressedDestinationResponse AWS API Documentation
    #
    class DeleteSuppressedDestinationResponse < Aws::EmptyStructure; end

    # Represents a request to delete a tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteTenantRequest AWS API Documentation
    #
    class DeleteTenantRequest < Struct.new(
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to delete an association between a tenant and a
    # resource.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to remove the resource association from.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to remove from the
    #   tenant association.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteTenantResourceAssociationRequest AWS API Documentation
    #
    class DeleteTenantResourceAssociationRequest < Struct.new(
      :tenant_name,
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteTenantResourceAssociationResponse AWS API Documentation
    #
    class DeleteTenantResourceAssociationResponse < Aws::EmptyStructure; end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeleteTenantResponse AWS API Documentation
    #
    class DeleteTenantResponse < Aws::EmptyStructure; end

    # An object that contains metadata related to a predictive inbox
    # placement test.
    #
    # @!attribute [rw] report_id
    #   A unique string that identifies the predictive inbox placement test.
    #   @return [String]
    #
    # @!attribute [rw] report_name
    #   A name that helps you identify a predictive inbox placement test
    #   report.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   The subject line for an email that you submitted in a predictive
    #   inbox placement test.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The sender address that you specified for the predictive inbox
    #   placement test.
    #   @return [String]
    #
    # @!attribute [rw] create_date
    #   The date and time when the predictive inbox placement test was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] deliverability_test_status
    #   The status of the predictive inbox placement test. If the status is
    #   `IN_PROGRESS`, then the predictive inbox placement test is currently
    #   running. Predictive inbox placement tests are usually complete
    #   within 24 hours of creating the test. If the status is `COMPLETED`,
    #   then the test is finished, and you can use the
    #   `GetDeliverabilityTestReport` operation to view the results of the
    #   test.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeliverabilityTestReport AWS API Documentation
    #
    class DeliverabilityTestReport < Struct.new(
      :report_id,
      :report_name,
      :subject,
      :from_email_address,
      :create_date,
      :deliverability_test_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The delivery attributes that apply to your Amazon SES account in the
    # current Amazon Web Services Region.
    #
    # @!attribute [rw] shared_pool_delivery_mode
    #   The shared pool delivery mode for your Amazon SES account in the
    #   current Amazon Web Services Region. This mode applies to email that
    #   you send from shared IP addresses. Can be one of the following:
    #
    #   * `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #     when it improves your deliverability, also uses Amazon SES shared
    #     IP addresses with established sending history in other Amazon Web
    #     Services Regions within the same Amazon Web Services partition.
    #
    #   * `REGIONAL` – Amazon SES delivers your email only from shared IP
    #     addresses in your sending Region.
    #
    #   Accounts that start sending in a Region on or after the launch of
    #   Global Shared Delivery use `GLOBAL` in that Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeliveryAttributes AWS API Documentation
    #
    class DeliveryAttributes < Struct.new(
      :shared_pool_delivery_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # The delivery options that apply to email that you send with a
    # configuration set. They include the dedicated IP pool, the TLS policy,
    # the maximum delivery time, and the shared pool delivery mode.
    #
    # @!attribute [rw] tls_policy
    #   Specifies whether messages that use the configuration set are
    #   required to use Transport Layer Security (TLS). If the value is
    #   `REQUIRE`, messages are only delivered if a TLS connection can be
    #   established. If the value is `OPTIONAL`, messages can be delivered
    #   in plain text if a TLS connection can't be established.
    #   @return [String]
    #
    # @!attribute [rw] sending_pool_name
    #   The name of the dedicated IP pool to associate with the
    #   configuration set.
    #   @return [String]
    #
    # @!attribute [rw] max_delivery_seconds
    #   The maximum amount of time, in seconds, that Amazon SES API v2 will
    #   attempt delivery of email. If specified, the value must greater than
    #   or equal to 300 seconds (5 minutes) and less than or equal to 50400
    #   seconds (840 minutes).
    #   @return [Integer]
    #
    # @!attribute [rw] shared_pool_delivery_mode
    #   The shared pool delivery mode for email that you send with the
    #   configuration set from shared IP addresses. This setting overrides
    #   the shared pool delivery mode of your account. Can be one of the
    #   following:
    #
    #   * `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #     when it improves your deliverability, also uses Amazon SES shared
    #     IP addresses with established sending history in other Amazon Web
    #     Services Regions within the same Amazon Web Services partition.
    #
    #   * `REGIONAL` – Amazon SES delivers your email only from shared IP
    #     addresses in your sending Region.
    #
    #   * `ACCOUNT` – The configuration set uses the shared pool delivery
    #     mode of your account.
    #
    #   If you don't specify a value, the configuration set uses the shared
    #   pool delivery mode of your account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DeliveryOptions AWS API Documentation
    #
    class DeliveryOptions < Struct.new(
      :tls_policy,
      :sending_pool_name,
      :max_delivery_seconds,
      :shared_pool_delivery_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that describes the recipients for an email.
    #
    # <note markdown="1"> Amazon SES does not support the SMTPUTF8 extension, as described in
    # [RFC6531][1]. For this reason, the *local part* of a destination email
    # address (the part of the email address that precedes the @ sign) may
    # only contain [7-bit ASCII characters][2]. If the *domain part* of an
    # address (the part after the @ sign) contains non-ASCII characters,
    # they must be encoded using Punycode, as described in [RFC3492][3].
    #
    #  </note>
    #
    #
    #
    # [1]: https://tools.ietf.org/html/rfc6531
    # [2]: https://en.wikipedia.org/wiki/Email_address#Local-part
    # [3]: https://tools.ietf.org/html/rfc3492.html
    #
    # @!attribute [rw] to_addresses
    #   An array that contains the email addresses of the "To" recipients
    #   for the email.
    #   @return [Array<String>]
    #
    # @!attribute [rw] cc_addresses
    #   An array that contains the email addresses of the "CC" (carbon
    #   copy) recipients for the email.
    #   @return [Array<String>]
    #
    # @!attribute [rw] bcc_addresses
    #   An array that contains the email addresses of the "BCC" (blind
    #   carbon copy) recipients for the email.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Destination AWS API Documentation
    #
    class Destination < Struct.new(
      :to_addresses,
      :cc_addresses,
      :bcc_addresses)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains configuration details of multi-region endpoint
    # (global-endpoint).
    #
    # @!attribute [rw] routes_details
    #   A list of route configuration details. Must contain exactly one
    #   route configuration.
    #   @return [Array<Types::RouteDetails>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Details AWS API Documentation
    #
    class Details < Struct.new(
      :routes_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to remove the association between an S/MIME certificate and
    # an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity whose certificate association you want to remove.
    #   @return [String]
    #
    # @!attribute [rw] from_address
    #   The email address whose certificate association you want to remove.
    #   This value is required when the email identity is a domain. When the
    #   email identity is an email address, this value is optional.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DisassociateEmailIdentityCertificateRequest AWS API Documentation
    #
    class DisassociateEmailIdentityCertificateRequest < Struct.new(
      :email_identity,
      :from_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DisassociateEmailIdentityCertificateResponse AWS API Documentation
    #
    class DisassociateEmailIdentityCertificateResponse < Aws::EmptyStructure; end

    # An object that contains information about the DKIM authentication
    # status for an email identity.
    #
    # Amazon SES determines the authentication status by searching for
    # specific records in the DNS configuration for the domain. If you used
    # [Easy DKIM][1] to set up DKIM authentication, Amazon SES tries to find
    # three unique CNAME records in the DNS configuration for your domain.
    # If you provided a public key to perform DKIM authentication, Amazon
    # SES tries to find a TXT record that uses the selector that you
    # specified. The value of the TXT record must be a public key that's
    # paired with the private key that you specified in the process of
    # creating the identity
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #
    # @!attribute [rw] signing_enabled
    #   If the value is `true`, then the messages that you send from the
    #   identity are signed using DKIM. If the value is `false`, then the
    #   messages that you send from the identity aren't DKIM-signed.
    #   @return [Boolean]
    #
    # @!attribute [rw] status
    #   Describes whether or not Amazon SES has successfully located the
    #   DKIM records in the DNS records for the domain. The status can be
    #   one of the following:
    #
    #   * `PENDING` – The verification process was initiated, but Amazon SES
    #     hasn't yet detected the DKIM records in the DNS configuration for
    #     the domain.
    #
    #   * `SUCCESS` – The verification process completed successfully.
    #
    #   * `FAILED` – The verification process failed. This typically occurs
    #     when Amazon SES fails to find the DKIM records in the DNS
    #     configuration of the domain.
    #
    #   * `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #     from determining the DKIM authentication status of the domain.
    #
    #   * `NOT_STARTED` – The DKIM verification process hasn't been
    #     initiated for the domain.
    #   @return [String]
    #
    # @!attribute [rw] tokens
    #   If you used [Easy DKIM][1] to configure DKIM authentication for the
    #   domain, then this object contains a set of unique strings that you
    #   use to create a set of CNAME records that you add to the DNS
    #   configuration for your domain. When Amazon SES detects these records
    #   in the DNS configuration for your domain, the DKIM authentication
    #   process is complete.
    #
    #   If you configured DKIM authentication for the domain by providing
    #   your own public-private key pair, then this object contains the
    #   selector for the public key.
    #
    #   Regardless of the DKIM authentication method you use, Amazon SES
    #   searches for the appropriate records in the DNS configuration of the
    #   domain for up to 72 hours.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] signing_hosted_zone
    #   The hosted zone where Amazon SES publishes the DKIM public key TXT
    #   records for this email identity. This value indicates the DNS zone
    #   that customers must reference when configuring their CNAME records
    #   for DKIM authentication.
    #
    #   When configuring DKIM for your domain, create CNAME records in your
    #   DNS that point to the selectors in this hosted zone. For example:
    #
    #   ` selector1._domainkey.yourdomain.com CNAME
    #   selector1.<SigningHostedZone> `
    #
    #   ` selector2._domainkey.yourdomain.com CNAME
    #   selector2.<SigningHostedZone> `
    #
    #   ` selector3._domainkey.yourdomain.com CNAME
    #   selector3.<SigningHostedZone> `
    #   @return [String]
    #
    # @!attribute [rw] signing_attributes_origin
    #   A string that indicates how DKIM was configured for the identity.
    #   These are the possible values:
    #
    #   * `AWS_SES` – Indicates that DKIM was configured for the identity by
    #     using [Easy DKIM][1].
    #
    #   * `EXTERNAL` – Indicates that DKIM was configured for the identity
    #     by using Bring Your Own DKIM (BYODKIM).
    #
    #   * `AWS_SES_<REGION>` – Indicates that DKIM was configured for the
    #     identity by replicating the signing attributes of a parent
    #     identity in another Amazon Web Services Region, using
    #     [Deterministic Easy-DKIM (DEED)][2]. `<REGION>` is the Amazon Web
    #     Services Region of the parent identity, in uppercase with each
    #     hyphen replaced by an underscore. Amazon SES uses this format for
    #     every Amazon Web Services Region in which it supports DEED. For
    #     example, a parent identity in `us-east-1` is reported as
    #     `AWS_SES_US_EAST_1`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   [2]: https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-deed.html
    #   @return [String]
    #
    # @!attribute [rw] next_signing_key_length
    #   \[Easy DKIM\] The key length of the future DKIM key pair to be
    #   generated. This can be changed at most once per day.
    #   @return [String]
    #
    # @!attribute [rw] current_signing_key_length
    #   \[Easy DKIM\] The key length of the DKIM key pair in use.
    #   @return [String]
    #
    # @!attribute [rw] last_key_generation_timestamp
    #   \[Easy DKIM\] The last time a key pair was generated for this
    #   identity.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DkimAttributes AWS API Documentation
    #
    class DkimAttributes < Struct.new(
      :signing_enabled,
      :status,
      :tokens,
      :signing_hosted_zone,
      :signing_attributes_origin,
      :next_signing_key_length,
      :current_signing_key_length,
      :last_key_generation_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains configuration for Bring Your Own DKIM
    # (BYODKIM), or, for Easy DKIM
    #
    # @!attribute [rw] domain_signing_selector
    #   \[Bring Your Own DKIM\] A string that's used to identify a public
    #   key in the DNS configuration for a domain.
    #   @return [String]
    #
    # @!attribute [rw] domain_signing_private_key
    #   \[Bring Your Own DKIM\] A private key that's used to generate a
    #   DKIM signature.
    #
    #   The private key must use 1024 or 2048-bit RSA encryption, and must
    #   be encoded using base64 encoding.
    #   @return [String]
    #
    # @!attribute [rw] next_signing_key_length
    #   \[Easy DKIM\] The key length of the future DKIM key pair to be
    #   generated. This can be changed at most once per day.
    #   @return [String]
    #
    # @!attribute [rw] domain_signing_attributes_origin
    #   The attribute to use for configuring DKIM for the identity depends
    #   on the operation:
    #
    #   1.  For `PutEmailIdentityDkimSigningAttributes`:
    #
    #       * None of the values are allowed - use the [
    #         `SigningAttributesOrigin` ][1] parameter instead
    #
    #       ^
    #   2.  For `CreateEmailIdentity` when replicating a parent identity's
    #       DKIM configuration:
    #
    #       * Allowed values: All values except `AWS_SES` and `EXTERNAL`
    #
    #       ^
    #
    #   * `AWS_SES` – Configure DKIM for the identity by using Easy DKIM.
    #
    #   * `EXTERNAL` – Configure DKIM for the identity by using Bring Your
    #     Own DKIM (BYODKIM).
    #
    #   * `AWS_SES_<REGION>` – Configure DKIM for the identity by
    #     replicating the signing attributes of a parent identity in another
    #     Amazon Web Services Region, using [Deterministic Easy-DKIM
    #     (DEED)][2]. Replace `<REGION>` with the Amazon Web Services Region
    #     of the parent identity, in uppercase with each hyphen replaced by
    #     an underscore. You can specify any Amazon Web Services Region in
    #     which Amazon SES supports DEED. For example, to replicate from a
    #     parent identity in `us-east-1`, specify `AWS_SES_US_EAST_1`.
    #
    #     <note markdown="1"> The parent identity must already exist in the specified Amazon Web
    #     Services Region and have Easy DKIM configured.
    #
    #      </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_PutEmailIdentityDkimSigningAttributes.html#SES-PutEmailIdentityDkimSigningAttributes-request-SigningAttributesOrigin
    #   [2]: https://docs.aws.amazon.com/ses/latest/dg/send-email-authentication-dkim-deed.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DkimSigningAttributes AWS API Documentation
    #
    class DkimSigningAttributes < Struct.new(
      :domain_signing_selector,
      :domain_signing_private_key,
      :next_signing_key_length,
      :domain_signing_attributes_origin)
      SENSITIVE = [:domain_signing_private_key]
      include Aws::Structure
    end

    # Requests a BIMI record for the identity, that Amazon SES recommends at
    # `default._bimi` below the domain identity.
    #
    # @!attribute [rw] logo_url
    #   The HTTPS URL of the brand logo to reference in the BIMI record.
    #   This value is required when you request a BIMI record.
    #   @return [String]
    #
    # @!attribute [rw] certificate_url
    #   The HTTPS URL of the Verified Mark Certificate (VMC) to reference in
    #   the BIMI record. This value is optional.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupBimi AWS API Documentation
    #
    class DnsSetupBimi < Struct.new(
      :logo_url,
      :certificate_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # Requests the Easy DKIM CNAME records for the identity. To request
    # these records, include this empty structure in the request.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupDkim AWS API Documentation
    #
    class DnsSetupDkim < Aws::EmptyStructure; end

    # Requests a DMARC record for the identity. To request this record,
    # include this empty structure in the request.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupDmarc AWS API Documentation
    #
    class DnsSetupDmarc < Aws::EmptyStructure; end

    # Requests the MX and SPF records for the identity's custom MAIL FROM
    # domain. To request these records, include this empty structure in the
    # request.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupMailFrom AWS API Documentation
    #
    class DnsSetupMailFrom < Aws::EmptyStructure; end

    # The DNS provider of the domain doesn't support automatic setup. This
    # can happen because Amazon SES couldn't identify a provider that
    # offers automatic setup for the domain, or the provider it found isn't
    # one Amazon SES supports.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupNotSupportedException AWS API Documentation
    #
    class DnsSetupNotSupportedException < Aws::EmptyStructure; end

    # The outcome for each requested record set. There is one entry for each
    # block supplied in the request.
    #
    # @!attribute [rw] dkim
    #   The outcome for the Easy DKIM record set. This entry is present only
    #   when you request DKIM. The value can be one of the following:
    #
    #   * `INCLUDED` – The identity uses Easy DKIM.
    #
    #   * `SKIPPED` with the reason `EXTERNAL_KEY` – The identity doesn't
    #     use Easy DKIM for signing.
    #
    #   * `SKIPPED` with the reason `NOT_CONFIGURED` – The identity has no
    #     DKIM configured.
    #   @return [Types::DnsSetupRecordsResult]
    #
    # @!attribute [rw] mail_from
    #   The outcome for the custom MAIL FROM record set. This entry is
    #   present only when you request MAIL FROM. The value can be one of the
    #   following:
    #
    #   * `INCLUDED` – The identity has a custom MAIL FROM domain below the
    #     identity.
    #
    #   * `SKIPPED` with the reason `NOT_CONFIGURED` – The identity has no
    #     custom MAIL FROM domain.
    #
    #   * `SKIPPED` with the reason `CONFLICT` – The custom MAIL FROM domain
    #     isn't below the identity.
    #   @return [Types::DnsSetupRecordsResult]
    #
    # @!attribute [rw] dmarc
    #   The outcome for the DMARC record set. This entry is present only
    #   when you request DMARC. The value can be one of the following:
    #
    #   * `INCLUDED` – No DMARC record exists at the identity, or at a
    #     parent domain whose DMARC policy a receiver would apply.
    #
    #   * `SKIPPED` with the reason `EXISTING_RECORD` – A DMARC record
    #     already exists there.
    #
    #   * `SKIPPED` with the reason `CONFLICT` – Amazon SES can't resolve
    #     the DNS name.
    #   @return [Types::DnsSetupRecordsResult]
    #
    # @!attribute [rw] tracking
    #   The outcome for the open and click tracking record set. This entry
    #   is present only when you request tracking. The value can be one of
    #   the following:
    #
    #   * `INCLUDED` – The tracking subdomain holds no record.
    #
    #   * `SKIPPED` with the reason `EXISTING_RECORD` – The tracking
    #     subdomain already holds a record.
    #
    #   * `SKIPPED` with the reason `CONFLICT` – The tracking subdomain is
    #     the same as the custom MAIL FROM domain, or Amazon SES can't
    #     resolve the DNS name.
    #   @return [Types::DnsSetupRecordsResult]
    #
    # @!attribute [rw] bimi
    #   The outcome for the BIMI record set. This entry is present only when
    #   you request BIMI. The value can be one of the following:
    #
    #   * `INCLUDED` – No BIMI record exists at `default._bimi` below the
    #     identity or inherited from its organizational domain.
    #
    #   * `SKIPPED` with the reason `EXISTING_RECORD` – A BIMI record
    #     already exists there.
    #
    #   * `SKIPPED` with the reason `CONFLICT` – Amazon SES can't resolve
    #     the DNS name.
    #   @return [Types::DnsSetupRecordsResult]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupRecords AWS API Documentation
    #
    class DnsSetupRecords < Struct.new(
      :dkim,
      :mail_from,
      :dmarc,
      :tracking,
      :bimi)
      SENSITIVE = []
      include Aws::Structure
    end

    # The outcome for a single requested record set. The `Reason` field is
    # present only when `Outcome` is `SKIPPED`.
    #
    # @!attribute [rw] outcome
    #   Specifies whether the records for this set are included in the URL.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason the record set was skipped. This field is present only
    #   when `Outcome` is `SKIPPED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupRecordsResult AWS API Documentation
    #
    class DnsSetupRecordsResult < Struct.new(
      :outcome,
      :reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # Requests the open and click tracking CNAME record for the identity.
    # Amazon SES recommends this record at `SubdomainPrefix` below the
    # domain identity.
    #
    # @!attribute [rw] subdomain_prefix
    #   The subdomain where the open and click tracking record is published,
    #   below the domain identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DnsSetupTracking AWS API Documentation
    #
    class DnsSetupTracking < Struct.new(
      :subdomain_prefix)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the deliverability data for a specific
    # campaign. This data is available for a campaign only if the campaign
    # sent email by using a domain that the Deliverability dashboard is
    # enabled for (`PutDeliverabilityDashboardOption` operation).
    #
    # @!attribute [rw] campaign_id
    #   The unique identifier for the campaign. The Deliverability dashboard
    #   automatically generates and assigns this identifier to a campaign.
    #   @return [String]
    #
    # @!attribute [rw] image_url
    #   The URL of an image that contains a snapshot of the email message
    #   that was sent.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   The subject line, or title, of the email message.
    #   @return [String]
    #
    # @!attribute [rw] from_address
    #   The verified email address that the email message was sent from.
    #   @return [String]
    #
    # @!attribute [rw] sending_ips
    #   The IP addresses that were used to send the email message.
    #   @return [Array<String>]
    #
    # @!attribute [rw] first_seen_date_time
    #   The first time when the email message was delivered to any
    #   recipient's inbox. This value can help you determine how long it
    #   took for a campaign to deliver an email message.
    #   @return [Time]
    #
    # @!attribute [rw] last_seen_date_time
    #   The last time when the email message was delivered to any
    #   recipient's inbox. This value can help you determine how long it
    #   took for a campaign to deliver an email message.
    #   @return [Time]
    #
    # @!attribute [rw] inbox_count
    #   The number of email messages that were delivered to recipients’
    #   inboxes.
    #   @return [Integer]
    #
    # @!attribute [rw] spam_count
    #   The number of email messages that were delivered to recipients'
    #   spam or junk mail folders.
    #   @return [Integer]
    #
    # @!attribute [rw] read_rate
    #   The percentage of email messages that were opened by recipients. Due
    #   to technical limitations, this value only includes recipients who
    #   opened the message by using an email client that supports images.
    #   @return [Float]
    #
    # @!attribute [rw] delete_rate
    #   The percentage of email messages that were deleted by recipients,
    #   without being opened first. Due to technical limitations, this value
    #   only includes recipients who opened the message by using an email
    #   client that supports images.
    #   @return [Float]
    #
    # @!attribute [rw] read_delete_rate
    #   The percentage of email messages that were opened and then deleted
    #   by recipients. Due to technical limitations, this value only
    #   includes recipients who opened the message by using an email client
    #   that supports images.
    #   @return [Float]
    #
    # @!attribute [rw] projected_volume
    #   The projected number of recipients that the email message was sent
    #   to.
    #   @return [Integer]
    #
    # @!attribute [rw] esps
    #   The major email providers who handled the email message.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DomainDeliverabilityCampaign AWS API Documentation
    #
    class DomainDeliverabilityCampaign < Struct.new(
      :campaign_id,
      :image_url,
      :subject,
      :from_address,
      :sending_ips,
      :first_seen_date_time,
      :last_seen_date_time,
      :inbox_count,
      :spam_count,
      :read_rate,
      :delete_rate,
      :read_delete_rate,
      :projected_volume,
      :esps)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the Deliverability dashboard
    # subscription for a verified domain that you use to send email and
    # currently has an active Deliverability dashboard subscription. If a
    # Deliverability dashboard subscription is active for a domain, you gain
    # access to reputation, inbox placement, and other metrics for the
    # domain.
    #
    # @!attribute [rw] domain
    #   A verified domain that’s associated with your Amazon Web Services
    #   account and currently has an active Deliverability dashboard
    #   subscription.
    #   @return [String]
    #
    # @!attribute [rw] subscription_start_date
    #   The date when you enabled the Deliverability dashboard for the
    #   domain.
    #   @return [Time]
    #
    # @!attribute [rw] inbox_placement_tracking_option
    #   An object that contains information about the inbox placement data
    #   settings for the domain.
    #   @return [Types::InboxPlacementTrackingOption]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DomainDeliverabilityTrackingOption AWS API Documentation
    #
    class DomainDeliverabilityTrackingOption < Struct.new(
      :domain,
      :subscription_start_date,
      :inbox_placement_tracking_option)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains inbox placement data for email sent from one
    # of your email domains to a specific email provider.
    #
    # @!attribute [rw] isp_name
    #   The name of the email provider that the inbox placement data applies
    #   to.
    #   @return [String]
    #
    # @!attribute [rw] inbox_raw_count
    #   The total number of messages that were sent from the selected domain
    #   to the specified email provider that arrived in recipients'
    #   inboxes.
    #   @return [Integer]
    #
    # @!attribute [rw] spam_raw_count
    #   The total number of messages that were sent from the selected domain
    #   to the specified email provider that arrived in recipients' spam or
    #   junk mail folders.
    #   @return [Integer]
    #
    # @!attribute [rw] inbox_percentage
    #   The percentage of messages that were sent from the selected domain
    #   to the specified email provider that arrived in recipients'
    #   inboxes.
    #   @return [Float]
    #
    # @!attribute [rw] spam_percentage
    #   The percentage of messages that were sent from the selected domain
    #   to the specified email provider that arrived in recipients' spam or
    #   junk mail folders.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/DomainIspPlacement AWS API Documentation
    #
    class DomainIspPlacement < Struct.new(
      :isp_name,
      :inbox_raw_count,
      :spam_raw_count,
      :inbox_percentage,
      :spam_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains individual validation checks performed on an email address.
    #
    # @!attribute [rw] has_valid_syntax
    #   Checks that the email address follows proper RFC standards and
    #   contains valid characters in the correct format.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] has_valid_dns_records
    #   Checks that the domain exists, has valid DNS records, and is
    #   conﬁgured to receive email.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] mailbox_exists
    #   Checks that the mailbox exists and can receive messages without
    #   actually sending an email.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] is_role_address
    #   Identiﬁes role-based addresses (such as admin@, support@, or info@)
    #   that may have lower engagement rates.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] is_disposable
    #   Checks disposable or temporary email addresses that could negatively
    #   impact your sender reputation.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] is_random_input
    #   Checks if the input appears to be random text.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailAddressInsightsMailboxEvaluations AWS API Documentation
    #
    class EmailAddressInsightsMailboxEvaluations < Struct.new(
      :has_valid_syntax,
      :has_valid_dns_records,
      :mailbox_exists,
      :is_role_address,
      :is_disposable,
      :is_random_input)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the overall validation verdict for an email address.
    #
    # @!attribute [rw] confidence_verdict
    #   The confidence level of the validation verdict.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailAddressInsightsVerdict AWS API Documentation
    #
    class EmailAddressInsightsVerdict < Struct.new(
      :confidence_verdict)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the email address validation options for a
    # contact list import job.
    #
    # When validation is enabled, Amazon SES doesn't import a contact whose
    # email address is on the account-level suppression list, or whose email
    # address validation confidence is below `ConfidenceVerdictThreshold`.
    # Each contact that isn't imported is counted in `FailedRecordsCount`
    # and listed, with the reason, in the failed records file of the import
    # job.
    #
    # To create an import job with validation enabled, you need permission
    # for `ses:GetEmailAddressInsights` and `ses:GetSuppressedDestination`,
    # in addition to `ses:CreateImportJob`.
    #
    # @!attribute [rw] status
    #   Specifies whether Amazon SES validates the email addresses of the
    #   import job. If the value is `ENABLED`, Amazon SES validates each
    #   email address before it imports the contact. If the value is
    #   `DISABLED`, Amazon SES imports the contacts without validation and
    #   ignores `ConfidenceVerdictThreshold`.
    #   @return [String]
    #
    # @!attribute [rw] confidence_verdict_threshold
    #   The lowest email address validation confidence for which Amazon SES
    #   imports a contact. If you don't specify a value, Amazon SES uses
    #   `MANAGED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailAddressValidation AWS API Documentation
    #
    class EmailAddressValidation < Struct.new(
      :status,
      :confidence_verdict_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the entire content of the email, including the
    # message headers, body content, and attachments. For a simple email
    # message, you specify the subject and provide both text and HTML
    # versions of the message body. You can also add attachments to simple
    # and templated messages. For a raw message, you provide a complete
    # MIME-formatted message, which can include custom headers and
    # attachments.
    #
    # @!attribute [rw] simple
    #   The simple email message. The message consists of a subject, message
    #   body and attachments list.
    #   @return [Types::Message]
    #
    # @!attribute [rw] raw
    #   The raw email message. The message has to meet the following
    #   criteria:
    #
    #   * The message has to contain a header and a body, separated by one
    #     blank line.
    #
    #   * All of the required header fields must be present in the message.
    #
    #   * Each part of a multipart MIME message must be formatted properly.
    #
    #   * If you include attachments, they must be in a file format that the
    #     Amazon SES API v2 supports.
    #
    #   * The raw data of the message needs to base64-encoded if you are
    #     accessing Amazon SES directly through the HTTPS interface. If you
    #     are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    #     takes care of the base 64-encoding for you.
    #
    #   * If any of the MIME parts in your message contain content that is
    #     outside of the 7-bit ASCII character range, you should encode that
    #     content to ensure that recipients' email clients render the
    #     message properly.
    #
    #   * The length of any single line of text in the message can't exceed
    #     1,000 characters. This restriction is defined in [RFC 5321][1].
    #
    #
    #
    #   [1]: https://tools.ietf.org/html/rfc5321
    #   @return [Types::RawMessage]
    #
    # @!attribute [rw] template
    #   The template to use for the email message.
    #   @return [Types::Template]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailContent AWS API Documentation
    #
    class EmailContent < Struct.new(
      :simple,
      :raw,
      :template)
      SENSITIVE = []
      include Aws::Structure
    end

    # An email's insights contain metadata and delivery information about a
    # specific email.
    #
    # @!attribute [rw] destination
    #   The recipient of the email.
    #   @return [String]
    #
    # @!attribute [rw] isp
    #   The recipient's ISP (e.g., `Gmail`, `Yahoo`, etc.).
    #   @return [String]
    #
    # @!attribute [rw] events
    #   A list of events associated with the sent email.
    #   @return [Array<Types::InsightsEvent>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailInsights AWS API Documentation
    #
    class EmailInsights < Struct.new(
      :destination,
      :isp,
      :events)
      SENSITIVE = [:destination]
      include Aws::Structure
    end

    # The content of the email, composed of a subject line, an HTML part,
    # and a text-only part.
    #
    # @!attribute [rw] subject
    #   The subject line of the email.
    #   @return [String]
    #
    # @!attribute [rw] text
    #   The email body that will be visible to recipients whose email
    #   clients do not display HTML.
    #   @return [String]
    #
    # @!attribute [rw] html
    #   The HTML body of the email.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailTemplateContent AWS API Documentation
    #
    class EmailTemplateContent < Struct.new(
      :subject,
      :text,
      :html)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about an email template.
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The time and date the template was created.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EmailTemplateMetadata AWS API Documentation
    #
    class EmailTemplateMetadata < Struct.new(
      :template_name,
      :created_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines an Amazon EventBridge destination for email
    # events. You can use Amazon EventBridge to send notifications when
    # certain email events occur.
    #
    # @!attribute [rw] event_bus_arn
    #   The Amazon Resource Name (ARN) of the Amazon EventBridge bus to
    #   publish email events to. Only the default bus is supported.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EventBridgeDestination AWS API Documentation
    #
    class EventBridgeDestination < Struct.new(
      :event_bus_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # In the Amazon SES API v2, *events* include message sends, deliveries,
    # opens, clicks, bounces, complaints and delivery delays. *Event
    # destinations* are places that you can send information about these
    # events to. For example, you can send event data to Amazon SNS to
    # receive notifications when you receive bounces or complaints, or you
    # can use Amazon Kinesis Data Firehose to stream data to Amazon S3 for
    # long-term storage.
    #
    # @!attribute [rw] name
    #   A name that identifies the event destination.
    #   @return [String]
    #
    # @!attribute [rw] enabled
    #   If `true`, the event destination is enabled. When the event
    #   destination is enabled, the specified event types are sent to the
    #   destinations in this `EventDestinationDefinition`.
    #
    #   If `false`, the event destination is disabled. When the event
    #   destination is disabled, events aren't sent to the specified
    #   destinations.
    #   @return [Boolean]
    #
    # @!attribute [rw] matching_event_types
    #   The types of events that Amazon SES sends to the specified event
    #   destinations.
    #
    #   * `SEND` - The send request was successful and SES will attempt to
    #     deliver the message to the recipient’s mail server. (If
    #     account-level or global suppression is being used, SES will still
    #     count it as a send, but delivery is suppressed.)
    #
    #   * `REJECT` - SES accepted the email, but determined that it
    #     contained a virus and didn’t attempt to deliver it to the
    #     recipient’s mail server.
    #
    #   * `BOUNCE` - (*Hard bounce*) The recipient's mail server
    #     permanently rejected the email. (*Soft bounces* are only included
    #     when SES fails to deliver the email after retrying for a period of
    #     time.)
    #
    #   * `COMPLAINT` - The email was successfully delivered to the
    #     recipient’s mail server, but the recipient marked it as spam.
    #
    #   * `DELIVERY` - SES successfully delivered the email to the
    #     recipient's mail server.
    #
    #   * `OPEN` - The recipient received the message and opened it in their
    #     email client.
    #
    #   * `CLICK` - The recipient clicked one or more links in the email.
    #
    #   * `RENDERING_FAILURE` - The email wasn't sent because of a template
    #     rendering issue. This event type can occur when template data is
    #     missing, or when there is a mismatch between template parameters
    #     and data. (This event type only occurs when you send email using
    #     the [ `SendEmail` ][1] or [ `SendBulkEmail` ][2] API operations.)
    #
    #   * `DELIVERY_DELAY` - The email couldn't be delivered to the
    #     recipient’s mail server because a temporary issue occurred.
    #     Delivery delays can occur, for example, when the recipient's
    #     inbox is full, or when the receiving email server experiences a
    #     transient issue.
    #
    #   * `SUBSCRIPTION` - The email was successfully delivered, but the
    #     recipient updated their subscription preferences by clicking on an
    #     *unsubscribe* link as part of your [subscription management][3].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_SendEmail.html
    #   [2]: https://docs.aws.amazon.com/ses/latest/APIReference-V2/API_SendBulkEmail.html
    #   [3]: https://docs.aws.amazon.com/ses/latest/dg/sending-email-subscription-management.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] kinesis_firehose_destination
    #   An object that defines an Amazon Kinesis Data Firehose destination
    #   for email events. You can use Amazon Kinesis Data Firehose to stream
    #   data to other services, such as Amazon S3 and Amazon Redshift.
    #   @return [Types::KinesisFirehoseDestination]
    #
    # @!attribute [rw] cloud_watch_destination
    #   An object that defines an Amazon CloudWatch destination for email
    #   events. You can use Amazon CloudWatch to monitor and gain insights
    #   on your email sending metrics.
    #   @return [Types::CloudWatchDestination]
    #
    # @!attribute [rw] sns_destination
    #   An object that defines an Amazon SNS destination for email events.
    #   You can use Amazon SNS to send notifications when certain email
    #   events occur.
    #   @return [Types::SnsDestination]
    #
    # @!attribute [rw] event_bridge_destination
    #   An object that defines an Amazon EventBridge destination for email
    #   events. You can use Amazon EventBridge to send notifications when
    #   certain email events occur.
    #   @return [Types::EventBridgeDestination]
    #
    # @!attribute [rw] pinpoint_destination
    #   An object that defines an Amazon Pinpoint project destination for
    #   email events. You can send email event data to a Amazon Pinpoint
    #   project to view metrics using the Transactional Messaging dashboards
    #   that are built in to Amazon Pinpoint. For more information, see
    #   [Transactional Messaging Charts][1] in the *Amazon Pinpoint User
    #   Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html
    #   @return [Types::PinpointDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EventDestination AWS API Documentation
    #
    class EventDestination < Struct.new(
      :name,
      :enabled,
      :matching_event_types,
      :kinesis_firehose_destination,
      :cloud_watch_destination,
      :sns_destination,
      :event_bridge_destination,
      :pinpoint_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the event destination. Specifically, it defines
    # which services receive events from emails sent using the configuration
    # set that the event destination is associated with. Also defines the
    # types of events that are sent to the event destination.
    #
    # @!attribute [rw] enabled
    #   If `true`, the event destination is enabled. When the event
    #   destination is enabled, the specified event types are sent to the
    #   destinations in this `EventDestinationDefinition`.
    #
    #   If `false`, the event destination is disabled. When the event
    #   destination is disabled, events aren't sent to the specified
    #   destinations.
    #   @return [Boolean]
    #
    # @!attribute [rw] matching_event_types
    #   An array that specifies which events the Amazon SES API v2 should
    #   send to the destinations in this `EventDestinationDefinition`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] kinesis_firehose_destination
    #   An object that defines an Amazon Kinesis Data Firehose destination
    #   for email events. You can use Amazon Kinesis Data Firehose to stream
    #   data to other services, such as Amazon S3 and Amazon Redshift.
    #   @return [Types::KinesisFirehoseDestination]
    #
    # @!attribute [rw] cloud_watch_destination
    #   An object that defines an Amazon CloudWatch destination for email
    #   events. You can use Amazon CloudWatch to monitor and gain insights
    #   on your email sending metrics.
    #   @return [Types::CloudWatchDestination]
    #
    # @!attribute [rw] sns_destination
    #   An object that defines an Amazon SNS destination for email events.
    #   You can use Amazon SNS to send notifications when certain email
    #   events occur.
    #   @return [Types::SnsDestination]
    #
    # @!attribute [rw] event_bridge_destination
    #   An object that defines an Amazon EventBridge destination for email
    #   events. You can use Amazon EventBridge to send notifications when
    #   certain email events occur.
    #   @return [Types::EventBridgeDestination]
    #
    # @!attribute [rw] pinpoint_destination
    #   An object that defines an Amazon Pinpoint project destination for
    #   email events. You can send email event data to a Amazon Pinpoint
    #   project to view metrics using the Transactional Messaging dashboards
    #   that are built in to Amazon Pinpoint. For more information, see
    #   [Transactional Messaging Charts][1] in the *Amazon Pinpoint User
    #   Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html
    #   @return [Types::PinpointDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EventDestinationDefinition AWS API Documentation
    #
    class EventDestinationDefinition < Struct.new(
      :enabled,
      :matching_event_types,
      :kinesis_firehose_destination,
      :cloud_watch_destination,
      :sns_destination,
      :event_bridge_destination,
      :pinpoint_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a `Bounce` object if the event type is `BOUNCE`. Contains a
    # `Complaint` object if the event type is `COMPLAINT`.
    #
    # @!attribute [rw] bounce
    #   Information about a `Bounce` event.
    #   @return [Types::Bounce]
    #
    # @!attribute [rw] complaint
    #   Information about a `Complaint` event.
    #   @return [Types::Complaint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/EventDetails AWS API Documentation
    #
    class EventDetails < Struct.new(
      :bounce,
      :complaint)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the data source of the export
    # job. It can only contain one of `MetricsDataSource` or
    # `MessageInsightsDataSource` object.
    #
    # @!attribute [rw] metrics_data_source
    #   An object that contains details about the data source for the
    #   metrics export.
    #   @return [Types::MetricsDataSource]
    #
    # @!attribute [rw] message_insights_data_source
    #   An object that contains filters applied when performing the Message
    #   Insights export.
    #   @return [Types::MessageInsightsDataSource]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ExportDataSource AWS API Documentation
    #
    class ExportDataSource < Struct.new(
      :metrics_data_source,
      :message_insights_data_source)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the destination of the export
    # job.
    #
    # When you create an export job, specify only `DataFormat`. SES writes
    # the export file to a location that it manages. After the job
    # completes, call `GetExportJob` and use the `S3Url` that's returned to
    # download the file. To store a copy in your own Amazon S3 bucket,
    # upload the downloaded file to your bucket. Do not include `S3Url` in
    # the `CreateExportJob` request.
    #
    # @!attribute [rw] data_format
    #   The data format of the final export job file, can be one of the
    #   following:
    #
    #   * `CSV` - A comma-separated values file.
    #
    #   * `JSON` - A Json file.
    #   @return [String]
    #
    # @!attribute [rw] s3_url
    #   An Amazon S3 pre-signed URL that points to the generated export
    #   file.
    #
    #   SES sets this value. It's returned only in the `GetExportJob`
    #   response, after the export job status is `COMPLETED`. The URL
    #   expires five minutes after `GetExportJob` returns it. Call
    #   `GetExportJob` again to get a new URL. If you include this field in
    #   a `CreateExportJob` request, the request fails with a
    #   `BadRequestException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ExportDestination AWS API Documentation
    #
    class ExportDestination < Struct.new(
      :data_format,
      :s3_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of the export job.
    #
    # @!attribute [rw] job_id
    #   The export job ID.
    #   @return [String]
    #
    # @!attribute [rw] export_source_type
    #   The source type of the export job.
    #   @return [String]
    #
    # @!attribute [rw] job_status
    #   The status of the export job.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the export job was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_timestamp
    #   The timestamp of when the export job was completed.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ExportJobSummary AWS API Documentation
    #
    class ExportJobSummary < Struct.new(
      :job_id,
      :export_source_type,
      :job_status,
      :created_timestamp,
      :completed_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains a mapping between a `Metric` and
    # `MetricAggregation`.
    #
    # @!attribute [rw] name
    #   The metric to export, can be one of the following:
    #
    #   * `SEND` - Emails sent eligible for tracking in the VDM dashboard.
    #     This excludes emails sent to the mailbox simulator and emails
    #     addressed to more than one recipient.
    #
    #   * `COMPLAINT` - Complaints received for your account. This excludes
    #     complaints from the mailbox simulator, those originating from your
    #     account-level suppression list (if enabled), and those for emails
    #     addressed to more than one recipient
    #
    #   * `PERMANENT_BOUNCE` - Permanent bounces - i.e., feedback received
    #     for emails sent to non-existent mailboxes. Excludes bounces from
    #     the mailbox simulator, those originating from your account-level
    #     suppression list (if enabled), and those for emails addressed to
    #     more than one recipient.
    #
    #   * `TRANSIENT_BOUNCE` - Transient bounces - i.e., feedback received
    #     for delivery failures excluding issues with non-existent
    #     mailboxes. Excludes bounces from the mailbox simulator, and those
    #     for emails addressed to more than one recipient.
    #
    #   * `OPEN` - Unique open events for emails including open trackers.
    #     Excludes opens for emails addressed to more than one recipient.
    #
    #   * `CLICK` - Unique click events for emails including wrapped links.
    #     Excludes clicks for emails addressed to more than one recipient.
    #
    #   * `DELIVERY` - Successful deliveries for email sending attempts.
    #     Excludes deliveries to the mailbox simulator and for emails
    #     addressed to more than one recipient.
    #
    #   * `DELIVERY_OPEN` - Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails without open
    #     trackers.
    #
    #   * `DELIVERY_CLICK` - Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails without click
    #     trackers.
    #
    #   * `DELIVERY_COMPLAINT` - Successful deliveries for email sending
    #     attempts. Excludes deliveries to the mailbox simulator, for emails
    #     addressed to more than one recipient, and emails addressed to
    #     recipients hosted by ISPs with which Amazon SES does not have a
    #     feedback loop agreement.
    #   @return [String]
    #
    # @!attribute [rw] aggregation
    #   The aggregation to apply to a metric, can be one of the following:
    #
    #   * `VOLUME` - The volume of events for this metric.
    #
    #   * `RATE` - The rate for this metric relative to the `SEND` metric
    #     volume.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ExportMetric AWS API Documentation
    #
    class ExportMetric < Struct.new(
      :name,
      :aggregation)
      SENSITIVE = []
      include Aws::Structure
    end

    # Statistics about the execution of an export job.
    #
    # @!attribute [rw] processed_records_count
    #   The number of records that were processed to generate the final
    #   export file.
    #   @return [Integer]
    #
    # @!attribute [rw] exported_records_count
    #   The number of records that were exported to the final export file.
    #
    #   This value might not be available for all export source types
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ExportStatistics AWS API Documentation
    #
    class ExportStatistics < Struct.new(
      :processed_records_count,
      :exported_records_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the failure details about a job.
    #
    # @!attribute [rw] failed_records_s3_url
    #   An Amazon S3 pre-signed URL that contains all the failed records and
    #   related information.
    #   @return [String]
    #
    # @!attribute [rw] error_message
    #   A message about why the job failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/FailureInfo AWS API Documentation
    #
    class FailureInfo < Struct.new(
      :failed_records_s3_url,
      :error_message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain information about the email-sending capabilities
    # of your Amazon SES account.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetAccountRequest AWS API Documentation
    #
    class GetAccountRequest < Aws::EmptyStructure; end

    # A list of details about the email-sending capabilities of your Amazon
    # SES account in the current Amazon Web Services Region.
    #
    # @!attribute [rw] dedicated_ip_auto_warmup_enabled
    #   Indicates whether or not the automatic warm-up feature is enabled
    #   for dedicated IP addresses that are associated with your account.
    #   @return [Boolean]
    #
    # @!attribute [rw] enforcement_status
    #   The reputation status of your Amazon SES account. The status can be
    #   one of the following:
    #
    #   * `HEALTHY` – There are no reputation-related issues that currently
    #     impact your account.
    #
    #   * `PROBATION` – We've identified potential issues with your Amazon
    #     SES account. We're placing your account under review while you
    #     work on correcting these issues.
    #
    #   * `SHUTDOWN` – Your account's ability to send email is currently
    #     paused because of an issue with the email sent from your account.
    #     When you correct the issue, you can contact us and request that
    #     your account's ability to send email is resumed.
    #   @return [String]
    #
    # @!attribute [rw] production_access_enabled
    #   Indicates whether or not your account has production access in the
    #   current Amazon Web Services Region.
    #
    #   If the value is `false`, then your account is in the *sandbox*. When
    #   your account is in the sandbox, you can only send email to verified
    #   identities.
    #
    #   If the value is `true`, then your account has production access.
    #   When your account has production access, you can send email to any
    #   address. The sending quota and maximum sending rate for your account
    #   vary based on your specific use case.
    #   @return [Boolean]
    #
    # @!attribute [rw] send_quota
    #   An object that contains information about the per-day and per-second
    #   sending limits for your Amazon SES account in the current Amazon Web
    #   Services Region.
    #   @return [Types::SendQuota]
    #
    # @!attribute [rw] sending_enabled
    #   Indicates whether or not email sending is enabled for your Amazon
    #   SES account in the current Amazon Web Services Region.
    #   @return [Boolean]
    #
    # @!attribute [rw] suppression_attributes
    #   An object that contains information about the email address
    #   suppression preferences for your account in the current Amazon Web
    #   Services Region.
    #   @return [Types::SuppressionAttributes]
    #
    # @!attribute [rw] details
    #   An object that defines your account details.
    #   @return [Types::AccountDetails]
    #
    # @!attribute [rw] vdm_attributes
    #   The VDM attributes that apply to your Amazon SES account.
    #   @return [Types::VdmAttributes]
    #
    # @!attribute [rw] pricing_attributes
    #   The pricing attributes that apply to your Amazon SES account,
    #   including the currently active pricing plan and any scheduled
    #   change.
    #   @return [Types::PricingAttributes]
    #
    # @!attribute [rw] delivery_attributes
    #   The delivery attributes that apply to your Amazon SES account in the
    #   current Amazon Web Services Region.
    #   @return [Types::DeliveryAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetAccountResponse AWS API Documentation
    #
    class GetAccountResponse < Struct.new(
      :dedicated_ip_auto_warmup_enabled,
      :enforcement_status,
      :production_access_enabled,
      :send_quota,
      :sending_enabled,
      :suppression_attributes,
      :details,
      :vdm_attributes,
      :pricing_attributes,
      :delivery_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to retrieve a list of the blacklists that your dedicated IP
    # addresses appear on.
    #
    # @!attribute [rw] blacklist_item_names
    #   A list of IP addresses that you want to retrieve blacklist
    #   information about. You can only specify the dedicated IP addresses
    #   that you use to send email using Amazon SES or Amazon Pinpoint.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetBlacklistReportsRequest AWS API Documentation
    #
    class GetBlacklistReportsRequest < Struct.new(
      :blacklist_item_names)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about blacklist events.
    #
    # @!attribute [rw] blacklist_report
    #   An object that contains information about a blacklist that one of
    #   your dedicated IP addresses appears on.
    #   @return [Hash<String,Array<Types::BlacklistEntry>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetBlacklistReportsResponse AWS API Documentation
    #
    class GetBlacklistReportsResponse < Struct.new(
      :blacklist_report)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain information about the event destinations for a
    # configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set that contains the event
    #   destination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetConfigurationSetEventDestinationsRequest AWS API Documentation
    #
    class GetConfigurationSetEventDestinationsRequest < Struct.new(
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an event destination for a configuration set.
    #
    # @!attribute [rw] event_destinations
    #   An array that includes all of the events destinations that have been
    #   configured for the configuration set.
    #   @return [Array<Types::EventDestination>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetConfigurationSetEventDestinationsResponse AWS API Documentation
    #
    class GetConfigurationSetEventDestinationsResponse < Struct.new(
      :event_destinations)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain information about a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetConfigurationSetRequest AWS API Documentation
    #
    class GetConfigurationSetRequest < Struct.new(
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @!attribute [rw] tracking_options
    #   An object that defines the open and click tracking options for
    #   emails that you send using the configuration set.
    #   @return [Types::TrackingOptions]
    #
    # @!attribute [rw] delivery_options
    #   An object that defines the dedicated IP pool that is used to send
    #   emails that you send using the configuration set.
    #   @return [Types::DeliveryOptions]
    #
    # @!attribute [rw] reputation_options
    #   An object that defines whether or not Amazon SES collects reputation
    #   metrics for the emails that you send that use the configuration set.
    #   @return [Types::ReputationOptions]
    #
    # @!attribute [rw] sending_options
    #   An object that defines whether or not Amazon SES can send email that
    #   you send using the configuration set.
    #   @return [Types::SendingOptions]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that are
    #   associated with the configuration set.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] suppression_options
    #   An object that contains information about the suppression list
    #   preferences for your account or for a specific tenant.
    #   @return [Types::SuppressionOptions]
    #
    # @!attribute [rw] vdm_options
    #   An object that contains information about the VDM preferences for
    #   your configuration set.
    #   @return [Types::VdmOptions]
    #
    # @!attribute [rw] archiving_options
    #   An object that defines the MailManager archive where sent emails are
    #   archived that you send using the configuration set.
    #   @return [Types::ArchivingOptions]
    #
    # @!attribute [rw] message_security_options
    #   The message security options that are applied to the configuration
    #   set, such as the signing scheme used for messages that you send with
    #   the configuration set.
    #   @return [Types::MessageSecurityOptions]
    #
    # @!attribute [rw] contact_list_options
    #   An object that contains the contact list, and optionally the topic,
    #   that Amazon SES applies to emails that you send using the
    #   configuration set.
    #   @return [Types::ContactListOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetConfigurationSetResponse AWS API Documentation
    #
    class GetConfigurationSetResponse < Struct.new(
      :configuration_set_name,
      :tracking_options,
      :delivery_options,
      :reputation_options,
      :sending_options,
      :tags,
      :suppression_options,
      :vdm_options,
      :archiving_options,
      :message_security_options,
      :contact_list_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetContactListRequest AWS API Documentation
    #
    class GetContactListRequest < Struct.new(
      :contact_list_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] topics
    #   An interest group, theme, or label within a list. A contact list can
    #   have multiple topics.
    #   @return [Array<Types::Topic>]
    #
    # @!attribute [rw] description
    #   A description of what the contact list is about.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   A timestamp noting when the contact list was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   A timestamp noting the last time the contact list was updated.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   The tags associated with a contact list.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] attributes_schema_details
    #   The contact attributes schema of the contact list. The map contains
    #   the type and the status of each attribute, keyed by attribute name.
    #   @return [Hash<String,Types::ContactAttributesSchemaDetail>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetContactListResponse AWS API Documentation
    #
    class GetContactListResponse < Struct.new(
      :contact_list_name,
      :topics,
      :description,
      :created_timestamp,
      :last_updated_timestamp,
      :tags,
      :attributes_schema_details)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list to which the contact belongs.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetContactRequest AWS API Documentation
    #
    class GetContactRequest < Struct.new(
      :contact_list_name,
      :email_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list to which the contact belongs.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @!attribute [rw] topic_preferences
    #   The contact's preference for being opted-in to or opted-out of a
    #   topic. This list doesn't include topics whose
    #   `SubscriptionManagement` is `DISABLED`.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] topic_default_preferences
    #   The default topic preferences applied to the contact. This list
    #   doesn't include topics whose `SubscriptionManagement` is
    #   `DISABLED`.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] unsubscribe_all
    #   A boolean value status noting if the contact is unsubscribed from
    #   all contact list topics.
    #   @return [Boolean]
    #
    # @!attribute [rw] attributes_data
    #   The attribute data attached to a contact.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   A timestamp noting when the contact was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   A timestamp noting the last time the contact's information was
    #   updated.
    #   @return [Time]
    #
    # @!attribute [rw] contact_expiry_time
    #   The time at or after which Amazon SES deletes the contact, unless
    #   the contact opts in to a topic or you set
    #   `DefaultSubscriptionStatus` to `INHERIT`. If this value is absent,
    #   Amazon SES doesn't delete the contact.
    #   @return [Time]
    #
    # @!attribute [rw] default_subscription_status
    #   The default subscription status of the contact.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetContactResponse AWS API Documentation
    #
    class GetContactResponse < Struct.new(
      :contact_list_name,
      :email_address,
      :topic_preferences,
      :topic_default_preferences,
      :unsubscribe_all,
      :attributes_data,
      :created_timestamp,
      :last_updated_timestamp,
      :contact_expiry_time,
      :default_subscription_status)
      SENSITIVE = [:attributes_data]
      include Aws::Structure
    end

    # Represents a request to retrieve an existing custom verification email
    # template.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template that you want to
    #   retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetCustomVerificationEmailTemplateRequest AWS API Documentation
    #
    class GetCustomVerificationEmailTemplateRequest < Struct.new(
      :template_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following elements are returned by the service.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the custom verification email is sent from.
    #   @return [String]
    #
    # @!attribute [rw] template_subject
    #   The subject line of the custom verification email.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the custom verification email.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that are
    #   associated with the custom verification email template.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] success_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is successfully verified.
    #   @return [String]
    #
    # @!attribute [rw] failure_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is not successfully verified.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetCustomVerificationEmailTemplateResponse AWS API Documentation
    #
    class GetCustomVerificationEmailTemplateResponse < Struct.new(
      :template_name,
      :from_email_address,
      :template_subject,
      :template_content,
      :tags,
      :success_redirection_url,
      :failure_redirection_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain more information about a dedicated IP pool.
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpPoolRequest AWS API Documentation
    #
    class GetDedicatedIpPoolRequest < Struct.new(
      :pool_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following element is returned by the service.
    #
    # @!attribute [rw] dedicated_ip_pool
    #   An object that contains information about a dedicated IP pool.
    #   @return [Types::DedicatedIpPool]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpPoolResponse AWS API Documentation
    #
    class GetDedicatedIpPoolResponse < Struct.new(
      :dedicated_ip_pool)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain more information about a dedicated IP address.
    #
    # @!attribute [rw] ip
    #   The IP address that you want to obtain more information about. The
    #   value you specify has to be a dedicated IP address that's
    #   assocaited with your Amazon Web Services account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpRequest AWS API Documentation
    #
    class GetDedicatedIpRequest < Struct.new(
      :ip)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a dedicated IP address.
    #
    # @!attribute [rw] dedicated_ip
    #   An object that contains information about a dedicated IP address.
    #   @return [Types::DedicatedIp]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpResponse AWS API Documentation
    #
    class GetDedicatedIpResponse < Struct.new(
      :dedicated_ip)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain more information about dedicated IP pools.
    #
    # @!attribute [rw] pool_name
    #   The name of the IP pool that the dedicated IP address is associated
    #   with.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `GetDedicatedIps` to
    #   indicate the position of the dedicated IP pool in the list of IP
    #   pools.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `GetDedicatedIpsRequest`. If the number of results is larger than
    #   the number you specified in this parameter, then the response
    #   includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpsRequest AWS API Documentation
    #
    class GetDedicatedIpsRequest < Struct.new(
      :pool_name,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the dedicated IP addresses that are associated with
    # your Amazon Web Services account.
    #
    # @!attribute [rw] dedicated_ips
    #   A list of dedicated IP addresses that are associated with your
    #   Amazon Web Services account.
    #   @return [Array<Types::DedicatedIp>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional dedicated IP
    #   addresses to list. To view additional addresses, issue another
    #   request to `GetDedicatedIps`, passing this token in the `NextToken`
    #   parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDedicatedIpsResponse AWS API Documentation
    #
    class GetDedicatedIpsResponse < Struct.new(
      :dedicated_ips,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Retrieve information about the status of the Deliverability dashboard
    # for your Amazon Web Services account. When the Deliverability
    # dashboard is enabled, you gain access to reputation, deliverability,
    # and other metrics for your domains. You also gain the ability to
    # perform predictive inbox placement tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon SES and other Amazon Web Services services. For more
    # information about the features and cost of a Deliverability dashboard
    # subscription, see [Amazon Pinpoint Pricing][1].
    #
    #
    #
    # [1]: http://aws.amazon.com/pinpoint/pricing/
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDeliverabilityDashboardOptionsRequest AWS API Documentation
    #
    class GetDeliverabilityDashboardOptionsRequest < Aws::EmptyStructure; end

    # An object that shows the status of the Deliverability dashboard.
    #
    # @!attribute [rw] dashboard_enabled
    #   Specifies whether the Deliverability dashboard is enabled. If this
    #   value is `true`, the dashboard is enabled.
    #   @return [Boolean]
    #
    # @!attribute [rw] subscription_expiry_date
    #   The date when your current subscription to the Deliverability
    #   dashboard is scheduled to expire, if your subscription is scheduled
    #   to expire at the end of the current calendar month. This value is
    #   null if you have an active subscription that isn’t due to expire at
    #   the end of the month.
    #   @return [Time]
    #
    # @!attribute [rw] account_status
    #   The current status of your Deliverability dashboard subscription. If
    #   this value is `PENDING_EXPIRATION`, your subscription is scheduled
    #   to expire at the end of the current calendar month.
    #   @return [String]
    #
    # @!attribute [rw] active_subscribed_domains
    #   An array of objects, one for each verified domain that you use to
    #   send email and currently has an active Deliverability dashboard
    #   subscription that isn’t scheduled to expire at the end of the
    #   current calendar month.
    #   @return [Array<Types::DomainDeliverabilityTrackingOption>]
    #
    # @!attribute [rw] pending_expiration_subscribed_domains
    #   An array of objects, one for each verified domain that you use to
    #   send email and currently has an active Deliverability dashboard
    #   subscription that's scheduled to expire at the end of the current
    #   calendar month.
    #   @return [Array<Types::DomainDeliverabilityTrackingOption>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDeliverabilityDashboardOptionsResponse AWS API Documentation
    #
    class GetDeliverabilityDashboardOptionsResponse < Struct.new(
      :dashboard_enabled,
      :subscription_expiry_date,
      :account_status,
      :active_subscribed_domains,
      :pending_expiration_subscribed_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to retrieve the results of a predictive inbox placement
    # test.
    #
    # @!attribute [rw] report_id
    #   A unique string that identifies the predictive inbox placement test.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDeliverabilityTestReportRequest AWS API Documentation
    #
    class GetDeliverabilityTestReportRequest < Struct.new(
      :report_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The results of the predictive inbox placement test.
    #
    # @!attribute [rw] deliverability_test_report
    #   An object that contains the results of the predictive inbox
    #   placement test.
    #   @return [Types::DeliverabilityTestReport]
    #
    # @!attribute [rw] overall_placement
    #   An object that specifies how many test messages that were sent
    #   during the predictive inbox placement test were delivered to
    #   recipients' inboxes, how many were sent to recipients' spam
    #   folders, and how many weren't delivered.
    #   @return [Types::PlacementStatistics]
    #
    # @!attribute [rw] isp_placements
    #   An object that describes how the test email was handled by several
    #   email providers, including Gmail, Hotmail, Yahoo, AOL, and others.
    #   @return [Array<Types::IspPlacement>]
    #
    # @!attribute [rw] message
    #   An object that contains the message that you sent when you performed
    #   this predictive inbox placement test.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that are
    #   associated with the predictive inbox placement test.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDeliverabilityTestReportResponse AWS API Documentation
    #
    class GetDeliverabilityTestReportResponse < Struct.new(
      :deliverability_test_report,
      :overall_placement,
      :isp_placements,
      :message,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Retrieve all the deliverability data for a specific campaign. This
    # data is available for a campaign only if the campaign sent email by
    # using a domain that the Deliverability dashboard is enabled for
    # (`PutDeliverabilityDashboardOption` operation).
    #
    # @!attribute [rw] campaign_id
    #   The unique identifier for the campaign. The Deliverability dashboard
    #   automatically generates and assigns this identifier to a campaign.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDomainDeliverabilityCampaignRequest AWS API Documentation
    #
    class GetDomainDeliverabilityCampaignRequest < Struct.new(
      :campaign_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains all the deliverability data for a specific
    # campaign. This data is available for a campaign only if the campaign
    # sent email by using a domain that the Deliverability dashboard is
    # enabled for.
    #
    # @!attribute [rw] domain_deliverability_campaign
    #   An object that contains the deliverability data for the campaign.
    #   @return [Types::DomainDeliverabilityCampaign]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDomainDeliverabilityCampaignResponse AWS API Documentation
    #
    class GetDomainDeliverabilityCampaignResponse < Struct.new(
      :domain_deliverability_campaign)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain deliverability metrics for a domain.
    #
    # @!attribute [rw] domain
    #   The domain that you want to obtain deliverability metrics for.
    #   @return [String]
    #
    # @!attribute [rw] start_date
    #   The first day (in Unix time) that you want to obtain domain
    #   deliverability metrics for.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   The last day (in Unix time) that you want to obtain domain
    #   deliverability metrics for. The `EndDate` that you specify has to be
    #   less than or equal to 30 days after the `StartDate`.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDomainStatisticsReportRequest AWS API Documentation
    #
    class GetDomainStatisticsReportRequest < Struct.new(
      :domain,
      :start_date,
      :end_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that includes statistics that are related to the domain that
    # you specified.
    #
    # @!attribute [rw] overall_volume
    #   An object that contains deliverability metrics for the domain that
    #   you specified. The data in this object is a summary of all of the
    #   data that was collected from the `StartDate` to the `EndDate`.
    #   @return [Types::OverallVolume]
    #
    # @!attribute [rw] daily_volumes
    #   An object that contains deliverability metrics for the domain that
    #   you specified. This object contains data for each day, starting on
    #   the `StartDate` and ending on the `EndDate`.
    #   @return [Array<Types::DailyVolume>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetDomainStatisticsReportResponse AWS API Documentation
    #
    class GetDomainStatisticsReportResponse < Struct.new(
      :overall_volume,
      :daily_volumes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to return validation insights about an email address.
    #
    # @!attribute [rw] email_address
    #   The email address to analyze for validation insights.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailAddressInsightsRequest AWS API Documentation
    #
    class GetEmailAddressInsightsRequest < Struct.new(
      :email_address)
      SENSITIVE = []
      include Aws::Structure
    end

    # Validation insights about an email address.
    #
    # @!attribute [rw] mailbox_validation
    #   Detailed validation results for the email address.
    #   @return [Types::MailboxValidation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailAddressInsightsResponse AWS API Documentation
    #
    class GetEmailAddressInsightsResponse < Struct.new(
      :mailbox_validation)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to return the policies of an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailIdentityPoliciesRequest AWS API Documentation
    #
    class GetEmailIdentityPoliciesRequest < Struct.new(
      :email_identity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Identity policies associated with email identity.
    #
    # @!attribute [rw] policies
    #   A map of policy names to policies.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailIdentityPoliciesResponse AWS API Documentation
    #
    class GetEmailIdentityPoliciesResponse < Struct.new(
      :policies)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to return details about an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailIdentityRequest AWS API Documentation
    #
    class GetEmailIdentityRequest < Struct.new(
      :email_identity)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about an email identity.
    #
    # @!attribute [rw] identity_type
    #   The email identity type. Note: the `MANAGED_DOMAIN` identity type is
    #   not supported.
    #   @return [String]
    #
    # @!attribute [rw] feedback_forwarding_status
    #   The feedback forwarding configuration for the identity.
    #
    #   If the value is `true`, you receive email notifications when bounce
    #   or complaint events occur. These notifications are sent to the
    #   address that you specified in the `Return-Path` header of the
    #   original email.
    #
    #   You're required to have a method of tracking bounces and
    #   complaints. If you haven't set up another mechanism for receiving
    #   bounce or complaint notifications (for example, by setting up an
    #   event destination), you receive an email notification when these
    #   events occur (even if this setting is disabled).
    #   @return [Boolean]
    #
    # @!attribute [rw] verified_for_sending_status
    #   Specifies whether or not the identity is verified. You can only send
    #   email from verified email addresses or domains. For more information
    #   about verifying identities, see the [Amazon Pinpoint User Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-email-manage-verify.html
    #   @return [Boolean]
    #
    # @!attribute [rw] dkim_attributes
    #   An object that contains information about the DKIM attributes for
    #   the identity.
    #   @return [Types::DkimAttributes]
    #
    # @!attribute [rw] mail_from_attributes
    #   An object that contains information about the Mail-From attributes
    #   for the email identity.
    #   @return [Types::MailFromAttributes]
    #
    # @!attribute [rw] policies
    #   A map of policy names to policies.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that are
    #   associated with the email identity.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] configuration_set_name
    #   The configuration set used by default when sending from this
    #   identity.
    #   @return [String]
    #
    # @!attribute [rw] verification_status
    #   The verification status of the identity. The status can be one of
    #   the following:
    #
    #   * `PENDING` – The verification process was initiated, but Amazon SES
    #     hasn't yet been able to verify the identity.
    #
    #   * `SUCCESS` – The verification process completed successfully.
    #
    #   * `FAILED` – The verification process failed.
    #
    #   * `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #     from determining the verification status of the identity.
    #
    #   * `NOT_STARTED` – The verification process hasn't been initiated
    #     for the identity.
    #   @return [String]
    #
    # @!attribute [rw] verification_info
    #   An object that contains additional information about the
    #   verification status for the identity.
    #   @return [Types::VerificationInfo]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailIdentityResponse AWS API Documentation
    #
    class GetEmailIdentityResponse < Struct.new(
      :identity_type,
      :feedback_forwarding_status,
      :verified_for_sending_status,
      :dkim_attributes,
      :mail_from_attributes,
      :policies,
      :tags,
      :configuration_set_name,
      :verification_status,
      :verification_info)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to display the template object (which includes
    # the subject line, HTML part and text part) for the template you
    # specify.
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailTemplateRequest AWS API Documentation
    #
    class GetEmailTemplateRequest < Struct.new(
      :template_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following element is returned by the service.
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the email template, composed of a subject line, an
    #   HTML part, and a text-only part.
    #   @return [Types::EmailTemplateContent]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values) that are
    #   associated with the email template.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetEmailTemplateResponse AWS API Documentation
    #
    class GetEmailTemplateResponse < Struct.new(
      :template_name,
      :template_content,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to retrieve information about an export job using
    # the export job ID.
    #
    # @!attribute [rw] job_id
    #   The export job ID.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetExportJobRequest AWS API Documentation
    #
    class GetExportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] job_id
    #   The export job ID.
    #   @return [String]
    #
    # @!attribute [rw] export_source_type
    #   The type of source of the export job.
    #   @return [String]
    #
    # @!attribute [rw] job_status
    #   The status of the export job.
    #   @return [String]
    #
    # @!attribute [rw] export_destination
    #   The destination of the export job. When `JobStatus` is `COMPLETED`,
    #   this object includes `S3Url`, a pre-signed URL that you use to
    #   download the export file.
    #   @return [Types::ExportDestination]
    #
    # @!attribute [rw] export_data_source
    #   The data source of the export job.
    #   @return [Types::ExportDataSource]
    #
    # @!attribute [rw] created_timestamp
    #   The timestamp of when the export job was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_timestamp
    #   The timestamp of when the export job was completed.
    #   @return [Time]
    #
    # @!attribute [rw] failure_info
    #   The failure details about an export job.
    #   @return [Types::FailureInfo]
    #
    # @!attribute [rw] statistics
    #   The statistics about the export job.
    #   @return [Types::ExportStatistics]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetExportJobResponse AWS API Documentation
    #
    class GetExportJobResponse < Struct.new(
      :job_id,
      :export_source_type,
      :job_status,
      :export_destination,
      :export_data_source,
      :created_timestamp,
      :completed_timestamp,
      :failure_info,
      :statistics)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to retrieve the health of your account in the current Amazon
    # Web Services Region.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetHealthRequest AWS API Documentation
    #
    class GetHealthRequest < Aws::EmptyStructure; end

    # The health of your account.
    #
    # @!attribute [rw] score
    #   The health score, out of 100. It is the sum of the vitals' scores,
    #   and the vitals' `MaxScore` values add up to 100 when fully scored.
    #   Absent when Amazon SES has no account health score to report.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   The account health status. Amazon SES returns `HEALTHY`, `INFO`,
    #   `WARNING`, or `INSUFFICIENT_DATA`.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The time when Amazon SES last updated the health of the account.
    #   @return [Time]
    #
    # @!attribute [rw] vitals
    #   The deliverability categories that make up your account health
    #   score.
    #   @return [Array<Types::HealthVital>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetHealthResponse AWS API Documentation
    #
    class GetHealthResponse < Struct.new(
      :score,
      :status,
      :last_updated_timestamp,
      :vitals)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request for information about an import job using the
    # import job ID.
    #
    # @!attribute [rw] job_id
    #   The ID of the import job.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetImportJobRequest AWS API Documentation
    #
    class GetImportJobRequest < Struct.new(
      :job_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] job_id
    #   A string that represents the import job ID.
    #   @return [String]
    #
    # @!attribute [rw] import_destination
    #   The destination of the import job.
    #   @return [Types::ImportDestination]
    #
    # @!attribute [rw] import_data_source
    #   The data source of the import job.
    #   @return [Types::ImportDataSource]
    #
    # @!attribute [rw] failure_info
    #   The failure details about an import job.
    #   @return [Types::FailureInfo]
    #
    # @!attribute [rw] job_status
    #   The status of the import job.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The time stamp of when the import job was created.
    #   @return [Time]
    #
    # @!attribute [rw] completed_timestamp
    #   The time stamp of when the import job was completed.
    #   @return [Time]
    #
    # @!attribute [rw] processed_records_count
    #   The current number of records processed.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_records_count
    #   The number of records that failed processing because of invalid
    #   input or other reasons.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetImportJobResponse AWS API Documentation
    #
    class GetImportJobResponse < Struct.new(
      :job_id,
      :import_destination,
      :import_data_source,
      :failure_info,
      :job_status,
      :created_timestamp,
      :completed_timestamp,
      :processed_records_count,
      :failed_records_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to return information about a message.
    #
    # @!attribute [rw] message_id
    #   A `MessageId` is a unique identifier for a message, and is returned
    #   when sending emails through Amazon SES.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetMessageInsightsRequest AWS API Documentation
    #
    class GetMessageInsightsRequest < Struct.new(
      :message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a message.
    #
    # @!attribute [rw] message_id
    #   A unique identifier for the message.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The from address used to send the message.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   The subject line of the message.
    #   @return [String]
    #
    # @!attribute [rw] email_tags
    #   A list of tags, in the form of name/value pairs, that were applied
    #   to the email you sent, along with Amazon SES [Auto-Tags][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/dg/monitor-using-event-publishing.html
    #   @return [Array<Types::MessageTag>]
    #
    # @!attribute [rw] insights
    #   A set of insights associated with the message.
    #   @return [Array<Types::EmailInsights>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetMessageInsightsResponse AWS API Documentation
    #
    class GetMessageInsightsResponse < Struct.new(
      :message_id,
      :from_email_address,
      :subject,
      :email_tags,
      :insights)
      SENSITIVE = [:from_email_address, :subject]
      include Aws::Structure
    end

    # Represents a request to display the multi-region endpoint
    # (global-endpoint).
    #
    # @!attribute [rw] endpoint_name
    #   The name of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetMultiRegionEndpointRequest AWS API Documentation
    #
    class GetMultiRegionEndpointRequest < Struct.new(
      :endpoint_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] endpoint_name
    #   The name of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] endpoint_id
    #   The ID of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] routes
    #   Contains routes information for the multi-region endpoint
    #   (global-endpoint).
    #   @return [Array<Types::Route>]
    #
    # @!attribute [rw] status
    #   The status of the multi-region endpoint (global-endpoint).
    #
    #   * `CREATING` – The resource is being provisioned.
    #
    #   * `READY` – The resource is ready to use.
    #
    #   * `FAILED` – The resource failed to be provisioned.
    #
    #   * `DELETING` – The resource is being deleted as requested.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The time stamp of when the multi-region endpoint (global-endpoint)
    #   was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The time stamp of when the multi-region endpoint (global-endpoint)
    #   was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetMultiRegionEndpointResponse AWS API Documentation
    #
    class GetMultiRegionEndpointResponse < Struct.new(
      :endpoint_name,
      :endpoint_id,
      :routes,
      :status,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to retrieve a recommendation.
    #
    # @!attribute [rw] recommendation_id
    #   The ID of the recommendation to retrieve.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetRecommendationRequest AWS API Documentation
    #
    class GetRecommendationRequest < Struct.new(
      :recommendation_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # The recommendation that you requested.
    #
    # @!attribute [rw] recommendation
    #   The details of the requested recommendation.
    #   @return [Types::RecommendationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetRecommendationResponse AWS API Documentation
    #
    class GetRecommendationResponse < Struct.new(
      :recommendation)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to retrieve information about a specific
    # reputation entity.
    #
    # @!attribute [rw] reputation_entity_reference
    #   The unique identifier for the reputation entity. For resource-type
    #   entities, this is the Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] reputation_entity_type
    #   The type of reputation entity. Currently, only `RESOURCE` type
    #   entities are supported.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetReputationEntityRequest AWS API Documentation
    #
    class GetReputationEntityRequest < Struct.new(
      :reputation_entity_reference,
      :reputation_entity_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the requested reputation entity.
    #
    # @!attribute [rw] reputation_entity
    #   The reputation entity information, including status records, policy
    #   configuration, and reputation impact.
    #   @return [Types::ReputationEntity]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetReputationEntityResponse AWS API Documentation
    #
    class GetReputationEntityResponse < Struct.new(
      :reputation_entity)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to retrieve information about an email address that's on
    # the suppression list for your account or for a specific tenant.
    #
    # @!attribute [rw] email_address
    #   The email address that's on the suppression list for your account
    #   or for the specified tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant whose suppression list you want to query. If
    #   you omit this parameter, the operation targets the account-level
    #   suppression list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetSuppressedDestinationRequest AWS API Documentation
    #
    class GetSuppressedDestinationRequest < Struct.new(
      :email_address,
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the suppressed email address.
    #
    # @!attribute [rw] suppressed_destination
    #   An object containing information about the suppressed email address.
    #   @return [Types::SuppressedDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetSuppressedDestinationResponse AWS API Documentation
    #
    class GetSuppressedDestinationResponse < Struct.new(
      :suppressed_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to get information about a specific tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to retrieve information about.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetTenantRequest AWS API Documentation
    #
    class GetTenantRequest < Struct.new(
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about a specific tenant.
    #
    # @!attribute [rw] tenant
    #   A structure that contains details about the tenant.
    #   @return [Types::Tenant]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GetTenantResponse AWS API Documentation
    #
    class GetTenantResponse < Struct.new(
      :tenant)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing additional settings for your VDM configuration as
    # applicable to the Guardian.
    #
    # @!attribute [rw] optimized_shared_delivery
    #   Specifies the status of your VDM optimized shared delivery. Can be
    #   one of the following:
    #
    #   * `ENABLED` – Amazon SES enables optimized shared delivery for your
    #     account.
    #
    #   * `DISABLED` – Amazon SES disables optimized shared delivery for
    #     your account.
    #   @return [String]
    #
    # @!attribute [rw] action_mode
    #   Eligible accounts can set the action mode for recommendations.
    #
    #   * `MANUAL` – Every change waits for you to accept it.
    #
    #   * `AUTO` – Amazon SES applies eligible changes itself.
    #
    #   The default for eligible accounts is `MANUAL`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GuardianAttributes AWS API Documentation
    #
    class GuardianAttributes < Struct.new(
      :optimized_shared_delivery,
      :action_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing additional settings for your VDM configuration as
    # applicable to the Guardian.
    #
    # @!attribute [rw] optimized_shared_delivery
    #   Specifies the status of your VDM optimized shared delivery. Can be
    #   one of the following:
    #
    #   * `ENABLED` – Amazon SES enables optimized shared delivery for the
    #     configuration set.
    #
    #   * `DISABLED` – Amazon SES disables optimized shared delivery for the
    #     configuration set.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/GuardianOptions AWS API Documentation
    #
    class GuardianOptions < Struct.new(
      :optimized_shared_delivery)
      SENSITIVE = []
      include Aws::Structure
    end

    # One problem that lowers a vital.
    #
    # @!attribute [rw] title
    #   The problem, in one line.
    #   @return [String]
    #
    # @!attribute [rw] points
    #   The number of points this issue deducts from the vital's score.
    #   @return [Integer]
    #
    # @!attribute [rw] recommendation_ids
    #   Up to 100 IDs of the recommendations that address this problem, one
    #   for each affected resource. `ListRecommendations` with the `VITAL`
    #   and `STATUS` filters returns all matching recommendations for the
    #   vital, including recommendations for other issues.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/HealthIssue AWS API Documentation
    #
    class HealthIssue < Struct.new(
      :title,
      :points,
      :recommendation_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # An assessment of one aspect of email deliverability. `READINESS`
    # covers your sending setup, `DELIVERY` covers whether messages reach
    # recipients' mail servers, and `ENGAGEMENT` covers how recipients
    # respond to your messages.
    #
    # @!attribute [rw] vital_name
    #   The name of the vital: `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the vital. Amazon SES returns `HEALTHY`, `WARNING`, or
    #   `INSUFFICIENT_DATA`.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   When present, explains why the vital has the status
    #   `INSUFFICIENT_DATA`.
    #   @return [String]
    #
    # @!attribute [rw] score
    #   The current score for this vital. Absent when `Status` is
    #   `INSUFFICIENT_DATA`.
    #   @return [Integer]
    #
    # @!attribute [rw] max_score
    #   The maximum possible score for this vital. For a scored vital, the
    #   difference between `MaxScore` and `Score` is the total points
    #   deducted by its issues.
    #   @return [Integer]
    #
    # @!attribute [rw] issues
    #   The issues that lower the vital, one entry for each problem.
    #   @return [Array<Types::HealthIssue>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/HealthVital AWS API Documentation
    #
    class HealthVital < Struct.new(
      :vital_name,
      :status,
      :reason,
      :score,
      :max_score,
      :issues)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about an S/MIME certificate
    # that's associated with an email identity.
    #
    # @!attribute [rw] from_address
    #   The email address that the certificate applies to.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the certificate association. A status of `ACTIVE`
    #   indicates that the certificate is ready to use for signing.
    #   @return [String]
    #
    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the Certificate Manager (ACM)
    #   certificate that's associated with the email identity.
    #   @return [String]
    #
    # @!attribute [rw] certificate_expiry_time
    #   The timestamp after which the certificate is no longer valid.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/IdentityCertificate AWS API Documentation
    #
    class IdentityCertificate < Struct.new(
      :from_address,
      :status,
      :certificate_arn,
      :certificate_expiry_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about an email identity.
    #
    # @!attribute [rw] identity_type
    #   The email identity type. Note: the `MANAGED_DOMAIN` type is not
    #   supported for email identity types.
    #   @return [String]
    #
    # @!attribute [rw] identity_name
    #   The address or domain of the identity.
    #   @return [String]
    #
    # @!attribute [rw] sending_enabled
    #   Indicates whether or not you can send email from the identity.
    #
    #   An *identity* is an email address or domain that you send email
    #   from. Before you can send email from an identity, you have to
    #   demostrate that you own the identity, and that you authorize Amazon
    #   SES to send email from that identity.
    #   @return [Boolean]
    #
    # @!attribute [rw] verification_status
    #   The verification status of the identity. The status can be one of
    #   the following:
    #
    #   * `PENDING` – The verification process was initiated, but Amazon SES
    #     hasn't yet been able to verify the identity.
    #
    #   * `SUCCESS` – The verification process completed successfully.
    #
    #   * `FAILED` – The verification process failed.
    #
    #   * `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #     from determining the verification status of the identity.
    #
    #   * `NOT_STARTED` – The verification process hasn't been initiated
    #     for the identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/IdentityInfo AWS API Documentation
    #
    class IdentityInfo < Struct.new(
      :identity_type,
      :identity_name,
      :sending_enabled,
      :verification_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the data source of the import
    # job.
    #
    # @!attribute [rw] s3_url
    #   An Amazon S3 URL in the format
    #   s3://*&lt;bucket\_name&gt;*/*&lt;object&gt;*.
    #   @return [String]
    #
    # @!attribute [rw] data_format
    #   The data format of the import job's data source.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ImportDataSource AWS API Documentation
    #
    class ImportDataSource < Struct.new(
      :s3_url,
      :data_format)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the resource destination the
    # import job is going to target.
    #
    # @!attribute [rw] suppression_list_destination
    #   An object that contains the action of the import job towards
    #   suppression list.
    #   @return [Types::SuppressionListDestination]
    #
    # @!attribute [rw] contact_list_destination
    #   An object that contains the action of the import job towards a
    #   contact list.
    #   @return [Types::ContactListDestination]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ImportDestination AWS API Documentation
    #
    class ImportDestination < Struct.new(
      :suppression_list_destination,
      :contact_list_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary of the import job.
    #
    # @!attribute [rw] job_id
    #   A string that represents a job ID.
    #   @return [String]
    #
    # @!attribute [rw] import_destination
    #   An object that contains details about the resource destination the
    #   import job is going to target.
    #   @return [Types::ImportDestination]
    #
    # @!attribute [rw] job_status
    #   The status of a job.
    #
    #   * `CREATED` – Job has just been created.
    #
    #   * `PROCESSING` – Job is processing.
    #
    #   * `COMPLETED` – Job has completed processing successfully.
    #
    #   * `FAILED` – An error occurred during processing.
    #
    #   * `CANCELLED` – Job has been canceled.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The date and time when the import job was created.
    #   @return [Time]
    #
    # @!attribute [rw] processed_records_count
    #   The current number of records processed.
    #   @return [Integer]
    #
    # @!attribute [rw] failed_records_count
    #   The number of records that failed processing because of invalid
    #   input or other reasons.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ImportJobSummary AWS API Documentation
    #
    class ImportJobSummary < Struct.new(
      :job_id,
      :import_destination,
      :job_status,
      :created_timestamp,
      :processed_records_count,
      :failed_records_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the inbox placement data
    # settings for a verified domain that’s associated with your Amazon Web
    # Services account. This data is available only if you enabled the
    # Deliverability dashboard for the domain.
    #
    # @!attribute [rw] global
    #   Specifies whether inbox placement data is being tracked for the
    #   domain.
    #   @return [Boolean]
    #
    # @!attribute [rw] tracked_isps
    #   An array of strings, one for each major email provider that the
    #   inbox placement data applies to.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/InboxPlacementTrackingOption AWS API Documentation
    #
    class InboxPlacementTrackingOption < Struct.new(
      :global,
      :tracked_isps)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing details about a specific event.
    #
    # @!attribute [rw] timestamp
    #   The timestamp of the event.
    #   @return [Time]
    #
    # @!attribute [rw] type
    #   The type of event:
    #
    #   * `SEND` - The send request was successful and SES will attempt to
    #     deliver the message to the recipient’s mail server. (If
    #     account-level or global suppression is being used, SES will still
    #     count it as a send, but delivery is suppressed.)
    #
    #   * `DELIVERY` - SES successfully delivered the email to the
    #     recipient's mail server. Excludes deliveries to the mailbox
    #     simulator, and those from emails addressed to more than one
    #     recipient.
    #
    #   * `BOUNCE` - Feedback received for delivery failures. Additional
    #     details about the bounce are provided in the `Details` object.
    #     Excludes bounces from the mailbox simulator, and those from emails
    #     addressed to more than one recipient.
    #
    #   * `COMPLAINT` - Complaint received for the email. Additional details
    #     about the complaint are provided in the `Details` object. This
    #     excludes complaints from the mailbox simulator, those originating
    #     from your account-level suppression list (if enabled), and those
    #     from emails addressed to more than one recipient.
    #
    #   * `OPEN` - Open event for emails including open trackers. Excludes
    #     opens for emails addressed to more than one recipient.
    #
    #   * `CLICK` - Click event for emails including wrapped links. Excludes
    #     clicks for emails addressed to more than one recipient.
    #   @return [String]
    #
    # @!attribute [rw] details
    #   Details about bounce or complaint events.
    #   @return [Types::EventDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/InsightsEvent AWS API Documentation
    #
    class InsightsEvent < Struct.new(
      :timestamp,
      :type,
      :details)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request couldn't be processed because an error occurred with the
    # Amazon SES API v2.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/InternalServiceErrorException AWS API Documentation
    #
    class InternalServiceErrorException < Aws::EmptyStructure; end

    # The specified request includes an invalid or expired token.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/InvalidNextTokenException AWS API Documentation
    #
    class InvalidNextTokenException < Aws::EmptyStructure; end

    # An object that describes how email sent during the predictive inbox
    # placement test was handled by a certain email provider.
    #
    # @!attribute [rw] isp_name
    #   The name of the email provider that the inbox placement data applies
    #   to.
    #   @return [String]
    #
    # @!attribute [rw] placement_statistics
    #   An object that contains inbox placement metrics for a specific email
    #   provider.
    #   @return [Types::PlacementStatistics]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/IspPlacement AWS API Documentation
    #
    class IspPlacement < Struct.new(
      :isp_name,
      :placement_statistics)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines an Amazon Kinesis Data Firehose destination for
    # email events. You can use Amazon Kinesis Data Firehose to stream data
    # to other services, such as Amazon S3 and Amazon Redshift.
    #
    # @!attribute [rw] iam_role_arn
    #   The Amazon Resource Name (ARN) of the IAM role that the Amazon SES
    #   API v2 uses to send email events to the Amazon Kinesis Data Firehose
    #   stream.
    #   @return [String]
    #
    # @!attribute [rw] delivery_stream_arn
    #   The Amazon Resource Name (ARN) of the Amazon Kinesis Data Firehose
    #   stream that the Amazon SES API v2 sends email events to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/KinesisFirehoseDestination AWS API Documentation
    #
    class KinesisFirehoseDestination < Struct.new(
      :iam_role_arn,
      :delivery_stream_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # There are too many instances of the specified resource type.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Aws::EmptyStructure; end

    # A request to obtain a list of configuration sets for your Amazon SES
    # account in the current Amazon Web Services Region.
    #
    # @!attribute [rw] filter
    #   An object that contains filters to apply when listing configuration
    #   sets. You can filter by a substring of the configuration set name.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListConfigurationSets` to
    #   indicate the position in the list of configuration sets.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListConfigurationSets`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListConfigurationSetsRequest AWS API Documentation
    #
    class ListConfigurationSetsRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of configuration sets in your Amazon SES account in the current
    # Amazon Web Services Region.
    #
    # @!attribute [rw] configuration_sets
    #   An array that contains all of the configuration sets in your Amazon
    #   SES account in the current Amazon Web Services Region.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional configuration sets
    #   to list. To view additional configuration sets, issue another
    #   request to `ListConfigurationSets`, and pass this token in the
    #   `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListConfigurationSetsResponse AWS API Documentation
    #
    class ListConfigurationSetsResponse < Struct.new(
      :configuration_sets,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] page_size
    #   Maximum number of contact lists to return at once. Use this
    #   parameter to paginate results. If additional contact lists exist
    #   beyond the specified limit, the `NextToken` element is sent in the
    #   response. Use the `NextToken` value in subsequent requests to
    #   retrieve additional lists.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional contact
    #   lists available to be listed. Use the token provided in the Response
    #   to use in the subsequent call to ListContactLists with the same
    #   parameters to retrieve the next page of contact lists.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListContactListsRequest AWS API Documentation
    #
    class ListContactListsRequest < Struct.new(
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_lists
    #   The available contact lists.
    #   @return [Array<Types::ContactList>]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional contact
    #   lists available to be listed. Copy this token to a subsequent call
    #   to `ListContactLists` with the same parameters to retrieve the next
    #   page of contact lists.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListContactListsResponse AWS API Documentation
    #
    class ListContactListsResponse < Struct.new(
      :contact_lists,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A filter that can be applied to a list of contacts.
    #
    # @!attribute [rw] filtered_status
    #   The status by which you are filtering: `OPT_IN` or `OPT_OUT`.
    #   @return [String]
    #
    # @!attribute [rw] topic_filter
    #   Used for filtering by a specific topic preference.
    #   @return [Types::TopicFilter]
    #
    # @!attribute [rw] attribute_filter
    #   The filter that selects contacts by the values of their contact
    #   attributes. You can't use this filter together with
    #   `FilteredStatus` or `TopicFilter`. If you do, Amazon SES API v2
    #   rejects the request with a `BadRequestException`.
    #
    #   This filter selects contacts by their attribute values, so the
    #   contacts that it returns reveal those values. A `ListContacts`
    #   request that contains this filter therefore also requires permission
    #   for `ses:GetContact` on the contact list, in addition to
    #   `ses:ListContacts`. Without that permission, the request fails with
    #   an `AccessDeniedException`.
    #
    #   This filter doesn't return attribute data. To return attributes,
    #   use `AttributesToGet`.
    #   @return [Types::ContactAttributeFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListContactsFilter AWS API Documentation
    #
    class ListContactsFilter < Struct.new(
      :filtered_status,
      :topic_filter,
      :attribute_filter)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   A filter that can be applied to a list of contacts.
    #   @return [Types::ListContactsFilter]
    #
    # @!attribute [rw] page_size
    #   The number of contacts that may be returned at once, which is
    #   dependent on if there are more or less contacts than the value of
    #   the PageSize. Use this parameter to paginate results. If additional
    #   contacts exist beyond the specified limit, the `NextToken` element
    #   is sent in the response. Use the `NextToken` value in subsequent
    #   requests to retrieve additional contacts.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional contacts
    #   available to be listed. Use the token provided in the Response to
    #   use in the subsequent call to ListContacts with the same parameters
    #   to retrieve the next page of contacts.
    #   @return [String]
    #
    # @!attribute [rw] attributes_to_get
    #   The names of the contact attributes to return in the
    #   `AttributesData` of each contact. You can specify up to 20 names.
    #   You can use this parameter with any filter, or with no filter. If
    #   you don't specify this parameter, or if you specify an empty list,
    #   `ListContacts` doesn't return attribute data.
    #
    #   To return every attribute in the contact attributes schema of the
    #   contact list, specify `*` as the only name in the list. If the list
    #   contains `*` and any other name, Amazon SES API v2 rejects the
    #   request with a `BadRequestException`.
    #
    #   If the contact list has a contact attributes schema, each name other
    #   than `*` must be an attribute in the schema. Otherwise, Amazon SES
    #   API v2 rejects the request with a `BadRequestException`.
    #
    #   If the contact list has no schema, each name other than `*` must
    #   still be a valid attribute path, or Amazon SES API v2 rejects the
    #   request with a `BadRequestException`. A period (.) separates nesting
    #   levels, so `address.city` names the `city` value inside `address`,
    #   never a key that contains a period. A name can have at most 5
    #   levels, and a level can't be empty, contain `[`, `]`, or ``, or
    #   have whitespace at its start or end. Amazon SES API v2 returns the
    #   value at each listed path, nested the same way in `AttributesData`,
    #   and `*` returns every top-level key of each contact. A stored key
    #   that itself contains a period can be returned only with `*`.
    #
    #   A request that specifies one or more names also requires permission
    #   for `ses:GetContact` on the contact list, in addition to
    #   `ses:ListContacts`. Without that permission, the request fails with
    #   an `AccessDeniedException`.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListContactsRequest AWS API Documentation
    #
    class ListContactsRequest < Struct.new(
      :contact_list_name,
      :filter,
      :page_size,
      :next_token,
      :attributes_to_get)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] contacts
    #   The contacts present in a specific contact list.
    #   @return [Array<Types::Contact>]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional contacts
    #   available to be listed. Copy this token to a subsequent call to
    #   `ListContacts` with the same parameters to retrieve the next page of
    #   contacts.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListContactsResponse AWS API Documentation
    #
    class ListContactsResponse < Struct.new(
      :contacts,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list the existing custom verification email
    # templates for your account.
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to
    #   `ListCustomVerificationEmailTemplates` to indicate the position in
    #   the list of custom verification email templates.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListCustomVerificationEmailTemplates`. If the number of results is
    #   larger than the number you specified in this parameter, then the
    #   response includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #
    #   The value you specify has to be at least 1, and can be no more than
    #   50.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListCustomVerificationEmailTemplatesRequest AWS API Documentation
    #
    class ListCustomVerificationEmailTemplatesRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following elements are returned by the service.
    #
    # @!attribute [rw] custom_verification_email_templates
    #   A list of the custom verification email templates that exist in your
    #   account.
    #   @return [Array<Types::CustomVerificationEmailTemplateMetadata>]
    #
    # @!attribute [rw] next_token
    #   A token indicating that there are additional custom verification
    #   email templates available to be listed. Pass this token to a
    #   subsequent call to `ListCustomVerificationEmailTemplates` to
    #   retrieve the next 50 custom verification email templates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListCustomVerificationEmailTemplatesResponse AWS API Documentation
    #
    class ListCustomVerificationEmailTemplatesResponse < Struct.new(
      :custom_verification_email_templates,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain a list of dedicated IP pools.
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListDedicatedIpPools` to
    #   indicate the position in the list of dedicated IP pools.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListDedicatedIpPools`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDedicatedIpPoolsRequest AWS API Documentation
    #
    class ListDedicatedIpPoolsRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of dedicated IP pools.
    #
    # @!attribute [rw] dedicated_ip_pools
    #   A list of all of the dedicated IP pools that are associated with
    #   your Amazon Web Services account in the current Region.
    #   @return [Array<String>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional IP pools to list.
    #   To view additional IP pools, issue another request to
    #   `ListDedicatedIpPools`, passing this token in the `NextToken`
    #   parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDedicatedIpPoolsResponse AWS API Documentation
    #
    class ListDedicatedIpPoolsResponse < Struct.new(
      :dedicated_ip_pools,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to list all of the predictive inbox placement tests that
    # you've performed.
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to
    #   `ListDeliverabilityTestReports` to indicate the position in the list
    #   of predictive inbox placement tests.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListDeliverabilityTestReports`. If the number of results is larger
    #   than the number you specified in this parameter, then the response
    #   includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #
    #   The value you specify has to be at least 0, and can be no more than
    #   1000.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDeliverabilityTestReportsRequest AWS API Documentation
    #
    class ListDeliverabilityTestReportsRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of the predictive inbox placement test reports that are
    # available for your account, regardless of whether or not those tests
    # are complete.
    #
    # @!attribute [rw] deliverability_test_reports
    #   An object that contains a lists of predictive inbox placement tests
    #   that you've performed.
    #   @return [Array<Types::DeliverabilityTestReport>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional predictive inbox
    #   placement tests to list. To view additional predictive inbox
    #   placement tests, issue another request to
    #   `ListDeliverabilityTestReports`, and pass this token in the
    #   `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDeliverabilityTestReportsResponse AWS API Documentation
    #
    class ListDeliverabilityTestReportsResponse < Struct.new(
      :deliverability_test_reports,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Retrieve deliverability data for all the campaigns that used a
    # specific domain to send email during a specified time range. This data
    # is available for a domain only if you enabled the Deliverability
    # dashboard.
    #
    # @!attribute [rw] start_date
    #   The first day that you want to obtain deliverability data for.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   The last day that you want to obtain deliverability data for. This
    #   value has to be less than or equal to 30 days after the value of the
    #   `StartDate` parameter.
    #   @return [Time]
    #
    # @!attribute [rw] subscribed_domain
    #   The domain to obtain deliverability data for.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token that’s returned from a previous call to the
    #   `ListDomainDeliverabilityCampaigns` operation. This token indicates
    #   the position of a campaign in the list of campaigns.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of results to include in response to a single
    #   call to the `ListDomainDeliverabilityCampaigns` operation. If the
    #   number of results is larger than the number that you specify in this
    #   parameter, the response includes a `NextToken` element, which you
    #   can use to obtain additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDomainDeliverabilityCampaignsRequest AWS API Documentation
    #
    class ListDomainDeliverabilityCampaignsRequest < Struct.new(
      :start_date,
      :end_date,
      :subscribed_domain,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # An array of objects that provide deliverability data for all the
    # campaigns that used a specific domain to send email during a specified
    # time range. This data is available for a domain only if you enabled
    # the Deliverability dashboard for the domain.
    #
    # @!attribute [rw] domain_deliverability_campaigns
    #   An array of responses, one for each campaign that used the domain to
    #   send email during the specified time range.
    #   @return [Array<Types::DomainDeliverabilityCampaign>]
    #
    # @!attribute [rw] next_token
    #   A token that’s returned from a previous call to the
    #   `ListDomainDeliverabilityCampaigns` operation. This token indicates
    #   the position of the campaign in the list of campaigns.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListDomainDeliverabilityCampaignsResponse AWS API Documentation
    #
    class ListDomainDeliverabilityCampaignsResponse < Struct.new(
      :domain_deliverability_campaigns,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to list all of the email identities associated with your
    # Amazon Web Services account. This list includes identities that
    # you've already verified, identities that are unverified, and
    # identities that were verified in the past, but are no longer verified.
    #
    # @!attribute [rw] filter
    #   An object that contains filters to apply when listing email
    #   identities. You can filter by a substring of the identity name, by
    #   identity type, or by verification status.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListEmailIdentities` to
    #   indicate the position in the list of identities.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListEmailIdentities`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #
    #   The value you specify has to be at least 0, and can be no more than
    #   1000.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailIdentitiesRequest AWS API Documentation
    #
    class ListEmailIdentitiesRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of all of the identities that you've attempted to verify,
    # regardless of whether or not those identities were successfully
    # verified.
    #
    # @!attribute [rw] email_identities
    #   An array that includes all of the email identities associated with
    #   your Amazon Web Services account.
    #   @return [Array<Types::IdentityInfo>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional configuration sets
    #   to list. To view additional configuration sets, issue another
    #   request to `ListEmailIdentities`, and pass this token in the
    #   `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailIdentitiesResponse AWS API Documentation
    #
    class ListEmailIdentitiesResponse < Struct.new(
      :email_identities,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to list the S/MIME certificates that are associated with an
    # email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity whose certificate associations you want to list.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to
    #   `ListEmailIdentityCertificates` to indicate the position in the list
    #   of certificates.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListEmailIdentityCertificates`. If the number of results is larger
    #   than the number you specified in this parameter, then the response
    #   includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailIdentityCertificatesRequest AWS API Documentation
    #
    class ListEmailIdentityCertificatesRequest < Struct.new(
      :email_identity,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about the S/MIME certificates that are associated with an
    # email identity.
    #
    # @!attribute [rw] certificates
    #   An array that contains the certificate associations for the email
    #   identity. Each entry includes the from address, the certificate's
    #   status, its Amazon Resource Name (ARN), and its expiry time.
    #   @return [Array<Types::IdentityCertificate>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional certificates to
    #   list. To view additional certificates, issue another request to
    #   `ListEmailIdentityCertificates`, and pass this token in the
    #   `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailIdentityCertificatesResponse AWS API Documentation
    #
    class ListEmailIdentityCertificatesResponse < Struct.new(
      :certificates,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list the email templates present in your
    # Amazon SES account in the current Amazon Web Services Region. For more
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListEmailTemplates` to
    #   indicate the position in the list of email templates.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListEmailTemplates`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #
    #   The value you specify has to be at least 1, and can be no more than
    #   100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailTemplatesRequest AWS API Documentation
    #
    class ListEmailTemplatesRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following elements are returned by the service.
    #
    # @!attribute [rw] templates_metadata
    #   An array the contains the name and creation time stamp for each
    #   template in your Amazon SES account.
    #   @return [Array<Types::EmailTemplateMetadata>]
    #
    # @!attribute [rw] next_token
    #   A token indicating that there are additional email templates
    #   available to be listed. Pass this token to a subsequent
    #   `ListEmailTemplates` call to retrieve the next 10 email templates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListEmailTemplatesResponse AWS API Documentation
    #
    class ListEmailTemplatesResponse < Struct.new(
      :templates_metadata,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list all export jobs with filters.
    #
    # @!attribute [rw] next_token
    #   The pagination token returned from a previous call to
    #   `ListExportJobs` to indicate the position in the list of export
    #   jobs.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   Maximum number of export jobs to return at once. Use this parameter
    #   to paginate results. If additional export jobs exist beyond the
    #   specified limit, the `NextToken` element is sent in the response.
    #   Use the `NextToken` value in subsequent calls to `ListExportJobs` to
    #   retrieve additional export jobs.
    #   @return [Integer]
    #
    # @!attribute [rw] export_source_type
    #   A value used to list export jobs that have a certain
    #   `ExportSourceType`.
    #   @return [String]
    #
    # @!attribute [rw] job_status
    #   A value used to list export jobs that have a certain `JobStatus`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListExportJobsRequest AWS API Documentation
    #
    class ListExportJobsRequest < Struct.new(
      :next_token,
      :page_size,
      :export_source_type,
      :job_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] export_jobs
    #   A list of the export job summaries.
    #   @return [Array<Types::ExportJobSummary>]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional export jobs
    #   available to be listed. Use this token to a subsequent call to
    #   `ListExportJobs` with the same parameters to retrieve the next page
    #   of export jobs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListExportJobsResponse AWS API Documentation
    #
    class ListExportJobsResponse < Struct.new(
      :export_jobs,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list all of the import jobs for a data
    # destination within the specified maximum number of import jobs.
    #
    # @!attribute [rw] import_destination_type
    #   The destination of the import job, which can be used to list import
    #   jobs that have a certain `ImportDestinationType`.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional import jobs
    #   available to be listed. Copy this token to a subsequent call to
    #   `ListImportJobs` with the same parameters to retrieve the next page
    #   of import jobs.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   Maximum number of import jobs to return at once. Use this parameter
    #   to paginate results. If additional import jobs exist beyond the
    #   specified limit, the `NextToken` element is sent in the response.
    #   Use the `NextToken` value in subsequent requests to retrieve
    #   additional addresses.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListImportJobsRequest AWS API Documentation
    #
    class ListImportJobsRequest < Struct.new(
      :import_destination_type,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @!attribute [rw] import_jobs
    #   A list of the import job summaries.
    #   @return [Array<Types::ImportJobSummary>]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional import jobs
    #   available to be listed. Copy this token to a subsequent call to
    #   `ListImportJobs` with the same parameters to retrieve the next page
    #   of import jobs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListImportJobsResponse AWS API Documentation
    #
    class ListImportJobsResponse < Struct.new(
      :import_jobs,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object used to specify a list or topic to which an email belongs,
    # which will be used when a contact chooses to unsubscribe.
    #
    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] topic_name
    #   The name of the topic.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListManagementOptions AWS API Documentation
    #
    class ListManagementOptions < Struct.new(
      :contact_list_name,
      :topic_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list all the multi-region endpoints
    # (global-endpoints) whose primary region is the AWS-Region where
    # operation is executed.
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListMultiRegionEndpoints`
    #   to indicate the position in the list of multi-region endpoints
    #   (global-endpoints).
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListMultiRegionEndpoints`. If the number of results is larger than
    #   the number you specified in this parameter, the response includes a
    #   `NextToken` element that you can use to retrieve the next page of
    #   results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListMultiRegionEndpointsRequest AWS API Documentation
    #
    class ListMultiRegionEndpointsRequest < Struct.new(
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following elements are returned by the service.
    #
    # @!attribute [rw] multi_region_endpoints
    #   An array that contains key multi-region endpoint (global-endpoint)
    #   properties.
    #   @return [Array<Types::MultiRegionEndpoint>]
    #
    # @!attribute [rw] next_token
    #   A token indicating that there are additional multi-region endpoints
    #   (global-endpoints) available to be listed. Pass this token to a
    #   subsequent `ListMultiRegionEndpoints` call to retrieve the next
    #   page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListMultiRegionEndpointsResponse AWS API Documentation
    #
    class ListMultiRegionEndpointsResponse < Struct.new(
      :multi_region_endpoints,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to list the history of a recommendation.
    #
    # @!attribute [rw] recommendation_id
    #   The ID of the recommendation whose history you want to list.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Lists only the events of this type. Without it, the list has every
    #   type.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   The order of the events by `Timestamp`. The default is `DESCENDING`,
    #   which lists the newest event first.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListRecommendationEvents`
    #   to indicate the position in the list of events.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The maximum number of events to return in one call. Specify a value
    #   between 1 and 100. If the response includes a `NextToken`, use it to
    #   continue listing events.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListRecommendationEventsRequest AWS API Documentation
    #
    class ListRecommendationEventsRequest < Struct.new(
      :recommendation_id,
      :type,
      :sort_order,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A page of events from the history of a recommendation.
    #
    # @!attribute [rw] events
    #   The events on this page. An empty page can still include a
    #   `NextToken`.
    #   @return [Array<Types::RecommendationEvent>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional events to list. To
    #   view additional events, issue another request to
    #   `ListRecommendationEvents`, and pass this token in the `NextToken`
    #   parameter. A page can contain fewer events than the page size, or
    #   none, and still include a token. The last page has no token.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListRecommendationEventsResponse AWS API Documentation
    #
    class ListRecommendationEventsResponse < Struct.new(
      :events,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list the existing recommendations for your
    # account.
    #
    # @!attribute [rw] filter
    #   Use a single filter, or combine `STATUS` with `IMPACT` or `TYPE`.
    #   See `ListRecommendationsFilterKey` for the filter keys and their
    #   values.
    #
    #   Eligible accounts can combine the listed filter keys and use
    #   comma-separated `STATUS` values to match any of the specified
    #   statuses. The filter
    #   `{"VITAL":"DELIVERY","STATUS":"OPEN,PENDING_REVIEW"}` matches
    #   delivery recommendations with either status.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListRecommendations` to
    #   indicate the position in the list of recommendations.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListRecommendations`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #
    #   The value you specify has to be at least 1, and can be no more than
    #   100.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListRecommendationsRequest AWS API Documentation
    #
    class ListRecommendationsRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the response to your request to retrieve the list of
    # recommendations for your account.
    #
    # @!attribute [rw] recommendations
    #   The recommendations applicable to your account.
    #   @return [Array<Types::Recommendation>]
    #
    # @!attribute [rw] next_token
    #   A string token indicating that there might be additional
    #   recommendations available to be listed. Use the token provided in
    #   the `ListRecommendationsResponse` to use in the subsequent call to
    #   `ListRecommendations` with the same parameters to retrieve the next
    #   page of recommendations.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListRecommendationsResponse AWS API Documentation
    #
    class ListRecommendationsResponse < Struct.new(
      :recommendations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list reputation entities with optional
    # filtering.
    #
    # @!attribute [rw] filter
    #   An object that contains filters to apply when listing reputation
    #   entities. You can filter by entity type, reputation impact, sending
    #   status, or entity reference prefix.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListReputationEntities` to
    #   indicate the position in the list of reputation entities.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListReputationEntities`. If the number of results is larger than
    #   the number you specified in this parameter, then the response
    #   includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListReputationEntitiesRequest AWS API Documentation
    #
    class ListReputationEntitiesRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of reputation entities in your account.
    #
    # @!attribute [rw] reputation_entities
    #   An array that contains information about the reputation entities in
    #   your account.
    #   @return [Array<Types::ReputationEntity>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional reputation entities
    #   to list. To view additional reputation entities, issue another
    #   request to `ListReputationEntities`, and pass this token in the
    #   `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListReputationEntitiesResponse AWS API Documentation
    #
    class ListReputationEntitiesResponse < Struct.new(
      :reputation_entities,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list tenants associated with a specific
    # resource.
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource to list associated
    #   tenants for.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListResourceTenants`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListResourceTenants` to
    #   indicate the position in the list of resource tenants.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListResourceTenantsRequest AWS API Documentation
    #
    class ListResourceTenantsRequest < Struct.new(
      :resource_arn,
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about tenants associated with a specific resource.
    #
    # @!attribute [rw] resource_tenants
    #   An array that contains information about each tenant associated with
    #   the resource.
    #   @return [Array<Types::ResourceTenantMetadata>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional tenants to list. To
    #   view additional tenants, issue another request to
    #   `ListResourceTenants`, and pass this token in the `NextToken`
    #   parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListResourceTenantsResponse AWS API Documentation
    #
    class ListResourceTenantsResponse < Struct.new(
      :resource_tenants,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to obtain a list of email destinations that are on the
    # suppression list for your account or for a specific tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant whose suppression list you want to retrieve.
    #   If you omit this parameter, the operation targets the account-level
    #   suppression list.
    #   @return [String]
    #
    # @!attribute [rw] reasons
    #   The factors that caused the email address to be added to the
    #   suppression list for your account or for a specific tenant.
    #   @return [Array<String>]
    #
    # @!attribute [rw] start_date
    #   Used to filter the list of suppressed email destinations so that it
    #   only includes addresses that were added to the list after a specific
    #   date.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   Used to filter the list of suppressed email destinations so that it
    #   only includes addresses that were added to the list before a
    #   specific date.
    #   @return [Time]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to
    #   `ListSuppressedDestinations` to indicate the position in the list of
    #   suppressed email addresses.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListSuppressedDestinations`. If the number of results is larger
    #   than the number you specified in this parameter, then the response
    #   includes a `NextToken` element, which you can use to obtain
    #   additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListSuppressedDestinationsRequest AWS API Documentation
    #
    class ListSuppressedDestinationsRequest < Struct.new(
      :tenant_name,
      :reasons,
      :start_date,
      :end_date,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of suppressed email addresses.
    #
    # @!attribute [rw] suppressed_destination_summaries
    #   A list of summaries, each containing a summary for a suppressed
    #   email destination.
    #   @return [Array<Types::SuppressedDestinationSummary>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional email addresses on
    #   the suppression list for your account or for the specified tenant.
    #   To view additional suppressed addresses, issue another request to
    #   `ListSuppressedDestinations`, and pass this token in the `NextToken`
    #   parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListSuppressedDestinationsResponse AWS API Documentation
    #
    class ListSuppressedDestinationsResponse < Struct.new(
      :suppressed_destination_summaries,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that you want to
    #   retrieve tag information for.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   An array that lists all the tags that are associated with the
    #   resource. Each tag consists of a required tag key (`Key`) and an
    #   associated tag value (`Value`)
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list resources associated with a specific
    # tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to list resources for.
    #   @return [String]
    #
    # @!attribute [rw] filter
    #   A map of filter keys and values for filtering the list of tenant
    #   resources. Currently, the only supported filter key is
    #   `RESOURCE_TYPE`.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to
    #   `ListTenantResources`. If the number of results is larger than the
    #   number you specified in this parameter, then the response includes a
    #   `NextToken` element, which you can use to obtain additional results.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListTenantResources` to
    #   indicate the position in the list of tenant resources.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTenantResourcesRequest AWS API Documentation
    #
    class ListTenantResourcesRequest < Struct.new(
      :tenant_name,
      :filter,
      :page_size,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about resources associated with a specific tenant.
    #
    # @!attribute [rw] tenant_resources
    #   An array that contains information about each resource associated
    #   with the tenant.
    #   @return [Array<Types::TenantResource>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional resources to list.
    #   To view additional resources, issue another request to
    #   `ListTenantResources`, and pass this token in the `NextToken`
    #   parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTenantResourcesResponse AWS API Documentation
    #
    class ListTenantResourcesResponse < Struct.new(
      :tenant_resources,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to list all tenants associated with your account
    # in the current Amazon Web Services Region.
    #
    # @!attribute [rw] filter
    #   An object that contains filters to apply when listing tenants. You
    #   can filter by a substring of the tenant name or by sending status.
    #   @return [Hash<String,String>]
    #
    # @!attribute [rw] next_token
    #   A token returned from a previous call to `ListTenants` to indicate
    #   the position in the list of tenants.
    #   @return [String]
    #
    # @!attribute [rw] page_size
    #   The number of results to show in a single call to `ListTenants`. If
    #   the number of results is larger than the number you specified in
    #   this parameter, then the response includes a `NextToken` element,
    #   which you can use to obtain additional results.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTenantsRequest AWS API Documentation
    #
    class ListTenantsRequest < Struct.new(
      :filter,
      :next_token,
      :page_size)
      SENSITIVE = []
      include Aws::Structure
    end

    # Information about tenants associated with your account.
    #
    # @!attribute [rw] tenants
    #   An array that contains basic information about each tenant.
    #   @return [Array<Types::TenantInfo>]
    #
    # @!attribute [rw] next_token
    #   A token that indicates that there are additional tenants to list. To
    #   view additional tenants, issue another request to `ListTenants`, and
    #   pass this token in the `NextToken` parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ListTenantsResponse AWS API Documentation
    #
    class ListTenantsResponse < Struct.new(
      :tenants,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # A list of attributes that are associated with a MAIL FROM domain.
    #
    # @!attribute [rw] mail_from_domain
    #   The name of a domain that an email identity uses as a custom MAIL
    #   FROM domain.
    #   @return [String]
    #
    # @!attribute [rw] mail_from_domain_status
    #   The status of the MAIL FROM domain. This status can have the
    #   following values:
    #
    #   * `PENDING` – Amazon SES hasn't started searching for the MX record
    #     yet.
    #
    #   * `SUCCESS` – Amazon SES detected the required MX record for the
    #     MAIL FROM domain.
    #
    #   * `FAILED` – Amazon SES can't find the required MX record, or the
    #     record no longer exists.
    #
    #   * `TEMPORARY_FAILURE` – A temporary issue occurred, which prevented
    #     Amazon SES from determining the status of the MAIL FROM domain.
    #   @return [String]
    #
    # @!attribute [rw] behavior_on_mx_failure
    #   The action to take if the required MX record can't be found when
    #   you send an email. When you set this value to `USE_DEFAULT_VALUE`,
    #   the mail is sent using *amazonses.com* as the MAIL FROM domain. When
    #   you set this value to `REJECT_MESSAGE`, the Amazon SES API v2
    #   returns a `MailFromDomainNotVerifiedException` error, and doesn't
    #   attempt to deliver the email.
    #
    #   These behaviors are taken when the custom MAIL FROM domain
    #   configuration is in the `PENDING`, `FAILED`, and `TEMPORARY_FAILURE`
    #   states.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MailFromAttributes AWS API Documentation
    #
    class MailFromAttributes < Struct.new(
      :mail_from_domain,
      :mail_from_domain_status,
      :behavior_on_mx_failure)
      SENSITIVE = []
      include Aws::Structure
    end

    # The message can't be sent because the sending domain isn't verified.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MailFromDomainNotVerifiedException AWS API Documentation
    #
    class MailFromDomainNotVerifiedException < Aws::EmptyStructure; end

    # Contains detailed validation information about an email address.
    #
    # @!attribute [rw] is_valid
    #   Overall validity assessment with a conﬁdence verdict.
    #   @return [Types::EmailAddressInsightsVerdict]
    #
    # @!attribute [rw] evaluations
    #   Specific validation checks performed on the email address.
    #   @return [Types::EmailAddressInsightsMailboxEvaluations]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MailboxValidation AWS API Documentation
    #
    class MailboxValidation < Struct.new(
      :is_valid,
      :evaluations)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents the email message that you're sending. The `Message`
    # object consists of a subject line and a message body.
    #
    # @!attribute [rw] subject
    #   The subject line of the email. The subject line can only contain
    #   7-bit ASCII characters. However, you can specify non-ASCII
    #   characters in the subject line by using encoded-word syntax, as
    #   described in [RFC 2047][1].
    #
    #
    #
    #   [1]: https://tools.ietf.org/html/rfc2047
    #   @return [Types::Content]
    #
    # @!attribute [rw] body
    #   The body of the message. You can specify an HTML version of the
    #   message, a text-only version of the message, or both.
    #   @return [Types::Body]
    #
    # @!attribute [rw] headers
    #   The list of message headers that will be added to the email message.
    #   @return [Array<Types::MessageHeader>]
    #
    # @!attribute [rw] attachments
    #   The List of attachments to include in your email. All recipients
    #   will receive the same attachments.
    #   @return [Array<Types::Attachment>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Message AWS API Documentation
    #
    class Message < Struct.new(
      :subject,
      :body,
      :headers,
      :attachments)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the name and value of a message header that you add to an
    # email.
    #
    # @!attribute [rw] name
    #   The name of the message header. The message header name has to meet
    #   the following criteria:
    #
    #   * Can contain any printable ASCII character (33 - 126) except for
    #     colon (:).
    #
    #   * Can contain no more than 126 characters.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the message header. The message header value has to
    #   meet the following criteria:
    #
    #   * Can contain any printable ASCII character.
    #
    #   * Can contain no more than 995 characters.
    #
    #   * The combined length of the header name and value must not exceed
    #     996 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageHeader AWS API Documentation
    #
    class MessageHeader < Struct.new(
      :name,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains filters applied when performing the Message
    # Insights export.
    #
    # @!attribute [rw] start_date
    #   Represents the start date for the export interval as a timestamp.
    #   The start date is inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   Represents the end date for the export interval as a timestamp. The
    #   end date is inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] include
    #   Filters for results to be included in the export file.
    #   @return [Types::MessageInsightsFilters]
    #
    # @!attribute [rw] exclude
    #   Filters for results to be excluded from the export file.
    #   @return [Types::MessageInsightsFilters]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results.
    #
    #   <note markdown="1"> If you don't specify `MaxResults`, the export returns a maximum of
    #   1,000 results.
    #
    #    </note>
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageInsightsDataSource AWS API Documentation
    #
    class MessageInsightsDataSource < Struct.new(
      :start_date,
      :end_date,
      :include,
      :exclude,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object containing Message Insights filters.
    #
    # If you specify multiple filters, the filters are joined by AND.
    #
    # If you specify multiple values for a filter, the values are joined by
    # OR. Filter values are case-sensitive.
    #
    # `FromEmailAddress`, `Destination`, and `Subject` filters support
    # partial match. A partial match is performed by using the `*` wildcard
    # character placed at the beginning (suffix match), the end (prefix
    # match) or both ends of the string (contains match). In order to match
    # the literal characters `*` or ``, they must be escaped using the ``
    # character. If no wildcard character is present, an exact match is
    # performed.
    #
    # @!attribute [rw] from_email_address
    #   The from address used to send the message.
    #   @return [Array<String>]
    #
    # @!attribute [rw] destination
    #   The recipient's email address.
    #   @return [Array<String>]
    #
    # @!attribute [rw] subject
    #   The subject line of the message.
    #   @return [Array<String>]
    #
    # @!attribute [rw] isp
    #   The recipient's ISP (e.g., `Gmail`, `Yahoo`, etc.).
    #   @return [Array<String>]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant used when sending the message.
    #   @return [Array<String>]
    #
    # @!attribute [rw] last_delivery_event
    #   The last delivery-related event for the email, where the ordering is
    #   as follows: `SEND` &lt; `BOUNCE` &lt; `DELIVERY` &lt; `COMPLAINT`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] last_engagement_event
    #   The last engagement-related event for the email, where the ordering
    #   is as follows: `OPEN` &lt; `CLICK`.
    #
    #   Engagement events are only available if [Engagement tracking][1] is
    #   enabled.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/dg/vdm-settings.html
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageInsightsFilters AWS API Documentation
    #
    class MessageInsightsFilters < Struct.new(
      :from_email_address,
      :destination,
      :subject,
      :isp,
      :tenant_name,
      :last_delivery_event,
      :last_engagement_event)
      SENSITIVE = [:from_email_address, :destination, :subject]
      include Aws::Structure
    end

    # The message can't be sent because it contains invalid content.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageRejected AWS API Documentation
    #
    class MessageRejected < Aws::EmptyStructure; end

    # An object that defines the message-level security options that apply
    # to messages that you send using the configuration set. Currently,
    # these options determine whether Amazon SES API v2 adds an S/MIME
    # signature to your messages and, if so, the format of that signature.
    #
    # @!attribute [rw] signing_scheme
    #   The signing scheme that Amazon SES API v2 applies to messages sent
    #   with the configuration set.
    #   @return [Types::SigningScheme]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageSecurityOptions AWS API Documentation
    #
    class MessageSecurityOptions < Struct.new(
      :signing_scheme)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the name and value of a tag that you apply to an email. You
    # can use message tags when you publish email sending events.
    #
    # @!attribute [rw] name
    #   The name of the message tag. The message tag name has to meet the
    #   following criteria:
    #
    #   * It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #     underscores (\_), or dashes (-).
    #
    #   * It can contain no more than 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the message tag. The message tag value has to meet the
    #   following criteria:
    #
    #   * It can only contain ASCII letters (a–z, A–Z), numbers (0–9),
    #     underscores (\_), or dashes (-).
    #
    #   * It can contain no more than 256 characters.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageTag AWS API Documentation
    #
    class MessageTag < Struct.new(
      :name,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the message threading options for a
    # configuration set. When message threading is enabled, Amazon SES API
    # v2 does the following for each email that you send with the
    # configuration set:
    #
    # * Replaces the `Reply-To` header of the email with a unique address.
    #   The local part of the address has the format `<prefix>-<token>`. The
    #   `<token>` is generated by Amazon SES API v2. If you do not specify a
    #   prefix, the local part is the token only. The domain of the address
    #   is the custom MAIL FROM domain of the email identity that sends the
    #   email.
    #
    # * Adds an `X-SES-CONVERSATION-ID` header that identifies the
    #   conversation of the email. To add an email to an existing
    #   conversation, set this header to the conversation ID of that
    #   conversation.
    #
    # Example: With `ReplyToLocalPartPrefix` set to `support` and the custom
    # MAIL FROM domain `mail.example.com`, the `Reply-To` address is
    # `support-kNq7z3xQ1FbTvY8m_cPqRs2LwXaHdEuJgVoTiZbK@mail.example.com`.
    #
    # When a recipient replies to the email, Amazon SES API v2 processes the
    # reply with the Mail Manager rule set that you specify in
    # `ReplyRuleSetArn`.
    #
    # @!attribute [rw] status
    #   Specifies whether message threading is enabled for the configuration
    #   set. If the value is `ENABLED`, Amazon SES API v2 applies message
    #   threading to the emails that you send using the configuration set.
    #   If the value is `DISABLED`, Amazon SES API v2 does not apply message
    #   threading, and removes any `X-SES-CONVERSATION-ID` header from your
    #   emails. You must specify this value when you create a configuration
    #   set that uses message threading.
    #   @return [String]
    #
    # @!attribute [rw] reply_to_local_part_prefix
    #   The prefix of the local part of the `Reply-To` address that Amazon
    #   SES API v2 adds to your emails. Amazon SES API v2 adds a hyphen and
    #   a unique token after the prefix. For example, the prefix `support`
    #   results in a local part such as
    #   `support-kNq7z3xQ1FbTvY8m_cPqRs2LwXaHdEuJgVoTiZbK`.
    #
    #   The prefix can have a maximum of 16 characters. It can contain
    #   letters (A-Z, a-z), digits (0-9), hyphens (-), and underscores (\_).
    #   It must start and end with a letter or a digit. An empty value, or
    #   no value, means that the local part has the token only.
    #   @return [String]
    #
    # @!attribute [rw] reply_to_display_name
    #   The display name that Amazon SES API v2 adds to the `Reply-To`
    #   header of your emails. Email clients show this name next to the
    #   reply address. For example, the display name `Example Support`
    #   results in the header `Reply-To: Example Support
    #   <support-kNq7z3xQ1FbTvY8m_cPqRs2LwXaHdEuJgVoTiZbK@mail.example.com>`.
    #
    #   The display name can have a maximum of 64 characters. It cannot
    #   contain carriage returns, line feeds, double quotes ("), or
    #   backslashes (\\). An empty value, or no value, means that Amazon SES
    #   API v2 does not add a display name.
    #   @return [String]
    #
    # @!attribute [rw] reply_rule_set_arn
    #   The Amazon Resource Name (ARN) of the Mail Manager rule set that
    #   processes the replies to your emails. The rule set must exist in
    #   your account, in the same Amazon Web Services Region and partition
    #   as the configuration set. For example,
    #   `arn:aws:ses:us-east-1:123456789012:mailmanager-rule-set/rs-wpdy6onuostm2jc5eluoqv61`.
    #
    #   You must specify this value when you create a configuration set that
    #   uses message threading.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MessageThreading AWS API Documentation
    #
    class MessageThreading < Struct.new(
      :status,
      :reply_to_local_part_prefix,
      :reply_to_display_name,
      :reply_rule_set_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An error corresponding to the unsuccessful processing of a single
    # metric data query.
    #
    # @!attribute [rw] id
    #   The query identifier.
    #   @return [String]
    #
    # @!attribute [rw] code
    #   The query error code. Can be one of:
    #
    #   * `INTERNAL_FAILURE` – Amazon SES has failed to process one of the
    #     queries.
    #
    #   * `ACCESS_DENIED` – You have insufficient access to retrieve metrics
    #     based on the given query.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The error message associated with the current query error.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MetricDataError AWS API Documentation
    #
    class MetricDataError < Struct.new(
      :id,
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The result of a single metric data query.
    #
    # @!attribute [rw] id
    #   The query identifier.
    #   @return [String]
    #
    # @!attribute [rw] timestamps
    #   A list of timestamps for the metric data results.
    #   @return [Array<Time>]
    #
    # @!attribute [rw] values
    #   A list of values (cumulative / sum) for the metric data results.
    #   @return [Array<Integer>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MetricDataResult AWS API Documentation
    #
    class MetricDataResult < Struct.new(
      :id,
      :timestamps,
      :values)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the data source for the metrics
    # export.
    #
    # @!attribute [rw] dimensions
    #   An object that contains a mapping between a `MetricDimensionName`
    #   and `MetricDimensionValue` to filter metrics by. Must contain a
    #   least 1 dimension but no more than 3 unique ones.
    #   @return [Hash<String,Array<String>>]
    #
    # @!attribute [rw] namespace
    #   The metrics namespace - e.g., `VDM`.
    #   @return [String]
    #
    # @!attribute [rw] metrics
    #   A list of `ExportMetric` objects to export.
    #   @return [Array<Types::ExportMetric>]
    #
    # @!attribute [rw] start_date
    #   Represents the start date for the export interval as a timestamp.
    #   @return [Time]
    #
    # @!attribute [rw] end_date
    #   Represents the end date for the export interval as a timestamp.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MetricsDataSource AWS API Documentation
    #
    class MetricsDataSource < Struct.new(
      :dimensions,
      :namespace,
      :metrics,
      :start_date,
      :end_date)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains multi-region endpoint (global-endpoint)
    # properties.
    #
    # @!attribute [rw] endpoint_name
    #   The name of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the multi-region endpoint (global-endpoint).
    #
    #   * `CREATING` – The resource is being provisioned.
    #
    #   * `READY` – The resource is ready to use.
    #
    #   * `FAILED` – The resource failed to be provisioned.
    #
    #   * `DELETING` – The resource is being deleted as requested.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_id
    #   The ID of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   Primary and secondary regions between which multi-region endpoint
    #   splits sending traffic.
    #   @return [Array<String>]
    #
    # @!attribute [rw] created_timestamp
    #   The time stamp of when the multi-region endpoint (global-endpoint)
    #   was created.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The time stamp of when the multi-region endpoint (global-endpoint)
    #   was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/MultiRegionEndpoint AWS API Documentation
    #
    class MultiRegionEndpoint < Struct.new(
      :endpoint_name,
      :status,
      :endpoint_id,
      :regions,
      :created_timestamp,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies that Amazon SES applies no contact list or topic to emails
    # that you send using a configuration set.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/NoContactListOptions AWS API Documentation
    #
    class NoContactListOptions < Aws::EmptyStructure; end

    # The resource you attempted to access doesn't exist.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/NotFoundException AWS API Documentation
    #
    class NotFoundException < Aws::EmptyStructure; end

    # An object that contains information about email that was sent from the
    # selected domain.
    #
    # @!attribute [rw] volume_statistics
    #   An object that contains information about the numbers of messages
    #   that arrived in recipients' inboxes and junk mail folders.
    #   @return [Types::VolumeStatistics]
    #
    # @!attribute [rw] read_rate_percent
    #   The percentage of emails that were sent from the domain that were
    #   read by their recipients.
    #   @return [Float]
    #
    # @!attribute [rw] domain_isp_placements
    #   An object that contains inbox and junk mail placement metrics for
    #   individual email providers.
    #   @return [Array<Types::DomainIspPlacement>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/OverallVolume AWS API Documentation
    #
    class OverallVolume < Struct.new(
      :volume_statistics,
      :read_rate_percent,
      :domain_isp_placements)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines an Amazon Pinpoint project destination for
    # email events. You can send email event data to a Amazon Pinpoint
    # project to view metrics using the Transactional Messaging dashboards
    # that are built in to Amazon Pinpoint. For more information, see
    # [Transactional Messaging Charts][1] in the *Amazon Pinpoint User
    # Guide*.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/pinpoint/latest/userguide/analytics-transactional-messages.html
    #
    # @!attribute [rw] application_arn
    #   The Amazon Resource Name (ARN) of the Amazon Pinpoint project to
    #   send email events to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PinpointDestination AWS API Documentation
    #
    class PinpointDestination < Struct.new(
      :application_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains inbox placement data for an email provider.
    #
    # @!attribute [rw] inbox_percentage
    #   The percentage of emails that arrived in recipients' inboxes during
    #   the predictive inbox placement test.
    #   @return [Float]
    #
    # @!attribute [rw] spam_percentage
    #   The percentage of emails that arrived in recipients' spam or junk
    #   mail folders during the predictive inbox placement test.
    #   @return [Float]
    #
    # @!attribute [rw] missing_percentage
    #   The percentage of emails that didn't arrive in recipients' inboxes
    #   at all during the predictive inbox placement test.
    #   @return [Float]
    #
    # @!attribute [rw] spf_percentage
    #   The percentage of emails that were authenticated by using Sender
    #   Policy Framework (SPF) during the predictive inbox placement test.
    #   @return [Float]
    #
    # @!attribute [rw] dkim_percentage
    #   The percentage of emails that were authenticated by using DomainKeys
    #   Identified Mail (DKIM) during the predictive inbox placement test.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PlacementStatistics AWS API Documentation
    #
    class PlacementStatistics < Struct.new(
      :inbox_percentage,
      :spam_percentage,
      :missing_percentage,
      :spf_percentage,
      :dkim_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # The pricing attributes that apply to your Amazon SES account,
    # including the currently active pricing plan and any scheduled change.
    #
    # @!attribute [rw] current_plan
    #   The pricing plan that is currently active on your Amazon SES
    #   account.
    #   @return [String]
    #
    # @!attribute [rw] next_plan
    #   The pricing plan that will become active at the start of the next
    #   monthly cycle, if a scheduled change has been requested. This field
    #   is empty when no scheduled change is pending.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PricingAttributes AWS API Documentation
    #
    class PricingAttributes < Struct.new(
      :current_plan,
      :next_plan)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to enable or disable the automatic IP address warm-up
    # feature.
    #
    # @!attribute [rw] auto_warmup_enabled
    #   Enables or disables the automatic warm-up feature for dedicated IP
    #   addresses that are associated with your Amazon SES account in the
    #   current Amazon Web Services Region. Set to `true` to enable the
    #   automatic warm-up feature, or set to `false` to disable it.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDedicatedIpWarmupAttributesRequest AWS API Documentation
    #
    class PutAccountDedicatedIpWarmupAttributesRequest < Struct.new(
      :auto_warmup_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDedicatedIpWarmupAttributesResponse AWS API Documentation
    #
    class PutAccountDedicatedIpWarmupAttributesResponse < Aws::EmptyStructure; end

    # A request to set the shared pool delivery mode for your Amazon SES
    # account.
    #
    # @!attribute [rw] shared_pool_delivery_mode
    #   The shared pool delivery mode for your Amazon SES account in the
    #   current Amazon Web Services Region. This mode applies to email that
    #   you send from shared IP addresses. Can be one of the following:
    #
    #   * `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #     when it improves your deliverability, also uses Amazon SES shared
    #     IP addresses with established sending history in other Amazon Web
    #     Services Regions within the same Amazon Web Services partition.
    #
    #   * `REGIONAL` – Amazon SES delivers your email only from shared IP
    #     addresses in your sending Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDeliveryAttributesRequest AWS API Documentation
    #
    class PutAccountDeliveryAttributesRequest < Struct.new(
      :shared_pool_delivery_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error response if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDeliveryAttributesResponse AWS API Documentation
    #
    class PutAccountDeliveryAttributesResponse < Aws::EmptyStructure; end

    # A request to submit new account details.
    #
    # @!attribute [rw] mail_type
    #   The type of email your account will send.
    #   @return [String]
    #
    # @!attribute [rw] website_url
    #   The URL of your website. This information helps us better understand
    #   the type of content that you plan to send.
    #   @return [String]
    #
    # @!attribute [rw] contact_language
    #   The language you would prefer to be contacted with. The contact
    #   language can be one of `EN` or `JA`.
    #   @return [String]
    #
    # @!attribute [rw] use_case_description
    #   A description of the types of email that you plan to send.
    #   @return [String]
    #
    # @!attribute [rw] additional_contact_email_addresses
    #   Additional email addresses that you would like to be notified
    #   regarding Amazon SES matters.
    #   @return [Array<String>]
    #
    # @!attribute [rw] production_access_enabled
    #   Indicates whether or not your account should have production access
    #   in the current Amazon Web Services Region.
    #
    #   If the value is `false`, then your account is in the *sandbox*. When
    #   your account is in the sandbox, you can only send email to verified
    #   identities.
    #
    #   If the value is `true`, then your account has production access.
    #   When your account has production access, you can send email to any
    #   address. The sending quota and maximum sending rate for your account
    #   vary based on your specific use case.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDetailsRequest AWS API Documentation
    #
    class PutAccountDetailsRequest < Struct.new(
      :mail_type,
      :website_url,
      :contact_language,
      :use_case_description,
      :additional_contact_email_addresses,
      :production_access_enabled)
      SENSITIVE = [:website_url, :use_case_description, :additional_contact_email_addresses]
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountDetailsResponse AWS API Documentation
    #
    class PutAccountDetailsResponse < Aws::EmptyStructure; end

    # A request to set the pricing plan for your Amazon SES account.
    #
    # @!attribute [rw] plan
    #   The pricing plan to apply to your Amazon SES account. For details
    #   about each plan, see [Amazon SES Pricing][1]. Can be one of the
    #   following:
    #
    #   * `NONE`
    #
    #   * `ESSENTIALS`
    #
    #   * `PRO`
    #
    #   * `ENTERPRISE`
    #
    #
    #
    #   [1]: http://aws.amazon.com/ses/pricing/
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountPricingAttributesRequest AWS API Documentation
    #
    class PutAccountPricingAttributesRequest < Struct.new(
      :plan)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error response if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountPricingAttributesResponse AWS API Documentation
    #
    class PutAccountPricingAttributesResponse < Aws::EmptyStructure; end

    # A request to change the ability of your account to send email.
    #
    # @!attribute [rw] sending_enabled
    #   Enables or disables your account's ability to send email. Set to
    #   `true` to enable email sending, or set to `false` to disable email
    #   sending.
    #
    #   <note markdown="1"> If Amazon Web Services paused your account's ability to send email,
    #   you can't use this operation to resume your account's ability to
    #   send email.
    #
    #    </note>
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountSendingAttributesRequest AWS API Documentation
    #
    class PutAccountSendingAttributesRequest < Struct.new(
      :sending_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountSendingAttributesResponse AWS API Documentation
    #
    class PutAccountSendingAttributesResponse < Aws::EmptyStructure; end

    # A request to change your account's suppression preferences.
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses will be
    #   automatically added to the suppression list for your account. This
    #   list can contain any or all of the following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list for your account when a message sent to that address results
    #     in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list for your account when a message sent to that address results
    #     in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation_attributes
    #   An object that contains additional suppression attributes for your
    #   account.
    #   @return [Types::SuppressionValidationAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountSuppressionAttributesRequest AWS API Documentation
    #
    class PutAccountSuppressionAttributesRequest < Struct.new(
      :suppressed_reasons,
      :validation_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountSuppressionAttributesResponse AWS API Documentation
    #
    class PutAccountSuppressionAttributesResponse < Aws::EmptyStructure; end

    # A request to submit new account VDM attributes.
    #
    # @!attribute [rw] vdm_attributes
    #   The VDM attributes that you wish to apply to your Amazon SES
    #   account.
    #   @return [Types::VdmAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountVdmAttributesRequest AWS API Documentation
    #
    class PutAccountVdmAttributesRequest < Struct.new(
      :vdm_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutAccountVdmAttributesResponse AWS API Documentation
    #
    class PutAccountVdmAttributesResponse < Aws::EmptyStructure; end

    # A request to associate a configuration set with a MailManager archive.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to associate with a MailManager
    #   archive.
    #   @return [String]
    #
    # @!attribute [rw] archive_arn
    #   The Amazon Resource Name (ARN) of the MailManager archive that the
    #   Amazon SES API v2 sends email to.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetArchivingOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetArchivingOptionsRequest < Struct.new(
      :configuration_set_name,
      :archive_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetArchivingOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetArchivingOptionsResponse < Aws::EmptyStructure; end

    # A request to change the delivery options for a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to change the delivery options
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] tls_policy
    #   Specifies whether messages that use the configuration set are
    #   required to use Transport Layer Security (TLS). If the value is
    #   `REQUIRE`, messages are only delivered if a TLS connection can be
    #   established. If the value is `OPTIONAL`, messages can be delivered
    #   in plain text if a TLS connection can't be established.
    #   @return [String]
    #
    # @!attribute [rw] sending_pool_name
    #   The name of the dedicated IP pool to associate with the
    #   configuration set.
    #   @return [String]
    #
    # @!attribute [rw] max_delivery_seconds
    #   The maximum amount of time, in seconds, that Amazon SES API v2 will
    #   attempt delivery of email. If specified, the value must greater than
    #   or equal to 300 seconds (5 minutes) and less than or equal to 50400
    #   seconds (840 minutes).
    #   @return [Integer]
    #
    # @!attribute [rw] shared_pool_delivery_mode
    #   The shared pool delivery mode for email that you send with the
    #   configuration set from shared IP addresses. This setting overrides
    #   the shared pool delivery mode of your account. Can be one of the
    #   following:
    #
    #   * `GLOBAL` – Amazon SES delivers from your sending Region first and,
    #     when it improves your deliverability, also uses Amazon SES shared
    #     IP addresses with established sending history in other Amazon Web
    #     Services Regions within the same Amazon Web Services partition.
    #
    #   * `REGIONAL` – Amazon SES delivers your email only from shared IP
    #     addresses in your sending Region.
    #
    #   * `ACCOUNT` – The configuration set uses the shared pool delivery
    #     mode of your account.
    #
    #   If you don't specify a value, the current value doesn't change.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetDeliveryOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetDeliveryOptionsRequest < Struct.new(
      :configuration_set_name,
      :tls_policy,
      :sending_pool_name,
      :max_delivery_seconds,
      :shared_pool_delivery_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetDeliveryOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetDeliveryOptionsResponse < Aws::EmptyStructure; end

    # A request to enable or disable tracking of reputation metrics for a
    # configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @!attribute [rw] reputation_metrics_enabled
    #   If `true`, tracking of reputation metrics is enabled for the
    #   configuration set. If `false`, tracking of reputation metrics is
    #   disabled for the configuration set.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetReputationOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetReputationOptionsRequest < Struct.new(
      :configuration_set_name,
      :reputation_metrics_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetReputationOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetReputationOptionsResponse < Aws::EmptyStructure; end

    # A request to enable or disable the ability of Amazon SES to send
    # emails that use a specific configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to enable or disable email sending
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] sending_enabled
    #   If `true`, email sending is enabled for the configuration set. If
    #   `false`, email sending is disabled for the configuration set.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetSendingOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetSendingOptionsRequest < Struct.new(
      :configuration_set_name,
      :sending_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetSendingOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetSendingOptionsResponse < Aws::EmptyStructure; end

    # A request to change the suppression list preferences for a specific
    # configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to change the suppression list
    #   preferences for.
    #   @return [String]
    #
    # @!attribute [rw] suppression_scope
    #   The suppression scope for the configuration set. This overrides the
    #   tenant or account suppression scope for emails sent using this
    #   configuration set. Can be one of the following:
    #
    #   * `TENANT` – Use the tenant's suppression list.
    #
    #   * `ACCOUNT` – Use the account-level suppression list.
    #   @return [String]
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses are
    #   automatically added to the suppression list for your account or for
    #   a specific tenant. This list can contain any or all of the
    #   following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list for your account or for a specific tenant when a message sent
    #     to that address results in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list for your account or for a specific tenant when a message sent
    #     to that address results in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation_options
    #   An object that contains information about the email address
    #   suppression preferences for the configuration set in the current
    #   Amazon Web Services Region.
    #   @return [Types::SuppressionValidationOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetSuppressionOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetSuppressionOptionsRequest < Struct.new(
      :configuration_set_name,
      :suppression_scope,
      :suppressed_reasons,
      :validation_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetSuppressionOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetSuppressionOptionsResponse < Aws::EmptyStructure; end

    # A request to add a custom domain for tracking open and click events to
    # a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @!attribute [rw] custom_redirect_domain
    #   The domain to use to track open and click events.
    #   @return [String]
    #
    # @!attribute [rw] https_policy
    #   The https policy to use for tracking open and click events. If the
    #   value is OPTIONAL or HttpsPolicy is not specified, the open trackers
    #   use HTTP and click tracker use the original protocol of the link. If
    #   the value is REQUIRE, both open and click tracker uses HTTPS and if
    #   the value is REQUIRE\_OPEN\_ONLY open tracker uses HTTPS and link
    #   tracker is same as original protocol of the link.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetTrackingOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetTrackingOptionsRequest < Struct.new(
      :configuration_set_name,
      :custom_redirect_domain,
      :https_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetTrackingOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetTrackingOptionsResponse < Aws::EmptyStructure; end

    # A request to add specific VDM settings to a configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set.
    #   @return [String]
    #
    # @!attribute [rw] vdm_options
    #   The VDM options to apply to the configuration set.
    #   @return [Types::VdmOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetVdmOptionsRequest AWS API Documentation
    #
    class PutConfigurationSetVdmOptionsRequest < Struct.new(
      :configuration_set_name,
      :vdm_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutConfigurationSetVdmOptionsResponse AWS API Documentation
    #
    class PutConfigurationSetVdmOptionsResponse < Aws::EmptyStructure; end

    # A request to move a dedicated IP address to a dedicated IP pool.
    #
    # @!attribute [rw] ip
    #   The IP address that you want to move to the dedicated IP pool. The
    #   value you specify has to be a dedicated IP address that's
    #   associated with your Amazon Web Services account.
    #   @return [String]
    #
    # @!attribute [rw] destination_pool_name
    #   The name of the IP pool that you want to add the dedicated IP
    #   address to. You have to specify an IP pool that already exists.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpInPoolRequest AWS API Documentation
    #
    class PutDedicatedIpInPoolRequest < Struct.new(
      :ip,
      :destination_pool_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpInPoolResponse AWS API Documentation
    #
    class PutDedicatedIpInPoolResponse < Aws::EmptyStructure; end

    # A request to convert a dedicated IP pool to a different scaling mode.
    #
    # @!attribute [rw] pool_name
    #   The name of the dedicated IP pool.
    #   @return [String]
    #
    # @!attribute [rw] scaling_mode
    #   The scaling mode to apply to the dedicated IP pool.
    #
    #   <note markdown="1"> Changing the scaling mode from `MANAGED` to `STANDARD` is not
    #   supported.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpPoolScalingAttributesRequest AWS API Documentation
    #
    class PutDedicatedIpPoolScalingAttributesRequest < Struct.new(
      :pool_name,
      :scaling_mode)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpPoolScalingAttributesResponse AWS API Documentation
    #
    class PutDedicatedIpPoolScalingAttributesResponse < Aws::EmptyStructure; end

    # A request to change the warm-up attributes for a dedicated IP address.
    # This operation is useful when you want to resume the warm-up process
    # for an existing IP address.
    #
    # @!attribute [rw] ip
    #   The dedicated IP address that you want to update the warm-up
    #   attributes for.
    #   @return [String]
    #
    # @!attribute [rw] warmup_percentage
    #   The warm-up percentage that you want to associate with the dedicated
    #   IP address.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpWarmupAttributesRequest AWS API Documentation
    #
    class PutDedicatedIpWarmupAttributesRequest < Struct.new(
      :ip,
      :warmup_percentage)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDedicatedIpWarmupAttributesResponse AWS API Documentation
    #
    class PutDedicatedIpWarmupAttributesResponse < Aws::EmptyStructure; end

    # Enable or disable the Deliverability dashboard. When you enable the
    # Deliverability dashboard, you gain access to reputation,
    # deliverability, and other metrics for the domains that you use to send
    # email using Amazon SES API v2. You also gain the ability to perform
    # predictive inbox placement tests.
    #
    # When you use the Deliverability dashboard, you pay a monthly
    # subscription charge, in addition to any other fees that you accrue by
    # using Amazon SES and other Amazon Web Services services. For more
    # information about the features and cost of a Deliverability dashboard
    # subscription, see [Amazon Pinpoint Pricing][1].
    #
    #
    #
    # [1]: http://aws.amazon.com/pinpoint/pricing/
    #
    # @!attribute [rw] dashboard_enabled
    #   Specifies whether to enable the Deliverability dashboard. To enable
    #   the dashboard, set this value to `true`.
    #   @return [Boolean]
    #
    # @!attribute [rw] subscribed_domains
    #   An array of objects, one for each verified domain that you use to
    #   send email and enabled the Deliverability dashboard for.
    #   @return [Array<Types::DomainDeliverabilityTrackingOption>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDeliverabilityDashboardOptionRequest AWS API Documentation
    #
    class PutDeliverabilityDashboardOptionRequest < Struct.new(
      :dashboard_enabled,
      :subscribed_domains)
      SENSITIVE = []
      include Aws::Structure
    end

    # A response that indicates whether the Deliverability dashboard is
    # enabled.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutDeliverabilityDashboardOptionResponse AWS API Documentation
    #
    class PutDeliverabilityDashboardOptionResponse < Aws::EmptyStructure; end

    # A request to associate a configuration set with an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email address or domain to associate with a configuration set.
    #   @return [String]
    #
    # @!attribute [rw] configuration_set_name
    #   The configuration set to associate with an email identity.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityConfigurationSetAttributesRequest AWS API Documentation
    #
    class PutEmailIdentityConfigurationSetAttributesRequest < Struct.new(
      :email_identity,
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityConfigurationSetAttributesResponse AWS API Documentation
    #
    class PutEmailIdentityConfigurationSetAttributesResponse < Aws::EmptyStructure; end

    # A request to enable or disable DKIM signing of email that you send
    # from an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] signing_enabled
    #   Sets the DKIM signing configuration for the identity.
    #
    #   When you set this value `true`, then the messages that are sent from
    #   the identity are signed using DKIM. If you set this value to
    #   `false`, your messages are sent without DKIM signing.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityDkimAttributesRequest AWS API Documentation
    #
    class PutEmailIdentityDkimAttributesRequest < Struct.new(
      :email_identity,
      :signing_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityDkimAttributesResponse AWS API Documentation
    #
    class PutEmailIdentityDkimAttributesResponse < Aws::EmptyStructure; end

    # A request to change the DKIM attributes for an email identity.
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] signing_attributes_origin
    #   The method to use to configure DKIM for the identity. There are the
    #   following possible values:
    #
    #   * `AWS_SES` – Configure DKIM for the identity by using [Easy
    #     DKIM][1].
    #
    #   * `EXTERNAL` – Configure DKIM for the identity by using Bring Your
    #     Own DKIM (BYODKIM).
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [String]
    #
    # @!attribute [rw] signing_attributes
    #   An object that contains information about the private key and
    #   selector that you want to use to configure DKIM for the identity for
    #   Bring Your Own DKIM (BYODKIM) for the identity, or, configures the
    #   key length to be used for [Easy DKIM][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [Types::DkimSigningAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityDkimSigningAttributesRequest AWS API Documentation
    #
    class PutEmailIdentityDkimSigningAttributesRequest < Struct.new(
      :email_identity,
      :signing_attributes_origin,
      :signing_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response.
    #
    # The following data is returned in JSON format by the service.
    #
    # @!attribute [rw] dkim_status
    #   The DKIM authentication status of the identity. Amazon SES
    #   determines the authentication status by searching for specific
    #   records in the DNS configuration for your domain. If you used [Easy
    #   DKIM][1] to set up DKIM authentication, Amazon SES tries to find
    #   three unique CNAME records in the DNS configuration for your domain.
    #
    #   If you provided a public key to perform DKIM authentication, Amazon
    #   SES tries to find a TXT record that uses the selector that you
    #   specified. The value of the TXT record must be a public key that's
    #   paired with the private key that you specified in the process of
    #   creating the identity.
    #
    #   The status can be one of the following:
    #
    #   * `PENDING` – The verification process was initiated, but Amazon SES
    #     hasn't yet detected the DKIM records in the DNS configuration for
    #     the domain.
    #
    #   * `SUCCESS` – The verification process completed successfully.
    #
    #   * `FAILED` – The verification process failed. This typically occurs
    #     when Amazon SES fails to find the DKIM records in the DNS
    #     configuration of the domain.
    #
    #   * `TEMPORARY_FAILURE` – A temporary issue is preventing Amazon SES
    #     from determining the DKIM authentication status of the domain.
    #
    #   * `NOT_STARTED` – The DKIM verification process hasn't been
    #     initiated for the domain.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [String]
    #
    # @!attribute [rw] dkim_tokens
    #   If you used [Easy DKIM][1] to configure DKIM authentication for the
    #   domain, then this object contains a set of unique strings that you
    #   use to create a set of CNAME records that you add to the DNS
    #   configuration for your domain. When Amazon SES detects these records
    #   in the DNS configuration for your domain, the DKIM authentication
    #   process is complete.
    #
    #   If you configured DKIM authentication for the domain by providing
    #   your own public-private key pair, then this object contains the
    #   selector that's associated with your public key.
    #
    #   Regardless of the DKIM authentication method you use, Amazon SES
    #   searches for the appropriate records in the DNS configuration of the
    #   domain for up to 72 hours.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/easy-dkim.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] signing_hosted_zone
    #   The hosted zone where Amazon SES publishes the DKIM public key TXT
    #   records for this email identity. This value indicates the DNS zone
    #   that customers must reference when configuring their CNAME records
    #   for DKIM authentication.
    #
    #   When configuring DKIM for your domain, create CNAME records in your
    #   DNS that point to the selectors in this hosted zone. For example:
    #
    #   ` selector1._domainkey.yourdomain.com CNAME
    #   selector1.<SigningHostedZone> `
    #
    #   ` selector2._domainkey.yourdomain.com CNAME
    #   selector2.<SigningHostedZone> `
    #
    #   ` selector3._domainkey.yourdomain.com CNAME
    #   selector3.<SigningHostedZone> `
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityDkimSigningAttributesResponse AWS API Documentation
    #
    class PutEmailIdentityDkimSigningAttributesResponse < Struct.new(
      :dkim_status,
      :dkim_tokens,
      :signing_hosted_zone)
      SENSITIVE = []
      include Aws::Structure
    end

    # A request to set the attributes that control how bounce and complaint
    # events are processed.
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] email_forwarding_enabled
    #   Sets the feedback forwarding configuration for the identity.
    #
    #   If the value is `true`, you receive email notifications when bounce
    #   or complaint events occur. These notifications are sent to the
    #   address that you specified in the `Return-Path` header of the
    #   original email.
    #
    #   You're required to have a method of tracking bounces and
    #   complaints. If you haven't set up another mechanism for receiving
    #   bounce or complaint notifications (for example, by setting up an
    #   event destination), you receive an email notification when these
    #   events occur (even if this setting is disabled).
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityFeedbackAttributesRequest AWS API Documentation
    #
    class PutEmailIdentityFeedbackAttributesRequest < Struct.new(
      :email_identity,
      :email_forwarding_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityFeedbackAttributesResponse AWS API Documentation
    #
    class PutEmailIdentityFeedbackAttributesResponse < Aws::EmptyStructure; end

    # A request to configure the custom MAIL FROM domain for a verified
    # identity.
    #
    # @!attribute [rw] email_identity
    #   The verified email identity.
    #   @return [String]
    #
    # @!attribute [rw] mail_from_domain
    #   The custom MAIL FROM domain that you want the verified identity to
    #   use. The MAIL FROM domain must meet the following criteria:
    #
    #   * It has to be a subdomain of the verified identity.
    #
    #   * It can't be used to receive email.
    #
    #   * It can't be used in a "From" address if the MAIL FROM domain is
    #     a destination for feedback forwarding emails.
    #   @return [String]
    #
    # @!attribute [rw] behavior_on_mx_failure
    #   The action to take if the required MX record isn't found when you
    #   send an email. When you set this value to `USE_DEFAULT_VALUE`, the
    #   mail is sent using *amazonses.com* as the MAIL FROM domain. When you
    #   set this value to `REJECT_MESSAGE`, the Amazon SES API v2 returns a
    #   `MailFromDomainNotVerifiedException` error, and doesn't attempt to
    #   deliver the email.
    #
    #   These behaviors are taken when the custom MAIL FROM domain
    #   configuration is in the `PENDING`, `FAILED`, and `TEMPORARY_FAILURE`
    #   states.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityMailFromAttributesRequest AWS API Documentation
    #
    class PutEmailIdentityMailFromAttributesRequest < Struct.new(
      :email_identity,
      :mail_from_domain,
      :behavior_on_mx_failure)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutEmailIdentityMailFromAttributesResponse AWS API Documentation
    #
    class PutEmailIdentityMailFromAttributesResponse < Aws::EmptyStructure; end

    # A request to add an email destination to the suppression list for your
    # account or for a specific tenant.
    #
    # @!attribute [rw] email_address
    #   The email address that should be added to the suppression list for
    #   your account or for the specified tenant.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The factors that should cause the email address to be added to the
    #   suppression list for your account or for the specified tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant whose suppression list you want to add the
    #   address to. If you omit this parameter, the address is added to the
    #   account-level suppression list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutSuppressedDestinationRequest AWS API Documentation
    #
    class PutSuppressedDestinationRequest < Struct.new(
      :email_address,
      :reason,
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutSuppressedDestinationResponse AWS API Documentation
    #
    class PutSuppressedDestinationResponse < Aws::EmptyStructure; end

    # A request to configure the suppression list preferences for a tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant to configure suppression list preferences
    #   for.
    #   @return [String]
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses are
    #   automatically added to the suppression list for the tenant. This
    #   list can contain any or all of the following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list when a message sent to that address results in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list when a message sent to that address results in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] suppression_scope
    #   The suppression scope for the tenant. Specify `TENANT` to use the
    #   tenant's own suppression list, or `ACCOUNT` to use the
    #   account-level suppression list.
    #
    #   <note markdown="1"> If you don't specify a suppression scope, the tenant defaults to
    #   `ACCOUNT` scope and uses the account-level suppression list.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutTenantSuppressionAttributesRequest AWS API Documentation
    #
    class PutTenantSuppressionAttributesRequest < Struct.new(
      :tenant_name,
      :suppressed_reasons,
      :suppression_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/PutTenantSuppressionAttributesResponse AWS API Documentation
    #
    class PutTenantSuppressionAttributesResponse < Aws::EmptyStructure; end

    # Represents the raw content of an email message.
    #
    # @!attribute [rw] data
    #   The raw email message. The message has to meet the following
    #   criteria:
    #
    #   * The message has to contain a header and a body, separated by one
    #     blank line.
    #
    #   * All of the required header fields must be present in the message.
    #
    #   * Each part of a multipart MIME message must be formatted properly.
    #
    #   * Attachments must be in a file format that the Amazon SES supports.
    #
    #   * The raw data of the message needs to base64-encoded if you are
    #     accessing Amazon SES directly through the HTTPS interface. If you
    #     are accessing Amazon SES using an Amazon Web Services SDK, the SDK
    #     takes care of the base 64-encoding for you.
    #
    #   * If any of the MIME parts in your message contain content that is
    #     outside of the 7-bit ASCII character range, you should encode that
    #     content to ensure that recipients' email clients render the
    #     message properly.
    #
    #   * The length of any single line of text in the message can't exceed
    #     1,000 characters. This restriction is defined in [RFC 5321][1].
    #
    #
    #
    #   [1]: https://tools.ietf.org/html/rfc5321
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/RawMessage AWS API Documentation
    #
    class RawMessage < Struct.new(
      :data)
      SENSITIVE = []
      include Aws::Structure
    end

    # A recommendation generated for your account.
    #
    # `RecommendationId`, `Title`, and `Vital` are optional fields.
    #
    # @!attribute [rw] resource_arn
    #   The optional `ARN` of the resource affected by the recommendation,
    #   for example
    #   `arn:aws:ses:us-east-1:123456789012:identity/example.com`.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The recommendation type, with values like `DKIM`, `SPF`, `DMARC`,
    #   `BIMI`, or `COMPLAINT`.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the problem or a code identifying the specific
    #   issue, such as `DKIM1` or `DKIM2`.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the recommendation. See `RecommendationStatus` for
    #   possible values.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The first time this issue was encountered and the recommendation was
    #   generated.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The last time the recommendation was updated.
    #   @return [Time]
    #
    # @!attribute [rw] impact
    #   How much the recommendation affects your sending. Possible values
    #   are `NONE`, `LOW`, `MEDIUM`, `HIGH`, and `CRITICAL`.
    #   @return [String]
    #
    # @!attribute [rw] recommendation_id
    #   The ID of the recommendation, when available. Use an ID returned by
    #   Amazon SES to call `GetRecommendation`, `UpdateRecommendation`, and
    #   `ListRecommendationEvents`. `GetHealth` also returns IDs for
    #   recommendations associated with a health issue. The recommendation
    #   ID is the only identifier these operations accept.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line summary of the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] vital
    #   The aspect of email deliverability that the recommendation concerns:
    #   `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Recommendation AWS API Documentation
    #
    class Recommendation < Struct.new(
      :resource_arn,
      :type,
      :description,
      :status,
      :created_timestamp,
      :last_updated_timestamp,
      :impact,
      :recommendation_id,
      :title,
      :vital)
      SENSITIVE = []
      include Aws::Structure
    end

    # The change that Amazon SES proposes to fix a recommendation.
    #
    # @!attribute [rw] description
    #   A description of the proposed change.
    #   @return [String]
    #
    # @!attribute [rw] action_type
    #   Amazon SES returns `SES_MANAGED` for changes it can make.
    #   `CUSTOMER_MANAGED` is reserved.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The execution status of the action. Amazon SES returns `PENDING`,
    #   `IN_PROGRESS`, or `SUCCESS`. `FAILED` is reserved. `SUCCESS` means
    #   the action completed. The recommendation becomes `FIXED` when its
    #   success condition is met. The recommendation's status reflects its
    #   lifecycle, including any decision you record.
    #   @return [String]
    #
    # @!attribute [rw] reversibility
    #   Whether the change itself is reversible. Undo through
    #   `UpdateRecommendation` is unavailable, including for actions marked
    #   `REVERSIBLE`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/RecommendationAction AWS API Documentation
    #
    class RecommendationAction < Struct.new(
      :description,
      :action_type,
      :status,
      :reversibility)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details about a recommendation, including its deliverability category,
    # success condition, and proposed action.
    #
    # @!attribute [rw] recommendation_id
    #   The ID of the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   A one-line summary of the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The optional `ARN` of the resource affected by the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The recommendation type.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of the problem and how to address it.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the recommendation.
    #   @return [String]
    #
    # @!attribute [rw] impact
    #   How much the problem affects your sending: `NONE`, `LOW`, `MEDIUM`,
    #   `HIGH`, or `CRITICAL`.
    #   @return [String]
    #
    # @!attribute [rw] vital
    #   The aspect of email deliverability that the recommendation concerns:
    #   `READINESS`, `DELIVERY`, or `ENGAGEMENT`.
    #   @return [String]
    #
    # @!attribute [rw] success_condition
    #   The condition that must be met for Amazon SES to mark the
    #   recommendation `FIXED`.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The time when Amazon SES first found the problem.
    #   @return [Time]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The time when the recommendation last changed.
    #   @return [Time]
    #
    # @!attribute [rw] action
    #   The optional change that Amazon SES proposes to fix the
    #   recommendation.
    #   @return [Types::RecommendationAction]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/RecommendationDetails AWS API Documentation
    #
    class RecommendationDetails < Struct.new(
      :recommendation_id,
      :title,
      :resource_arn,
      :type,
      :description,
      :status,
      :impact,
      :vital,
      :success_condition,
      :created_timestamp,
      :last_updated_timestamp,
      :action)
      SENSITIVE = []
      include Aws::Structure
    end

    # An event in the history of a recommendation.
    #
    # @!attribute [rw] event_id
    #   The ID of the event.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of the event: `EVIDENCE`, `ACTION`, or `OUTCOME`.
    #   @return [String]
    #
    # @!attribute [rw] timestamp
    #   The time when the event occurred.
    #   @return [Time]
    #
    # @!attribute [rw] description
    #   A sentence that describes the event.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   Data about the event that depends on the recommendation type, such
    #   as the email addresses or message IDs in the evidence. Each name has
    #   one or more values.
    #   @return [Hash<String,Array<String>>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/RecommendationEvent AWS API Documentation
    #
    class RecommendationEvent < Struct.new(
      :event_id,
      :type,
      :timestamp,
      :description,
      :metadata)
      SENSITIVE = [:metadata]
      include Aws::Structure
    end

    # The `ReplacementEmailContent` object to be used for a specific
    # `BulkEmailEntry`. The `ReplacementTemplate` can be specified within
    # this object.
    #
    # @!attribute [rw] replacement_template
    #   The `ReplacementTemplate` associated with `ReplacementEmailContent`.
    #   @return [Types::ReplacementTemplate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ReplacementEmailContent AWS API Documentation
    #
    class ReplacementEmailContent < Struct.new(
      :replacement_template)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object which contains `ReplacementTemplateData` to be used for a
    # specific `BulkEmailEntry`.
    #
    # @!attribute [rw] replacement_template_data
    #   A list of replacement values to apply to the template. This
    #   parameter is a JSON object, typically consisting of key-value pairs
    #   in which the keys correspond to replacement tags in the email
    #   template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ReplacementTemplate AWS API Documentation
    #
    class ReplacementTemplate < Struct.new(
      :replacement_template_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about a reputation entity,
    # including its reference, type, policy, status records, and reputation
    # impact.
    #
    # @!attribute [rw] reputation_entity_reference
    #   The unique identifier for the reputation entity. For resource-type
    #   entities, this is the Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] reputation_entity_type
    #   The type of reputation entity. Currently, only `RESOURCE` type
    #   entities are supported.
    #   @return [String]
    #
    # @!attribute [rw] reputation_management_policy
    #   The Amazon Resource Name (ARN) of the reputation management policy
    #   applied to this entity. This is an Amazon Web Services Amazon
    #   SES-managed policy.
    #   @return [String]
    #
    # @!attribute [rw] customer_managed_status
    #   The customer-managed status record for this reputation entity,
    #   including the current status, cause description, and last updated
    #   timestamp.
    #   @return [Types::StatusRecord]
    #
    # @!attribute [rw] aws_ses_managed_status
    #   The Amazon Web Services Amazon SES-managed status record for this
    #   reputation entity, including the current status, cause description,
    #   and last updated timestamp.
    #   @return [Types::StatusRecord]
    #
    # @!attribute [rw] sending_status_aggregate
    #   The aggregate sending status that determines whether the entity is
    #   allowed to send emails. This status is derived from both the
    #   customer-managed and Amazon Web Services Amazon SES-managed
    #   statuses. If either the customer-managed status or the Amazon Web
    #   Services Amazon SES-managed status is `DISABLED`, the aggregate
    #   status will be `DISABLED` and the entity will not be allowed to send
    #   emails. When the customer-managed status is set to `REINSTATED`, the
    #   entity can continue sending even if there are active reputation
    #   findings, provided the Amazon Web Services Amazon SES-managed status
    #   also permits sending. The entity can only send emails when both
    #   statuses permit sending.
    #   @return [String]
    #
    # @!attribute [rw] reputation_impact
    #   The reputation impact level for this entity, representing the
    #   highest impact reputation finding currently active. Reputation
    #   findings can be retrieved using the `ListRecommendations` operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ReputationEntity AWS API Documentation
    #
    class ReputationEntity < Struct.new(
      :reputation_entity_reference,
      :reputation_entity_type,
      :reputation_management_policy,
      :customer_managed_status,
      :aws_ses_managed_status,
      :sending_status_aggregate,
      :reputation_impact)
      SENSITIVE = []
      include Aws::Structure
    end

    # Enable or disable collection of reputation metrics for emails that you
    # send using this configuration set in the current Amazon Web Services
    # Region.
    #
    # @!attribute [rw] reputation_metrics_enabled
    #   If `true`, tracking of reputation metrics is enabled for the
    #   configuration set. If `false`, tracking of reputation metrics is
    #   disabled for the configuration set.
    #   @return [Boolean]
    #
    # @!attribute [rw] last_fresh_start
    #   The date and time (in Unix time) when the reputation metrics were
    #   last given a fresh start. When your account is given a fresh start,
    #   your reputation metrics are calculated starting from the date of the
    #   fresh start.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ReputationOptions AWS API Documentation
    #
    class ReputationOptions < Struct.new(
      :reputation_metrics_enabled,
      :last_fresh_start)
      SENSITIVE = []
      include Aws::Structure
    end

    # A structure that contains information about a tenant associated with a
    # resource.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant associated with the resource.
    #   @return [String]
    #
    # @!attribute [rw] tenant_id
    #   A unique identifier for the tenant associated with the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] associated_timestamp
    #   The date and time when the resource was associated with the tenant.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ResourceTenantMetadata AWS API Documentation
    #
    class ResourceTenantMetadata < Struct.new(
      :tenant_name,
      :tenant_id,
      :resource_arn,
      :associated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about your account details review.
    #
    # @!attribute [rw] status
    #   The status of the latest review of your account. The status can be
    #   one of the following:
    #
    #   * `PENDING` – We have received your appeal and are in the process of
    #     reviewing it.
    #
    #   * `GRANTED` – Your appeal has been reviewed and your production
    #     access has been granted.
    #
    #   * `DENIED` – Your appeal has been reviewed and your production
    #     access has been denied.
    #
    #   * `FAILED` – An internal error occurred and we didn't receive your
    #     appeal. You can submit your appeal again.
    #   @return [String]
    #
    # @!attribute [rw] case_id
    #   The associated support center case ID (if any).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/ReviewDetails AWS API Documentation
    #
    class ReviewDetails < Struct.new(
      :status,
      :case_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object which contains an AWS-Region and routing status.
    #
    # @!attribute [rw] region
    #   The name of an AWS-Region.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Route AWS API Documentation
    #
    class Route < Struct.new(
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains route configuration. Includes secondary region
    # name.
    #
    # @!attribute [rw] region
    #   The name of an AWS-Region to be a secondary region for the
    #   multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/RouteDetails AWS API Documentation
    #
    class RouteDetails < Struct.new(
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the start of authority (SOA)
    # record associated with the identity.
    #
    # @!attribute [rw] primary_name_server
    #   Primary name server specified in the SOA record.
    #   @return [String]
    #
    # @!attribute [rw] admin_email
    #   Administrative contact email from the SOA record.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   Serial number from the SOA record.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SOARecord AWS API Documentation
    #
    class SOARecord < Struct.new(
      :primary_name_server,
      :admin_email,
      :serial_number)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to send email messages to multiple destinations
    # using Amazon SES. For more information, see the [Amazon SES Developer
    # Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html
    #
    # @!attribute [rw] from_email_address
    #   The email address to use as the "From" address for the email. The
    #   address that you specify has to be verified.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address_identity_arn
    #   This parameter is used only for sending authorization. It is the ARN
    #   of the identity that is associated with the sending authorization
    #   policy that permits you to use the email address specified in the
    #   `FromEmailAddress` parameter.
    #
    #   For example, if the owner of example.com (which has ARN
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    #   policy to it that authorizes you to use sender@example.com, then you
    #   would specify the `FromEmailAddressIdentityArn` to be
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    #   `FromEmailAddress` to be sender@example.com.
    #
    #   For more information about sending authorization, see the [Amazon
    #   SES Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html
    #   @return [String]
    #
    # @!attribute [rw] reply_to_addresses
    #   The "Reply-to" email addresses for the message. When the recipient
    #   replies to the message, each Reply-to address receives the reply.
    #   @return [Array<String>]
    #
    # @!attribute [rw] feedback_forwarding_email_address
    #   The address that you want bounce and complaint notifications to be
    #   sent to.
    #   @return [String]
    #
    # @!attribute [rw] feedback_forwarding_email_address_identity_arn
    #   This parameter is used only for sending authorization. It is the ARN
    #   of the identity that is associated with the sending authorization
    #   policy that permits you to use the email address specified in the
    #   `FeedbackForwardingEmailAddress` parameter.
    #
    #   For example, if the owner of example.com (which has ARN
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    #   policy to it that authorizes you to use feedback@example.com, then
    #   you would specify the `FeedbackForwardingEmailAddressIdentityArn` to
    #   be arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    #   `FeedbackForwardingEmailAddress` to be feedback@example.com.
    #
    #   For more information about sending authorization, see the [Amazon
    #   SES Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html
    #   @return [String]
    #
    # @!attribute [rw] default_email_tags
    #   A list of tags, in the form of name/value pairs, to apply to an
    #   email that you send using the `SendBulkEmail` operation. Tags
    #   correspond to characteristics of the email that you define, so that
    #   you can publish email sending events.
    #   @return [Array<Types::MessageTag>]
    #
    # @!attribute [rw] default_content
    #   An object that contains the body of the message. You can specify a
    #   template message.
    #   @return [Types::BulkEmailContent]
    #
    # @!attribute [rw] bulk_email_entries
    #   The list of bulk email entry objects.
    #   @return [Array<Types::BulkEmailEntry>]
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to use when sending the email.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_id
    #   The ID of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant through which this bulk email will be sent.
    #
    #   <note markdown="1"> The email sending operation will only succeed if all referenced
    #   resources (identities, configuration sets, and templates) are
    #   associated with this tenant.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] configuration_overrides
    #   An object that overrides, for the messages in this request only,
    #   settings that would otherwise apply to them. The overrides apply to
    #   every message in the request. Each setting that you don't override
    #   keeps the value that already applies.
    #   @return [Types::ConfigurationOverrides]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendBulkEmailRequest AWS API Documentation
    #
    class SendBulkEmailRequest < Struct.new(
      :from_email_address,
      :from_email_address_identity_arn,
      :reply_to_addresses,
      :feedback_forwarding_email_address,
      :feedback_forwarding_email_address_identity_arn,
      :default_email_tags,
      :default_content,
      :bulk_email_entries,
      :configuration_set_name,
      :endpoint_id,
      :tenant_name,
      :configuration_overrides)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following data is returned in JSON format by the service.
    #
    # @!attribute [rw] bulk_email_entry_results
    #   One object per intended recipient. Check each response object and
    #   retry any messages with a failure status.
    #   @return [Array<Types::BulkEmailEntryResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendBulkEmailResponse AWS API Documentation
    #
    class SendBulkEmailResponse < Struct.new(
      :bulk_email_entry_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to send a custom verification email to a
    # specified recipient.
    #
    # @!attribute [rw] email_address
    #   The email address to verify.
    #   @return [String]
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template to use when
    #   sending the verification email.
    #   @return [String]
    #
    # @!attribute [rw] configuration_set_name
    #   Name of a configuration set to use when sending the verification
    #   email.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendCustomVerificationEmailRequest AWS API Documentation
    #
    class SendCustomVerificationEmailRequest < Struct.new(
      :email_address,
      :template_name,
      :configuration_set_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following element is returned by the service.
    #
    # @!attribute [rw] message_id
    #   The unique message identifier returned from the
    #   `SendCustomVerificationEmail` operation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendCustomVerificationEmailResponse AWS API Documentation
    #
    class SendCustomVerificationEmailResponse < Struct.new(
      :message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Represents a request to send a single formatted email using Amazon
    # SES. For more information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-email-formatted.html
    #
    # @!attribute [rw] from_email_address
    #   The email address to use as the "From" address for the email. The
    #   address that you specify has to be verified.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address_identity_arn
    #   This parameter is used only for sending authorization. It is the ARN
    #   of the identity that is associated with the sending authorization
    #   policy that permits you to use the email address specified in the
    #   `FromEmailAddress` parameter.
    #
    #   For example, if the owner of example.com (which has ARN
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    #   policy to it that authorizes you to use sender@example.com, then you
    #   would specify the `FromEmailAddressIdentityArn` to be
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    #   `FromEmailAddress` to be sender@example.com.
    #
    #   For more information about sending authorization, see the [Amazon
    #   SES Developer Guide][1].
    #
    #   For Raw emails, the `FromEmailAddressIdentityArn` value overrides
    #   the X-SES-SOURCE-ARN and X-SES-FROM-ARN headers specified in raw
    #   email message content.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html
    #   @return [String]
    #
    # @!attribute [rw] destination
    #   An object that contains the recipients of the email message.
    #   @return [Types::Destination]
    #
    # @!attribute [rw] reply_to_addresses
    #   The "Reply-to" email addresses for the message. When the recipient
    #   replies to the message, each Reply-to address receives the reply.
    #   @return [Array<String>]
    #
    # @!attribute [rw] feedback_forwarding_email_address
    #   The address that you want bounce and complaint notifications to be
    #   sent to.
    #   @return [String]
    #
    # @!attribute [rw] feedback_forwarding_email_address_identity_arn
    #   This parameter is used only for sending authorization. It is the ARN
    #   of the identity that is associated with the sending authorization
    #   policy that permits you to use the email address specified in the
    #   `FeedbackForwardingEmailAddress` parameter.
    #
    #   For example, if the owner of example.com (which has ARN
    #   arn:aws:ses:us-east-1:123456789012:identity/example.com) attaches a
    #   policy to it that authorizes you to use feedback@example.com, then
    #   you would specify the `FeedbackForwardingEmailAddressIdentityArn` to
    #   be arn:aws:ses:us-east-1:123456789012:identity/example.com, and the
    #   `FeedbackForwardingEmailAddress` to be feedback@example.com.
    #
    #   For more information about sending authorization, see the [Amazon
    #   SES Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization.html
    #   @return [String]
    #
    # @!attribute [rw] content
    #   An object that contains the body of the message. You can send either
    #   a Simple message, Raw message, or a Templated message.
    #   @return [Types::EmailContent]
    #
    # @!attribute [rw] email_tags
    #   A list of tags, in the form of name/value pairs, to apply to an
    #   email that you send using the `SendEmail` operation. Tags correspond
    #   to characteristics of the email that you define, so that you can
    #   publish email sending events.
    #   @return [Array<Types::MessageTag>]
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to use when sending the email.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_id
    #   The ID of the multi-region endpoint (global-endpoint).
    #   @return [String]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant through which this email will be sent.
    #
    #   <note markdown="1"> The email sending operation will only succeed if all referenced
    #   resources (identities, configuration sets, and templates) are
    #   associated with this tenant.
    #
    #    </note>
    #   @return [String]
    #
    # @!attribute [rw] list_management_options
    #   An object used to specify a list or topic to which an email belongs,
    #   which will be used when a contact chooses to unsubscribe. If the
    #   configuration set that the email uses specifies
    #   `ContactListOptions`, this value overrides it for this email.
    #   @return [Types::ListManagementOptions]
    #
    # @!attribute [rw] configuration_overrides
    #   An object that overrides, for this message only, settings that would
    #   otherwise apply to it. Each setting that you don't override keeps
    #   the value that already applies.
    #   @return [Types::ConfigurationOverrides]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendEmailRequest AWS API Documentation
    #
    class SendEmailRequest < Struct.new(
      :from_email_address,
      :from_email_address_identity_arn,
      :destination,
      :reply_to_addresses,
      :feedback_forwarding_email_address,
      :feedback_forwarding_email_address_identity_arn,
      :content,
      :email_tags,
      :configuration_set_name,
      :endpoint_id,
      :tenant_name,
      :list_management_options,
      :configuration_overrides)
      SENSITIVE = []
      include Aws::Structure
    end

    # A unique message ID that you receive when an email is accepted for
    # sending.
    #
    # @!attribute [rw] message_id
    #   A unique identifier for the message that is generated when the
    #   message is accepted.
    #
    #   <note markdown="1"> It's possible for Amazon SES to accept a message without sending
    #   it. For example, this can happen when the message that you're
    #   trying to send has an attachment that contains a virus, or when you
    #   send a templated email that contains invalid personalization
    #   content.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendEmailResponse AWS API Documentation
    #
    class SendEmailResponse < Struct.new(
      :message_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the per-day and per-second
    # sending limits for your Amazon SES account in the current Amazon Web
    # Services Region.
    #
    # @!attribute [rw] max_24_hour_send
    #   The maximum number of emails that you can send in the current Amazon
    #   Web Services Region over a 24-hour period. A value of -1 signifies
    #   an unlimited quota. (This value is also referred to as your *sending
    #   quota*.)
    #   @return [Float]
    #
    # @!attribute [rw] max_send_rate
    #   The maximum number of emails that you can send per second in the
    #   current Amazon Web Services Region. This value is also called your
    #   *maximum sending rate* or your *maximum TPS (transactions per
    #   second) rate*.
    #   @return [Float]
    #
    # @!attribute [rw] sent_last_24_hours
    #   The number of emails sent from your Amazon SES account in the
    #   current Amazon Web Services Region over the past 24 hours.
    #   @return [Float]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendQuota AWS API Documentation
    #
    class SendQuota < Struct.new(
      :max_24_hour_send,
      :max_send_rate,
      :sent_last_24_hours)
      SENSITIVE = []
      include Aws::Structure
    end

    # Used to enable or disable email sending for messages that use this
    # configuration set in the current Amazon Web Services Region.
    #
    # @!attribute [rw] sending_enabled
    #   If `true`, email sending is enabled for the configuration set. If
    #   `false`, email sending is disabled for the configuration set.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendingOptions AWS API Documentation
    #
    class SendingOptions < Struct.new(
      :sending_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # The message can't be sent because the account's ability to send
    # email is currently paused.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SendingPausedException AWS API Documentation
    #
    class SendingPausedException < Aws::EmptyStructure; end

    # Specifies the signing scheme to apply to messages sent with a
    # configuration set. This is a union type, so you specify exactly one of
    # its members.
    #
    # @note SigningScheme is a union - when making an API calls you must set exactly one of the members.
    #
    # @note SigningScheme is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of SigningScheme corresponding to the set member.
    #
    # @!attribute [rw] default_scheme
    #   Use the default signing behavior. When you select this option,
    #   Amazon SES API v2 doesn't add an S/MIME signature to messages sent
    #   with the configuration set.
    #   @return [Types::DefaultSigningScheme]
    #
    # @!attribute [rw] smime_scheme
    #   Sign messages sent with the configuration set using S/MIME. For
    #   signing to apply, the email identity used to send a message must
    #   have an active S/MIME certificate association.
    #   @return [Types::SmimeSigningScheme]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SigningScheme AWS API Documentation
    #
    class SigningScheme < Struct.new(
      :default_scheme,
      :smime_scheme,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DefaultScheme < SigningScheme; end
      class SmimeScheme < SigningScheme; end
      class Unknown < SigningScheme; end
    end

    # Specifies that Amazon SES API v2 signs messages sent with the
    # configuration set using S/MIME.
    #
    # @!attribute [rw] signature_format
    #   The format of the S/MIME signature that Amazon SES API v2 applies to
    #   messages.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SmimeSigningScheme AWS API Documentation
    #
    class SmimeSigningScheme < Struct.new(
      :signature_format)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines an Amazon SNS destination for email events. You
    # can use Amazon SNS to send notifications when certain email events
    # occur.
    #
    # @!attribute [rw] topic_arn
    #   The Amazon Resource Name (ARN) of the Amazon SNS topic to publish
    #   email events to. For more information about Amazon SNS topics, see
    #   the [Amazon SNS Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/sns/latest/dg/CreateTopic.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SnsDestination AWS API Documentation
    #
    class SnsDestination < Struct.new(
      :topic_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains status information for a reputation entity,
    # including the current status, cause description, and timestamp.
    #
    # @!attribute [rw] status
    #   The current sending status. This can be one of the following:
    #
    #   * `ENABLED` – Sending is allowed.
    #
    #   * `DISABLED` – Sending is prevented.
    #
    #   * `REINSTATED` – Sending is allowed even with active reputation
    #     findings.
    #   @return [String]
    #
    # @!attribute [rw] cause
    #   A description of the reason for the current status, or null if no
    #   specific cause is available.
    #   @return [String]
    #
    # @!attribute [rw] last_updated_timestamp
    #   The timestamp when this status was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/StatusRecord AWS API Documentation
    #
    class StatusRecord < Struct.new(
      :status,
      :cause,
      :last_updated_timestamp)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about an email address that is on
    # the suppression list for your account or for a specific tenant.
    #
    # @!attribute [rw] email_address
    #   The email address that is on the suppression list for your account
    #   or for a specific tenant.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that the address was added to the suppression list for
    #   your account or for a specific tenant.
    #   @return [String]
    #
    # @!attribute [rw] last_update_time
    #   The date and time when the suppressed destination was last updated,
    #   shown in Unix time format.
    #   @return [Time]
    #
    # @!attribute [rw] attributes
    #   An optional value that can contain additional information about the
    #   reasons that the address was added to the suppression list for your
    #   account or for a specific tenant.
    #   @return [Types::SuppressedDestinationAttributes]
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant that the suppressed destination belongs to.
    #   This field is present only when the suppressed destination is on a
    #   tenant's suppression list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressedDestination AWS API Documentation
    #
    class SuppressedDestination < Struct.new(
      :email_address,
      :reason,
      :last_update_time,
      :attributes,
      :tenant_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains additional attributes that are related an
    # email address that is on the suppression list for your account or for
    # a specific tenant.
    #
    # @!attribute [rw] message_id
    #   The unique identifier of the email message that caused the email
    #   address to be added to the suppression list for your account or for
    #   a specific tenant.
    #   @return [String]
    #
    # @!attribute [rw] feedback_id
    #   A unique identifier that's generated when an email address is added
    #   to the suppression list for your account or for a specific tenant.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressedDestinationAttributes AWS API Documentation
    #
    class SuppressedDestinationAttributes < Struct.new(
      :message_id,
      :feedback_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # A summary that describes the suppressed email address.
    #
    # @!attribute [rw] email_address
    #   The email address that's on the suppression list for your account
    #   or for a specific tenant.
    #   @return [String]
    #
    # @!attribute [rw] reason
    #   The reason that the address was added to the suppression list for
    #   your account or for a specific tenant.
    #   @return [String]
    #
    # @!attribute [rw] last_update_time
    #   The date and time when the suppressed destination was last updated,
    #   shown in Unix time format.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressedDestinationSummary AWS API Documentation
    #
    class SuppressedDestinationSummary < Struct.new(
      :email_address,
      :reason,
      :last_update_time)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the email address
    # suppression preferences for your account in the current Amazon Web
    # Services Region.
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses will be
    #   automatically added to the suppression list for your account. This
    #   list can contain any or all of the following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list for your account when a message sent to that address results
    #     in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list for your account when a message sent to that address results
    #     in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation_attributes
    #   Structure containing validation attributes used for suppressing
    #   sending to specific destination on account level.
    #   @return [Types::SuppressionValidationAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionAttributes AWS API Documentation
    #
    class SuppressionAttributes < Struct.new(
      :suppressed_reasons,
      :validation_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains Auto Validation settings, allowing you to suppress sending to
    # specific destination(s) if they do not meet required threshold. For
    # details on Auto Validation, see [Auto Validation][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/email-validation.html
    #
    # @!attribute [rw] condition_threshold_enabled
    #   Indicates whether Auto Validation is enabled for suppression. Set to
    #   `ENABLED` to enable the Auto Validation feature, or set to
    #   `DISABLED` to disable it.
    #   @return [String]
    #
    # @!attribute [rw] overall_confidence_threshold
    #   The overall confidence threshold used to determine suppression
    #   decisions.
    #   @return [Types::SuppressionConfidenceThreshold]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionConditionThreshold AWS API Documentation
    #
    class SuppressionConditionThreshold < Struct.new(
      :condition_threshold_enabled,
      :overall_confidence_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the confidence threshold settings for Auto Validation.
    #
    # @!attribute [rw] confidence_verdict_threshold
    #   The confidence level threshold for suppression decisions.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionConfidenceThreshold AWS API Documentation
    #
    class SuppressionConfidenceThreshold < Struct.new(
      :confidence_verdict_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains details about the action of suppression list.
    #
    # @!attribute [rw] suppression_list_import_action
    #   The type of action to perform on the address. The following are
    #   possible values:
    #
    #   * PUT: add the addresses to the suppression list. If the record
    #     already exists, it will override it with the new value.
    #
    #   * DELETE: remove the addresses from the suppression list.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionListDestination AWS API Documentation
    #
    class SuppressionListDestination < Struct.new(
      :suppression_list_import_action)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the suppression list
    # preferences for your account or for a specific tenant.
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses are
    #   automatically added to the suppression list for your account or for
    #   a specific tenant. This list can contain any or all of the
    #   following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list for your account or for a specific tenant when a message sent
    #     to that address results in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list for your account or for a specific tenant when a message sent
    #     to that address results in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] suppression_scope
    #   The suppression scope for the configuration set. This overrides the
    #   tenant or account suppression scope for emails sent using this
    #   configuration set. Can be one of the following:
    #
    #   * `TENANT` – Use the tenant's suppression list.
    #
    #   * `ACCOUNT` – Use the account-level suppression list.
    #   @return [String]
    #
    # @!attribute [rw] validation_options
    #   Contains validation options for email address suppression.
    #   @return [Types::SuppressionValidationOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionOptions AWS API Documentation
    #
    class SuppressionOptions < Struct.new(
      :suppressed_reasons,
      :suppression_scope,
      :validation_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # Structure containing validation attributes used for suppressing
    # sending to specific destination on account level.
    #
    # @!attribute [rw] condition_threshold
    #   Specifies the condition threshold settings for account-level
    #   suppression.
    #   @return [Types::SuppressionConditionThreshold]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionValidationAttributes AWS API Documentation
    #
    class SuppressionValidationAttributes < Struct.new(
      :condition_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains validation options for email address suppression.
    #
    # @!attribute [rw] condition_threshold
    #   Specifies the condition threshold settings for suppression
    #   validation.
    #   @return [Types::SuppressionConditionThreshold]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/SuppressionValidationOptions AWS API Documentation
    #
    class SuppressionValidationOptions < Struct.new(
      :condition_threshold)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the tags that are associated with a resource.
    # A *tag* is a label that you optionally define and associate with a
    # resource. Tags can help you categorize and manage resources in
    # different ways, such as by purpose, owner, environment, or other
    # criteria. A resource can have as many as 50 tags.
    #
    # Each tag consists of a required *tag key* and an associated *tag
    # value*, both of which you define. A tag key is a general label that
    # acts as a category for a more specific tag value. A tag value acts as
    # a descriptor within a tag key. A tag key can contain as many as 128
    # characters. A tag value can contain as many as 256 characters. The
    # characters can be Unicode letters, digits, white space, or one of the
    # following symbols: \_ . : / = + -. The following additional
    # restrictions apply to tags:
    #
    # * Tag keys and values are case sensitive.
    #
    # * For each associated resource, each tag key must be unique and it can
    #   have only one value.
    #
    # * The `aws:` prefix is reserved for use by Amazon Web Services; you
    #   can’t use it in any tag keys or values that you define. In addition,
    #   you can't edit or remove tag keys or values that use this prefix.
    #   Tags that use this prefix don’t count against the limit of 50 tags
    #   per resource.
    #
    # * You can associate tags with public or shared resources, but the tags
    #   are available only for your Amazon Web Services account, not any
    #   other accounts that share the resource. In addition, the tags are
    #   available only for resources that are located in the specified
    #   Amazon Web Services Region for your Amazon Web Services account.
    #
    # @!attribute [rw] key
    #   One part of a key-value pair that defines a tag. The maximum length
    #   of a tag key is 128 characters. The minimum length is 1 character.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The optional part of a key-value pair that defines a tag. The
    #   maximum length of a tag value is 256 characters. The minimum length
    #   is 0 characters. If you don't want a resource to have a specific
    #   tag value, don't specify a value for this parameter. If you don't
    #   specify a value, Amazon SES sets the value to an empty string.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that you want to add
    #   one or more tags to.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   A list of the tags that you want to add to the resource. A tag
    #   consists of a required tag key (`Key`) and an associated tag value
    #   (`Value`). The maximum length of a tag key is 128 characters. The
    #   maximum length of a tag value is 256 characters.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TagResourceResponse AWS API Documentation
    #
    class TagResourceResponse < Aws::EmptyStructure; end

    # An object that defines the email template to use for an email message,
    # and the values to use for any message variables in that template. An
    # *email template* is a type of message template that contains content
    # that you want to reuse in email messages that you send. You can
    # specifiy the email template by providing the name or ARN of an *email
    # template* previously saved in your Amazon SES account or by providing
    # the full template content.
    #
    # @!attribute [rw] template_name
    #   The name of the template. You will refer to this name when you send
    #   email using the `SendEmail` or `SendBulkEmail` operations.
    #   @return [String]
    #
    # @!attribute [rw] template_arn
    #   The Amazon Resource Name (ARN) of the template.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the template.
    #
    #   <note markdown="1"> Amazon SES supports only simple substitions when you send email
    #   using the `SendEmail` or `SendBulkEmail` operations and you provide
    #   the full template content in the request.
    #
    #    </note>
    #   @return [Types::EmailTemplateContent]
    #
    # @!attribute [rw] template_data
    #   An object that defines the values to use for message variables in
    #   the template. This object is a set of key-value pairs. Each key
    #   defines a message variable in the template. The corresponding value
    #   defines the value to use for that variable.
    #   @return [String]
    #
    # @!attribute [rw] headers
    #   The list of message headers that will be added to the email message.
    #   @return [Array<Types::MessageHeader>]
    #
    # @!attribute [rw] attachments
    #   The List of attachments to include in your email. All recipients
    #   will receive the same attachments.
    #   @return [Array<Types::Attachment>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Template AWS API Documentation
    #
    class Template < Struct.new(
      :template_name,
      :template_arn,
      :template_content,
      :template_data,
      :headers,
      :attachments)
      SENSITIVE = []
      include Aws::Structure
    end

    # A structure that contains details about a tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_id
    #   A unique identifier for the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_arn
    #   The Amazon Resource Name (ARN) of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The date and time when the tenant was created.
    #   @return [Time]
    #
    # @!attribute [rw] tags
    #   An array of objects that define the tags (keys and values)
    #   associated with the tenant.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] sending_status
    #   The status of sending capability for the tenant:
    #
    #   * `ENABLED` – Sending is allowed for the tenant.
    #
    #   * `DISABLED` – Sending is prevented for the tenant.
    #
    #   * `REINSTATED` – Sending is allowed even if there are active
    #     reputation findings.
    #   @return [String]
    #
    # @!attribute [rw] suppression_attributes
    #   An object that contains information about the suppression list
    #   preferences for the tenant.
    #   @return [Types::TenantSuppressionAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Tenant AWS API Documentation
    #
    class Tenant < Struct.new(
      :tenant_name,
      :tenant_id,
      :tenant_arn,
      :created_timestamp,
      :tags,
      :sending_status,
      :suppression_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # A structure that contains basic information about a tenant.
    #
    # @!attribute [rw] tenant_name
    #   The name of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_id
    #   A unique identifier for the tenant.
    #   @return [String]
    #
    # @!attribute [rw] tenant_arn
    #   The Amazon Resource Name (ARN) of the tenant.
    #   @return [String]
    #
    # @!attribute [rw] created_timestamp
    #   The date and time when the tenant was created.
    #   @return [Time]
    #
    # @!attribute [rw] sending_status
    #   The status of sending capability for the tenant:
    #
    #   * `ENABLED` – Sending is allowed for the tenant.
    #
    #   * `DISABLED` – Sending is prevented for the tenant.
    #
    #   * `REINSTATED` – Sending is allowed even if there are active
    #     reputation findings.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TenantInfo AWS API Documentation
    #
    class TenantInfo < Struct.new(
      :tenant_name,
      :tenant_id,
      :tenant_arn,
      :created_timestamp,
      :sending_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # A structure that contains information about a resource associated with
    # a tenant.
    #
    # @!attribute [rw] resource_type
    #   The type of resource associated with the tenant. Valid values are
    #   `EMAIL_IDENTITY`, `CONFIGURATION_SET`, or `EMAIL_TEMPLATE`.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource associated with the
    #   tenant.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TenantResource AWS API Documentation
    #
    class TenantResource < Struct.new(
      :resource_type,
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains the suppression list preferences for a tenant.
    #
    # @!attribute [rw] suppressed_reasons
    #   A list that contains the reasons that email addresses are
    #   automatically added to the suppression list for the tenant. This
    #   list can contain any or all of the following:
    #
    #   * `COMPLAINT` – Amazon SES adds an email address to the suppression
    #     list when a message sent to that address results in a complaint.
    #
    #   * `BOUNCE` – Amazon SES adds an email address to the suppression
    #     list when a message sent to that address results in a hard bounce.
    #   @return [Array<String>]
    #
    # @!attribute [rw] suppression_scope
    #   The suppression scope for the tenant. Can be one of the following:
    #
    #   * `TENANT` – The tenant uses its own suppression list.
    #
    #   * `ACCOUNT` – The tenant uses the account-level suppression list.
    #
    #   <note markdown="1"> If you don't specify a suppression scope, the tenant defaults to
    #   `ACCOUNT` scope and uses the account-level suppression list.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TenantSuppressionAttributes AWS API Documentation
    #
    class TenantSuppressionAttributes < Struct.new(
      :suppressed_reasons,
      :suppression_scope)
      SENSITIVE = []
      include Aws::Structure
    end

    # &gt;Represents a request to create a preview of the MIME content of an
    # email when provided with a template and a set of replacement data.
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] template_data
    #   A list of replacement values to apply to the template. This
    #   parameter is a JSON object, typically consisting of key-value pairs
    #   in which the keys correspond to replacement tags in the email
    #   template.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TestRenderEmailTemplateRequest AWS API Documentation
    #
    class TestRenderEmailTemplateRequest < Struct.new(
      :template_name,
      :template_data)
      SENSITIVE = []
      include Aws::Structure
    end

    # The following element is returned by the service.
    #
    # @!attribute [rw] rendered_template
    #   The complete MIME message rendered by applying the data in the
    #   `TemplateData` parameter to the template specified in the
    #   TemplateName parameter.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TestRenderEmailTemplateResponse AWS API Documentation
    #
    class TestRenderEmailTemplateResponse < Struct.new(
      :rendered_template)
      SENSITIVE = []
      include Aws::Structure
    end

    # Too many requests have been made to the operation.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TooManyRequestsException AWS API Documentation
    #
    class TooManyRequestsException < Aws::EmptyStructure; end

    # An interest group, theme, or label within a list. Lists can have
    # multiple topics.
    #
    # @!attribute [rw] topic_name
    #   The name of the topic.
    #   @return [String]
    #
    # @!attribute [rw] display_name
    #   The name of the topic the contact will see.
    #   @return [String]
    #
    # @!attribute [rw] description
    #   A description of what the topic is about, which the contact will
    #   see.
    #   @return [String]
    #
    # @!attribute [rw] default_subscription_status
    #   The default subscription status to be applied to a contact if the
    #   contact has not noted their preference for subscribing to a topic.
    #   @return [String]
    #
    # @!attribute [rw] subscription_management
    #   Specifies whether Amazon SES manages subscriptions for the topic. If
    #   the value is `DISABLED`, Amazon SES doesn't add an unsubscribe link
    #   or unsubscribe headers for the topic to your emails, and doesn't
    #   check subscriptions to the topic before it sends. If you don't
    #   specify a value, the topic uses `ENABLED`.
    #
    #   You set this value when you create the topic. An `UpdateContactList`
    #   request that specifies a different value for an existing topic
    #   fails. If you don't specify a value, or you specify the stored
    #   value, the stored value doesn't change.
    #
    #   A topic whose value is `DISABLED` isn't in
    #   `TopicDefaultPreferences`, and isn't in the `TopicPreferences` of a
    #   `GetContact` or `ListContacts` response, even when the contact has
    #   an explicit preference for it. Amazon SES still stores that
    #   preference.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/Topic AWS API Documentation
    #
    class Topic < Struct.new(
      :topic_name,
      :display_name,
      :description,
      :default_subscription_status,
      :subscription_management)
      SENSITIVE = []
      include Aws::Structure
    end

    # Used for filtering by a specific topic preference.
    #
    # @!attribute [rw] topic_name
    #   The name of a topic on which you wish to apply the filter.
    #   @return [String]
    #
    # @!attribute [rw] use_default_if_preference_unavailable
    #   Notes that the default subscription status should be applied to a
    #   contact because the contact has not noted their preference for
    #   subscribing to a topic.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TopicFilter AWS API Documentation
    #
    class TopicFilter < Struct.new(
      :topic_name,
      :use_default_if_preference_unavailable)
      SENSITIVE = []
      include Aws::Structure
    end

    # The contact's preference for being opted-in to or opted-out of a
    # topic.
    #
    # @!attribute [rw] topic_name
    #   The name of the topic.
    #   @return [String]
    #
    # @!attribute [rw] subscription_status
    #   The contact's subscription status to a topic which is either
    #   `OPT_IN` or `OPT_OUT`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TopicPreference AWS API Documentation
    #
    class TopicPreference < Struct.new(
      :topic_name,
      :subscription_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that overrides, for a single email sending request, the
    # engagement tracking settings that would otherwise apply. Use these
    # overrides to turn open tracking or click tracking on or off for an
    # individual message, for example to suppress tracking in a
    # transactional message that you send from an account or a configuration
    # set that has tracking enabled.
    #
    # Without an override, engagement tracking is determined by your
    # account-level `EngagementMetrics` setting, which you configure using
    # the `PutAccountVdmAttributes` operation, by the `EngagementMetrics`
    # setting of the configuration set that the message uses, which you
    # configure using the `PutConfigurationSetVdmOptions` operation, and by
    # whether that configuration set has an event destination whose
    # `MatchingEventTypes` include the `OPEN` or `CLICK` event types.
    #
    # For more information about tracking open and click events, see the
    # [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/event-publishing.html
    #
    # @!attribute [rw] open_tracking_enabled
    #   Specifies whether Amazon SES tracks when the recipient opens this
    #   message. Can be one of the following:
    #
    #   * `ENABLED` – Amazon SES tracks opens for this message, even when
    #     your account-level and configuration set settings don't enable
    #     open tracking.
    #
    #   * `DISABLED` – Amazon SES doesn't track opens for this message,
    #     even when your account-level or configuration set settings enable
    #     open tracking. Amazon SES doesn't add the tracking image to the
    #     message.
    #
    #   If you don't specify this value, Amazon SES uses the open tracking
    #   setting that would otherwise apply to the message.
    #   @return [String]
    #
    # @!attribute [rw] click_tracking_enabled
    #   Specifies whether Amazon SES tracks when the recipient clicks a link
    #   in this message. Can be one of the following:
    #
    #   * `ENABLED` – Amazon SES tracks clicks for this message, even when
    #     your account-level and configuration set settings don't enable
    #     click tracking.
    #
    #   * `DISABLED` – Amazon SES doesn't track clicks for this message,
    #     even when your account-level or configuration set settings enable
    #     click tracking. Amazon SES doesn't rewrite the links in the
    #     message.
    #
    #   If you don't specify this value, Amazon SES uses the click tracking
    #   setting that would otherwise apply to the message.
    #
    #   <note markdown="1"> Enabling open or click tracking with an override doesn't create an
    #   event destination. Amazon SES records the resulting open and click
    #   events in VDM, where you can review them using VDM metrics and
    #   Message Insights. To also receive these events at a destination that
    #   you own, the configuration set that the message uses must have an
    #   event destination that publishes open and click events.
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TrackingConfigurationOverrides AWS API Documentation
    #
    class TrackingConfigurationOverrides < Struct.new(
      :open_tracking_enabled,
      :click_tracking_enabled)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the tracking options for a configuration set.
    # When you use the Amazon SES API v2 to send an email, it contains an
    # invisible image that's used to track when recipients open your email.
    # If your email contains links, those links are changed slightly in
    # order to track when recipients click them.
    #
    # These images and links include references to a domain operated by
    # Amazon Web Services. You can optionally configure the Amazon SES to
    # use a domain that you operate for these images and links.
    #
    # This object also holds the message threading options of the
    # configuration set. You must specify `CustomRedirectDomain`,
    # `MessageThreading`, or both.
    #
    # @!attribute [rw] custom_redirect_domain
    #   The domain to use for tracking open and click events. This value is
    #   optional when you specify `MessageThreading`.
    #   @return [String]
    #
    # @!attribute [rw] https_policy
    #   The https policy to use for tracking open and click events.
    #   @return [String]
    #
    # @!attribute [rw] message_threading
    #   An object that defines the message threading options for emails that
    #   you send using the configuration set. When you enable message
    #   threading, Amazon SES API v2 adds a `Reply-To` header and an
    #   `X-SES-CONVERSATION-ID` header to each email. Replies from your
    #   recipients go to the Mail Manager rule set that you specify.
    #   @return [Types::MessageThreading]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/TrackingOptions AWS API Documentation
    #
    class TrackingOptions < Struct.new(
      :custom_redirect_domain,
      :https_policy,
      :message_threading)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The Amazon Resource Name (ARN) of the resource that you want to
    #   remove one or more tags from.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The tags (tag keys) that you want to remove from the resource. When
    #   you specify a tag key, the action removes both that key and its
    #   associated tag value.
    #
    #   To remove more than one tag from the resource, append the `TagKeys`
    #   parameter and argument for each additional tag to remove, separated
    #   by an ampersand. For example:
    #   `/v2/email/tags?ResourceArn=ResourceArn&TagKeys=Key1&TagKeys=Key2`
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UntagResourceResponse AWS API Documentation
    #
    class UntagResourceResponse < Aws::EmptyStructure; end

    # A request to change the settings for an event destination for a
    # configuration set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set that contains the event
    #   destination to modify.
    #   @return [String]
    #
    # @!attribute [rw] event_destination_name
    #   The name of the event destination.
    #   @return [String]
    #
    # @!attribute [rw] event_destination
    #   An object that defines the event destination.
    #   @return [Types::EventDestinationDefinition]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateConfigurationSetEventDestinationRequest AWS API Documentation
    #
    class UpdateConfigurationSetEventDestinationRequest < Struct.new(
      :configuration_set_name,
      :event_destination_name,
      :event_destination)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateConfigurationSetEventDestinationResponse AWS API Documentation
    #
    class UpdateConfigurationSetEventDestinationResponse < Aws::EmptyStructure; end

    # A request to update the configuration of an existing configuration
    # set.
    #
    # @!attribute [rw] configuration_set_name
    #   The name of the configuration set to update.
    #   @return [String]
    #
    # @!attribute [rw] message_security_options
    #   The security options that apply to the MIME message itself for
    #   messages sent with the configuration set.
    #   @return [Types::MessageSecurityOptions]
    #
    # @!attribute [rw] tracking_options
    #   The tracking options to update for the configuration set. Use the
    #   `MessageThreading` member to change the message threading options.
    #   You can specify only the message threading members that you want to
    #   change. Amazon SES API v2 does not change the members that you omit.
    #
    #   To change the custom tracking domain, use
    #   `PutConfigurationSetTrackingOptions`.
    #   @return [Types::TrackingOptions]
    #
    # @!attribute [rw] contact_list_options
    #   An object that contains the contact list, and optionally the topic,
    #   that Amazon SES applies to emails that you send using the
    #   configuration set. If you specify this value, it replaces the stored
    #   value. To stop applying a contact list or topic, specify
    #   `NoContactListOptions`.
    #
    #   If the contact list or the topic that you specify doesn't exist,
    #   the request fails with a `NotFoundException`.
    #
    #   When you specify a contact list, Amazon SES API v2 authorizes the
    #   request against both the configuration set and the contact list.
    #   Your IAM policy must allow `ses:UpdateConfigurationSet` on the
    #   contact list's ARN as well as on the configuration set's ARN.
    #   Otherwise, the request fails with an `AccessDeniedException`.
    #   @return [Types::ContactListOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateConfigurationSetRequest AWS API Documentation
    #
    class UpdateConfigurationSetRequest < Struct.new(
      :configuration_set_name,
      :message_security_options,
      :tracking_options,
      :contact_list_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateConfigurationSetResponse AWS API Documentation
    #
    class UpdateConfigurationSetResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] topics
    #   An interest group, theme, or label within a list. A contact list can
    #   have multiple topics.
    #   @return [Array<Types::Topic>]
    #
    # @!attribute [rw] description
    #   A description of what the contact list is about.
    #   @return [String]
    #
    # @!attribute [rw] attributes_schema
    #   The contact attributes schema of the contact list. The schema maps
    #   each attribute name to its type.
    #
    #   * If you don't specify this value, Amazon SES API v2 doesn't
    #     change the schema.
    #
    #   * If you specify a map, it replaces the schema of the contact list.
    #     A map with the same names and types as the current schema doesn't
    #     change the schema.
    #
    #   * If you specify an empty map, Amazon SES API v2 removes the schema
    #     from the contact list.
    #
    #   An attribute that you add, or whose type you change, is `PENDING`
    #   until Amazon SES API v2 indexes the existing contacts of the contact
    #   list. You can't use a `PENDING` attribute in a `ListContacts`
    #   filter. While any attribute is `PENDING`, a request that changes the
    #   schema fails with a `ConcurrentModificationException`.
    #
    #   Adding a schema to a contact list that already has contacts doesn't
    #   change those contacts.
    #
    #   The schema can have a maximum of 20 attributes. An attribute name
    #   can have from 1 to 64 characters. It can't contain spaces or other
    #   separator characters, control or format characters, private-use or
    #   unassigned characters, or a dollar sign ($). It can't start with
    #   `ses:`. An attribute can't be named `*`, because `ListContacts`
    #   reserves that name in `AttributesToGet`. Each type must be `STRING`,
    #   `NUMBER`, `BOOLEAN`, or `DATE`. Amazon SES API v2 rejects a schema
    #   that doesn't meet these requirements with a `BadRequestException`.
    #
    #   In an attribute name, a period (.) separates nesting levels. For
    #   example, `address.city` names the `city` value inside `address`,
    #   written as `{"address": {"city": ...}}`. A name can have at most 5
    #   levels, a level can't be empty or contain `[`, `]`, or ``, and a
    #   level can't have whitespace at its start or end. In a schema, a
    #   name can't also be the parent of another name, such as `address`
    #   together with `address.city`.
    #   @return [Hash<String,String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateContactListRequest AWS API Documentation
    #
    class UpdateContactListRequest < Struct.new(
      :contact_list_name,
      :topics,
      :description,
      :attributes_schema)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateContactListResponse AWS API Documentation
    #
    class UpdateContactListResponse < Aws::EmptyStructure; end

    # @!attribute [rw] contact_list_name
    #   The name of the contact list.
    #   @return [String]
    #
    # @!attribute [rw] email_address
    #   The contact's email address.
    #   @return [String]
    #
    # @!attribute [rw] topic_preferences
    #   The contact's preference for being opted-in to or opted-out of a
    #   topic.
    #   @return [Array<Types::TopicPreference>]
    #
    # @!attribute [rw] unsubscribe_all
    #   A boolean value status noting if the contact is unsubscribed from
    #   all contact list topics.
    #   @return [Boolean]
    #
    # @!attribute [rw] attributes_data
    #   The attribute data attached to a contact. The value can have a
    #   maximum of 1,000 characters.
    #
    #   If the contact list has a non-empty contact attributes schema,
    #   Amazon SES API v2 rejects the request with a `BadRequestException`
    #   and doesn't change the contact in any of the following cases:
    #
    #   * The attribute data isn't a single JSON object. Amazon SES API v2
    #     rejects duplicate keys.
    #
    #   * The attribute data has a key, at any nesting level, that isn't in
    #     the schema.
    #
    #   * A schema attribute's value isn't of its declared type. Attribute
    #     values can't be arrays. To store several values, use separate
    #     attributes.
    #
    #   * A nested schema attribute is sent as one dotted key, such as
    #     `{"address.city": "Seattle"}` instead of `{"address": {"city":
    #     "Seattle"}}`.
    #
    #   Schema attributes are optional, and a null value counts as an absent
    #   attribute.
    #   @return [String]
    #
    # @!attribute [rw] default_subscription_status
    #   The default subscription status of the contact. If you don't
    #   specify a value, the stored value doesn't change.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateContactRequest AWS API Documentation
    #
    class UpdateContactRequest < Struct.new(
      :contact_list_name,
      :email_address,
      :topic_preferences,
      :unsubscribe_all,
      :attributes_data,
      :default_subscription_status)
      SENSITIVE = [:attributes_data]
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateContactResponse AWS API Documentation
    #
    class UpdateContactResponse < Aws::EmptyStructure; end

    # Represents a request to update an existing custom verification email
    # template.
    #
    # @!attribute [rw] template_name
    #   The name of the custom verification email template that you want to
    #   update.
    #   @return [String]
    #
    # @!attribute [rw] from_email_address
    #   The email address that the custom verification email is sent from.
    #   @return [String]
    #
    # @!attribute [rw] template_subject
    #   The subject line of the custom verification email.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the custom verification email. The total size of the
    #   email must be less than 10 MB. The message body may contain HTML,
    #   with some limitations. For more information, see [Custom
    #   verification email frequently asked questions][1] in the *Amazon SES
    #   Developer Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/dg/creating-identities.html#send-email-verify-address-custom-faq
    #   @return [String]
    #
    # @!attribute [rw] success_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is successfully verified.
    #   @return [String]
    #
    # @!attribute [rw] failure_redirection_url
    #   The URL that the recipient of the verification email is sent to if
    #   his or her address is not successfully verified.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateCustomVerificationEmailTemplateRequest AWS API Documentation
    #
    class UpdateCustomVerificationEmailTemplateRequest < Struct.new(
      :template_name,
      :from_email_address,
      :template_subject,
      :template_content,
      :success_redirection_url,
      :failure_redirection_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateCustomVerificationEmailTemplateResponse AWS API Documentation
    #
    class UpdateCustomVerificationEmailTemplateResponse < Aws::EmptyStructure; end

    # Represents a request to update a sending authorization policy for an
    # identity. Sending authorization is an Amazon SES feature that enables
    # you to authorize other senders to use your identities. For
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-identity-owner-tasks-management.html
    #
    # @!attribute [rw] email_identity
    #   The email identity.
    #   @return [String]
    #
    # @!attribute [rw] policy_name
    #   The name of the policy.
    #
    #   The policy name cannot exceed 64 characters and can only include
    #   alphanumeric characters, dashes, and underscores.
    #   @return [String]
    #
    # @!attribute [rw] policy
    #   The text of the policy in JSON format. The policy cannot exceed 4
    #   KB.
    #
    #   For information about the syntax of sending authorization policies,
    #   see the [Amazon SES Developer Guide][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/sending-authorization-policies.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateEmailIdentityPolicyRequest AWS API Documentation
    #
    class UpdateEmailIdentityPolicyRequest < Struct.new(
      :email_identity,
      :policy_name,
      :policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response if the request succeeds, or an error message if
    # the request fails.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateEmailIdentityPolicyResponse AWS API Documentation
    #
    class UpdateEmailIdentityPolicyResponse < Aws::EmptyStructure; end

    # Represents a request to update an email template. For more
    # information, see the [Amazon SES Developer Guide][1].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/ses/latest/DeveloperGuide/send-personalized-email-api.html
    #
    # @!attribute [rw] template_name
    #   The name of the template.
    #   @return [String]
    #
    # @!attribute [rw] template_content
    #   The content of the email template, composed of a subject line, an
    #   HTML part, and a text-only part.
    #   @return [Types::EmailTemplateContent]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateEmailTemplateRequest AWS API Documentation
    #
    class UpdateEmailTemplateRequest < Struct.new(
      :template_name,
      :template_content)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateEmailTemplateResponse AWS API Documentation
    #
    class UpdateEmailTemplateResponse < Aws::EmptyStructure; end

    # A request to record your decision on a recommendation. You must
    # specify `Status`. Omitting it returns `BadRequestException`.
    #
    # @!attribute [rw] recommendation_id
    #   The ID of the recommendation that you decide on.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   Your decision. Specify `ACCEPTED` or `REJECTED`. Omitting `Status`
    #   returns `BadRequestException`.
    #
    #   `REVERTED` is reserved. Sending it for an existing action returns
    #   `ConflictException`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateRecommendationRequest AWS API Documentation
    #
    class UpdateRecommendationRequest < Struct.new(
      :recommendation_id,
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # An HTTP 200 response confirms that your decision is recorded. Action
    # execution is asynchronous.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateRecommendationResponse AWS API Documentation
    #
    class UpdateRecommendationResponse < Aws::EmptyStructure; end

    # Represents a request to update the customer-managed sending status for
    # a reputation entity.
    #
    # @!attribute [rw] reputation_entity_type
    #   The type of reputation entity. Currently, only `RESOURCE` type
    #   entities are supported.
    #   @return [String]
    #
    # @!attribute [rw] reputation_entity_reference
    #   The unique identifier for the reputation entity. For resource-type
    #   entities, this is the Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] sending_status
    #   The new customer-managed sending status for the reputation entity.
    #   This can be one of the following:
    #
    #   * `ENABLED` – Allow sending for this entity.
    #
    #   * `DISABLED` – Prevent sending for this entity.
    #
    #   * `REINSTATED` – Allow sending even if there are active reputation
    #     findings.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateReputationEntityCustomerManagedStatusRequest AWS API Documentation
    #
    class UpdateReputationEntityCustomerManagedStatusRequest < Struct.new(
      :reputation_entity_type,
      :reputation_entity_reference,
      :sending_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateReputationEntityCustomerManagedStatusResponse AWS API Documentation
    #
    class UpdateReputationEntityCustomerManagedStatusResponse < Aws::EmptyStructure; end

    # Represents a request to update the reputation management policy for a
    # reputation entity.
    #
    # @!attribute [rw] reputation_entity_type
    #   The type of reputation entity. Currently, only `RESOURCE` type
    #   entities are supported.
    #   @return [String]
    #
    # @!attribute [rw] reputation_entity_reference
    #   The unique identifier for the reputation entity. For resource-type
    #   entities, this is the Amazon Resource Name (ARN) of the resource.
    #   @return [String]
    #
    # @!attribute [rw] reputation_entity_policy
    #   The Amazon Resource Name (ARN) of the reputation management policy
    #   to apply to this entity. This is an Amazon Web Services Amazon
    #   SES-managed policy.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateReputationEntityPolicyRequest AWS API Documentation
    #
    class UpdateReputationEntityPolicyRequest < Struct.new(
      :reputation_entity_type,
      :reputation_entity_reference,
      :reputation_entity_policy)
      SENSITIVE = []
      include Aws::Structure
    end

    # If the action is successful, the service sends back an HTTP 200
    # response with an empty HTTP body.
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/UpdateReputationEntityPolicyResponse AWS API Documentation
    #
    class UpdateReputationEntityPolicyResponse < Aws::EmptyStructure; end

    # The VDM attributes that apply to your Amazon SES account.
    #
    # @!attribute [rw] vdm_enabled
    #   Specifies the status of your VDM configuration. Can be one of the
    #   following:
    #
    #   * `ENABLED` – Amazon SES enables VDM for your account.
    #
    #   * `DISABLED` – Amazon SES disables VDM for your account.
    #   @return [String]
    #
    # @!attribute [rw] dashboard_attributes
    #   Specifies additional settings for your VDM configuration as
    #   applicable to the Dashboard.
    #   @return [Types::DashboardAttributes]
    #
    # @!attribute [rw] guardian_attributes
    #   Specifies additional settings for your VDM configuration as
    #   applicable to the Guardian.
    #   @return [Types::GuardianAttributes]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/VdmAttributes AWS API Documentation
    #
    class VdmAttributes < Struct.new(
      :vdm_enabled,
      :dashboard_attributes,
      :guardian_attributes)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that defines the VDM settings that apply to emails that you
    # send using the configuration set.
    #
    # @!attribute [rw] dashboard_options
    #   Specifies additional settings for your VDM configuration as
    #   applicable to the Dashboard.
    #   @return [Types::DashboardOptions]
    #
    # @!attribute [rw] guardian_options
    #   Specifies additional settings for your VDM configuration as
    #   applicable to the Guardian.
    #   @return [Types::GuardianOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/VdmOptions AWS API Documentation
    #
    class VdmOptions < Struct.new(
      :dashboard_options,
      :guardian_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains additional information about the verification
    # status for the identity.
    #
    # @!attribute [rw] last_checked_timestamp
    #   The last time a verification attempt was made for this identity.
    #   @return [Time]
    #
    # @!attribute [rw] last_success_timestamp
    #   The last time a successful verification was made for this identity.
    #   @return [Time]
    #
    # @!attribute [rw] error_type
    #   Provides the reason for the failure describing why Amazon SES was
    #   not able to successfully verify the identity. Below are the possible
    #   values:
    #
    #   * `INVALID_VALUE` – Amazon SES was able to find the record, but the
    #     value contained within the record was invalid. Ensure you have
    #     published the correct values for the record.
    #
    #   * `TYPE_NOT_FOUND` – The queried hostname exists but does not have
    #     the requested type of DNS record. Ensure that you have published
    #     the correct type of DNS record.
    #
    #   * `HOST_NOT_FOUND` – The queried hostname does not exist or was not
    #     reachable at the time of the request. Ensure that you have
    #     published the required DNS record(s).
    #
    #   * `SERVICE_ERROR` – A temporary issue is preventing Amazon SES from
    #     determining the verification status of the domain.
    #
    #   * `DNS_SERVER_ERROR` – The DNS server encountered an issue and was
    #     unable to complete the request.
    #
    #   * `REPLICATION_ACCESS_DENIED` – The verification failed because the
    #     user does not have the required permissions to replicate the DKIM
    #     key from the primary region. Ensure you have the necessary
    #     permissions in both primary and replica regions.
    #
    #   * `REPLICATION_PRIMARY_NOT_FOUND` – The verification failed because
    #     no corresponding identity was found in the specified primary
    #     region. Ensure the identity exists in the primary region before
    #     attempting replication.
    #
    #   * `REPLICATION_PRIMARY_BYO_DKIM_NOT_SUPPORTED` – The verification
    #     failed because the identity in the primary region is configured
    #     with Bring Your Own DKIM (BYODKIM). DKIM key replication is only
    #     supported for identities using Easy DKIM.
    #
    #   * `REPLICATION_REPLICA_AS_PRIMARY_NOT_SUPPORTED` – The verification
    #     failed because the specified primary identity is a replica of
    #     another identity, and multi-level replication is not supported;
    #     the primary identity must be a non-replica identity.
    #
    #   * `REPLICATION_PRIMARY_INVALID_REGION` – The verification failed due
    #     to an invalid primary region specified. Ensure you provide a valid
    #     Amazon Web Services region where Amazon SES is available and
    #     different from the replica region.
    #   @return [String]
    #
    # @!attribute [rw] soa_record
    #   An object that contains information about the start of authority
    #   (SOA) record associated with the identity.
    #   @return [Types::SOARecord]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/VerificationInfo AWS API Documentation
    #
    class VerificationInfo < Struct.new(
      :last_checked_timestamp,
      :last_success_timestamp,
      :error_type,
      :soa_record)
      SENSITIVE = []
      include Aws::Structure
    end

    # An object that contains information about the amount of email that was
    # delivered to recipients.
    #
    # @!attribute [rw] inbox_raw_count
    #   The total number of emails that arrived in recipients' inboxes.
    #   @return [Integer]
    #
    # @!attribute [rw] spam_raw_count
    #   The total number of emails that arrived in recipients' spam or junk
    #   mail folders.
    #   @return [Integer]
    #
    # @!attribute [rw] projected_inbox
    #   An estimate of the percentage of emails sent from the current domain
    #   that will arrive in recipients' inboxes.
    #   @return [Integer]
    #
    # @!attribute [rw] projected_spam
    #   An estimate of the percentage of emails sent from the current domain
    #   that will arrive in recipients' spam or junk mail folders.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/sesv2-2019-09-27/VolumeStatistics AWS API Documentation
    #
    class VolumeStatistics < Struct.new(
      :inbox_raw_count,
      :spam_raw_count,
      :projected_inbox,
      :projected_spam)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

