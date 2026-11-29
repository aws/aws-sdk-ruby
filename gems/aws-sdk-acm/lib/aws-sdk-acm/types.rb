# frozen_string_literal: true

# WARNING ABOUT GENERATED CODE
#
# This file is generated. See the contributing guide for more information:
# https://github.com/aws/aws-sdk-ruby/blob/version-3/CONTRIBUTING.md
#
# WARNING ABOUT GENERATED CODE

module Aws::ACM
  module Types

    # You do not have access required to perform this action.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AccessDeniedException AWS API Documentation
    #
    class AccessDeniedException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The accounts to collect from, selected by account ID, by
    # organizational unit, or both. When Mode is INCLUDE or EXCLUDE,
    # AccountIds or OrganizationalUnitIds must list at least one ID. An
    # empty list counts as absent.
    #
    # @!attribute [rw] mode
    #   How AccountIds and OrganizationalUnitIds are applied.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit_ids
    #   The organizational units to include or exclude.
    #   @return [Array<String>]
    #
    # @!attribute [rw] account_ids
    #   The accounts to include or exclude.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AccountScope AWS API Documentation
    #
    class AccountScope < Struct.new(
      :mode,
      :organizational_unit_ids,
      :account_ids)
      SENSITIVE = []
      include Aws::Structure
    end

    # An ACM certificate ARN, and which of its certificates to match. An ACM
    # certificate holds one certificate at a time, and a renewal or reimport
    # replaces it.
    #
    # * CURRENT matches the certificate it holds now. This is the one
    #   ListInventoryRelatedResources reports with AssociationStatus
    #   CURRENT.
    # * ANY matches every certificate it has held, including the current
    #   one.
    #
    # Both reflect the inventory as of its last update of each certificate.
    # An ARN the inventory has not collected matches nothing.
    #
    # @!attribute [rw] value
    #   The ARN of the ACM certificate.
    #   @return [String]
    #
    # @!attribute [rw] match
    #   Which of the ACM certificate's certificates to match.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmCertificateArnPredicate AWS API Documentation
    #
    class AcmCertificateArnPredicate < Struct.new(
      :value,
      :match)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains ACM-specific metadata about a certificate.
    #
    # @!attribute [rw] created_at
    #   The time at which the certificate was requested.
    #   @return [Time]
    #
    # @!attribute [rw] exported
    #   Indicates whether the certificate has been exported.
    #   @return [Boolean]
    #
    # @!attribute [rw] imported_at
    #   The date and time when the certificate was imported. This value
    #   exists only when the certificate type is `IMPORTED`.
    #   @return [Time]
    #
    # @!attribute [rw] in_use
    #   Indicates whether the certificate is currently in use by an Amazon
    #   Web Services service.
    #   @return [Boolean]
    #
    # @!attribute [rw] issued_at
    #   The time at which the certificate was issued. This value exists only
    #   when the certificate type is `AMAZON_ISSUED`.
    #   @return [Time]
    #
    # @!attribute [rw] renewal_eligibility
    #   Specifies whether the certificate is eligible for renewal. At this
    #   time, only exported private certificates can be renewed with the
    #   RenewCertificate command.
    #   @return [String]
    #
    # @!attribute [rw] revoked_at
    #   The time at which the certificate was revoked. This value exists
    #   only when the certificate status is `REVOKED`.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The status of the certificate.
    #
    #   A certificate enters status PENDING\_VALIDATION upon being
    #   requested, unless it fails for any of the reasons given in the
    #   troubleshooting topic [Certificate request fails][1]. ACM makes
    #   repeated attempts to validate a certificate for 72 hours and then
    #   times out. If a certificate shows status FAILED or
    #   VALIDATION\_TIMED\_OUT, delete the request, correct the issue with
    #   [DNS validation][2] or [Email validation][3], and try again. If
    #   validation succeeds, the certificate enters status ISSUED.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html
    #   [3]: https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html
    #   @return [String]
    #
    # @!attribute [rw] renewal_status
    #   The renewal status of the certificate.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The source of the certificate. For certificates provided by ACM,
    #   this value is `AMAZON_ISSUED`. For certificates that you imported
    #   with ImportCertificate, this value is `IMPORTED`. ACM does not
    #   provide [managed renewal][1] for imported certificates. For more
    #   information about the differences between certificates that you
    #   import and those that ACM provides, see [Importing Certificates][2]
    #   in the *Certificate Manager User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html
    #   @return [String]
    #
    # @!attribute [rw] export_option
    #   Indicates whether the certificate can be exported.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   Identifies the Amazon Web Services service that manages the
    #   certificate issued by ACM.
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   Specifies the domain validation method.
    #   @return [String]
    #
    # @!attribute [rw] certificate_key_pair_origin
    #   The origin of the certificate's key pair.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The ARN of the ACME endpoint used to issue the certificate.
    #   @return [String]
    #
    # @!attribute [rw] acme_account_id
    #   The ACME account identifier associated with the certificate.
    #   @return [String]
    #
    # @!attribute [rw] certificate_usage
    #   The Extended Key Usage profile of the certificate. This value exists
    #   only for Amazon N2 certificates. If `CertificateUsage` was omitted
    #   from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    #   @return [String]
    #
    # @!attribute [rw] root_hierarchy_type
    #   The root hierarchy from which the certificate was issued. This value
    #   exists only for Amazon N2 certificates, which have a `Type` of
    #   `AMAZON_ISSUED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmCertificateMetadata AWS API Documentation
    #
    class AcmCertificateMetadata < Struct.new(
      :created_at,
      :exported,
      :imported_at,
      :in_use,
      :issued_at,
      :renewal_eligibility,
      :revoked_at,
      :status,
      :renewal_status,
      :type,
      :export_option,
      :managed_by,
      :validation_method,
      :certificate_key_pair_origin,
      :acme_endpoint_arn,
      :acme_account_id,
      :certificate_usage,
      :root_hierarchy_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters certificates by ACM metadata.
    #
    # @note AcmCertificateMetadataFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] status
    #   Filter by certificate status.
    #   @return [String]
    #
    # @!attribute [rw] renewal_status
    #   Filter by certificate renewal status.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   Filter by certificate type.
    #   @return [String]
    #
    # @!attribute [rw] in_use
    #   Filter by whether the certificate is in use.
    #   @return [Boolean]
    #
    # @!attribute [rw] exported
    #   Filter by whether the certificate has been exported.
    #   @return [Boolean]
    #
    # @!attribute [rw] export_option
    #   Filter by certificate export option.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   Filter by the entity that manages the certificate.
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   Filter by validation method.
    #   @return [String]
    #
    # @!attribute [rw] certificate_key_pair_origin
    #   Filter by certificate key pair origin.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   Filter by ACME endpoint ARN.
    #   @return [String]
    #
    # @!attribute [rw] acme_account_id
    #   Filter by ACME account identifier.
    #   @return [String]
    #
    # @!attribute [rw] root_hierarchy_type
    #   Filter by root hierarchy type. Specify `N2_AMAZON_MANAGED` or
    #   `N2_SFG2_AMAZON_MANAGED` to return Amazon N2 certificates.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmCertificateMetadataFilter AWS API Documentation
    #
    class AcmCertificateMetadataFilter < Struct.new(
      :status,
      :renewal_status,
      :type,
      :in_use,
      :exported,
      :export_option,
      :managed_by,
      :validation_method,
      :certificate_key_pair_origin,
      :acme_endpoint_arn,
      :acme_account_id,
      :root_hierarchy_type,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Status < AcmCertificateMetadataFilter; end
      class RenewalStatus < AcmCertificateMetadataFilter; end
      class Type < AcmCertificateMetadataFilter; end
      class InUse < AcmCertificateMetadataFilter; end
      class Exported < AcmCertificateMetadataFilter; end
      class ExportOption < AcmCertificateMetadataFilter; end
      class ManagedBy < AcmCertificateMetadataFilter; end
      class ValidationMethod < AcmCertificateMetadataFilter; end
      class CertificateKeyPairOrigin < AcmCertificateMetadataFilter; end
      class AcmeEndpointArn < AcmCertificateMetadataFilter; end
      class AcmeAccountId < AcmCertificateMetadataFilter; end
      class RootHierarchyType < AcmCertificateMetadataFilter; end
      class Unknown < AcmCertificateMetadataFilter; end
    end

    # The certificate options a member operation can set: the Export and
    # ValidationMethod options of the ACM CertificateOptions type. The ACM
    # certificate transparency logging preference is not included. For
    # details, see CertificateOptions in the AWS Certificate Manager API
    # Reference.
    #
    # @!attribute [rw] export
    #   Whether the certificate can be exported. ACM decides whether this
    #   value can change. For details, see CertificateOptions in the AWS
    #   Certificate Manager API Reference.
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   How ACM validates that the certificate's owner controls its
    #   domains.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmCertificateOptions AWS API Documentation
    #
    class AcmCertificateOptions < Struct.new(
      :export,
      :validation_method)
      SENSITIVE = []
      include Aws::Structure
    end

    # What DescribeCertificate in AWS Certificate Manager (ACM) reported for
    # an ACM certificate when the inventory read it. Members keep the names
    # ACM uses in CertificateDetail. A member is absent when ACM did not
    # report it in that read.
    #
    # Three members are named UpdatedAt. This structure's UpdatedAt is when
    # the inventory read it. RenewalSummary.UpdatedAt and
    # UpdateSummary.UpdatedAt are the times ACM reports for the renewal and
    # the update.
    #
    # @!attribute [rw] updated_at
    #   When the inventory last read this from ACM, in UTC. This is the
    #   inventory's time, not a time ACM reports. The UpdatedAt members of
    #   RenewalSummary and UpdateSummary are times ACM reports.
    #   @return [Time]
    #
    # @!attribute [rw] domain_name
    #   ACM DomainName: the certificate's primary domain name.
    #   @return [String]
    #
    # @!attribute [rw] serial
    #   ACM Serial: the serial number of the certificate the ACM certificate
    #   holds.
    #   @return [String]
    #
    # @!attribute [rw] not_after
    #   ACM NotAfter: the end of the validity period of the certificate the
    #   ACM certificate holds.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   ACM Status: where the certificate is in its lifecycle. Some values
    #   might never appear here, because the inventory records only the
    #   certificates it tracks.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   ACM Type: how ACM holds the certificate.
    #   @return [String]
    #
    # @!attribute [rw] in_use_by_count
    #   The number of AWS resources in the InUseBy list in ACM for this
    #   certificate, when the inventory last read it (see UpdatedAt). For
    #   the resources the inventory observed, use ListInventoryUsages. The
    #   two can differ.
    #   @return [Integer]
    #
    # @!attribute [rw] renewal_eligibility
    #   ACM RenewalEligibility: whether ACM can renew the certificate.
    #   @return [String]
    #
    # @!attribute [rw] renewal_summary
    #   ACM RenewalSummary, without its domain validation details. Present
    #   only when ACM reports a renewal.
    #   @return [Types::AcmRenewalSummary]
    #
    # @!attribute [rw] options
    #   ACM Options: the export and validation options.
    #   @return [Types::AcmMetadataCertificateOptions]
    #
    # @!attribute [rw] update_summary
    #   ACM UpdateSummary, without its domain validation details. It is the
    #   last requested change to the certificate, such as a new validation
    #   method. Present only when ACM reports one.
    #   @return [Types::AcmUpdateSummary]
    #
    # @!attribute [rw] certificate_key_pair_origin
    #   ACM CertificateKeyPairOrigin: where the certificate's key pair came
    #   from.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   ACM ManagedBy: the service that manages the certificate. Absent when
    #   no service manages it.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   ACM CreatedAt: when the certificate was requested from ACM. Absent
    #   when ACM did not return it.
    #   @return [Time]
    #
    # @!attribute [rw] issued_at
    #   ACM IssuedAt: when ACM issued the certificate. Present only when
    #   Type is AMAZON\_ISSUED.
    #   @return [Time]
    #
    # @!attribute [rw] imported_at
    #   ACM ImportedAt: when the certificate was imported. Present only when
    #   Type is IMPORTED.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   ACM RevokedAt: when the certificate was revoked. Present only when
    #   Status is REVOKED.
    #   @return [Time]
    #
    # @!attribute [rw] revocation_reason
    #   ACM RevocationReason. Present only when Status is REVOKED.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority_arn
    #   ACM CertificateAuthorityArn: the AWS Private Certificate Authority
    #   (AWS Private CA) certificate authority that issued the certificate.
    #   Present only when Type is PRIVATE.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The ACME endpoint ARN the certificate was issued through, when ACM
    #   issued it through ACME. Absent otherwise.
    #   @return [String]
    #
    # @!attribute [rw] acme_account_id
    #   The ACME account that requested the certificate, when ACM issued it
    #   through ACME. Absent otherwise.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmMetadataCertificate AWS API Documentation
    #
    class AcmMetadataCertificate < Struct.new(
      :updated_at,
      :domain_name,
      :serial,
      :not_after,
      :status,
      :type,
      :in_use_by_count,
      :renewal_eligibility,
      :renewal_summary,
      :options,
      :update_summary,
      :certificate_key_pair_origin,
      :managed_by,
      :created_at,
      :issued_at,
      :imported_at,
      :revoked_at,
      :revocation_reason,
      :certificate_authority_arn,
      :acme_endpoint_arn,
      :acme_account_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # ACM Options: the certificate's export and validation options.
    #
    # @!attribute [rw] export
    #   ACM Export: whether the certificate can be exported.
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   ACM ValidationMethod: how domain ownership is validated.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmMetadataCertificateOptions AWS API Documentation
    #
    class AcmMetadataCertificateOptions < Struct.new(
      :export,
      :validation_method)
      SENSITIVE = []
      include Aws::Structure
    end

    # ACM RenewalSummary, without its domain validation details.
    #
    # @!attribute [rw] renewal_status
    #   ACM RenewalStatus: where the renewal is.
    #   @return [String]
    #
    # @!attribute [rw] renewal_status_reason
    #   ACM RenewalStatusReason: why the renewal failed. Present only when
    #   ACM reports one.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   ACM UpdatedAt: when the renewal status last changed, as ACM reports
    #   it. This is the time ACM reports, not when the inventory read it.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmRenewalSummary AWS API Documentation
    #
    class AcmRenewalSummary < Struct.new(
      :renewal_status,
      :renewal_status_reason,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # ACM UpdateSummary, without its domain validation details.
    #
    # @!attribute [rw] status
    #   ACM Status: where the update is.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   ACM Type: what the update changes.
    #   @return [String]
    #
    # @!attribute [rw] requested_at
    #   ACM RequestedAt: when the update was requested.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   ACM UpdatedAt: when the update's status last changed, as ACM
    #   reports it. This is the time ACM reports, not when the inventory
    #   read it.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmUpdateSummary AWS API Documentation
    #
    class AcmUpdateSummary < Struct.new(
      :status,
      :type,
      :requested_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains detailed information about an ACME account.
    #
    # @!attribute [rw] account_url
    #   The URL of the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] public_key_thumbprint
    #   The thumbprint of the public key associated with the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the ACME account was created.
    #   @return [Time]
    #
    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the external account binding
    #   associated with this ACME account.
    #   @return [String]
    #
    # @!attribute [rw] contacts
    #   The contact information for the ACME account.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeAccount AWS API Documentation
    #
    class AcmeAccount < Struct.new(
      :account_url,
      :public_key_thumbprint,
      :status,
      :created_at,
      :acme_external_account_binding_arn,
      :contacts)
      SENSITIVE = [:contacts]
      include Aws::Structure
    end

    # Contains summary information about an ACME account.
    #
    # @!attribute [rw] account_url
    #   The URL of the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] public_key_thumbprint
    #   The thumbprint of the public key associated with the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ACME account.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the ACME account was created.
    #   @return [Time]
    #
    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the external account binding
    #   associated with this ACME account.
    #   @return [String]
    #
    # @!attribute [rw] contacts
    #   The contact information for the ACME account.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeAccountSummary AWS API Documentation
    #
    class AcmeAccountSummary < Struct.new(
      :account_url,
      :public_key_thumbprint,
      :status,
      :created_at,
      :acme_external_account_binding_arn,
      :contacts)
      SENSITIVE = [:contacts]
      include Aws::Structure
    end

    # Contains detailed information about an ACME domain validation.
    #
    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the ACME domain validation.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The domain name being validated.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_type
    #   The type of prevalidation used.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_details
    #   Details about the prevalidation configuration.
    #   @return [Types::PrevalidationDetails]
    #
    # @!attribute [rw] status
    #   The status of the domain validation.
    #   @return [String]
    #
    # @!attribute [rw] failure_details
    #   Details about the failure, if the validation failed.
    #   @return [Types::FailureDetails]
    #
    # @!attribute [rw] created_at
    #   The time at which the domain validation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the domain validation was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeDomainValidation AWS API Documentation
    #
    class AcmeDomainValidation < Struct.new(
      :acme_domain_validation_arn,
      :acme_endpoint_arn,
      :domain_name,
      :prevalidation_type,
      :prevalidation_details,
      :status,
      :failure_details,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an ACME domain validation.
    #
    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the ACME domain validation.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The domain name being validated.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_type
    #   The type of prevalidation used.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_details
    #   Details about the prevalidation configuration.
    #   @return [Types::PrevalidationDetails]
    #
    # @!attribute [rw] status
    #   The status of the domain validation.
    #   @return [String]
    #
    # @!attribute [rw] failure_details
    #   Details about the failure, if the validation failed.
    #   @return [Types::FailureDetails]
    #
    # @!attribute [rw] created_at
    #   The time at which the domain validation was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the domain validation was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeDomainValidationSummary AWS API Documentation
    #
    class AcmeDomainValidationSummary < Struct.new(
      :acme_domain_validation_arn,
      :acme_endpoint_arn,
      :domain_name,
      :prevalidation_type,
      :prevalidation_details,
      :status,
      :failure_details,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains detailed information about an ACME endpoint.
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_url
    #   The URL of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason the ACME endpoint failed, if applicable.
    #   @return [String]
    #
    # @!attribute [rw] authorization_behavior
    #   The authorization behavior of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] contact
    #   Whether ACME clients must provide contact information during account
    #   registration.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority
    #   The certificate authority configuration for the ACME endpoint.
    #   @return [Types::CertificateAuthority]
    #
    # @!attribute [rw] certificate_tags
    #   Tags applied to certificates issued through this ACME endpoint.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] created_at
    #   The time at which the ACME endpoint was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the ACME endpoint was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeEndpoint AWS API Documentation
    #
    class AcmeEndpoint < Struct.new(
      :acme_endpoint_arn,
      :endpoint_url,
      :status,
      :failure_reason,
      :authorization_behavior,
      :contact,
      :certificate_authority,
      :certificate_tags,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an ACME endpoint.
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] endpoint_url
    #   The URL of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] failure_reason
    #   The reason the ACME endpoint failed, if applicable.
    #   @return [String]
    #
    # @!attribute [rw] authorization_behavior
    #   The authorization behavior of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] contact
    #   Whether ACME clients must provide contact information during account
    #   registration.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority
    #   The certificate authority configuration for the ACME endpoint.
    #   @return [Types::CertificateAuthority]
    #
    # @!attribute [rw] certificate_tags
    #   Tags applied to certificates issued through this ACME endpoint.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] created_at
    #   The time at which the ACME endpoint was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the ACME endpoint was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeEndpointSummary AWS API Documentation
    #
    class AcmeEndpointSummary < Struct.new(
      :acme_endpoint_arn,
      :endpoint_url,
      :status,
      :failure_reason,
      :authorization_behavior,
      :contact,
      :certificate_authority,
      :certificate_tags,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains detailed information about an ACME external account binding.
    #
    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   external account binding.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time at which the external account binding expires.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The time at which the external account binding was revoked.
    #   @return [Time]
    #
    # @!attribute [rw] last_used_at
    #   The time at which the external account binding was last used.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The time at which the external account binding was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the external account binding was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeExternalAccountBinding AWS API Documentation
    #
    class AcmeExternalAccountBinding < Struct.new(
      :acme_external_account_binding_arn,
      :acme_endpoint_arn,
      :role_arn,
      :expires_at,
      :revoked_at,
      :last_used_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains summary information about an ACME external account binding.
    #
    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role associated with the
    #   external account binding.
    #   @return [String]
    #
    # @!attribute [rw] expires_at
    #   The time at which the external account binding expires.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The time at which the external account binding was revoked.
    #   @return [Time]
    #
    # @!attribute [rw] last_used_at
    #   The time at which the external account binding was last used.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The time at which the external account binding was created.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the external account binding was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AcmeExternalAccountBindingSummary AWS API Documentation
    #
    class AcmeExternalAccountBindingSummary < Struct.new(
      :acme_external_account_binding_arn,
      :acme_endpoint_arn,
      :role_arn,
      :expires_at,
      :revoked_at,
      :last_used_at,
      :created_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the ACM certificate to which the tag
    #   is to be applied. This must be of the form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pair that defines the tag. The tag value is optional.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AddTagsToCertificateRequest AWS API Documentation
    #
    class AddTagsToCertificateRequest < Struct.new(
      :certificate_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # What a provider reported about a certificate it keeps renewed.
    #
    # @!attribute [rw] certificate_arn
    #   The ACM certificate ARN the provider keeps renewed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AgentAutomationDetail AWS API Documentation
    #
    class AgentAutomationDetail < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # What a provider's discovery scan observed about a served certificate.
    #
    # @!attribute [rw] port
    #   The TCP or UDP port the certificate was observed on.
    #   @return [Integer]
    #
    # @!attribute [rw] server_name
    #   The Server Name Indication (SNI) server name the certificate was
    #   served for, when the provider reported one.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AgentDiscoveryDetail AWS API Documentation
    #
    class AgentDiscoveryDetail < Struct.new(
      :port,
      :server_name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Detail about a usage that a provider reported. Exactly one member is
    # set.
    #
    # @note AgentUsageDetail is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of AgentUsageDetail corresponding to the set member.
    #
    # @!attribute [rw] discovery
    #   A usage the provider observed while it scanned a host for served
    #   certificates.
    #   @return [Types::AgentDiscoveryDetail]
    #
    # @!attribute [rw] automation
    #   A usage the provider reported while it renewed one configured
    #   certificate.
    #   @return [Types::AgentAutomationDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/AgentUsageDetail AWS API Documentation
    #
    class AgentUsageDetail < Struct.new(
      :discovery,
      :automation,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Discovery < AgentUsageDetail; end
      class Automation < AgentUsageDetail; end
      class Unknown < AgentUsageDetail; end
    end

    # Defines the certificate authority to use for an ACME endpoint.
    #
    # @note CertificateAuthority is a union - when making an API calls you must set exactly one of the members.
    #
    # @note CertificateAuthority is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CertificateAuthority corresponding to the set member.
    #
    # @!attribute [rw] public_certificate_authority
    #   Configuration for using a public certificate authority.
    #   @return [Types::PublicCertificateAuthority]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateAuthority AWS API Documentation
    #
    class CertificateAuthority < Struct.new(
      :public_certificate_authority,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class PublicCertificateAuthority < CertificateAuthority; end
      class Unknown < CertificateAuthority; end
    end

    # Contains metadata about an ACM certificate. This structure is returned
    # in the response to a DescribeCertificate request.
    #
    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the certificate. For more
    #   information about ARNs, see [Amazon Resource Names (ARNs)][1] in the
    #   *Amazon Web Services General Reference*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name for the certificate, such as
    #   www.example.com or example.com.
    #   @return [String]
    #
    # @!attribute [rw] subject_alternative_names
    #   One or more domain names (subject alternative names) included in the
    #   certificate. This list contains the domain names that are bound to
    #   the public key that is contained in the certificate. The subject
    #   alternative names include the canonical domain name (CN) of the
    #   certificate and additional domain names that can be used to connect
    #   to the website.
    #   @return [Array<String>]
    #
    # @!attribute [rw] managed_by
    #   Identifies the Amazon Web Services service that manages the
    #   certificate issued by ACM.
    #   @return [String]
    #
    # @!attribute [rw] domain_validation_options
    #   Contains information about the initial validation of each domain
    #   name that occurs as a result of the RequestCertificate request. This
    #   field exists only when the certificate type is `AMAZON_ISSUED`.
    #   @return [Array<Types::DomainValidation>]
    #
    # @!attribute [rw] serial
    #   The serial number of the certificate.
    #   @return [String]
    #
    # @!attribute [rw] subject
    #   The name of the entity that is associated with the public key
    #   contained in the certificate.
    #   @return [String]
    #
    # @!attribute [rw] issuer
    #   The name of the certificate authority that issued and signed the
    #   certificate.
    #   @return [String]
    #
    # @!attribute [rw] created_at
    #   The time at which the certificate was requested.
    #   @return [Time]
    #
    # @!attribute [rw] issued_at
    #   The time at which the certificate was issued. This value exists only
    #   when the certificate type is `AMAZON_ISSUED`.
    #   @return [Time]
    #
    # @!attribute [rw] imported_at
    #   The date and time when the certificate was imported. This value
    #   exists only when the certificate type is `IMPORTED`.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   The status of the certificate.
    #
    #   A certificate enters status PENDING\_VALIDATION upon being
    #   requested, unless it fails for any of the reasons given in the
    #   troubleshooting topic [Certificate request fails][1]. ACM makes
    #   repeated attempts to validate a certificate for 72 hours and then
    #   times out. If a certificate shows status FAILED or
    #   VALIDATION\_TIMED\_OUT, delete the request, correct the issue with
    #   [DNS validation][2] or [Email validation][3], and try again. If
    #   validation succeeds, the certificate enters status ISSUED.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html
    #   [3]: https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html
    #   @return [String]
    #
    # @!attribute [rw] revoked_at
    #   The time at which the certificate was revoked. This value exists
    #   only when the certificate status is `REVOKED`.
    #   @return [Time]
    #
    # @!attribute [rw] revocation_reason
    #   The reason the certificate was revoked. This value exists only when
    #   the certificate status is `REVOKED`.
    #   @return [String]
    #
    # @!attribute [rw] not_before
    #   The time before which the certificate is not valid.
    #   @return [Time]
    #
    # @!attribute [rw] not_after
    #   The time after which the certificate is not valid.
    #   @return [Time]
    #
    # @!attribute [rw] key_algorithm
    #   The algorithm that was used to generate the public-private key pair.
    #   @return [String]
    #
    # @!attribute [rw] signature_algorithm
    #   The algorithm that was used to sign the certificate.
    #   @return [String]
    #
    # @!attribute [rw] in_use_by
    #   A list of ARNs for the Amazon Web Services resources that are using
    #   the certificate. A certificate can be used by multiple Amazon Web
    #   Services resources.
    #   @return [Array<String>]
    #
    # @!attribute [rw] failure_reason
    #   The reason the certificate request failed. This value exists only
    #   when the certificate status is `FAILED`. For more information, see
    #   [Certificate Request Failed][1] in the *Certificate Manager User
    #   Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting.html#troubleshooting-failed
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The source of the certificate. For certificates provided by ACM,
    #   this value is `AMAZON_ISSUED`. For certificates that you imported
    #   with ImportCertificate, this value is `IMPORTED`. ACM does not
    #   provide [managed renewal][1] for imported certificates. For more
    #   information about the differences between certificates that you
    #   import and those that ACM provides, see [Importing Certificates][2]
    #   in the *Certificate Manager User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html
    #   @return [String]
    #
    # @!attribute [rw] renewal_summary
    #   Contains information about the status of ACM's [managed renewal][1]
    #   for the certificate. This field exists only when the certificate
    #   type is `AMAZON_ISSUED`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   @return [Types::RenewalSummary]
    #
    # @!attribute [rw] key_usages
    #   A list of Key Usage X.509 v3 extension objects. Each object is a
    #   string value that identifies the purpose of the public key contained
    #   in the certificate. Possible extension values include
    #   DIGITAL\_SIGNATURE, KEY\_ENCHIPHERMENT, NON\_REPUDIATION, and more.
    #   @return [Array<Types::KeyUsage>]
    #
    # @!attribute [rw] extended_key_usages
    #   Contains a list of Extended Key Usage X.509 v3 extension objects.
    #   Each object specifies a purpose for which the certificate public key
    #   can be used and consists of a name and an object identifier (OID).
    #   @return [Array<Types::ExtendedKeyUsage>]
    #
    # @!attribute [rw] certificate_authority_arn
    #   The Amazon Resource Name (ARN) of the private certificate authority
    #   (CA) that issued the certificate. This has the following format:
    #
    #   `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    #   @return [String]
    #
    # @!attribute [rw] renewal_eligibility
    #   Specifies whether the certificate is eligible for renewal. At this
    #   time, only exported private certificates can be renewed with the
    #   RenewCertificate command.
    #   @return [String]
    #
    # @!attribute [rw] options
    #   Contains the certificate options. Certificate transparency logging
    #   opt-out is no longer available. ACM records all public certificates
    #   other than Amazon N2 certificates in a certificate transparency log.
    #   @return [Types::CertificateOptions]
    #
    # @!attribute [rw] update_summary
    #   Contains information about the most recent update to the
    #   certificate. This field exists only when the certificate type is
    #   `AMAZON_ISSUED` and a certificate update has been requested.
    #   @return [Types::UpdateSummary]
    #
    # @!attribute [rw] certificate_key_pair_origin
    #   The origin of the certificate's key pair.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The ARN of the ACME endpoint used to issue the certificate.
    #   @return [String]
    #
    # @!attribute [rw] acme_account_id
    #   The ACME account identifier associated with the certificate.
    #   @return [String]
    #
    # @!attribute [rw] certificate_usage
    #   The Extended Key Usage profile of the certificate. This value exists
    #   only for Amazon N2 certificates. If `CertificateUsage` was omitted
    #   from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    #   @return [String]
    #
    # @!attribute [rw] root_hierarchy_type
    #   The root hierarchy from which the certificate was issued. This value
    #   exists only for Amazon N2 certificates, which have a `Type` of
    #   `AMAZON_ISSUED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateDetail AWS API Documentation
    #
    class CertificateDetail < Struct.new(
      :certificate_arn,
      :domain_name,
      :subject_alternative_names,
      :managed_by,
      :domain_validation_options,
      :serial,
      :subject,
      :issuer,
      :created_at,
      :issued_at,
      :imported_at,
      :status,
      :revoked_at,
      :revocation_reason,
      :not_before,
      :not_after,
      :key_algorithm,
      :signature_algorithm,
      :in_use_by,
      :failure_reason,
      :type,
      :renewal_summary,
      :key_usages,
      :extended_key_usages,
      :certificate_authority_arn,
      :renewal_eligibility,
      :options,
      :update_summary,
      :certificate_key_pair_origin,
      :acme_endpoint_arn,
      :acme_account_id,
      :certificate_usage,
      :root_hierarchy_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines a filter for searching certificates by ARN, X.509 attributes,
    # or ACM metadata.
    #
    # @note CertificateFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] certificate_arn
    #   Filter by certificate ARN.
    #   @return [String]
    #
    # @!attribute [rw] x509_attribute_filter
    #   Filter by X.509 certificate attributes.
    #   @return [Types::X509AttributeFilter]
    #
    # @!attribute [rw] acm_certificate_metadata_filter
    #   Filter by ACM certificate metadata.
    #   @return [Types::AcmCertificateMetadataFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateFilter AWS API Documentation
    #
    class CertificateFilter < Struct.new(
      :certificate_arn,
      :x509_attribute_filter,
      :acm_certificate_metadata_filter,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CertificateArn < CertificateFilter; end
      class X509AttributeFilter < CertificateFilter; end
      class AcmCertificateMetadataFilter < CertificateFilter; end
      class Unknown < CertificateFilter; end
    end

    # A filter statement used to search for certificates. Can contain AND,
    # OR, NOT logical operators or a single filter.
    #
    # @note CertificateFilterStatement is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] and
    #   A list of filter statements that must all be true.
    #   @return [Array<Types::CertificateFilterStatement>]
    #
    # @!attribute [rw] or
    #   A list of filter statements where at least one must be true.
    #   @return [Array<Types::CertificateFilterStatement>]
    #
    # @!attribute [rw] not
    #   A filter statement that must not be true.
    #   @return [Types::CertificateFilterStatement]
    #
    # @!attribute [rw] filter
    #   A single certificate filter.
    #   @return [Types::CertificateFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateFilterStatement AWS API Documentation
    #
    class CertificateFilterStatement < Struct.new(
      :and,
      :or,
      :not,
      :filter,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class And < CertificateFilterStatement; end
      class Or < CertificateFilterStatement; end
      class Not < CertificateFilterStatement; end
      class Filter < CertificateFilterStatement; end
      class Unknown < CertificateFilterStatement; end
    end

    # Contains metadata about a certificate. Currently supports ACM
    # certificate metadata.
    #
    # @note CertificateMetadata is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of CertificateMetadata corresponding to the set member.
    #
    # @!attribute [rw] acm_certificate_metadata
    #   Metadata for an ACM certificate.
    #   @return [Types::AcmCertificateMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateMetadata AWS API Documentation
    #
    class CertificateMetadata < Struct.new(
      :acm_certificate_metadata,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AcmCertificateMetadata < CertificateMetadata; end
      class Unknown < CertificateMetadata; end
    end

    # Structure that contains options for your certificate. You can use this
    # structure to change the domain validation method or specify whether to
    # export your certificate.
    #
    # ACM records all public certificates other than Amazon N2 certificates
    # in a certificate transparency log. For general information, see
    # [Certificate Transparency Logging][1].
    #
    # You can export public ACM certificates to use with Amazon Web Services
    # services as well as outside Amazon Web Services Cloud. For more
    # information, see [Certificate Manager exportable public
    # certificate][2].
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-concepts.html#concept-transparency
    # [2]: https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html
    #
    # @!attribute [rw] certificate_transparency_logging_preference
    #   This parameter has been deprecated. Certificate transparency logging
    #   opt-out is no longer available. ACM records all public certificates
    #   other than Amazon N2 certificates in a certificate transparency log.
    #   @return [String]
    #
    # @!attribute [rw] export
    #   You can opt in to allow the export of your certificates by
    #   specifying `ENABLED`. You cannot update the value of `Export` after
    #   the the certificate is created.
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   The domain validation method for the certificate. To migrate from
    #   email to DNS validation, specify `DNS`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateOptions AWS API Documentation
    #
    class CertificateOptions < Struct.new(
      :certificate_transparency_logging_preference,
      :export,
      :validation_method)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a certificate returned by the
    # SearchCertificates action. This structure includes the certificate
    # ARN, X.509 attributes, and ACM metadata.
    #
    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the certificate.
    #   @return [String]
    #
    # @!attribute [rw] x509_attributes
    #   X.509 certificate attributes such as subject, issuer, and validity
    #   period.
    #   @return [Types::X509Attributes]
    #
    # @!attribute [rw] certificate_metadata
    #   ACM-specific metadata about the certificate.
    #   @return [Types::CertificateMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateSearchResult AWS API Documentation
    #
    class CertificateSearchResult < Struct.new(
      :certificate_arn,
      :x509_attributes,
      :certificate_metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # This structure is returned in the response object of ListCertificates
    # action.
    #
    # @!attribute [rw] certificate_arn
    #   Amazon Resource Name (ARN) of the certificate. This is of the form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   Fully qualified domain name (FQDN), such as www.example.com or
    #   example.com, for the certificate.
    #   @return [String]
    #
    # @!attribute [rw] subject_alternative_name_summaries
    #   One or more domain names (subject alternative names) included in the
    #   certificate. This list contains the domain names that are bound to
    #   the public key that is contained in the certificate. The subject
    #   alternative names include the canonical domain name (CN) of the
    #   certificate and additional domain names that can be used to connect
    #   to the website.
    #
    #   When called by [ListCertificates][1], this parameter will only
    #   return the first 100 subject alternative names included in the
    #   certificate. To display the full list of subject alternative names,
    #   use [DescribeCertificate][2].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/APIReference/API_ListCertificates.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/APIReference/API_DescribeCertificate.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] has_additional_subject_alternative_names
    #   When called by [ListCertificates][1], indicates whether the full
    #   list of subject alternative names has been included in the response.
    #   If false, the response includes all of the subject alternative names
    #   included in the certificate. If true, the response only includes the
    #   first 100 subject alternative names included in the certificate. To
    #   display the full list of subject alternative names, use
    #   [DescribeCertificate][2].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/APIReference/API_ListCertificates.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/APIReference/API_DescribeCertificate.html
    #   @return [Boolean]
    #
    # @!attribute [rw] status
    #   The status of the certificate.
    #
    #   A certificate enters status PENDING\_VALIDATION upon being
    #   requested, unless it fails for any of the reasons given in the
    #   troubleshooting topic [Certificate request fails][1]. ACM makes
    #   repeated attempts to validate a certificate for 72 hours and then
    #   times out. If a certificate shows status FAILED or
    #   VALIDATION\_TIMED\_OUT, delete the request, correct the issue with
    #   [DNS validation][2] or [Email validation][3], and try again. If
    #   validation succeeds, the certificate enters status ISSUED.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/troubleshooting-failed.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/dns-validation.html
    #   [3]: https://docs.aws.amazon.com/acm/latest/userguide/email-validation.html
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The source of the certificate. For certificates provided by ACM,
    #   this value is `AMAZON_ISSUED`. For certificates that you imported
    #   with ImportCertificate, this value is `IMPORTED`. ACM does not
    #   provide [managed renewal][1] for imported certificates. For more
    #   information about the differences between certificates that you
    #   import and those that ACM provides, see [Importing Certificates][2]
    #   in the *Certificate Manager User Guide*.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html
    #   @return [String]
    #
    # @!attribute [rw] key_algorithm
    #   The algorithm that was used to generate the public-private key pair.
    #   @return [String]
    #
    # @!attribute [rw] key_usages
    #   A list of Key Usage X.509 v3 extension objects. Each object is a
    #   string value that identifies the purpose of the public key contained
    #   in the certificate. Possible extension values include
    #   DIGITAL\_SIGNATURE, KEY\_ENCHIPHERMENT, NON\_REPUDIATION, and more.
    #   @return [Array<String>]
    #
    # @!attribute [rw] extended_key_usages
    #   Contains a list of Extended Key Usage X.509 v3 extension objects.
    #   Each object specifies a purpose for which the certificate public key
    #   can be used and consists of a name and an object identifier (OID).
    #   @return [Array<String>]
    #
    # @!attribute [rw] export_option
    #   Indicates if export is enabled for the certificate.
    #   @return [String]
    #
    # @!attribute [rw] in_use
    #   Indicates whether the certificate is currently in use by any Amazon
    #   Web Services resources.
    #   @return [Boolean]
    #
    # @!attribute [rw] exported
    #   Indicates whether the certificate has been exported.
    #   @return [Boolean]
    #
    # @!attribute [rw] renewal_eligibility
    #   Specifies whether the certificate is eligible for renewal. At this
    #   time, only exported private certificates can be renewed with the
    #   RenewCertificate command.
    #   @return [String]
    #
    # @!attribute [rw] not_before
    #   The time before which the certificate is not valid.
    #   @return [Time]
    #
    # @!attribute [rw] not_after
    #   The time after which the certificate is not valid.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   The time at which the certificate was requested.
    #   @return [Time]
    #
    # @!attribute [rw] issued_at
    #   The time at which the certificate was issued. This value exists only
    #   when the certificate type is `AMAZON_ISSUED`.
    #   @return [Time]
    #
    # @!attribute [rw] imported_at
    #   The date and time when the certificate was imported. This value
    #   exists only when the certificate type is `IMPORTED`.
    #   @return [Time]
    #
    # @!attribute [rw] revoked_at
    #   The time at which the certificate was revoked. This value exists
    #   only when the certificate status is `REVOKED`.
    #   @return [Time]
    #
    # @!attribute [rw] managed_by
    #   Identifies the Amazon Web Services service that manages the
    #   certificate issued by ACM.
    #   @return [String]
    #
    # @!attribute [rw] certificate_key_pair_origin
    #   The origin of the certificate's key pair.
    #   @return [String]
    #
    # @!attribute [rw] certificate_usage
    #   The Extended Key Usage profile of the certificate. This value exists
    #   only for Amazon N2 certificates. If `CertificateUsage` was omitted
    #   from the request, this value is `CLIENT_AND_SERVER_AUTH`.
    #   @return [String]
    #
    # @!attribute [rw] root_hierarchy_type
    #   The root hierarchy from which the certificate was issued. This value
    #   exists only for Amazon N2 certificates, which have a `Type` of
    #   `AMAZON_ISSUED`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CertificateSummary AWS API Documentation
    #
    class CertificateSummary < Struct.new(
      :certificate_arn,
      :domain_name,
      :subject_alternative_name_summaries,
      :has_additional_subject_alternative_names,
      :status,
      :type,
      :key_algorithm,
      :key_usages,
      :extended_key_usages,
      :export_option,
      :in_use,
      :exported,
      :renewal_eligibility,
      :not_before,
      :not_after,
      :created_at,
      :issued_at,
      :imported_at,
      :revoked_at,
      :managed_by,
      :certificate_key_pair_origin,
      :certificate_usage,
      :root_hierarchy_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters certificates by common name.
    #
    # @!attribute [rw] value
    #   The value to match against.
    #   @return [String]
    #
    # @!attribute [rw] comparison_operator
    #   The comparison operator to use.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CommonNameFilter AWS API Documentation
    #
    class CommonNameFilter < Struct.new(
      :value,
      :comparison_operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # You are trying to update a resource or configuration that is already
    # being created or updated. Wait for the previous operation to finish
    # and try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ConflictException AWS API Documentation
    #
    class ConflictException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] idempotency_token
    #   A unique, case-sensitive identifier to ensure idempotency of the
    #   request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] domain_name
    #   The domain name to validate.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_options
    #   The prevalidation options for the domain.
    #   @return [Types::PrevalidationOptions]
    #
    # @!attribute [rw] tags
    #   One or more tags to associate with the domain validation.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeDomainValidationRequest AWS API Documentation
    #
    class CreateAcmeDomainValidationRequest < Struct.new(
      :idempotency_token,
      :acme_endpoint_arn,
      :domain_name,
      :prevalidation_options,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the created domain validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeDomainValidationResponse AWS API Documentation
    #
    class CreateAcmeDomainValidationResponse < Struct.new(
      :acme_domain_validation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] idempotency_token
    #   A unique, case-sensitive identifier to ensure idempotency of the
    #   request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] authorization_behavior
    #   The authorization behavior for the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] contact
    #   Specifies whether ACME clients must provide contact information
    #   during account registration.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority
    #   The type of certificate authority to use for issuing certificates
    #   through this ACME endpoint.
    #   @return [Types::CertificateAuthority]
    #
    # @!attribute [rw] tags
    #   One or more tags to associate with the ACME endpoint.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] certificate_tags
    #   Tags to apply to certificates issued through this ACME endpoint.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeEndpointRequest AWS API Documentation
    #
    class CreateAcmeEndpointRequest < Struct.new(
      :idempotency_token,
      :authorization_behavior,
      :contact,
      :certificate_authority,
      :tags,
      :certificate_tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the created ACME endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeEndpointResponse AWS API Documentation
    #
    class CreateAcmeEndpointResponse < Struct.new(
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] idempotency_token
    #   A unique, case-sensitive identifier to ensure idempotency of the
    #   request.
    #
    #   **A suitable default value is auto-generated.** You should normally
    #   not need to pass this option.
    #   @return [String]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] role_arn
    #   The Amazon Resource Name (ARN) of the IAM role to associate with the
    #   external account binding.
    #   @return [String]
    #
    # @!attribute [rw] expiration
    #   The expiration configuration for the external account binding.
    #   @return [Types::Expiration]
    #
    # @!attribute [rw] tags
    #   One or more tags to associate with the external account binding.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeExternalAccountBindingRequest AWS API Documentation
    #
    class CreateAcmeExternalAccountBindingRequest < Struct.new(
      :idempotency_token,
      :acme_endpoint_arn,
      :role_arn,
      :expiration,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] external_account_binding
    #   The created external account binding.
    #   @return [Types::AcmeExternalAccountBinding]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CreateAcmeExternalAccountBindingResponse AWS API Documentation
    #
    class CreateAcmeExternalAccountBindingResponse < Struct.new(
      :external_account_binding)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines the X.500 relative distinguished name (RDN).
    #
    # @!attribute [rw] object_identifier
    #   Specifies the object identifier (OID) of the attribute type of the
    #   relative distinguished name (RDN).
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Specifies the attribute value of relative distinguished name (RDN).
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/CustomAttribute AWS API Documentation
    #
    class CustomAttribute < Struct.new(
      :object_identifier,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the ACME domain validation to
    #   delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteAcmeDomainValidationRequest AWS API Documentation
    #
    class DeleteAcmeDomainValidationRequest < Struct.new(
      :acme_domain_validation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteAcmeEndpointRequest AWS API Documentation
    #
    class DeleteAcmeEndpointRequest < Struct.new(
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding
    #   to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteAcmeExternalAccountBindingRequest AWS API Documentation
    #
    class DeleteAcmeExternalAccountBindingRequest < Struct.new(
      :acme_external_account_binding_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the ACM certificate to be deleted.
    #   This must be of the form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteCertificateRequest AWS API Documentation
    #
    class DeleteCertificateRequest < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_authority_arn
    #   The ARN of the certificate authority to delete.
    #   @return [String]
    #
    # @!attribute [rw] permanent_deletion_time_in_days
    #   How many days the deleted certificate authority can be restored, 7
    #   to 30. If you omit it, AWS Private Certificate Authority (AWS
    #   Private CA) applies its default; see DeleteCertificateAuthority in
    #   the AWS Private CA API Reference.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteMemberCertificateAuthorityInput AWS API Documentation
    #
    class DeleteMemberCertificateAuthorityInput < Struct.new(
      :certificate_authority_arn,
      :permanent_deletion_time_in_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteMemberCertificateAuthorityOutput AWS API Documentation
    #
    class DeleteMemberCertificateAuthorityOutput < Aws::EmptyStructure; end

    # @!attribute [rw] certificate_arn
    #   The ARN of the certificate to delete.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteMemberCertificateInput AWS API Documentation
    #
    class DeleteMemberCertificateInput < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DeleteMemberCertificateOutput AWS API Documentation
    #
    class DeleteMemberCertificateOutput < Aws::EmptyStructure; end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] account_url
    #   The URL of the ACME account.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeAccountRequest AWS API Documentation
    #
    class DescribeAcmeAccountRequest < Struct.new(
      :acme_endpoint_arn,
      :account_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_account
    #   The ACME account details.
    #   @return [Types::AcmeAccount]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeAccountResponse AWS API Documentation
    #
    class DescribeAcmeAccountResponse < Struct.new(
      :acme_account)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the ACME domain validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeDomainValidationRequest AWS API Documentation
    #
    class DescribeAcmeDomainValidationRequest < Struct.new(
      :acme_domain_validation_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validation
    #   The ACME domain validation details.
    #   @return [Types::AcmeDomainValidation]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeDomainValidationResponse AWS API Documentation
    #
    class DescribeAcmeDomainValidationResponse < Struct.new(
      :acme_domain_validation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeEndpointRequest AWS API Documentation
    #
    class DescribeAcmeEndpointRequest < Struct.new(
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoint
    #   The ACME endpoint details.
    #   @return [Types::AcmeEndpoint]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeEndpointResponse AWS API Documentation
    #
    class DescribeAcmeEndpointResponse < Struct.new(
      :acme_endpoint)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeExternalAccountBindingRequest AWS API Documentation
    #
    class DescribeAcmeExternalAccountBindingRequest < Struct.new(
      :acme_external_account_binding_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] external_account_binding
    #   The external account binding details.
    #   @return [Types::AcmeExternalAccountBinding]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeAcmeExternalAccountBindingResponse AWS API Documentation
    #
    class DescribeAcmeExternalAccountBindingResponse < Struct.new(
      :external_account_binding)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the ACM certificate. The ARN must
    #   have the following form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeCertificateRequest AWS API Documentation
    #
    class DescribeCertificateRequest < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate
    #   Metadata about an ACM certificate.
    #   @return [Types::CertificateDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DescribeCertificateResponse AWS API Documentation
    #
    class DescribeCertificateResponse < Struct.new(
      :certificate)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains X.500 distinguished name information.
    #
    # @!attribute [rw] common_name
    #   The common name (CN) attribute.
    #   @return [String]
    #
    # @!attribute [rw] domain_components
    #   The domain component attributes.
    #   @return [Array<String>]
    #
    # @!attribute [rw] country
    #   The country (C) attribute.
    #   @return [String]
    #
    # @!attribute [rw] custom_attributes
    #   A list of custom attributes in the distinguished name. Each custom
    #   attribute contains an object identifier (OID) and its corresponding
    #   value.
    #   @return [Array<Types::CustomAttribute>]
    #
    # @!attribute [rw] distinguished_name_qualifier
    #   The distinguished name qualifier attribute.
    #   @return [String]
    #
    # @!attribute [rw] generation_qualifier
    #   The generation qualifier attribute.
    #   @return [String]
    #
    # @!attribute [rw] given_name
    #   The given name attribute.
    #   @return [String]
    #
    # @!attribute [rw] initials
    #   The initials attribute.
    #   @return [String]
    #
    # @!attribute [rw] locality
    #   The locality (L) attribute.
    #   @return [String]
    #
    # @!attribute [rw] organization
    #   The organization (O) attribute.
    #   @return [String]
    #
    # @!attribute [rw] organizational_unit
    #   The organizational unit (OU) attribute.
    #   @return [String]
    #
    # @!attribute [rw] pseudonym
    #   The pseudonym attribute.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   The serial number attribute.
    #   @return [String]
    #
    # @!attribute [rw] state
    #   The state or province (ST) attribute.
    #   @return [String]
    #
    # @!attribute [rw] surname
    #   The surname attribute.
    #   @return [String]
    #
    # @!attribute [rw] title
    #   The title attribute.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DistinguishedName AWS API Documentation
    #
    class DistinguishedName < Struct.new(
      :common_name,
      :domain_components,
      :country,
      :custom_attributes,
      :distinguished_name_qualifier,
      :generation_qualifier,
      :given_name,
      :initials,
      :locality,
      :organization,
      :organizational_unit,
      :pseudonym,
      :serial_number,
      :state,
      :surname,
      :title)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters certificates by DNS name.
    #
    # @!attribute [rw] value
    #   The DNS name value to match against.
    #   @return [String]
    #
    # @!attribute [rw] comparison_operator
    #   The comparison operator to use.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DnsNameFilter AWS API Documentation
    #
    class DnsNameFilter < Struct.new(
      :value,
      :comparison_operator)
      SENSITIVE = []
      include Aws::Structure
    end

    # DNS prevalidation details including the resource record for
    # validation.
    #
    # @!attribute [rw] domain_scope
    #   The scope of domains covered by this prevalidation.
    #   @return [Types::DomainScope]
    #
    # @!attribute [rw] hosted_zone_id
    #   The Route 53 hosted zone ID for DNS validation.
    #   @return [String]
    #
    # @!attribute [rw] resource_record
    #   The DNS resource record to create for domain validation.
    #   @return [Types::ResourceRecord]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DnsPrevalidationDetails AWS API Documentation
    #
    class DnsPrevalidationDetails < Struct.new(
      :domain_scope,
      :hosted_zone_id,
      :resource_record)
      SENSITIVE = []
      include Aws::Structure
    end

    # DNS prevalidation options for domain validation.
    #
    # @!attribute [rw] domain_scope
    #   The scope of domains covered by this prevalidation.
    #   @return [Types::DomainScope]
    #
    # @!attribute [rw] hosted_zone_id
    #   The Route 53 hosted zone ID for DNS validation.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DnsPrevalidationOptions AWS API Documentation
    #
    class DnsPrevalidationOptions < Struct.new(
      :domain_scope,
      :hosted_zone_id)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the CNAME record that you must add to your DNS configuration
    # to validate domain ownership using DNS validation.
    #
    # @!attribute [rw] resource_record
    #   The CNAME record that ACM creates for DNS validation. Add this
    #   record to your DNS configuration to prove that you own or control
    #   the domain.
    #   @return [Types::ResourceRecord]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DnsValidationChallenge AWS API Documentation
    #
    class DnsValidationChallenge < Struct.new(
      :resource_record)
      SENSITIVE = []
      include Aws::Structure
    end

    # A domain name and how to match it.
    #
    # * EQUALS matches the name exactly.
    # * IN\_DOMAIN matches the name and every name under it, at label
    #   boundaries. For example, example.com matches www.example.com but not
    #   notexample.com.
    # * CONTAINS matches every name that contains the value anywhere. For
    #   example, example matches www.example.com and notexample.org.
    #
    # An asterisk is always matched literally. For example, *.example.com
    # does not match www.example.com.
    #
    # @!attribute [rw] value
    #   The domain name, 1 to 253 characters. For CONTAINS, part of a name,
    #   3 to 253 characters: letters, digits, hyphens, and dots, optionally
    #   after a leading `*.`.
    #   @return [String]
    #
    # @!attribute [rw] match
    #   How to match the domain name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainPredicate AWS API Documentation
    #
    class DomainPredicate < Struct.new(
      :value,
      :match)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies the scope of domain validation.
    #
    # @!attribute [rw] exact_domain
    #   Whether validation applies to the exact domain.
    #   @return [String]
    #
    # @!attribute [rw] subdomains
    #   Whether validation applies to subdomains.
    #   @return [String]
    #
    # @!attribute [rw] wildcards
    #   Whether validation applies to wildcard domains.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainScope AWS API Documentation
    #
    class DomainScope < Struct.new(
      :exact_domain,
      :subdomains,
      :wildcards)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about the validation of each domain name in the
    # certificate.
    #
    # @!attribute [rw] domain_name
    #   A fully qualified domain name (FQDN) in the certificate. For
    #   example, `www.example.com` or `example.com`.
    #   @return [String]
    #
    # @!attribute [rw] validation_emails
    #   A list of email addresses that ACM used to send domain validation
    #   emails.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation_domain
    #   The domain name that ACM used to send domain validation emails.
    #   @return [String]
    #
    # @!attribute [rw] validation_status
    #   The validation status of the domain name. This can be one of the
    #   following values:
    #
    #   * `PENDING_VALIDATION`
    #
    #   * ``SUCCESS
    #
    #   * ``FAILED
    #   @return [String]
    #
    # @!attribute [rw] resource_record
    #   Contains the CNAME record that you add to your DNS database for
    #   domain validation. For more information, see [Use DNS to Validate
    #   Domain Ownership][1].
    #
    #   <note markdown="1"> The CNAME information that you need does not include the name of
    #   your domain. If you include your domain name in the DNS database
    #   CNAME record, validation fails. For example, if the name is
    #   `_a79865eb4cd1a6ab990a45779b4e0b96.yourdomain.com`, only
    #   `_a79865eb4cd1a6ab990a45779b4e0b96` must be used.
    #
    #    </note>
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html
    #   @return [Types::ResourceRecord]
    #
    # @!attribute [rw] http_redirect
    #   Contains information for HTTP-based domain validation of
    #   certificates requested through Amazon CloudFront and issued by ACM.
    #   This field exists only when the certificate type is `AMAZON_ISSUED`
    #   and the validation method is `HTTP`.
    #   @return [Types::HttpRedirect]
    #
    # @!attribute [rw] validation_method
    #   Specifies the domain validation method.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainValidation AWS API Documentation
    #
    class DomainValidation < Struct.new(
      :domain_name,
      :validation_emails,
      :validation_domain,
      :validation_status,
      :resource_record,
      :http_redirect,
      :validation_method)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about a domain validation method migration,
    # including the previous validation method and the target validation
    # method.
    #
    # @!attribute [rw] from
    #   The validation method that the certificate was using before the
    #   update.
    #   @return [String]
    #
    # @!attribute [rw] to
    #   The target validation method for the update.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainValidationMethodUpdateSummary AWS API Documentation
    #
    class DomainValidationMethodUpdateSummary < Struct.new(
      :from,
      :to)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information about the domain names that you want ACM to use
    # to send you emails that enable you to validate domain ownership.
    #
    # @!attribute [rw] domain_name
    #   A fully qualified domain name (FQDN) in the certificate request.
    #   @return [String]
    #
    # @!attribute [rw] validation_domain
    #   The domain name that you want ACM to use to send you validation
    #   emails. This domain name is the suffix of the email addresses that
    #   you want ACM to use. This must be the same as the `DomainName` value
    #   or a superdomain of the `DomainName` value. For example, if you
    #   request a certificate for `testing.example.com`, you can specify
    #   `example.com` for this value. In that case, ACM sends domain
    #   validation emails to the following five addresses:
    #
    #   * admin@example.com
    #
    #   * administrator@example.com
    #
    #   * hostmaster@example.com
    #
    #   * postmaster@example.com
    #
    #   * webmaster@example.com
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainValidationOption AWS API Documentation
    #
    class DomainValidationOption < Struct.new(
      :domain_name,
      :validation_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains per-domain validation information for a certificate. This
    # structure is returned as a member of the
    # ListCertificateDomainValidations response.
    #
    # @!attribute [rw] domain_name
    #   The fully qualified domain name (FQDN) in the certificate for which
    #   this validation summary applies.
    #   @return [String]
    #
    # @!attribute [rw] active_validation_configuration
    #   The validation configuration currently in effect for this domain.
    #   This reflects the validation method that ACM is currently using to
    #   validate domain ownership (for example, email or DNS).
    #   @return [Types::ValidationConfiguration]
    #
    # @!attribute [rw] requested_validation_configuration
    #   The validation configuration for a pending validation method
    #   migration. This field is present only when a migration is in
    #   progress (for example, from email to DNS validation). It contains
    #   the target validation method, the current validation status, and the
    #   validation challenge details (such as the CNAME record to add to
    #   your DNS configuration).
    #   @return [Types::ValidationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/DomainValidationSummary AWS API Documentation
    #
    class DomainValidationSummary < Struct.new(
      :domain_name,
      :active_validation_configuration,
      :requested_validation_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains the email addresses used for email-based domain validation.
    #
    # @!attribute [rw] validation_emails
    #   A list of email addresses that ACM uses to send domain validation
    #   emails.
    #   @return [Array<String>]
    #
    # @!attribute [rw] validation_domain
    #   The domain name that ACM uses to send validation emails.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/EmailValidationChallenge AWS API Documentation
    #
    class EmailValidationChallenge < Struct.new(
      :validation_emails,
      :validation_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies an expiration configuration.
    #
    # @!attribute [rw] value
    #   The numeric value of the expiration.
    #   @return [Integer]
    #
    # @!attribute [rw] type
    #   The time unit for the expiration value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/Expiration AWS API Documentation
    #
    class Expiration < Struct.new(
      :value,
      :type)
      SENSITIVE = []
      include Aws::Structure
    end

    # Object containing expiration events options associated with an Amazon
    # Web Services account.
    #
    # @!attribute [rw] days_before_expiry
    #   Specifies the number of days prior to certificate expiration when
    #   ACM starts generating `EventBridge` events. ACM sends one event per
    #   day per certificate until the certificate expires. By default,
    #   accounts receive events starting 45 days before certificate
    #   expiration.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ExpiryEventsConfiguration AWS API Documentation
    #
    class ExpiryEventsConfiguration < Struct.new(
      :days_before_expiry)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   An Amazon Resource Name (ARN) of the issued certificate. This must
    #   be of the form:
    #
    #   `arn:aws:acm:region:account:certificate/12345678-1234-1234-1234-123456789012`
    #   @return [String]
    #
    # @!attribute [rw] passphrase
    #   Passphrase to associate with the encrypted exported private key.
    #
    #   <note markdown="1"> When creating your passphrase, you can use any ASCII character
    #   except #, $, or %.
    #
    #    </note>
    #
    #   If you want to later decrypt the private key, you must have the
    #   passphrase. You can use the following OpenSSL command to decrypt a
    #   private key. After entering the command, you are prompted for the
    #   passphrase.
    #
    #   `openssl rsa -in encrypted_key.pem -out decrypted_key.pem`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ExportCertificateRequest AWS API Documentation
    #
    class ExportCertificateRequest < Struct.new(
      :certificate_arn,
      :passphrase)
      SENSITIVE = [:passphrase]
      include Aws::Structure
    end

    # @!attribute [rw] certificate
    #   The base64 PEM-encoded certificate.
    #   @return [String]
    #
    # @!attribute [rw] certificate_chain
    #   The base64 PEM-encoded certificate chain. This does not include the
    #   certificate that you are exporting.
    #   @return [String]
    #
    # @!attribute [rw] private_key
    #   The encrypted private key associated with the public key in the
    #   certificate. The key is output in PKCS #8 format and is base64
    #   PEM-encoded.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ExportCertificateResponse AWS API Documentation
    #
    class ExportCertificateResponse < Struct.new(
      :certificate,
      :certificate_chain,
      :private_key)
      SENSITIVE = [:private_key]
      include Aws::Structure
    end

    # The Extended Key Usage X.509 v3 extension defines one or more purposes
    # for which the public key can be used. This is in addition to or in
    # place of the basic purposes specified by the Key Usage extension.
    #
    # @!attribute [rw] name
    #   The name of an Extended Key Usage value.
    #   @return [String]
    #
    # @!attribute [rw] oid
    #   An object identifier (OID) for the extension value. OIDs are strings
    #   of numbers separated by periods. The following OIDs are defined in
    #   RFC 3280 and RFC 5280.
    #
    #   * `1.3.6.1.5.5.7.3.1 (TLS_WEB_SERVER_AUTHENTICATION)`
    #
    #   * `1.3.6.1.5.5.7.3.2 (TLS_WEB_CLIENT_AUTHENTICATION)`
    #
    #   * `1.3.6.1.5.5.7.3.3 (CODE_SIGNING)`
    #
    #   * `1.3.6.1.5.5.7.3.4 (EMAIL_PROTECTION)`
    #
    #   * `1.3.6.1.5.5.7.3.8 (TIME_STAMPING)`
    #
    #   * `1.3.6.1.5.5.7.3.9 (OCSP_SIGNING)`
    #
    #   * `1.3.6.1.5.5.7.3.5 (IPSEC_END_SYSTEM)`
    #
    #   * `1.3.6.1.5.5.7.3.6 (IPSEC_TUNNEL)`
    #
    #   * `1.3.6.1.5.5.7.3.7 (IPSEC_USER)`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ExtendedKeyUsage AWS API Documentation
    #
    class ExtendedKeyUsage < Struct.new(
      :name,
      :oid)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about a failure.
    #
    # @!attribute [rw] reason
    #   The reason for the failure.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   A message describing the failure.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/FailureDetails AWS API Documentation
    #
    class FailureDetails < Struct.new(
      :reason,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # This structure can be used in the ListCertificates action to filter
    # the output of the certificate list.
    #
    # @!attribute [rw] extended_key_usage
    #   Specify one or more ExtendedKeyUsage extension values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] key_usage
    #   Specify one or more KeyUsage extension values.
    #   @return [Array<String>]
    #
    # @!attribute [rw] key_types
    #   Specify one or more algorithms that can be used to generate key
    #   pairs.
    #
    #   Default filtering returns only `RSA_1024` and `RSA_2048`
    #   certificates that have at least one domain. To return other
    #   certificate types, provide the desired type signatures in a
    #   comma-separated list. For example, `"keyTypes":
    #   ["RSA_2048","RSA_4096"]` returns both `RSA_2048` and `RSA_4096`
    #   certificates.
    #   @return [Array<String>]
    #
    # @!attribute [rw] export_option
    #   Specify `ENABLED` or `DISABLED` to identify certificates that can be
    #   exported.
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   Identifies the Amazon Web Services service that manages the
    #   certificate issued by ACM.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/Filters AWS API Documentation
    #
    class Filters < Struct.new(
      :extended_key_usage,
      :key_usage,
      :key_types,
      :export_option,
      :managed_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # Counts of a certificate's open findings by severity.
    #
    # @!attribute [rw] critical
    #   Open findings of critical severity.
    #   @return [Integer]
    #
    # @!attribute [rw] high
    #   Open findings of high severity.
    #   @return [Integer]
    #
    # @!attribute [rw] medium
    #   Open findings of medium severity.
    #   @return [Integer]
    #
    # @!attribute [rw] low
    #   Open findings of low severity.
    #   @return [Integer]
    #
    # @!attribute [rw] informational
    #   Open findings of informational severity.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/FindingCounts AWS API Documentation
    #
    class FindingCounts < Struct.new(
      :critical,
      :high,
      :medium,
      :low,
      :informational)
      SENSITIVE = []
      include Aws::Structure
    end

    # What a rule evaluated. Exactly one member is set. Members can be
    # added; clients must accept members they do not know.
    #
    # @note FindingScope is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of FindingScope corresponding to the set member.
    #
    # @!attribute [rw] series
    #   The ACM certificate ARN, account, and Region of the series the rule
    #   evaluated. A series is the set of certificates that one ACM
    #   certificate holds across renewals and reimports.
    #   @return [Types::SeriesFindingContext]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/FindingScope AWS API Documentation
    #
    class FindingScope < Struct.new(
      :series,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Series < FindingScope; end
      class Unknown < FindingScope; end
    end

    # Describes an ASN.1 X.400 `GeneralName` as defined in [RFC 5280][1].
    # Only one of the following naming options should be provided.
    #
    #
    #
    # [1]: https://datatracker.ietf.org/doc/html/rfc5280
    #
    # @note GeneralName is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of GeneralName corresponding to the set member.
    #
    # @!attribute [rw] directory_name
    #   Contains information about the certificate subject. The `Subject`
    #   field in the certificate identifies the entity that owns or controls
    #   the public key in the certificate. The entity can be a user,
    #   computer, device, or service. The `Subject` must contain an X.500
    #   distinguished name (DN). A DN is a sequence of relative
    #   distinguished names (RDNs). The RDNs are separated by commas in the
    #   certificate.
    #   @return [Types::DistinguishedName]
    #
    # @!attribute [rw] dns_name
    #   Represents `GeneralName` as a DNS name.
    #   @return [String]
    #
    # @!attribute [rw] ip_address
    #   Represents `GeneralName` as an IPv4 or IPv6 address.
    #   @return [String]
    #
    # @!attribute [rw] other_name
    #   Represents `GeneralName` using an `OtherName` object.
    #   @return [Types::OtherName]
    #
    # @!attribute [rw] registered_id
    #   Represents `GeneralName` as an object identifier (OID).
    #   @return [String]
    #
    # @!attribute [rw] rfc_822_name
    #   Represents `GeneralName` as an [RFC 822][1] email address.
    #
    #
    #
    #   [1]: https://datatracker.ietf.org/doc/html/rfc822
    #   @return [String]
    #
    # @!attribute [rw] uniform_resource_identifier
    #   Represents `GeneralName` as a URI.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GeneralName AWS API Documentation
    #
    class GeneralName < Struct.new(
      :directory_name,
      :dns_name,
      :ip_address,
      :other_name,
      :registered_id,
      :rfc_822_name,
      :uniform_resource_identifier,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DirectoryName < GeneralName; end
      class DnsName < GeneralName; end
      class IpAddress < GeneralName; end
      class OtherName < GeneralName; end
      class RegisteredId < GeneralName; end
      class Rfc822Name < GeneralName; end
      class UniformResourceIdentifier < GeneralName; end
      class Unknown < GeneralName; end
    end

    # @!attribute [rw] expiry_events
    #   Expiration events configuration options associated with the Amazon
    #   Web Services account.
    #   @return [Types::ExpiryEventsConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetAccountConfigurationResponse AWS API Documentation
    #
    class GetAccountConfigurationResponse < Struct.new(
      :expiry_events)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetAcmeExternalAccountBindingCredentialsRequest AWS API Documentation
    #
    class GetAcmeExternalAccountBindingCredentialsRequest < Struct.new(
      :acme_external_account_binding_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] key_id
    #   The key identifier for the external account binding credentials.
    #   @return [String]
    #
    # @!attribute [rw] mac_key
    #   The MAC key for the external account binding credentials.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetAcmeExternalAccountBindingCredentialsResponse AWS API Documentation
    #
    class GetAcmeExternalAccountBindingCredentialsResponse < Struct.new(
      :key_id,
      :mac_key)
      SENSITIVE = [:mac_key]
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains a certificate ARN in the following format:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetCertificateRequest AWS API Documentation
    #
    class GetCertificateRequest < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate
    #   The ACM-issued certificate corresponding to the ARN specified as
    #   input.
    #   @return [String]
    #
    # @!attribute [rw] certificate_chain
    #   Certificates forming the requested certificate's chain of trust.
    #   The chain consists of the certificate of the issuing CA and the
    #   intermediate certificates of any other subordinate CAs.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetCertificateResponse AWS API Documentation
    #
    class GetCertificateResponse < Struct.new(
      :certificate,
      :certificate_chain)
      SENSITIVE = []
      include Aws::Structure
    end

    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetInventoryConfigurationInput AWS API Documentation
    #
    class GetInventoryConfigurationInput < Aws::EmptyStructure; end

    # @!attribute [rw] configuration
    #   The organization's inventory configuration.
    #   @return [Types::InventoryConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetInventoryConfigurationOutput AWS API Documentation
    #
    class GetInventoryConfigurationOutput < Struct.new(
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] requested_aggregates
    #   The aggregates to return, 0 to 25 entries. CertificateCount is
    #   always returned and needs no entry, so an empty list returns
    #   CertificateCount with an empty Aggregates list. Each aggregate can
    #   appear at most once. A repeated aggregate, or an aggregate the
    #   service does not support, returns ValidationException.
    #   @return [Array<Types::InventoryAggregateRequest>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetInventoryInsightsInput AWS API Documentation
    #
    class GetInventoryInsightsInput < Struct.new(
      :requested_aggregates)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_count
    #   The number of certificates in the organization's inventory.
    #   @return [Integer]
    #
    # @!attribute [rw] updated_at
    #   When CertificateCount was last recomputed, in UTC. Absent when the
    #   organization's counts have not been computed yet.
    #   @return [Time]
    #
    # @!attribute [rw] aggregates
    #   One result for each requested aggregate, in request order.
    #   @return [Array<Types::InventoryAggregateResult>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/GetInventoryInsightsOutput AWS API Documentation
    #
    class GetInventoryInsightsOutput < Struct.new(
      :certificate_count,
      :updated_at,
      :aggregates)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains information for HTTP-based domain validation of certificates
    # requested through Amazon CloudFront and issued by ACM. This field
    # exists only when the certificate type is `AMAZON_ISSUED` and the
    # validation method is `HTTP`.
    #
    # @!attribute [rw] redirect_from
    #   The URL including the domain to be validated. The certificate
    #   authority sends `GET` requests here during validation.
    #   @return [String]
    #
    # @!attribute [rw] redirect_to
    #   The URL hosting the validation token. `RedirectFrom` must return
    #   this content or redirect here.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/HttpRedirect AWS API Documentation
    #
    class HttpRedirect < Struct.new(
      :redirect_from,
      :redirect_to)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The [Amazon Resource Name (ARN)][1] of an imported certificate to
    #   replace. To import a new certificate, omit this field.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @!attribute [rw] certificate
    #   The certificate to import.
    #   @return [String]
    #
    # @!attribute [rw] private_key
    #   The private key that matches the public key in the certificate.
    #   @return [String]
    #
    # @!attribute [rw] certificate_chain
    #   The PEM encoded certificate chain.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   One or more resource tags to associate with the imported
    #   certificate.
    #
    #   Note: You cannot apply tags when reimporting a certificate.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ImportCertificateRequest AWS API Documentation
    #
    class ImportCertificateRequest < Struct.new(
      :certificate_arn,
      :certificate,
      :private_key,
      :certificate_chain,
      :tags)
      SENSITIVE = [:private_key]
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The [Amazon Resource Name (ARN)][1] of the imported certificate.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ImportCertificateResponse AWS API Documentation
    #
    class ImportCertificateResponse < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request processing has failed because of an unknown error,
    # exception, or failure.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InternalServerException AWS API Documentation
    #
    class InternalServerException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # One or more of request parameters specified is not valid.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidArgsException AWS API Documentation
    #
    class InvalidArgsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The requested Amazon Resource Name (ARN) does not refer to an existing
    # resource.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidArnException AWS API Documentation
    #
    class InvalidArnException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # One or more values in the DomainValidationOption structure is
    # incorrect.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidDomainValidationOptionsException AWS API Documentation
    #
    class InvalidDomainValidationOptionsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # An input parameter was invalid.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidParameterException AWS API Documentation
    #
    class InvalidParameterException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Processing has reached an invalid state.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidStateException AWS API Documentation
    #
    class InvalidStateException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # One or both of the values that make up the key-value pair is not
    # valid. For example, you cannot specify a tag value that begins with
    # `aws:`.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InvalidTagException AWS API Documentation
    #
    class InvalidTagException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # A group in an aggregate result. For EXPIRY\_WINDOW, Value is absent,
    # and MinDays and MaxDays bound the window. The expired group has
    # MaxDays -1 and no MinDays. The 91 or more group has MinDays 91 and no
    # MaxDays. For ranked aggregates, MinDays and MaxDays are absent.
    #
    # @!attribute [rw] value
    #   The group key for a ranked aggregate:
    #
    #   * ISSUANCE\_TYPE: the IssuanceType value.
    #   * REGION: the Region code.
    #   * IN\_USE: "true" or "false".
    #   * KEY\_ALGORITHM: the InventoryKeyAlgorithm value.
    #   * HIGHEST\_FINDING\_SEVERITY: the CertificateHealthSeverity value.
    #
    #   Absent for EXPIRY\_WINDOW. Clients must accept values they do not
    #   know. 1 to 256 characters.
    #   @return [String]
    #
    # @!attribute [rw] count
    #   The number of certificates in the group.
    #   @return [Integer]
    #
    # @!attribute [rw] min_days
    #   Inclusive lower bound, in whole days remaining. Absent on the
    #   expired EXPIRY\_WINDOW group, which has MaxDays -1.
    #   @return [Integer]
    #
    # @!attribute [rw] max_days
    #   Inclusive upper bound, in whole days remaining. On the expired
    #   EXPIRY\_WINDOW group, it is -1. This means the certificate had
    #   already expired: its NotAfter is before the result's UpdatedAt.
    #   That group has no MinDays. -1 is the only negative value. Absent on
    #   the 91 or more group.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryAggregateGroup AWS API Documentation
    #
    class InventoryAggregateGroup < Struct.new(
      :value,
      :count,
      :min_days,
      :max_days)
      SENSITIVE = []
      include Aws::Structure
    end

    # Selects one aggregate and carries its options. Only
    # HighestFindingSeverity takes options. Each member returns the
    # InventoryAggregateResult with the matching Aggregate:
    #
    # * ExpiryWindow: EXPIRY\_WINDOW
    # * IssuanceType: ISSUANCE\_TYPE
    # * Region: REGION
    # * InUse: IN\_USE
    # * KeyAlgorithm: KEY\_ALGORITHM
    # * HighestFindingSeverity: HIGHEST\_FINDING\_SEVERITY
    #
    # @note InventoryAggregateRequest is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] expiry_window
    #   Requests expiry-window groups.
    #   @return [Types::InventoryExpiryWindowOptions]
    #
    # @!attribute [rw] issuance_type
    #   Requests issuance-type groups.
    #   @return [Types::InventoryIssuanceTypeOptions]
    #
    # @!attribute [rw] region
    #   Requests Region groups.
    #   @return [Types::InventoryRegionOptions]
    #
    # @!attribute [rw] in_use
    #   Requests usage-presence groups.
    #   @return [Types::InventoryInUseOptions]
    #
    # @!attribute [rw] key_algorithm
    #   Requests key-algorithm groups.
    #   @return [Types::InventoryKeyAlgorithmOptions]
    #
    # @!attribute [rw] highest_finding_severity
    #   Requests groups by the highest severity among each certificate's
    #   open findings. Certificates whose findings have not been evaluated
    #   are counted in a NOT\_EVALUATED group, so the groups sum to
    #   CertificateCount.
    #   @return [Types::InventoryHighestFindingSeverityOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryAggregateRequest AWS API Documentation
    #
    class InventoryAggregateRequest < Struct.new(
      :expiry_window,
      :issuance_type,
      :region,
      :in_use,
      :key_algorithm,
      :highest_finding_severity,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class ExpiryWindow < InventoryAggregateRequest; end
      class IssuanceType < InventoryAggregateRequest; end
      class Region < InventoryAggregateRequest; end
      class InUse < InventoryAggregateRequest; end
      class KeyAlgorithm < InventoryAggregateRequest; end
      class HighestFindingSeverity < InventoryAggregateRequest; end
      class Unknown < InventoryAggregateRequest; end
    end

    # One requested aggregate and its groups.
    #
    # EXPIRY\_WINDOW always returns its six fixed groups, including groups
    # with a count of 0. They are ordered from expired to 91 or more days.
    #
    # ISSUANCE\_TYPE, REGION, IN\_USE, KEY\_ALGORITHM, and
    # HIGHEST\_FINDING\_SEVERITY are ranked aggregates. A ranked aggregate
    # omits groups with a count of 0. It orders groups by Count, descending,
    # and then by Value, ascending. It returns at most 100 groups, and
    # OtherCount carries the remainder.
    #
    # @!attribute [rw] aggregate
    #   The aggregate this result reports.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   COMPLETE results include Groups; FAILED results omit them.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   When this aggregate's counts were last recomputed, in UTC.
    #   EXPIRY\_WINDOW measures days remaining from this time. Absent when
    #   Status is FAILED, or when the organization's counts have not been
    #   computed yet.
    #   @return [Time]
    #
    # @!attribute [rw] groups
    #   Present only when Status is COMPLETE. Can be empty for a ranked
    #   aggregate.
    #   @return [Array<Types::InventoryAggregateGroup>]
    #
    # @!attribute [rw] other_count
    #   The total count of certificates in ranked groups beyond the 100
    #   returned. Absent when every group was returned.
    #   @return [Integer]
    #
    # @!attribute [rw] certificate_type_groups
    #   The severity groups of each certificate type. Present only on a
    #   COMPLETE HIGHEST\_FINDING\_SEVERITY result requested with GroupBy
    #   CERTIFICATE\_TYPE. Groups still holds the severity groups of all
    #   certificate types. A certificate type with no certificates is
    #   omitted. The rest are ordered alphabetically by CertificateType
    #   value.
    #   @return [Array<Types::InventoryCertificateTypeGroup>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryAggregateResult AWS API Documentation
    #
    class InventoryAggregateResult < Struct.new(
      :aggregate,
      :status,
      :updated_at,
      :groups,
      :other_count,
      :certificate_type_groups)
      SENSITIVE = []
      include Aws::Structure
    end

    # One certificate observed in the organization's accounts. This is a
    # record of what was observed, not an AWS resource.
    #
    # @!attribute [rw] identifier
    #   The certificate's identifier in the inventory.
    #   @return [String]
    #
    # @!attribute [rw] material_type
    #   The kind of certificate.
    #   @return [String]
    #
    # @!attribute [rw] validity
    #   When the certificate is valid.
    #   @return [Types::ValidityWindow]
    #
    # @!attribute [rw] identity
    #   Who or what the certificate identifies.
    #   @return [Types::InventoryCertificateIdentity]
    #
    # @!attribute [rw] usage_count
    #   How many places the certificate was observed in use, counted when
    #   the certificate was last collected. It can lag the TotalCount of
    #   ListInventoryUsages. It can also differ from InUseByCount in a
    #   related ACM certificate's metadata. InUseByCount is the length of
    #   the InUseBy list in ACM when the inventory last read it, not what
    #   the inventory observed.
    #   @return [Integer]
    #
    # @!attribute [rw] finding_counts
    #   Counts of open findings by severity. Absent until findings have been
    #   evaluated for this certificate.
    #   @return [Types::FindingCounts]
    #
    # @!attribute [rw] x509_details
    #   Details of an X.509 certificate. Present when MaterialType is
    #   X509\_CERTIFICATE.
    #   @return [Types::InventoryX509Details]
    #
    # @!attribute [rw] highest_finding_severity
    #   The certificate's health. CRITICAL to INFORMATIONAL is the highest
    #   severity among the open findings of the series in which the
    #   certificate is a current certificate. HEALTHY means rules apply and
    #   none has an open finding. NOT\_APPLICABLE means no rule applies to
    #   the certificate. NOT\_EVALUATED means its findings have not been
    #   evaluated yet. SearchInventory returns it for every certificate.
    #   @return [String]
    #
    # @!attribute [rw] related_resource_count
    #   How many related resources the certificate has. These are the ACM
    #   certificates, AWS Private Certificate Authority (AWS Private CA)
    #   certificates, and AWS Private CA certificate authorities that
    #   ListInventoryRelatedResources lists for it. It is a whole number, 0
    #   or more, with no upper bound. 0 means the certificate has none. It
    #   is counted each time the inventory updates the certificate, so it
    #   can lag the TotalCount of ListInventoryRelatedResources until the
    #   next update. Absent when it has not been counted for this
    #   certificate.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryCertificate AWS API Documentation
    #
    class InventoryCertificate < Struct.new(
      :identifier,
      :material_type,
      :validity,
      :identity,
      :usage_count,
      :finding_counts,
      :x509_details,
      :highest_finding_severity,
      :related_resource_count)
      SENSITIVE = []
      include Aws::Structure
    end

    # Who or what a certificate identifies.
    #
    # @!attribute [rw] subject
    #   The subject distinguished name. Absent for a certificate without a
    #   subject.
    #   @return [String]
    #
    # @!attribute [rw] identifiers
    #   The names the certificate identifies, such as its DNS subject
    #   alternative names. Holds at most the first 100 names.
    #   HasAdditionalIdentifiers says whether there are more. For every
    #   name, see SubjectAlternativeNames in the certificate's X509Details.
    #   @return [Array<String>]
    #
    # @!attribute [rw] has_additional_identifiers
    #   Whether the certificate has more identifiers than are returned in
    #   Identifiers. If true, only the first 100 are returned. If false,
    #   Identifiers holds them all.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryCertificateIdentity AWS API Documentation
    #
    class InventoryCertificateIdentity < Struct.new(
      :subject,
      :identifiers,
      :has_additional_identifiers)
      SENSITIVE = []
      include Aws::Structure
    end

    # The HIGHEST\_FINDING\_SEVERITY groups of one certificate type. They
    # are ranked like the aggregate's own groups. Groups with a count of 0
    # are omitted, and the rest are ordered by Count, descending, and then
    # by Value, ascending. The NOT\_EVALUATED group counts this type's
    # certificates whose findings have not been evaluated yet. This is
    # CertificateCount minus the type's evaluated groups, so the groups sum
    # to CertificateCount.
    #
    # @!attribute [rw] certificate_type
    #   The certificate type these groups count.
    #   @return [String]
    #
    # @!attribute [rw] certificate_count
    #   The number of certificates of this type in the organization's
    #   inventory, evaluated or not. It comes from the same precomputed
    #   counts as GetInventoryInsightsOutput.CertificateCount.
    #   @return [Integer]
    #
    # @!attribute [rw] groups
    #   The severity groups of this certificate type, with the
    #   CertificateHealthSeverity value as each group's Value.
    #   @return [Array<Types::InventoryAggregateGroup>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryCertificateTypeGroup AWS API Documentation
    #
    class InventoryCertificateTypeGroup < Struct.new(
      :certificate_type,
      :certificate_count,
      :groups)
      SENSITIVE = []
      include Aws::Structure
    end

    # The organization's inventory configuration.
    #
    # @!attribute [rw] regional_scope
    #   The Regions collected from.
    #   @return [Types::RegionalScope]
    #
    # @!attribute [rw] account_scope
    #   The accounts collected from.
    #   @return [Types::AccountScope]
    #
    # @!attribute [rw] data_retention_days
    #   How many days inventory data is kept.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   Whether collection is on. After a DISABLED request while the
    #   organization has an ACM plan, Status stays ENABLED until the plan
    #   ends at the end of the billing period.
    #   @return [String]
    #
    # @!attribute [rw] provisioning_status
    #   How far setup of the current configuration has progressed in the
    #   organization's accounts.
    #   @return [String]
    #
    # @!attribute [rw] provisioning_status_reason
    #   Why setup failed. Present only when ProvisioningStatus is FAILED.
    #   @return [Types::ProvisioningStatusReason]
    #
    # @!attribute [rw] home_region
    #   The home Region: the Region where the configuration is managed. It
    #   is the Region of the first PutInventoryConfiguration call.
    #   @return [String]
    #
    # @!attribute [rw] lifecycle_management
    #   The state of Certificate actions for organizations. Certificate
    #   actions are the operations that act on certificates and certificate
    #   authorities in the organization's member accounts, such as
    #   RenewMemberCertificate. Status is DISABLED until certificate actions
    #   are first turned on.
    #   @return [Types::LifecycleManagementConfiguration]
    #
    # @!attribute [rw] expiry_notification
    #   Certificate expiry notifications as stored. Until they are
    #   configured, Enabled is false, LeadTimeDays is 7, and Frequency is
    #   ONCE.
    #   @return [Types::InventoryExpiryNotification]
    #
    # @!attribute [rw] last_delivery_status
    #   The latest verification or delivery outcome for ExpiryNotification.
    #   Absent while inventory Status is DISABLED or notifications are off.
    #   @return [Types::InventoryNotificationDeliveryStatus]
    #
    # @!attribute [rw] inventory_tier_configuration
    #   The organization's ACM plan. Present while the organization has a
    #   plan or one is being applied, and while a scheduled change is
    #   pending. Absent when the organization has no plan. Only
    #   GetInventoryConfiguration returns it. PutInventoryConfiguration
    #   never does.
    #   @return [Types::InventoryTierConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryConfiguration AWS API Documentation
    #
    class InventoryConfiguration < Struct.new(
      :regional_scope,
      :account_scope,
      :data_retention_days,
      :status,
      :provisioning_status,
      :provisioning_status_reason,
      :home_region,
      :lifecycle_management,
      :expiry_notification,
      :last_delivery_status,
      :inventory_tier_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Certificate expiry notifications for the organization. A notification
    # is sent at the chosen Frequency for each certificate that is not
    # expired or revoked and whose NotAfter is within LeadTimeDays.
    #
    # With Enabled true, the topic must be a standard (non-FIFO) Amazon SNS
    # topic in the management account and the home Region. It must also be
    # in the partition of the endpoint you call. PutInventoryConfiguration
    # checks only the ARN. Each save with Enabled true verifies the topic
    # again after the call returns. Nothing is delivered until
    # LastDeliveryStatus is VERIFIED.
    #
    # Notifications are sent only while inventory Status is ENABLED. The
    # setting is returned as saved.
    #
    # @!attribute [rw] enabled
    #   Whether notifications are sent. Defaults to false. When true,
    #   Channel and TopicArn are required.
    #   @return [Boolean]
    #
    # @!attribute [rw] channel
    #   Where notifications are delivered. Set together with TopicArn.
    #   @return [String]
    #
    # @!attribute [rw] topic_arn
    #   The Amazon SNS topic to publish to. Set together with Channel.
    #   @return [String]
    #
    # @!attribute [rw] lead_time_days
    #   Days before NotAfter that notifications start: 7, 30, 60, or 90.
    #   Defaults to 7.
    #   @return [Integer]
    #
    # @!attribute [rw] frequency
    #   How often a notification is sent for a certificate within
    #   LeadTimeDays. Defaults to ONCE.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryExpiryNotification AWS API Documentation
    #
    class InventoryExpiryNotification < Struct.new(
      :enabled,
      :channel,
      :topic_arn,
      :lead_time_days,
      :frequency)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for the EXPIRY\_WINDOW aggregate. This aggregate has no
    # options.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryExpiryWindowOptions AWS API Documentation
    #
    class InventoryExpiryWindowOptions < Aws::EmptyStructure; end

    # One condition on a certificate. Set exactly one member.
    #
    # @note InventoryFilterPredicate is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] identifier
    #   Matches one certificate by its identifier. Used alone, it looks up a
    #   single certificate.
    #   @return [String]
    #
    # @!attribute [rw] material_type
    #   Matches the certificate's material type.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   Matches certificates with a related resource in this account. An
    #   account outside the organization matches nothing. When you combine
    #   it with Region, the account and the Region can come from different
    #   related resources.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   Matches certificates with a related resource in this Region. When
    #   you combine it with AccountId, the account and the Region can come
    #   from different related resources.
    #   @return [String]
    #
    # @!attribute [rw] issuance_type
    #   Matches the certificate's X509Details.IssuanceType, not the
    #   issuance type of a related resource.
    #   @return [String]
    #
    # @!attribute [rw] key_algorithm
    #   Matches the certificate's key algorithm.
    #   @return [String]
    #
    # @!attribute [rw] usage_status
    #   IN\_USE matches certificates observed in use; NOT\_IN\_USE matches
    #   certificates with no observed usages.
    #   @return [String]
    #
    # @!attribute [rw] issuer
    #   Matches the certificate's X509Details.Issuer distinguished name
    #   exactly, including case. It does not match a certificate authority
    #   ARN. To match part of the name, use IssuerWords.
    #   @return [String]
    #
    # @!attribute [rw] domain
    #   Matches the certificate's DNS subject alternative names and subject
    #   common name, without regard to case.
    #   @return [Types::DomainPredicate]
    #
    # @!attribute [rw] not_after
    #   Matches certificates whose NotAfter falls in the range.
    #   @return [Types::InventoryTimeRange]
    #
    # @!attribute [rw] related_resource_type
    #   Matches certificates with a related resource of this type. Usage
    #   targets, such as load balancers, are not related resources.
    #   @return [String]
    #
    # @!attribute [rw] highest_finding_severity
    #   Matches the certificate's HighestFindingSeverity. NOT\_EVALUATED
    #   matches exactly the certificates whose findings have not been
    #   evaluated yet.
    #   @return [String]
    #
    # @!attribute [rw] acm_certificate_arn
    #   Matches certificates by the ARN of a related ACM certificate. It can
    #   match the certificate the ACM certificate holds now, or every
    #   certificate it has held. The ARN is compared exactly, case included,
    #   as ACM reports it.
    #   @return [Types::AcmCertificateArnPredicate]
    #
    # @!attribute [rw] pca_certificate_arn
    #   Matches the certificate that AWS Private Certificate Authority (AWS
    #   Private CA) issued with this certificate ARN. The ARN is compared
    #   exactly, case included, as AWS Private CA reports it.
    #   @return [String]
    #
    # @!attribute [rw] pca_certificate_authority_arn
    #   Matches certificates by the ARN of a related AWS Private CA
    #   certificate authority. It can match the certificates the certificate
    #   authority issued, or its own certificate. The ARN is compared
    #   exactly, case included, as AWS Private CA reports it.
    #   @return [Types::PrivateCaCertificateAuthorityArnPredicate]
    #
    # @!attribute [rw] issuer_words
    #   Matches certificates whose X509Details.Issuer distinguished name
    #   contains every word of the value. Words can be in any order, and
    #   case does not matter.
    #
    #   Words are split the same way the inventory splits the issuer name:
    #   at spaces and at punctuation, such as commas, equals signs, and
    #   hyphens. Letters joined by a period, a colon, or an apostrophe stay
    #   one word, such as example.com, x:y, or l'exemple. Each Chinese,
    #   Japanese, or Korean (CJK) ideograph is a separate word.
    #
    #   Each word must match a whole word of the name. For example, amazon
    #   rsa and O=Amazon both match CN=Amazon RSA 2048 M03,O=Amazon,C=US,
    #   but amaz does not.
    #
    #   The value must hold at least one letter or digit, and at most 64
    #   words. The IssuerWords values of one filter can hold at most 512
    #   words in total. Some characters, such as emoji, symbols, and
    #   ideographs, each count as one word toward these limits. IssuerWords
    #   does not match a certificate authority ARN.
    #   @return [String]
    #
    # @!attribute [rw] signature_algorithm
    #   Matches the certificate's X509Details.SignatureAlgorithm, such as
    #   SHA256WITHRSA. The value is a free string, not a closed list. It is
    #   compared in uppercase as a whole value, so sha256WithRSA matches
    #   SHA256WITHRSA, but SHA256 matches nothing. Leading and trailing
    #   whitespace is ignored. A certificate with no recorded signature
    #   algorithm matches no value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryFilterPredicate AWS API Documentation
    #
    class InventoryFilterPredicate < Struct.new(
      :identifier,
      :material_type,
      :account_id,
      :region,
      :issuance_type,
      :key_algorithm,
      :usage_status,
      :issuer,
      :domain,
      :not_after,
      :related_resource_type,
      :highest_finding_severity,
      :acm_certificate_arn,
      :pca_certificate_arn,
      :pca_certificate_authority_arn,
      :issuer_words,
      :signature_algorithm,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Identifier < InventoryFilterPredicate; end
      class MaterialType < InventoryFilterPredicate; end
      class AccountId < InventoryFilterPredicate; end
      class Region < InventoryFilterPredicate; end
      class IssuanceType < InventoryFilterPredicate; end
      class KeyAlgorithm < InventoryFilterPredicate; end
      class UsageStatus < InventoryFilterPredicate; end
      class Issuer < InventoryFilterPredicate; end
      class Domain < InventoryFilterPredicate; end
      class NotAfter < InventoryFilterPredicate; end
      class RelatedResourceType < InventoryFilterPredicate; end
      class HighestFindingSeverity < InventoryFilterPredicate; end
      class AcmCertificateArn < InventoryFilterPredicate; end
      class PcaCertificateArn < InventoryFilterPredicate; end
      class PcaCertificateAuthorityArn < InventoryFilterPredicate; end
      class IssuerWords < InventoryFilterPredicate; end
      class SignatureAlgorithm < InventoryFilterPredicate; end
      class Unknown < InventoryFilterPredicate; end
    end

    # A filter: one predicate, or And, Or, or Not over other statements. Set
    # exactly one member. An And or Or list holds 1 to 15 statements.
    # Statements nest at most 3 levels deep, and a filter holds at most 20
    # predicates in total. The request's Filter is level 1. Each statement
    # inside an And, Or, or Not is one level deeper. For example, an And of
    # Not statements that each hold a predicate is 3 levels deep.
    #
    # @note InventoryFilterStatement is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] and
    #   Matches certificates that match every statement.
    #   @return [Array<Types::InventoryFilterStatement>]
    #
    # @!attribute [rw] or
    #   Matches certificates that match at least one statement.
    #   @return [Array<Types::InventoryFilterStatement>]
    #
    # @!attribute [rw] not
    #   Matches certificates that do not match the statement.
    #   @return [Types::InventoryFilterStatement]
    #
    # @!attribute [rw] filter
    #   Matches certificates that match the predicate.
    #   @return [Types::InventoryFilterPredicate]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryFilterStatement AWS API Documentation
    #
    class InventoryFilterStatement < Struct.new(
      :and,
      :or,
      :not,
      :filter,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class And < InventoryFilterStatement; end
      class Or < InventoryFilterStatement; end
      class Not < InventoryFilterStatement; end
      class Filter < InventoryFilterStatement; end
      class Unknown < InventoryFilterStatement; end
    end

    # One open finding: a problem a rule found in what it evaluated. Only
    # open findings are returned, so a finding has no status.
    #
    # @!attribute [rw] finding_id
    #   Identifies the finding. It stays the same for the same rule and the
    #   same evaluated subject, across evaluations and pages. Use it to
    #   recognize a finding that is returned again. It is opaque: do not
    #   parse it or build one.
    #   @return [String]
    #
    # @!attribute [rw] certificate_identifier
    #   The identifier of the certificate whose findings were requested.
    #   @return [String]
    #
    # @!attribute [rw] rule_id
    #   The rule that produced the finding.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   How severe the finding is.
    #   @return [String]
    #
    # @!attribute [rw] scope
    #   What the rule evaluated.
    #   @return [Types::FindingScope]
    #
    # @!attribute [rw] reason
    #   Why the rule fired, for a rule with more than one cause.
    #   FindingReason lists which rules return which reasons. Absent for a
    #   rule with one cause.
    #   @return [String]
    #
    # @!attribute [rw] expected
    #   What the rule requires, up to 1,024 characters. Absent when the rule
    #   does not describe it.
    #   @return [String]
    #
    # @!attribute [rw] actual
    #   What the rule found, up to 1,024 characters. Absent when the rule
    #   does not describe it.
    #   @return [String]
    #
    # @!attribute [rw] remediation
    #   How to resolve the finding, up to 1,024 characters. Absent when the
    #   rule does not describe it.
    #   @return [String]
    #
    # @!attribute [rw] evaluated_at
    #   When the finding was opened or its content last changed, to the
    #   second. A change in severity counts as a change in content.
    #   Evaluating an unchanged finding again does not change this time.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryFinding AWS API Documentation
    #
    class InventoryFinding < Struct.new(
      :finding_id,
      :certificate_identifier,
      :rule_id,
      :severity,
      :scope,
      :reason,
      :expected,
      :actual,
      :remediation,
      :evaluated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for the HIGHEST\_FINDING\_SEVERITY aggregate.
    #
    # @!attribute [rw] group_by
    #   Adds a second breakdown to the result. CERTIFICATE\_TYPE returns the
    #   severity groups of each certificate type, in CertificateTypeGroups.
    #   These come from the same precomputed counts as Groups. The result is
    #   FAILED until the organization's per-type counts have first been
    #   computed. If you omit it, the result has only the severity groups.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryHighestFindingSeverityOptions AWS API Documentation
    #
    class InventoryHighestFindingSeverityOptions < Struct.new(
      :group_by)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for the IN\_USE aggregate. This aggregate has no options.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryInUseOptions AWS API Documentation
    #
    class InventoryInUseOptions < Aws::EmptyStructure; end

    # Options for the ISSUANCE\_TYPE aggregate. This aggregate has no
    # options.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryIssuanceTypeOptions AWS API Documentation
    #
    class InventoryIssuanceTypeOptions < Aws::EmptyStructure; end

    # Options for the KEY\_ALGORITHM aggregate. This aggregate has no
    # options.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryKeyAlgorithmOptions AWS API Documentation
    #
    class InventoryKeyAlgorithmOptions < Aws::EmptyStructure; end

    # The latest verification or delivery outcome for the configured topic.
    #
    # @!attribute [rw] status
    #   The latest outcome.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   When Status last changed. Can be absent while PENDING\_VERIFICATION.
    #   @return [Time]
    #
    # @!attribute [rw] message
    #   Why verification or delivery failed. Present only for
    #   VERIFICATION\_FAILED and DELIVERY\_FAILED.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryNotificationDeliveryStatus AWS API Documentation
    #
    class InventoryNotificationDeliveryStatus < Struct.new(
      :status,
      :updated_at,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Options for the REGION aggregate. This aggregate has no options.
    #
    # @api private
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryRegionOptions AWS API Documentation
    #
    class InventoryRegionOptions < Aws::EmptyStructure; end

    # An AWS Certificate Manager or AWS Private Certificate Authority (AWS
    # Private CA) resource that a certificate maps to.
    #
    # @!attribute [rw] resource_type
    #   The type of the resource.
    #   @return [String]
    #
    # @!attribute [rw] resource_arn
    #   The resource's ARN.
    #   @return [String]
    #
    # @!attribute [rw] issuance_type
    #   How AWS Certificate Manager holds the certificate. Present only for
    #   ACM\_CERTIFICATE.
    #   @return [String]
    #
    # @!attribute [rw] association_status
    #   Whether the ACM certificate still holds this certificate. Present
    #   only for ACM\_CERTIFICATE.
    #   @return [String]
    #
    # @!attribute [rw] metadata
    #   What AWS Certificate Manager (ACM) or AWS Private Certificate
    #   Authority (AWS Private CA) reported for the resource named by
    #   ResourceArn, when the inventory last read it. The metadata's
    #   UpdatedAt says when.
    #
    #   It describes that resource, not necessarily this certificate. After
    #   a renewal or reimport (AssociationStatus REPLACED), an ACM
    #   certificate's metadata describes the certificate it holds now.
    #
    #   It is a stored copy, not a live read, and can be as old as the
    #   inventory's last read of the resource. Before you act on it, read
    #   ACM or AWS Private CA in the owning account. Absent when the
    #   inventory holds no read of the resource. Always absent for
    #   PCA\_CERTIFICATE.
    #   @return [Types::InventoryRelatedResourceMetadata]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryRelatedResource AWS API Documentation
    #
    class InventoryRelatedResource < Struct.new(
      :resource_type,
      :resource_arn,
      :issuance_type,
      :association_status,
      :metadata)
      SENSITIVE = []
      include Aws::Structure
    end

    # Metadata for a related resource. Exactly one member is set. The
    # service sets the member that matches the resource's ResourceType:
    #
    # * AcmCertificate for ACM\_CERTIFICATE.
    # * PcaCertificateAuthority for PCA\_CERTIFICATE\_AUTHORITY.
    #
    # Members can be added; clients must accept members they do not know.
    #
    # @note InventoryRelatedResourceMetadata is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of InventoryRelatedResourceMetadata corresponding to the set member.
    #
    # @!attribute [rw] acm_certificate
    #   Metadata of an ACM\_CERTIFICATE, from ACM DescribeCertificate.
    #   @return [Types::AcmMetadataCertificate]
    #
    # @!attribute [rw] pca_certificate_authority
    #   Metadata of a PCA\_CERTIFICATE\_AUTHORITY, from AWS Private
    #   Certificate Authority (AWS Private CA) DescribeCertificateAuthority.
    #   @return [Types::PrivateCaMetadataCertificateAuthority]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryRelatedResourceMetadata AWS API Documentation
    #
    class InventoryRelatedResourceMetadata < Struct.new(
      :acm_certificate,
      :pca_certificate_authority,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class AcmCertificate < InventoryRelatedResourceMetadata; end
      class PcaCertificateAuthority < InventoryRelatedResourceMetadata; end
      class Unknown < InventoryRelatedResourceMetadata; end
    end

    # The organization's ACM plan, whether it is in effect yet, and any
    # scheduled change to it.
    #
    # @!attribute [rw] tier
    #   The plan in effect, or, while Status is PENDING, the plan being
    #   applied.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   PENDING while a requested plan is not yet in effect, usually for a
    #   few seconds after PutInventoryConfiguration. ACTIVE after the plan
    #   takes effect. A scheduled downgrade or end of the plan shows as
    #   ACTIVE with a ScheduledChange.
    #   @return [String]
    #
    # @!attribute [rw] scheduled_change
    #   A change that is scheduled but not yet in effect: a move to a lower
    #   plan, or the end of the plan. Absent when no change is scheduled.
    #   @return [Types::InventoryTierScheduledChange]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryTierConfiguration AWS API Documentation
    #
    class InventoryTierConfiguration < Struct.new(
      :tier,
      :status,
      :scheduled_change)
      SENSITIVE = []
      include Aws::Structure
    end

    # A scheduled change to the ACM plan: a move to a lower plan, or the end
    # of the plan. A move to a higher plan takes effect immediately, so it
    # is never scheduled.
    #
    # @!attribute [rw] tier
    #   The lower plan that takes effect. Absent when the plan ends with no
    #   plan to follow.
    #   @return [String]
    #
    # @!attribute [rw] effective_at
    #   When the change takes effect.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryTierScheduledChange AWS API Documentation
    #
    class InventoryTierScheduledChange < Struct.new(
      :tier,
      :effective_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # A time range that includes After and excludes Before. Set at least one
    # of them.
    #
    # @!attribute [rw] after
    #   The start of the range, included.
    #   @return [Time]
    #
    # @!attribute [rw] before
    #   The end of the range, excluded. Must be later than After.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryTimeRange AWS API Documentation
    #
    class InventoryTimeRange < Struct.new(
      :after,
      :before)
      SENSITIVE = []
      include Aws::Structure
    end

    # One place where a certificate was observed in use. This is a record of
    # what was observed, not an AWS resource.
    #
    # @!attribute [rw] certificate_identifier
    #   The identifier of the certificate in use.
    #   @return [String]
    #
    # @!attribute [rw] target
    #   Where the certificate is used.
    #   @return [Types::UsageTarget]
    #
    # @!attribute [rw] last_observed_at
    #   When the certificate was last observed at the target, to the second.
    #   @return [Time]
    #
    # @!attribute [rw] account_id
    #   The account that holds the target. Absent when it is not known.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region of the target. Absent for a global resource, such as an
    #   Amazon CloudFront distribution, and when it is not known.
    #   @return [String]
    #
    # @!attribute [rw] agent_reported
    #   Detail about a usage that a provider reported. Absent for a usage
    #   that AWS Certificate Manager (ACM) reports.
    #   @return [Types::AgentUsageDetail]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryUsage AWS API Documentation
    #
    class InventoryUsage < Struct.new(
      :certificate_identifier,
      :target,
      :last_observed_at,
      :account_id,
      :region,
      :agent_reported)
      SENSITIVE = []
      include Aws::Structure
    end

    # Details of an X.509 certificate.
    #
    # @!attribute [rw] issuer
    #   The issuer distinguished name, exactly as in the certificate.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   The serial number. Its format is not guaranteed: compare it, but do
    #   not parse it. Its format can differ from the format ACM or AWS
    #   Private CA reports for the same certificate.
    #   @return [String]
    #
    # @!attribute [rw] not_before
    #   The start of the validity period.
    #   @return [Time]
    #
    # @!attribute [rw] not_after
    #   The end of the validity period.
    #   @return [Time]
    #
    # @!attribute [rw] subject_alternative_names
    #   The subject alternative names.
    #   @return [Array<String>]
    #
    # @!attribute [rw] key_algorithm
    #   The algorithm of the certificate's public key.
    #   @return [String]
    #
    # @!attribute [rw] issuance_type
    #   How the certificate was issued or brought into AWS.
    #   @return [String]
    #
    # @!attribute [rw] signature_algorithm
    #   The algorithm the issuer used to sign the certificate, as read from
    #   the certificate, such as SHA256WITHRSA or SHA384WITHECDSA. The
    #   values are not a closed list. Certificates from any issuer can use
    #   any signature algorithm, and new algorithms are added over time.
    #   Absent when the algorithm was not recorded.
    #   @return [String]
    #
    # @!attribute [rw] key_size_bits
    #   The size of the public key in bits.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/InventoryX509Details AWS API Documentation
    #
    class InventoryX509Details < Struct.new(
      :issuer,
      :serial_number,
      :not_before,
      :not_after,
      :subject_alternative_names,
      :key_algorithm,
      :issuance_type,
      :signature_algorithm,
      :key_size_bits)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Key Usage X.509 v3 extension defines the purpose of the public key
    # contained in the certificate.
    #
    # @!attribute [rw] name
    #   A string value that contains a Key Usage extension name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/KeyUsage AWS API Documentation
    #
    class KeyUsage < Struct.new(
      :name)
      SENSITIVE = []
      include Aws::Structure
    end

    # Turns Certificate actions for organizations on or off. Certificate
    # actions are the operations that act on certificates and certificate
    # authorities in the organization's member accounts. To turn them on,
    # inventory Status must be ENABLED. Turning them on starts setting up
    # the access the service needs in every member account. Setup requires
    # AWS Organizations trusted access; if it is off, setup fails and
    # LifecycleManagement.ProvisioningStatus is FAILED.
    #
    # @!attribute [rw] status
    #   ENABLED turns Certificate actions for organizations on. DISABLED
    #   turns them off.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/LifecycleManagement AWS API Documentation
    #
    class LifecycleManagement < Struct.new(
      :status)
      SENSITIVE = []
      include Aws::Structure
    end

    # Whether Certificate actions for organizations are on, and how far
    # their setup has progressed. Certificate actions are the operations
    # that act on certificates and certificate authorities in the
    # organization's member accounts, such as RenewMemberCertificate.
    #
    # @!attribute [rw] status
    #   Whether Certificate actions for organizations are on. Certificate
    #   actions are the operations that act on certificates and certificate
    #   authorities in the organization's member accounts, such as
    #   RenewMemberCertificate. DISABLED until they are first turned on.
    #   @return [String]
    #
    # @!attribute [rw] provisioning_status
    #   How far setup of Certificate actions for organizations has
    #   progressed in the organization's member accounts.
    #   @return [String]
    #
    # @!attribute [rw] provisioning_status_reason
    #   Why setup failed. Present only when ProvisioningStatus is FAILED.
    #   @return [Types::ProvisioningStatusReason]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/LifecycleManagementConfiguration AWS API Documentation
    #
    class LifecycleManagementConfiguration < Struct.new(
      :status,
      :provisioning_status,
      :provisioning_status_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # An ACM quota has been exceeded.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/LimitExceededException AWS API Documentation
    #
    class LimitExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeAccountsRequest AWS API Documentation
    #
    class ListAcmeAccountsRequest < Struct.new(
      :next_token,
      :max_results,
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_accounts
    #   The list of ACME accounts.
    #   @return [Array<Types::AcmeAccountSummary>]
    #
    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeAccountsResponse AWS API Documentation
    #
    class ListAcmeAccountsResponse < Struct.new(
      :acme_accounts,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeDomainValidationsRequest AWS API Documentation
    #
    class ListAcmeDomainValidationsRequest < Struct.new(
      :next_token,
      :max_results,
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validations
    #   The list of domain validations.
    #   @return [Array<Types::AcmeDomainValidationSummary>]
    #
    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeDomainValidationsResponse AWS API Documentation
    #
    class ListAcmeDomainValidationsResponse < Struct.new(
      :acme_domain_validations,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeEndpointsRequest AWS API Documentation
    #
    class ListAcmeEndpointsRequest < Struct.new(
      :next_token,
      :max_results)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoints
    #   The list of ACME endpoints.
    #   @return [Array<Types::AcmeEndpointSummary>]
    #
    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeEndpointsResponse AWS API Documentation
    #
    class ListAcmeEndpointsResponse < Struct.new(
      :acme_endpoints,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return.
    #   @return [Integer]
    #
    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeExternalAccountBindingsRequest AWS API Documentation
    #
    class ListAcmeExternalAccountBindingsRequest < Struct.new(
      :next_token,
      :max_results,
      :acme_endpoint_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] external_account_bindings
    #   The list of external account bindings.
    #   @return [Array<Types::AcmeExternalAccountBindingSummary>]
    #
    # @!attribute [rw] next_token
    #   A token for pagination.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListAcmeExternalAccountBindingsResponse AWS API Documentation
    #
    class ListAcmeExternalAccountBindingsResponse < Struct.new(
      :external_account_bindings,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the certificate for which to list
    #   domain validation summaries.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   A token returned by a previous call to
    #   `ListCertificateDomainValidations`. If the number of results exceeds
    #   `MaxItems`, use this token to retrieve the next page of results.
    #   @return [String]
    #
    # @!attribute [rw] max_items
    #   The maximum number of domain validation summaries to return. If you
    #   don't specify a value, the default is 1000.
    #   @return [Integer]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListCertificateDomainValidationsRequest AWS API Documentation
    #
    class ListCertificateDomainValidationsRequest < Struct.new(
      :certificate_arn,
      :next_token,
      :max_items)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_validation_summary_list
    #   A list of DomainValidationSummary objects, one for each domain on
    #   the certificate. Each object contains the domain name and its active
    #   and requested validation configurations.
    #   @return [Array<Types::DomainValidationSummary>]
    #
    # @!attribute [rw] next_token
    #   If the number of results exceeds `MaxItems`, this token is included
    #   in the response. Use this token in a subsequent
    #   `ListCertificateDomainValidations` request to retrieve the next page
    #   of results.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListCertificateDomainValidationsResponse AWS API Documentation
    #
    class ListCertificateDomainValidationsResponse < Struct.new(
      :domain_validation_summary_list,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_statuses
    #   Filter the certificate list by status value.
    #   @return [Array<String>]
    #
    # @!attribute [rw] certificate_key_pair_origins
    #   Filter the certificate list by certificate key pair origin. Specify
    #   one or more `CertificateKeyPairOrigin` values. Default filtering
    #   returns only certificates with key pair origin of `AWS_MANAGED` and
    #   `CUSTOMER_PROVIDED`.
    #   @return [Array<String>]
    #
    # @!attribute [rw] root_hierarchy_types
    #   Filter the certificate list by root hierarchy type. Specify one or
    #   more `RootHierarchyType` values. By default, this action does not
    #   return certificates with a `RootHierarchyType` of
    #   `N2_AMAZON_MANAGED` or `N2_SFG2_AMAZON_MANAGED`. To list only Amazon
    #   N2 certificates, specify one or both of these values in the
    #   `RootHierarchyTypes` filter.
    #   @return [Array<String>]
    #
    # @!attribute [rw] includes
    #   Filter the certificate list. For more information, see the Filters
    #   structure.
    #   @return [Types::Filters]
    #
    # @!attribute [rw] next_token
    #   Use this parameter only when paginating results and only in a
    #   subsequent request after you receive a response with truncated
    #   results. Set it to the value of `NextToken` from the response you
    #   just received.
    #   @return [String]
    #
    # @!attribute [rw] max_items
    #   Use this parameter when paginating results to specify the maximum
    #   number of items to return in the response. If additional items exist
    #   beyond the number you specify, the `NextToken` element is sent in
    #   the response. Use this `NextToken` value in a subsequent request to
    #   retrieve additional items.
    #   @return [Integer]
    #
    # @!attribute [rw] sort_by
    #   Specifies the field to sort results by. If you specify `SortBy`, you
    #   must also specify `SortOrder`.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   Specifies the order of sorted results. If you specify `SortOrder`,
    #   you must also specify `SortBy`.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListCertificatesRequest AWS API Documentation
    #
    class ListCertificatesRequest < Struct.new(
      :certificate_statuses,
      :certificate_key_pair_origins,
      :root_hierarchy_types,
      :includes,
      :next_token,
      :max_items,
      :sort_by,
      :sort_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] next_token
    #   When the list is truncated, this value is present and contains the
    #   value to use for the `NextToken` parameter in a subsequent
    #   pagination request.
    #   @return [String]
    #
    # @!attribute [rw] certificate_summary_list
    #   A list of ACM certificates.
    #   @return [Array<Types::CertificateSummary>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListCertificatesResponse AWS API Documentation
    #
    class ListCertificatesResponse < Struct.new(
      :next_token,
      :certificate_summary_list)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_identifier
    #   The identifier of the certificate whose findings to list, as
    #   SearchInventory returns it.
    #   @return [String]
    #
    # @!attribute [rw] severity
    #   Return only findings of this severity. Omit it to return findings of
    #   every severity.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of findings to return, 1 to 100. Defaults to 25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The NextToken from the previous response, to read the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryFindingsInput AWS API Documentation
    #
    class ListInventoryFindingsInput < Struct.new(
      :certificate_identifier,
      :severity,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] findings
    #   The findings on this page. They are sorted by severity, highest
    #   first, then by RuleId in alphabetical order, then in an order unique
    #   to each finding. A later page can start with findings that changed
    #   since the first page was returned. A changed finding that sorts
    #   before the position the NextToken records is returned again once,
    #   with its new values.
    #   @return [Array<Types::InventoryFinding>]
    #
    # @!attribute [rw] highest_finding_severity
    #   The certificate's health, as SearchInventory reports it. It is the
    #   highest severity among the certificate's open findings, HEALTHY, or
    #   NOT\_APPLICABLE. It is NOT\_EVALUATED when the certificate's
    #   findings have not been evaluated yet.
    #   @return [String]
    #
    # @!attribute [rw] next_token
    #   Pass this value as NextToken to read the next page. Absent on the
    #   last page. The token is opaque; do not parse or build one. A later
    #   page also returns any finding that changed after the first page was
    #   returned.
    #   @return [String]
    #
    # @!attribute [rw] total_count
    #   How many findings match in total, not only on this page. Counted
    #   when each page is read, so it can change between pages if the
    #   inventory changes.
    #   @return [Integer]
    #
    # @!attribute [rw] total_count_relation
    #   Whether TotalCount is exact or a lower bound.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryFindingsOutput AWS API Documentation
    #
    class ListInventoryFindingsOutput < Struct.new(
      :findings,
      :highest_finding_severity,
      :next_token,
      :total_count,
      :total_count_relation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_identifier
    #   The identifier of the certificate whose related resources to list,
    #   as SearchInventory returns it.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of related resources to return, 1 to 100.
    #   Defaults to 25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The NextToken from the previous response, to read the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryRelatedResourcesInput AWS API Documentation
    #
    class ListInventoryRelatedResourcesInput < Struct.new(
      :certificate_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] related_resources
    #   The related resources on this page, sorted by ResourceArn in
    #   ascending order.
    #   @return [Array<Types::InventoryRelatedResource>]
    #
    # @!attribute [rw] next_token
    #   Pass this value as NextToken to read the next page. Absent on the
    #   last page.
    #   @return [String]
    #
    # @!attribute [rw] total_count
    #   How many related resources the certificate has in total, not only on
    #   this page. Counted when each page is read, so it can change between
    #   pages if the inventory changes.
    #   @return [Integer]
    #
    # @!attribute [rw] total_count_relation
    #   Whether TotalCount is exact or a lower bound.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryRelatedResourcesOutput AWS API Documentation
    #
    class ListInventoryRelatedResourcesOutput < Struct.new(
      :related_resources,
      :next_token,
      :total_count,
      :total_count_relation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_identifier
    #   The identifier of the certificate whose usages to list, as
    #   SearchInventory returns it.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of usages to return, 1 to 100. Defaults to 25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The NextToken from the previous response, to read the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryUsagesInput AWS API Documentation
    #
    class ListInventoryUsagesInput < Struct.new(
      :certificate_identifier,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] usages
    #   The usages on this page, sorted by target in ascending order.
    #   @return [Array<Types::InventoryUsage>]
    #
    # @!attribute [rw] next_token
    #   Pass this value as NextToken to read the next page. Absent on the
    #   last page.
    #   @return [String]
    #
    # @!attribute [rw] total_count
    #   How many usages the certificate has in total, not only on this page.
    #   Counted when each page is read, so it can change between pages if
    #   the inventory changes.
    #   @return [Integer]
    #
    # @!attribute [rw] total_count_relation
    #   Whether TotalCount is exact or a lower bound.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListInventoryUsagesOutput AWS API Documentation
    #
    class ListInventoryUsagesOutput < Struct.new(
      :usages,
      :next_token,
      :total_count,
      :total_count_relation)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the ACM certificate for which you
    #   want to list the tags. This must have the following form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListTagsForCertificateRequest AWS API Documentation
    #
    class ListTagsForCertificateRequest < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The key-value pairs that define the applied tags.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListTagsForCertificateResponse AWS API Documentation
    #
    class ListTagsForCertificateResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the ACM resource for which to list tags.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListTagsForResourceRequest AWS API Documentation
    #
    class ListTagsForResourceRequest < Struct.new(
      :resource_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] tags
    #   The tags associated with the resource.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ListTagsForResourceResponse AWS API Documentation
    #
    class ListTagsForResourceResponse < Struct.new(
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # Defines a custom ASN.1 X.400 `GeneralName` using an object identifier
    # (OID) and value. For more information, see NIST's definition of
    # [Object Identifier (OID)][1].
    #
    #
    #
    # [1]: https://csrc.nist.gov/glossary/term/Object_Identifier
    #
    # @!attribute [rw] object_identifier
    #   Specifies an OID.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   Specifies an OID value.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/OtherName AWS API Documentation
    #
    class OtherName < Struct.new(
      :object_identifier,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains details about the prevalidation configuration.
    #
    # @note PrevalidationDetails is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of PrevalidationDetails corresponding to the set member.
    #
    # @!attribute [rw] dns_prevalidation
    #   DNS-based prevalidation details.
    #   @return [Types::DnsPrevalidationDetails]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrevalidationDetails AWS API Documentation
    #
    class PrevalidationDetails < Struct.new(
      :dns_prevalidation,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DnsPrevalidation < PrevalidationDetails; end
      class Unknown < PrevalidationDetails; end
    end

    # Specifies prevalidation options for domain validation.
    #
    # @note PrevalidationOptions is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] dns_prevalidation
    #   DNS-based prevalidation options.
    #   @return [Types::DnsPrevalidationOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrevalidationOptions AWS API Documentation
    #
    class PrevalidationOptions < Struct.new(
      :dns_prevalidation,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DnsPrevalidation < PrevalidationOptions; end
      class Unknown < PrevalidationOptions; end
    end

    # An AWS Private Certificate Authority (AWS Private CA) certificate
    # authority ARN and how certificates relate to it. ISSUED\_BY matches
    # the certificates the certificate authority issued. CA\_CERTIFICATE
    # matches the certificate authority's own certificate. Both reflect the
    # inventory as of its last update of each certificate. An ARN the
    # inventory has not collected matches nothing.
    #
    # @!attribute [rw] value
    #   The ARN of the AWS Private CA certificate authority.
    #   @return [String]
    #
    # @!attribute [rw] relationship
    #   How a matching certificate relates to the certificate authority.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaCertificateAuthorityArnPredicate AWS API Documentation
    #
    class PrivateCaCertificateAuthorityArnPredicate < Struct.new(
      :value,
      :relationship)
      SENSITIVE = []
      include Aws::Structure
    end

    # A certificate authority's certificate revocation list (CRL), as in
    # the CrlConfiguration type of AWS Private Certificate Authority (AWS
    # Private CA). For details, see CrlConfiguration in the AWS Private CA
    # API Reference. AWS Private CA writes CRLs to the Amazon S3 bucket
    # named by S3BucketName in its own CrlConfiguration, which you set with
    # AWS Private CA in the member account.
    #
    # @!attribute [rw] enabled
    #   Whether the certificate authority publishes a CRL.
    #   @return [Boolean]
    #
    # @!attribute [rw] expiration_in_days
    #   How many days a published CRL is valid, 1 to 5,000.
    #   @return [Integer]
    #
    # @!attribute [rw] custom_cname
    #   A DNS name that certificates name as the CRL distribution point in
    #   place of the Amazon S3 bucket's name.
    #   @return [String]
    #
    # @!attribute [rw] s3_object_acl
    #   Who can read the CRL object in the Amazon S3 bucket.
    #   @return [String]
    #
    # @!attribute [rw] crl_distribution_point_extension_configuration
    #   Whether certificates the certificate authority issues name the CRL
    #   distribution point.
    #   @return [Types::PrivateCaCrlDistributionPointExtensionConfiguration]
    #
    # @!attribute [rw] crl_type
    #   Whether the certificate authority publishes one complete CRL or
    #   partitioned CRLs.
    #   @return [String]
    #
    # @!attribute [rw] custom_path
    #   The path of the CRL in the Amazon S3 bucket.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaCrlConfiguration AWS API Documentation
    #
    class PrivateCaCrlConfiguration < Struct.new(
      :enabled,
      :expiration_in_days,
      :custom_cname,
      :s3_object_acl,
      :crl_distribution_point_extension_configuration,
      :crl_type,
      :custom_path)
      SENSITIVE = []
      include Aws::Structure
    end

    # Whether issued certificates name the CRL distribution point, as in the
    # CrlDistributionPointExtensionConfiguration type of AWS Private
    # Certificate Authority (AWS Private CA).
    #
    # @!attribute [rw] omit_extension
    #   When true, certificates the certificate authority issues leave out
    #   the CRL distribution point extension.
    #   @return [Boolean]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaCrlDistributionPointExtensionConfiguration AWS API Documentation
    #
    class PrivateCaCrlDistributionPointExtensionConfiguration < Struct.new(
      :omit_extension)
      SENSITIVE = []
      include Aws::Structure
    end

    # What AWS Private Certificate Authority (AWS Private CA)
    # DescribeCertificateAuthority reported for a certificate authority when
    # the inventory read it. Members keep the names AWS Private CA uses in
    # CertificateAuthority. A member is absent when AWS Private CA did not
    # report it in that read.
    #
    # @!attribute [rw] updated_at
    #   When the inventory last read this from AWS Private CA, in UTC. This
    #   is the inventory's time, not a time AWS Private CA reports.
    #   @return [Time]
    #
    # @!attribute [rw] status
    #   AWS Private CA Status: where the certificate authority is in its
    #   lifecycle. Some values might never appear here, because the
    #   inventory records only the certificate authorities it tracks.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   AWS Private CA Type: root or subordinate.
    #   @return [String]
    #
    # @!attribute [rw] usage_mode
    #   AWS Private CA UsageMode: what certificates the certificate
    #   authority issues.
    #   @return [String]
    #
    # @!attribute [rw] key_storage_security_standard
    #   AWS Private CA KeyStorageSecurityStandard: how the certificate
    #   authority's private key is stored.
    #   @return [String]
    #
    # @!attribute [rw] serial
    #   AWS Private CA Serial: the serial number of the certificate
    #   authority's certificate, as AWS Private CA reports it.
    #   @return [String]
    #
    # @!attribute [rw] not_before
    #   AWS Private CA NotBefore: the start of the validity period of the
    #   certificate authority's certificate.
    #   @return [Time]
    #
    # @!attribute [rw] not_after
    #   AWS Private CA NotAfter: the end of the validity period of the
    #   certificate authority's certificate.
    #   @return [Time]
    #
    # @!attribute [rw] created_at
    #   AWS Private CA CreatedAt: when the certificate authority was
    #   created.
    #   @return [Time]
    #
    # @!attribute [rw] last_state_change_at
    #   AWS Private CA LastStateChangeAt: when the certificate authority's
    #   Status last changed.
    #   @return [Time]
    #
    # @!attribute [rw] restorable_until
    #   AWS Private CA RestorableUntil: until when a deleted certificate
    #   authority can be restored. Present only when Status is DELETED.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaMetadataCertificateAuthority AWS API Documentation
    #
    class PrivateCaMetadataCertificateAuthority < Struct.new(
      :updated_at,
      :status,
      :type,
      :usage_mode,
      :key_storage_security_standard,
      :serial,
      :not_before,
      :not_after,
      :created_at,
      :last_state_change_at,
      :restorable_until)
      SENSITIVE = []
      include Aws::Structure
    end

    # A certificate authority's Online Certificate Status Protocol (OCSP)
    # support, as in the OcspConfiguration type of AWS Private Certificate
    # Authority (AWS Private CA). For details, see OcspConfiguration in the
    # AWS Private CA API Reference.
    #
    # @!attribute [rw] enabled
    #   Whether the certificate authority answers OCSP requests.
    #   @return [Boolean]
    #
    # @!attribute [rw] ocsp_custom_cname
    #   A DNS name that certificates name as the OCSP responder in place of
    #   the AWS Private CA endpoint.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaOcspConfiguration AWS API Documentation
    #
    class PrivateCaOcspConfiguration < Struct.new(
      :enabled,
      :ocsp_custom_cname)
      SENSITIVE = []
      include Aws::Structure
    end

    # How a certificate authority publishes revocation information, as in
    # the RevocationConfiguration type of AWS Private Certificate Authority
    # (AWS Private CA). For details, see RevocationConfiguration in the AWS
    # Private CA API Reference.
    #
    # @!attribute [rw] crl_configuration
    #   The certificate revocation list (CRL) the certificate authority
    #   maintains, if any.
    #   @return [Types::PrivateCaCrlConfiguration]
    #
    # @!attribute [rw] ocsp_configuration
    #   The Online Certificate Status Protocol (OCSP) support the
    #   certificate authority provides, if any.
    #   @return [Types::PrivateCaOcspConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PrivateCaRevocationConfiguration AWS API Documentation
    #
    class PrivateCaRevocationConfiguration < Struct.new(
      :crl_configuration,
      :ocsp_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # Why provisioning failed.
    #
    # @!attribute [rw] code
    #   The cause, as a code.
    #   @return [String]
    #
    # @!attribute [rw] message
    #   The cause and what to do about it, for a person to read.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ProvisioningStatusReason AWS API Documentation
    #
    class ProvisioningStatusReason < Struct.new(
      :code,
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Configuration for a public certificate authority.
    #
    # @!attribute [rw] allowed_key_algorithms
    #   The key algorithms allowed for certificates issued by this
    #   certificate authority.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PublicCertificateAuthority AWS API Documentation
    #
    class PublicCertificateAuthority < Struct.new(
      :allowed_key_algorithms)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] expiry_events
    #   Specifies expiration events associated with an account.
    #   @return [Types::ExpiryEventsConfiguration]
    #
    # @!attribute [rw] idempotency_token
    #   Customer-chosen string used to distinguish between calls to
    #   `PutAccountConfiguration`. Idempotency tokens time out after one
    #   hour. If you call `PutAccountConfiguration` multiple times with the
    #   same unexpired idempotency token, ACM treats it as the same request
    #   and returns the original result. If you change the idempotency token
    #   for each call, ACM treats each call as a new request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PutAccountConfigurationRequest AWS API Documentation
    #
    class PutAccountConfigurationRequest < Struct.new(
      :expiry_events,
      :idempotency_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] regional_scope
    #   The Regions to collect from.
    #   @return [Types::RegionalScope]
    #
    # @!attribute [rw] account_scope
    #   The accounts to collect from.
    #   @return [Types::AccountScope]
    #
    # @!attribute [rw] data_retention_days
    #   How many days inventory data is kept, 90 to 365. When omitted,
    #   retention is set to 90 days, even if a different value is stored.
    #   @return [Integer]
    #
    # @!attribute [rw] status
    #   ENABLED turns collection on. DISABLED turns collection off and keeps
    #   an existing configuration.
    #
    #   If the organization has an ACM plan, DISABLED instead ends the plan
    #   at the end of the billing period. Collection stays on until then,
    #   and the configuration's Status stays ENABLED. To see when the plan
    #   ends, read InventoryTierConfiguration.ScheduledChange with
    #   GetInventoryConfiguration. Certificate actions for organizations
    #   still turn off immediately. Without a plan, DISABLED turns
    #   collection off immediately.
    #
    #   DISABLED cannot create the organization's first configuration.
    #   @return [String]
    #
    # @!attribute [rw] lifecycle_management
    #   Turns Certificate actions for organizations on or off. Certificate
    #   actions are the operations that act on certificates and certificate
    #   authorities in the organization's member accounts, such as
    #   RenewMemberCertificate. Omit it to keep the stored value.
    #   @return [Types::LifecycleManagement]
    #
    # @!attribute [rw] expiry_notification
    #   Certificate expiry notifications. Omit it to keep the stored
    #   setting. Set Enabled to false to turn notifications off. Members you
    #   leave out of ExpiryNotification take their defaults.
    #   @return [Types::InventoryExpiryNotification]
    #
    # @!attribute [rw] inventory_tier
    #   The organization's ACM plan: Essentials or Pro. This API calls the
    #   ACM plan the inventory tier. Omit it to keep the current plan. With
    #   Status ENABLED, this is the plan to subscribe to. While the
    #   organization has no plan, such as on the first call, a call with
    #   Status ENABLED must name one. Otherwise, it returns
    #   ValidationException. With Status DISABLED, it is ignored, and the
    #   plan ends at the end of the billing period.
    #
    #   Only the organization's management account can start, change, or
    #   end the plan. A delegated administrator call that would do so
    #   returns AccessDeniedException, even when its IAM policy allows the
    #   action. PutInventoryConfiguration never returns the plan.
    #
    #   A template or script that always sends the same plan undoes a plan
    #   set another way. For example, it changes an upgrade made in the
    #   console back to the plan it sends. To leave the plan as it is, omit
    #   InventoryTier.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PutInventoryConfigurationInput AWS API Documentation
    #
    class PutInventoryConfigurationInput < Struct.new(
      :regional_scope,
      :account_scope,
      :data_retention_days,
      :status,
      :lifecycle_management,
      :expiry_notification,
      :inventory_tier)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] configuration
    #   The configuration as stored.
    #   @return [Types::InventoryConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/PutInventoryConfigurationOutput AWS API Documentation
    #
    class PutInventoryConfigurationOutput < Struct.new(
      :configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # The Regions to collect from.
    #
    # @!attribute [rw] mode
    #   How the Regions list is applied.
    #   @return [String]
    #
    # @!attribute [rw] regions
    #   The Regions to include or exclude. Required when Mode is INCLUDE or
    #   EXCLUDE, and not allowed when Mode is ALL\_REGIONS.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RegionalScope AWS API Documentation
    #
    class RegionalScope < Struct.new(
      :mode,
      :regions)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the ACM Certificate with one or more
    #   tags that you want to remove. This must be of the form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pair that defines the tag to remove.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RemoveTagsFromCertificateRequest AWS API Documentation
    #
    class RemoveTagsFromCertificateRequest < Struct.new(
      :certificate_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the ACM certificate to be renewed.
    #   This must be of the form:
    #
    #   `arn:aws:acm:region:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #
    #   For more information about ARNs, see [Amazon Resource Names
    #   (ARNs)][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/general/latest/gr/aws-arns-and-namespaces.html
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RenewCertificateRequest AWS API Documentation
    #
    class RenewCertificateRequest < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The ARN of the certificate to renew.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RenewMemberCertificateInput AWS API Documentation
    #
    class RenewMemberCertificateInput < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RenewMemberCertificateOutput AWS API Documentation
    #
    class RenewMemberCertificateOutput < Aws::EmptyStructure; end

    # Contains information about the status of ACM's [managed renewal][1]
    # for the certificate. This structure exists only when the certificate
    # type is `AMAZON_ISSUED`.
    #
    #
    #
    # [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #
    # @!attribute [rw] renewal_status
    #   The status of ACM's [managed renewal][1] of the certificate.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   @return [String]
    #
    # @!attribute [rw] domain_validation_options
    #   Contains information about the validation of each domain name in the
    #   certificate, as it pertains to ACM's [managed renewal][1]. This is
    #   different from the initial validation that occurs as a result of the
    #   RequestCertificate request. This field exists only when the
    #   certificate type is `AMAZON_ISSUED`.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-renewal.html
    #   @return [Array<Types::DomainValidation>]
    #
    # @!attribute [rw] renewal_status_reason
    #   The reason that a renewal request was unsuccessful.
    #   @return [String]
    #
    # @!attribute [rw] updated_at
    #   The time at which the renewal summary was last updated.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RenewalSummary AWS API Documentation
    #
    class RenewalSummary < Struct.new(
      :renewal_status,
      :domain_validation_options,
      :renewal_status_reason,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] domain_name
    #   Fully qualified domain name (FQDN), such as www.example.com, that
    #   you want to secure with an ACM certificate. Use an asterisk (*) to
    #   create a wildcard certificate that protects several sites in the
    #   same domain. For example, *.example.com protects www.example.com,
    #   site.example.com, and images.example.com.
    #
    #   In compliance with [RFC 5280][1], the length of the domain name
    #   (technically, the Common Name) that you provide cannot exceed 64
    #   octets (characters), including periods. To add a longer domain name,
    #   specify it in the Subject Alternative Name field, which supports
    #   names up to 253 octets in length.
    #
    #
    #
    #   [1]: https://datatracker.ietf.org/doc/html/rfc5280
    #   @return [String]
    #
    # @!attribute [rw] validation_method
    #   The method you want to use if you are requesting a public
    #   certificate to validate that you own or control domain. You can
    #   [validate with DNS][1] or [validate with email][2]. We recommend
    #   that you use DNS validation.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-dns.html
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/gs-acm-validate-email.html
    #   @return [String]
    #
    # @!attribute [rw] subject_alternative_names
    #   Additional FQDNs to be included in the Subject Alternative Name
    #   extension of the ACM certificate. For example, add the name
    #   www.example.net to a certificate for which the `DomainName` field is
    #   www.example.com if users can reach your site by using either name.
    #   The maximum number of domain names that you can add to an ACM
    #   certificate is 100. However, the initial quota is 10 domain names.
    #   If you need more than 10 names, you must request a quota increase.
    #   For more information, see [Quotas][1].
    #
    #   The maximum length of a SAN DNS name is 253 octets. The name is made
    #   up of multiple labels separated by periods. No label can be longer
    #   than 63 octets. Consider the following examples:
    #
    #   * `(63 octets).(63 octets).(63 octets).(61 octets)` is legal because
    #     the total length is 253 octets (63+1+63+1+63+1+61) and no label
    #     exceeds 63 octets.
    #
    #   * `(64 octets).(63 octets).(63 octets).(61 octets)` is not legal
    #     because the total length exceeds 253 octets (64+1+63+1+63+1+61)
    #     and the first label exceeds 63 octets.
    #
    #   * `(63 octets).(63 octets).(63 octets).(62 octets)` is not legal
    #     because the total length of the DNS name (63+1+63+1+63+1+62)
    #     exceeds 253 octets.
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-limits.html
    #   @return [Array<String>]
    #
    # @!attribute [rw] idempotency_token
    #   Customer chosen string that can be used to distinguish between calls
    #   to `RequestCertificate`. Idempotency tokens time out after one hour.
    #   Therefore, if you call `RequestCertificate` multiple times with the
    #   same idempotency token within one hour, ACM recognizes that you are
    #   requesting only one certificate and will issue only one. If you
    #   change the idempotency token for each call, ACM recognizes that you
    #   are requesting multiple certificates.
    #   @return [String]
    #
    # @!attribute [rw] domain_validation_options
    #   The domain name that you want ACM to use to send you emails so that
    #   you can validate domain ownership.
    #   @return [Array<Types::DomainValidationOption>]
    #
    # @!attribute [rw] options
    #   You can use this parameter to specify whether to export your
    #   certificate.
    #
    #   Certificate transparency logging opt-out is no longer available. ACM
    #   records all public certificates other than Amazon N2 certificates in
    #   a certificate transparency log. For more information, see
    #   [Certificate Transparency Logging][1].
    #
    #   You can export public ACM certificates to use with Amazon Web
    #   Services services as well as outside the Amazon Web Services Cloud.
    #   For more information, see [Certificate Manager exportable public
    #   certificate][2].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-concepts.html#concept-transparency
    #   [2]: https://docs.aws.amazon.com/acm/latest/userguide/acm-exportable-certificates.html
    #   @return [Types::CertificateOptions]
    #
    # @!attribute [rw] certificate_authority_arn
    #   The Amazon Resource Name (ARN) of the private certificate authority
    #   (CA) that will be used to issue the certificate. If you do not
    #   provide an ARN and you are trying to request a private certificate,
    #   ACM will attempt to issue a public certificate. For more information
    #   about private CAs, see the [Amazon Web Services Private Certificate
    #   Authority][1] user guide. The ARN must have the following form:
    #
    #   `arn:aws:acm-pca:region:account:certificate-authority/12345678-1234-1234-1234-123456789012`
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/privateca/latest/userguide/PcaWelcome.html
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   One or more resource tags to associate with the certificate.
    #   @return [Array<Types::Tag>]
    #
    # @!attribute [rw] key_algorithm
    #   Specifies the algorithm of the public and private key pair that your
    #   certificate uses to encrypt data. RSA is the default key algorithm
    #   for ACM certificates. Elliptic Curve Digital Signature Algorithm
    #   (ECDSA) keys are smaller, offering security comparable to RSA keys
    #   but with greater computing efficiency. However, ECDSA is not
    #   supported by all network clients. Some Amazon Web Services services
    #   may require RSA keys, or only support ECDSA keys of a particular
    #   size, while others allow the use of either RSA and ECDSA keys to
    #   ensure that compatibility is not broken. Check the requirements for
    #   the Amazon Web Services service where you plan to deploy your
    #   certificate. For more information about selecting an algorithm, see
    #   [Key algorithms][1].
    #
    #   <note markdown="1"> Algorithms supported for an ACM certificate request include:
    #
    #    * `RSA_2048`
    #
    #   * `EC_prime256v1`
    #
    #   * `EC_secp384r1`
    #
    #    Other listed algorithms are for imported certificates only.
    #
    #    </note>
    #
    #   <note markdown="1"> When you request a private PKI certificate signed by a CA from
    #   Amazon Web Services Private CA, the specified signing algorithm
    #   family (RSA or ECDSA) must match the algorithm family of the CA's
    #   secret key.
    #
    #    </note>
    #
    #   Default: RSA\_2048
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/acm-certificate-characteristics.html#algorithms-term
    #   @return [String]
    #
    # @!attribute [rw] managed_by
    #   Identifies the Amazon Web Services service that manages the
    #   certificate issued by ACM.
    #   @return [String]
    #
    # @!attribute [rw] certificate_usage
    #   The Extended Key Usage profile of the certificate. You can specify
    #   this parameter only when `RootHierarchyType` is `N2_AMAZON_MANAGED`
    #   or `N2_SFG2_AMAZON_MANAGED`. If you specify `CertificateUsage` with
    #   any other root hierarchy type, or without `RootHierarchyType`, the
    #   request fails with a `ValidationException`.
    #
    #   * `CLIENT_AND_SERVER_AUTH` authenticates both the client and the
    #     server. Valid for both N2 root hierarchy types.
    #
    #   * `CLIENT_AUTH_ONLY` authenticates only the client. Valid only for
    #     `N2_AMAZON_MANAGED`.
    #
    #   Default: CLIENT\_AND\_SERVER\_AUTH
    #   @return [String]
    #
    # @!attribute [rw] root_hierarchy_type
    #   The root hierarchy from which ACM issues the certificate. Specify
    #   one of the following values to request an Amazon N2 certificate:
    #
    #   * `N2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to an
    #     Amazon N2 root. The maximum validity period, which is also the
    #     default, is 395 days.
    #
    #   * `N2_SFG2_AMAZON_MANAGED` – An Amazon N2 certificate that chains to
    #     an Amazon N2 root cross-signed by Starfield G2. The maximum
    #     validity period, which is also the default, is 98 days.
    #
    #   You cannot specify `RootHierarchyType` together with
    #   `CertificateAuthorityArn`.
    #
    #   If you omit this parameter, ACM issues a standard public
    #   certificate. A request that specifies any value other than
    #   `N2_AMAZON_MANAGED` or `N2_SFG2_AMAZON_MANAGED` fails with a
    #   `ValidationException`.
    #
    #   An Amazon N2 certificate request must specify a `ValidationMethod`
    #   of `DNS`. Amazon N2 certificates are not recorded in a certificate
    #   transparency log.
    #
    #   A request for a validity period longer than the maximum fails with a
    #   `ValidationException`.
    #
    #   <note markdown="1"> Algorithms supported for an N2 certificate request include:
    #
    #    * `RSA_2048`
    #
    #   * `EC_prime256v1`
    #
    #   * `EC_secp384r1`
    #
    #    </note>
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RequestCertificateRequest AWS API Documentation
    #
    class RequestCertificateRequest < Struct.new(
      :domain_name,
      :validation_method,
      :subject_alternative_names,
      :idempotency_token,
      :domain_validation_options,
      :options,
      :certificate_authority_arn,
      :tags,
      :key_algorithm,
      :managed_by,
      :certificate_usage,
      :root_hierarchy_type)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the issued certificate. This must be
    #   of the form:
    #
    #   `arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RequestCertificateResponse AWS API Documentation
    #
    class RequestCertificateResponse < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # The certificate request is in process and the certificate in your
    # account has not yet been issued.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RequestInProgressException AWS API Documentation
    #
    class RequestInProgressException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   String that contains the ARN of the requested certificate. The
    #   certificate ARN is generated and returned by the RequestCertificate
    #   action as soon as the request is made. By default, using this
    #   parameter causes email to be sent to all top-level domains you
    #   specified in the certificate request. The ARN must be of the form:
    #
    #   `arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012`
    #   @return [String]
    #
    # @!attribute [rw] domain
    #   The fully qualified domain name (FQDN) of the certificate that needs
    #   to be validated.
    #   @return [String]
    #
    # @!attribute [rw] validation_domain
    #   The base validation domain that will act as the suffix of the email
    #   addresses that are used to send the emails. This must be the same as
    #   the `Domain` value or a superdomain of the `Domain` value. For
    #   example, if you requested a certificate for
    #   `site.subdomain.example.com` and specify a **ValidationDomain** of
    #   `subdomain.example.com`, ACM sends email to the the following five
    #   addresses:
    #
    #   * admin@subdomain.example.com
    #
    #   * administrator@subdomain.example.com
    #
    #   * hostmaster@subdomain.example.com
    #
    #   * postmaster@subdomain.example.com
    #
    #   * webmaster@subdomain.example.com
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ResendValidationEmailRequest AWS API Documentation
    #
    class ResendValidationEmailRequest < Struct.new(
      :certificate_arn,
      :domain,
      :validation_domain)
      SENSITIVE = []
      include Aws::Structure
    end

    # A target without an ARN, named by its type and identifier.
    #
    # @!attribute [rw] resource_type
    #   The type of the target.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The target's identifier, such as a host name.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ResourceIdentifier AWS API Documentation
    #
    class ResourceIdentifier < Struct.new(
      :resource_type,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # The certificate is in use by another Amazon Web Services service in
    # the caller's account. Remove the association and try again.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ResourceInUseException AWS API Documentation
    #
    class ResourceInUseException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # The specified certificate cannot be found in the caller's account or
    # the caller's account cannot be found.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ResourceNotFoundException AWS API Documentation
    #
    class ResourceNotFoundException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Contains a DNS record value that you can use to validate ownership or
    # control of a domain. This is used by the DescribeCertificate action.
    #
    # @!attribute [rw] name
    #   The name of the DNS record to create in your domain. This is
    #   supplied by ACM.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of DNS record. Currently this can be `CNAME`.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the CNAME record to add to your DNS database. This is
    #   supplied by ACM.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ResourceRecord AWS API Documentation
    #
    class ResourceRecord < Struct.new(
      :name,
      :type,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_authority_arn
    #   The ARN of the certificate authority to restore.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RestoreMemberCertificateAuthorityInput AWS API Documentation
    #
    class RestoreMemberCertificateAuthorityInput < Struct.new(
      :certificate_authority_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RestoreMemberCertificateAuthorityOutput AWS API Documentation
    #
    class RestoreMemberCertificateAuthorityOutput < Aws::EmptyStructure; end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint.
    #   @return [String]
    #
    # @!attribute [rw] account_url
    #   The URL of the ACME account to revoke.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeAcmeAccountRequest AWS API Documentation
    #
    class RevokeAcmeAccountRequest < Struct.new(
      :acme_endpoint_arn,
      :account_url)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_external_account_binding_arn
    #   The Amazon Resource Name (ARN) of the ACME external account binding
    #   to revoke.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeAcmeExternalAccountBindingRequest AWS API Documentation
    #
    class RevokeAcmeExternalAccountBindingRequest < Struct.new(
      :acme_external_account_binding_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the public or private certificate
    #   that will be revoked. The ARN must have the following form:
    #
    #   `arn:aws:acm:region:account:certificate/12345678-1234-1234-1234-123456789012`
    #   @return [String]
    #
    # @!attribute [rw] revocation_reason
    #   Specifies why you revoked the certificate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeCertificateRequest AWS API Documentation
    #
    class RevokeCertificateRequest < Struct.new(
      :certificate_arn,
      :revocation_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The Amazon Resource Name (ARN) of the public or private certificate
    #   that was revoked.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeCertificateResponse AWS API Documentation
    #
    class RevokeCertificateResponse < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The ARN of the certificate to revoke.
    #   @return [String]
    #
    # @!attribute [rw] revocation_reason
    #   Why the certificate is revoked.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeMemberCertificateInput AWS API Documentation
    #
    class RevokeMemberCertificateInput < Struct.new(
      :certificate_arn,
      :revocation_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   The ARN of the revoked certificate, as ACM returns it.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeMemberCertificateOutput AWS API Documentation
    #
    class RevokeMemberCertificateOutput < Struct.new(
      :certificate_arn)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_authority_arn
    #   The ARN of the certificate authority that issued the certificate.
    #   @return [String]
    #
    # @!attribute [rw] certificate_serial
    #   The serial number of the certificate to revoke.
    #   @return [String]
    #
    # @!attribute [rw] revocation_reason
    #   Why the certificate is revoked.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeMemberIssuedCertificateInput AWS API Documentation
    #
    class RevokeMemberIssuedCertificateInput < Struct.new(
      :certificate_authority_arn,
      :certificate_serial,
      :revocation_reason)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/RevokeMemberIssuedCertificateOutput AWS API Documentation
    #
    class RevokeMemberIssuedCertificateOutput < Aws::EmptyStructure; end

    # @!attribute [rw] filter_statement
    #   A filter statement that defines the search criteria. You can combine
    #   multiple filters using AND, OR, and NOT logical operators to create
    #   complex queries.
    #   @return [Types::CertificateFilterStatement]
    #
    # @!attribute [rw] max_results
    #   The maximum number of results to return in the response. Default is
    #   100.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   Use this parameter only when paginating results and only in a
    #   subsequent request after you receive a response with truncated
    #   results. Set it to the value of `NextToken` from the response you
    #   just received.
    #   @return [String]
    #
    # @!attribute [rw] sort_by
    #   Specifies the field to sort results by. Valid values are
    #   CREATED\_AT, NOT\_AFTER, STATUS, RENEWAL\_STATUS, EXPORTED, IN\_USE,
    #   NOT\_BEFORE, KEY\_ALGORITHM, TYPE, CERTIFICATE\_ARN, COMMON\_NAME,
    #   REVOKED\_AT, RENEWAL\_ELIGIBILITY, ISSUED\_AT, MANAGED\_BY,
    #   EXPORT\_OPTION, VALIDATION\_METHOD, and IMPORTED\_AT.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   Specifies the order of sorted results. Valid values are ASCENDING or
    #   DESCENDING.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SearchCertificatesRequest AWS API Documentation
    #
    class SearchCertificatesRequest < Struct.new(
      :filter_statement,
      :max_results,
      :next_token,
      :sort_by,
      :sort_order)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] results
    #   A list of certificate search results containing certificate ARNs,
    #   X.509 attributes, and ACM metadata.
    #   @return [Array<Types::CertificateSearchResult>]
    #
    # @!attribute [rw] next_token
    #   When the list is truncated, this value is present and contains the
    #   value to use for the `NextToken` parameter in a subsequent
    #   pagination request.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SearchCertificatesResponse AWS API Documentation
    #
    class SearchCertificatesResponse < Struct.new(
      :results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] filter
    #   Which certificates to return. Omit it to return every certificate.
    #   @return [Types::InventoryFilterStatement]
    #
    # @!attribute [rw] sort_by
    #   The field to sort by. Defaults to NOT\_AFTER.
    #   @return [String]
    #
    # @!attribute [rw] sort_order
    #   The sort direction. Defaults to DESCENDING.
    #   @return [String]
    #
    # @!attribute [rw] max_results
    #   The maximum number of certificates to return, 1 to 100. Defaults to
    #   25.
    #   @return [Integer]
    #
    # @!attribute [rw] next_token
    #   The NextToken from the previous response, to read the next page.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SearchInventoryInput AWS API Documentation
    #
    class SearchInventoryInput < Struct.new(
      :filter,
      :sort_by,
      :sort_order,
      :max_results,
      :next_token)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificates
    #   The certificates on this page, in the requested order.
    #   @return [Array<Types::InventoryCertificate>]
    #
    # @!attribute [rw] next_token
    #   Pass this value as NextToken to read the next page. Absent on the
    #   last page.
    #   @return [String]
    #
    # @!attribute [rw] total_count
    #   How many certificates match the filter in total, not only on this
    #   page. Counted when each page is read, so it can change between pages
    #   if the inventory changes.
    #   @return [Integer]
    #
    # @!attribute [rw] total_count_relation
    #   Whether TotalCount is exact or a lower bound.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SearchInventoryOutput AWS API Documentation
    #
    class SearchInventoryOutput < Struct.new(
      :certificates,
      :next_token,
      :total_count,
      :total_count_relation)
      SENSITIVE = []
      include Aws::Structure
    end

    # The ACM certificate a finding was evaluated on.
    #
    # @!attribute [rw] certificate_arn
    #   The ARN of the ACM certificate.
    #   @return [String]
    #
    # @!attribute [rw] account_id
    #   The account that holds the ACM certificate.
    #   @return [String]
    #
    # @!attribute [rw] region
    #   The Region of the ACM certificate.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SeriesFindingContext AWS API Documentation
    #
    class SeriesFindingContext < Struct.new(
      :certificate_arn,
      :account_id,
      :region)
      SENSITIVE = []
      include Aws::Structure
    end

    # A service quota has been exceeded.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ServiceQuotaExceededException AWS API Documentation
    #
    class ServiceQuotaExceededException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters certificates by subject alternative name attributes.
    #
    # @note SubjectAlternativeNameFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] dns_name
    #   Filter by DNS name in subject alternative names.
    #   @return [Types::DnsNameFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SubjectAlternativeNameFilter AWS API Documentation
    #
    class SubjectAlternativeNameFilter < Struct.new(
      :dns_name,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class DnsName < SubjectAlternativeNameFilter; end
      class Unknown < SubjectAlternativeNameFilter; end
    end

    # Filters certificates by subject attributes.
    #
    # @note SubjectFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] common_name
    #   Filter by common name in the subject.
    #   @return [Types::CommonNameFilter]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/SubjectFilter AWS API Documentation
    #
    class SubjectFilter < Struct.new(
      :common_name,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class CommonName < SubjectFilter; end
      class Unknown < SubjectFilter; end
    end

    # A key-value pair that identifies or specifies metadata about an ACM
    # resource.
    #
    # @!attribute [rw] key
    #   The key of the tag.
    #   @return [String]
    #
    # @!attribute [rw] value
    #   The value of the tag.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/Tag AWS API Documentation
    #
    class Tag < Struct.new(
      :key,
      :value)
      SENSITIVE = []
      include Aws::Structure
    end

    # A specified tag did not comply with an existing tag policy and was
    # rejected.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/TagPolicyException AWS API Documentation
    #
    class TagPolicyException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the ACM resource to which the tag is to be applied.
    #   @return [String]
    #
    # @!attribute [rw] tags
    #   The key-value pair that defines the tag to apply.
    #   @return [Array<Types::Tag>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/TagResourceRequest AWS API Documentation
    #
    class TagResourceRequest < Struct.new(
      :resource_arn,
      :tags)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request was denied because it exceeded a quota.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @!attribute [rw] throttling_reasons
    #   One or more reasons why the request was throttled.
    #   @return [Array<Types::ThrottlingReason>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ThrottlingException AWS API Documentation
    #
    class ThrottlingException < Struct.new(
      :message,
      :throttling_reasons)
      SENSITIVE = []
      include Aws::Structure
    end

    # A description of why a request was throttled.
    #
    # @!attribute [rw] reason
    #   A description of why a request was throttled.
    #   @return [String]
    #
    # @!attribute [rw] resource
    #   The resource that causes the request to be throttled.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ThrottlingReason AWS API Documentation
    #
    class ThrottlingReason < Struct.new(
      :reason,
      :resource)
      SENSITIVE = []
      include Aws::Structure
    end

    # Specifies a time range for filtering certificates.
    #
    # @!attribute [rw] start
    #   The start of the time range. This value is inclusive.
    #   @return [Time]
    #
    # @!attribute [rw] end
    #   The end of the time range. This value is inclusive.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/TimestampRange AWS API Documentation
    #
    class TimestampRange < Struct.new(
      :start,
      :end)
      SENSITIVE = []
      include Aws::Structure
    end

    # The request contains too many tags. Try the request again with fewer
    # tags.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/TooManyTagsException AWS API Documentation
    #
    class TooManyTagsException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] resource_arn
    #   The ARN of the ACM resource from which the tag is to be removed.
    #   @return [String]
    #
    # @!attribute [rw] tag_keys
    #   The key of each tag to remove.
    #   @return [Array<String>]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UntagResourceRequest AWS API Documentation
    #
    class UntagResourceRequest < Struct.new(
      :resource_arn,
      :tag_keys)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_domain_validation_arn
    #   The Amazon Resource Name (ARN) of the ACME domain validation to
    #   update.
    #   @return [String]
    #
    # @!attribute [rw] prevalidation_options
    #   The updated prevalidation options.
    #   @return [Types::PrevalidationOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateAcmeDomainValidationRequest AWS API Documentation
    #
    class UpdateAcmeDomainValidationRequest < Struct.new(
      :acme_domain_validation_arn,
      :prevalidation_options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] acme_endpoint_arn
    #   The Amazon Resource Name (ARN) of the ACME endpoint to update.
    #   @return [String]
    #
    # @!attribute [rw] authorization_behavior
    #   The updated authorization behavior.
    #   @return [String]
    #
    # @!attribute [rw] contact
    #   The updated contact requirement.
    #   @return [String]
    #
    # @!attribute [rw] certificate_authority
    #   The updated certificate authority configuration.
    #   @return [Types::CertificateAuthority]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateAcmeEndpointRequest AWS API Documentation
    #
    class UpdateAcmeEndpointRequest < Struct.new(
      :acme_endpoint_arn,
      :authorization_behavior,
      :contact,
      :certificate_authority)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_arn
    #   ARN of the requested certificate to update. This must be of the
    #   form:
    #
    #   `arn:aws:acm:us-east-1:account:certificate/12345678-1234-1234-1234-123456789012
    #   `
    #   @return [String]
    #
    # @!attribute [rw] options
    #   Use to update the options for your certificate. Currently, you can
    #   change the domain validation method or specify whether to export
    #   your certificate. For more information about migrating from email to
    #   DNS validation, see [Migrate from email to DNS validation][1].
    #
    #
    #
    #   [1]: https://docs.aws.amazon.com/acm/latest/userguide/email-to-dns-migration.html
    #   @return [Types::CertificateOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateCertificateOptionsRequest AWS API Documentation
    #
    class UpdateCertificateOptionsRequest < Struct.new(
      :certificate_arn,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @!attribute [rw] certificate_authority_arn
    #   The ARN of the certificate authority to update.
    #   @return [String]
    #
    # @!attribute [rw] status
    #   The status to set. If you omit it, the status is unchanged. AWS
    #   Private Certificate Authority (AWS Private CA) decides which values
    #   it accepts; see UpdateCertificateAuthority in the AWS Private CA API
    #   Reference.
    #   @return [String]
    #
    # @!attribute [rw] revocation_configuration
    #   The revocation configuration to set. If you omit it, the
    #   configuration is unchanged.
    #   @return [Types::PrivateCaRevocationConfiguration]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateMemberCertificateAuthorityInput AWS API Documentation
    #
    class UpdateMemberCertificateAuthorityInput < Struct.new(
      :certificate_authority_arn,
      :status,
      :revocation_configuration)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateMemberCertificateAuthorityOutput AWS API Documentation
    #
    class UpdateMemberCertificateAuthorityOutput < Aws::EmptyStructure; end

    # @!attribute [rw] certificate_arn
    #   The ARN of the certificate to update.
    #   @return [String]
    #
    # @!attribute [rw] options
    #   The options to set. Set at least one. An option you omit is not sent
    #   to ACM, so it is unchanged.
    #   @return [Types::AcmCertificateOptions]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateMemberCertificateOptionsInput AWS API Documentation
    #
    class UpdateMemberCertificateOptionsInput < Struct.new(
      :certificate_arn,
      :options)
      SENSITIVE = []
      include Aws::Structure
    end

    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateMemberCertificateOptionsOutput AWS API Documentation
    #
    class UpdateMemberCertificateOptionsOutput < Aws::EmptyStructure; end

    # Contains information about the most recent certificate update, such as
    # a domain validation method migration. This structure is returned as
    # part of the CertificateDetail response from DescribeCertificate.
    #
    # @!attribute [rw] status
    #   The status of the certificate update. The following are valid
    #   values:
    #
    #   * `PENDING_DOMAIN_VALIDATION` – The certificate update is waiting
    #     for domain ownership validation to complete.
    #
    #   * `SUCCESS` – The certificate was updated successfully.
    #
    #   * `FAILED` – The certificate update failed.
    #   @return [String]
    #
    # @!attribute [rw] type
    #   The type of update that was requested for the certificate. The
    #   following are valid values:
    #
    #   * `DOMAIN_VALIDATION_METHOD` – The update changes the domain
    #     validation method for the certificate.
    #
    #   ^
    #   @return [String]
    #
    # @!attribute [rw] domain_validation_method_update_summary
    #   Contains information about a domain validation method migration,
    #   including the previous and target validation methods.
    #   @return [Types::DomainValidationMethodUpdateSummary]
    #
    # @!attribute [rw] requested_at
    #   The time at which the certificate update was requested.
    #   @return [Time]
    #
    # @!attribute [rw] updated_at
    #   The time at which the certificate update status was last changed.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UpdateSummary AWS API Documentation
    #
    class UpdateSummary < Struct.new(
      :status,
      :type,
      :domain_validation_method_update_summary,
      :requested_at,
      :updated_at)
      SENSITIVE = []
      include Aws::Structure
    end

    # Where a certificate is used. Exactly one member is set.
    #
    # @note UsageTarget is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of UsageTarget corresponding to the set member.
    #
    # @!attribute [rw] arn
    #   The ARN of the resource the certificate is attached to, such as a
    #   load balancer.
    #   @return [String]
    #
    # @!attribute [rw] resource_identifier
    #   The type and identifier of a target that has no ARN.
    #   @return [Types::ResourceIdentifier]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/UsageTarget AWS API Documentation
    #
    class UsageTarget < Struct.new(
      :arn,
      :resource_identifier,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Arn < UsageTarget; end
      class ResourceIdentifier < UsageTarget; end
      class Unknown < UsageTarget; end
    end

    # Contains the challenge details that you use to prove domain ownership.
    # Only one member is set, depending on the validation method.
    #
    # @note ValidationChallenge is a union - when returned from an API call exactly one value will be set and the returned type will be a subclass of ValidationChallenge corresponding to the set member.
    #
    # @!attribute [rw] email_validation_challenge
    #   Contains the email addresses used for email-based domain validation.
    #   @return [Types::EmailValidationChallenge]
    #
    # @!attribute [rw] dns_validation_challenge
    #   Contains the CNAME record that you must add to your DNS
    #   configuration to validate domain ownership using DNS validation.
    #   @return [Types::DnsValidationChallenge]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ValidationChallenge AWS API Documentation
    #
    class ValidationChallenge < Struct.new(
      :email_validation_challenge,
      :dns_validation_challenge,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class EmailValidationChallenge < ValidationChallenge; end
      class DnsValidationChallenge < ValidationChallenge; end
      class Unknown < ValidationChallenge; end
    end

    # Contains the validation method, validation status, and validation
    # challenge details for a domain. This structure appears in
    # DomainValidationSummary as both the active and requested validation
    # configuration.
    #
    # @!attribute [rw] validation_method
    #   The validation method for this configuration. Valid values:
    #
    #   * `DNS` – Validation using a CNAME record added to your DNS
    #     configuration.
    #
    #   * `EMAIL` – Validation using an approval email sent to domain
    #     contacts.
    #
    #   * `HTTP` – Validation using an HTTP resource placed on your web
    #     server.
    #   @return [String]
    #
    # @!attribute [rw] validation_challenge
    #   The validation challenge details for this configuration. The
    #   structure varies by validation method: for DNS validation, contains
    #   a `DnsValidationChallenge` with the CNAME record to add; for email
    #   validation, contains an `EmailValidationChallenge` with the
    #   validation email addresses.
    #   @return [Types::ValidationChallenge]
    #
    # @!attribute [rw] validation_status
    #   The validation status for this domain. Valid values:
    #
    #   * `PENDING_VALIDATION` – The domain is waiting for validation to
    #     complete.
    #
    #   * `SUCCESS` – Validation completed successfully.
    #
    #   * `FAILED` – Validation failed.
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ValidationConfiguration AWS API Documentation
    #
    class ValidationConfiguration < Struct.new(
      :validation_method,
      :validation_challenge,
      :validation_status)
      SENSITIVE = []
      include Aws::Structure
    end

    # The supplied input failed to satisfy constraints of an Amazon Web
    # Services service.
    #
    # @!attribute [rw] message
    #   @return [String]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ValidationException AWS API Documentation
    #
    class ValidationException < Struct.new(
      :message)
      SENSITIVE = []
      include Aws::Structure
    end

    # When a certificate is valid.
    #
    # @!attribute [rw] not_before
    #   The start of the validity period.
    #   @return [Time]
    #
    # @!attribute [rw] not_after
    #   The end of the validity period.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/ValidityWindow AWS API Documentation
    #
    class ValidityWindow < Struct.new(
      :not_before,
      :not_after)
      SENSITIVE = []
      include Aws::Structure
    end

    # Filters certificates by X.509 attributes.
    #
    # @note X509AttributeFilter is a union - when making an API calls you must set exactly one of the members.
    #
    # @!attribute [rw] subject
    #   Filter by certificate subject.
    #   @return [Types::SubjectFilter]
    #
    # @!attribute [rw] subject_alternative_name
    #   Filter by subject alternative names.
    #   @return [Types::SubjectAlternativeNameFilter]
    #
    # @!attribute [rw] extended_key_usage
    #   Filter by extended key usage.
    #   @return [String]
    #
    # @!attribute [rw] key_usage
    #   Filter by key usage.
    #   @return [String]
    #
    # @!attribute [rw] key_algorithm
    #   Filter by key algorithm.
    #   @return [String]
    #
    # @!attribute [rw] serial_number
    #   Filter by serial number.
    #   @return [String]
    #
    # @!attribute [rw] not_after
    #   Filter by certificate expiration date. The start date is inclusive.
    #   @return [Types::TimestampRange]
    #
    # @!attribute [rw] not_before
    #   Filter by certificate validity start date. The start date is
    #   inclusive.
    #   @return [Types::TimestampRange]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/X509AttributeFilter AWS API Documentation
    #
    class X509AttributeFilter < Struct.new(
      :subject,
      :subject_alternative_name,
      :extended_key_usage,
      :key_usage,
      :key_algorithm,
      :serial_number,
      :not_after,
      :not_before,
      :unknown)
      SENSITIVE = []
      include Aws::Structure
      include Aws::Structure::Union

      class Subject < X509AttributeFilter; end
      class SubjectAlternativeName < X509AttributeFilter; end
      class ExtendedKeyUsage < X509AttributeFilter; end
      class KeyUsage < X509AttributeFilter; end
      class KeyAlgorithm < X509AttributeFilter; end
      class SerialNumber < X509AttributeFilter; end
      class NotAfter < X509AttributeFilter; end
      class NotBefore < X509AttributeFilter; end
      class Unknown < X509AttributeFilter; end
    end

    # Contains X.509 certificate attributes extracted from the certificate.
    #
    # @!attribute [rw] issuer
    #   The distinguished name of the certificate issuer.
    #   @return [Types::DistinguishedName]
    #
    # @!attribute [rw] subject
    #   The distinguished name of the certificate subject.
    #   @return [Types::DistinguishedName]
    #
    # @!attribute [rw] subject_alternative_names
    #   One or more domain names (subject alternative names) included in the
    #   certificate. This list contains the domain names that are bound to
    #   the public key that is contained in the certificate. The subject
    #   alternative names include the canonical domain name (CN) of the
    #   certificate and additional domain names that can be used to connect
    #   to the website.
    #   @return [Array<Types::GeneralName>]
    #
    # @!attribute [rw] extended_key_usages
    #   Contains a list of Extended Key Usage X.509 v3 extension objects.
    #   Each object specifies a purpose for which the certificate public key
    #   can be used and consists of a name and an object identifier (OID).
    #   @return [Array<String>]
    #
    # @!attribute [rw] key_algorithm
    #   The algorithm that was used to generate the public-private key pair.
    #   @return [String]
    #
    # @!attribute [rw] key_usages
    #   A list of Key Usage X.509 v3 extension objects. Each object is a
    #   string value that identifies the purpose of the public key contained
    #   in the certificate. Possible extension values include
    #   DIGITAL\_SIGNATURE, KEY\_ENCHIPHERMENT, NON\_REPUDIATION, and more.
    #   @return [Array<String>]
    #
    # @!attribute [rw] serial_number
    #   The serial number assigned by the certificate authority.
    #   @return [String]
    #
    # @!attribute [rw] not_after
    #   The time after which the certificate is not valid.
    #   @return [Time]
    #
    # @!attribute [rw] not_before
    #   The time before which the certificate is not valid.
    #   @return [Time]
    #
    # @see http://docs.aws.amazon.com/goto/WebAPI/acm-2015-12-08/X509Attributes AWS API Documentation
    #
    class X509Attributes < Struct.new(
      :issuer,
      :subject,
      :subject_alternative_names,
      :extended_key_usages,
      :key_algorithm,
      :key_usages,
      :serial_number,
      :not_after,
      :not_before)
      SENSITIVE = []
      include Aws::Structure
    end

  end
end

