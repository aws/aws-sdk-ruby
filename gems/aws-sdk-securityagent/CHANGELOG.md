Unreleased Changes
------------------

1.43.0 (2026-12-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.42.0 (2026-12-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.41.0 (2026-12-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.40.0 (2026-12-14)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.39.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.38.0 (2026-11-19)
------------------

* Feature - This release exposes additional per-job metadata within code remediation tasks.

1.37.0 (2026-11-18)
------------------

* Feature - This release adds support for resuming a paused penetration test job from its last saved checkpoint.

1.36.0 (2026-11-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.35.0 (2026-11-12)
------------------

* Feature - Adds support for cleanup strategy in CreatePentestInput and UpdatePentestInput.

1.34.0 (2026-11-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.33.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.32.0 (2026-11-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.31.0 (2026-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.30.0 (2026-11-05)
------------------

* Feature - Adds support for IAM Identity Center groups as Agent Space members. CreateMembership, DeleteMembership, and ListMemberships now accept the GROUP member type. ListMemberships can filter by USER, GROUP, or ALL, and returns group display name and description.

1.29.0 (2026-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.28.0 (2026-10-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.27.0 (2026-10-28)
------------------

* Feature - Adds support for attaching client certificates for mutual TLS (mTLS) authentication to penetration test target endpoints via the new ClientCertificates field on Assets, enabling pentesting of endpoints that require client certificate authentication.

1.26.0 (2026-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.25.0 (2026-10-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.24.0 (2026-10-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.23.0 (2026-10-12)
------------------

* Feature - Adds support for Jira integration provider in AWS Security Agent.

1.22.0 (2026-10-09)
------------------

* Feature - Adds a test scope field to specify whether a pentest targets a web application or a generative AI application.

1.21.0 (2026-10-08)
------------------

* Feature - Include model field for suggested remediation steps as part of findings

1.20.0 (2026-10-02)
------------------

* Feature - Adds trigger filters that control which pull request events, target branches, and labels start an automatic code review.

1.19.0 (2026-09-29)
------------------

* Feature - Adds support for Azure DevOps and Bitbucket Data Center integration providers.

1.18.0 (2026-09-28)
------------------

* Feature - Run automated penetration tests directly from your CI-CD pipeline to scan code changes before they ship, gating deployments on the findings

1.17.0 (2026-09-25)
------------------

* Feature - This release adds the ListActorMessages operation, which returns the multi-factor authentication messages received at an actor's server-generated email address

1.16.0 (2026-09-24)
------------------

* Feature - Added support for Confluence export, enabling customers to publish security findings to Confluence pages.

1.15.0 (2026-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.14.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.13.0 (2026-08-24)
------------------

* Feature - Adding private and self-signed certificate configuration support for penetration tests

1.12.0 (2026-08-13)
------------------

* Feature - Add support for setting a maximum task-hour budget cap on penetration tests and code reviews, and for revalidating previously reported findings via a new REVALIDATION job type.

1.11.0 (2026-08-07)
------------------

* Feature - Added enableEmailMfa input field on Actor to enable email-based MFA during penetration tests. When enabled, a server-generated mfaForwardingAddress is returned. Set up a forwarding rule in your email provider to forward MFA emails to this address so the agent can complete email-based MFA login flows

1.10.0 (2026-07-30)
------------------

* Feature - Adds support for providing a branch override when configured integrated repositories

1.9.0 (2026-07-27)
------------------

* Feature - AWS Security Agent adds a new task hours field that reflects the active work done for a task.

1.8.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.7.0 (2026-06-17)
------------------

* Feature - Updated AWS Security Agent SDK model with new APIs for threat modeling, code review, security requirements, and additional integration providers.

1.6.0 (2026-05-28)
------------------

* Feature - Adding new BDD representation of endpoint ruleset

1.5.0 (2026-05-22)
------------------

* Feature - Adds support for verification scripts on penetration test findings. Customers can now download executable scripts to independently reproduce confirmed vulnerabilities, with instructions and required environment variables provided for each finding.

1.4.0 (2026-05-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.3.0 (2026-05-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.2.0 (2026-05-13)
------------------

* Feature - Add support for code reviews, a new resource type that enables automated security-focused static analysis of source code repositories.

1.1.0 (2026-05-04)
------------------

* Feature - AWS Security Agent is adding a new target domain verification method for private VPC penetration testing. Additionally, the target domain resource will now have a verification status reason field to surface additional details about domain verification

1.0.0 (2026-03-31)
------------------

* Feature - Initial release of `aws-sdk-securityagent`.

