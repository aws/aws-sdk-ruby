Unreleased Changes
------------------

1.40.0 (2026-12-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.39.0 (2026-12-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.38.0 (2026-12-17)
------------------

* Feature - AWS DevOps Agent is now AWS Ops Agent. This release updates the service name in the SDK and API documentation. Service identifiers, endpoints, and SDK client names are unchanged.

1.37.0 (2026-12-15)
------------------

* Feature - Adds notification policies. Set notificationPolicy on AssociateService or UpdateAssociation to turn off an integration's notifications or filter them by priority, triage outcome and source.

1.36.0 (2026-12-14)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.35.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.34.0 (2026-12-02)
------------------

* Feature - AWS DevOps Agent adds Agent Space constellations, letting you link Agent Spaces as lead, member, dependency, or consumer so their agents can coordinate investigations across teams.

1.33.0 (2026-11-19)
------------------

* Feature - AWS DevOps Agent adds AWS Organizations support so that agent spaces can monitor member accounts across an organizational unit.

1.32.0 (2026-11-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.31.0 (2026-11-17)
------------------

* Feature - AWS DevOps Agent adds Code Change Risk Analysis capability and task types, and GetChat and UpdateChat operations to rename, archive, and unarchive chats and filter ListChats by archive status.

1.30.0 (2026-11-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.29.0 (2026-11-13)
------------------

* Feature - AWS DevOps Agent adds bidirectional communication for Microsoft Teams associations. Set msteams.bidirectional with an IAM role so the agent answers mentions in your Teams channels.

1.28.0 (2026-11-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.27.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.26.0 (2026-11-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.25.0 (2026-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.24.0 (2026-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.23.0 (2026-10-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.22.0 (2026-10-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.21.0 (2026-10-21)
------------------

* Feature - Adds support for Microsoft Teams as a notification service. Associations can now be created and updated with a Microsoft Teams team and channel configuration using the DevOps Agent API and SDKs.

1.20.0 (2026-10-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.19.0 (2026-10-19)
------------------

* Feature - Documentation update release for AWS service

1.18.0 (2026-10-12)
------------------

* Feature - Adds support for the includedData field in GetAgentSpace and ListAgentSpaces APIs

1.17.0 (2026-10-08)
------------------

* Feature - Adds release management associations with private network access to AWS DevOps Agent, and a releaseManagementAssociationId field on GitHub and GitLab associations. This helps release management agents (Release-readiness review and Release Testing) access customer resources that are behind a VPC.

1.16.0 (2026-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.15.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.14.0 (2026-08-31)
------------------

* Feature - Adds support for Slack bidirectional communication configuration in AWS DevOps Agent agent spaces.

1.13.0 (2026-08-26)
------------------

* Feature - AWS DevOps Agent now supports trigger filter groups for Release Readiness Review, letting you control when the capability auto-triggers based on webhook events and target branches.

1.12.0 (2026-08-25)
------------------

* Feature - Adds the UpdateApprovalAction API for resolving agent action approvals in AWS DevOps Agent agent spaces.

1.11.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.10.0 (2026-06-17)
------------------

* Feature - Adds support for Remote A2A (Agent-to-Agent) agent registration and management. Adds new Release Readiness Review and Release Testing capabilities. Adds support for Git managed skills in AWS DevOps Agent.

1.9.0 (2026-06-12)
------------------

* Feature - Adds support for Trigger CRUD APIs (CreateTrigger, GetTrigger, UpdateTrigger, DeleteTrigger, ListTriggers) for managing schedule-based automation triggers in DevOps Agent agent spaces.

1.8.0 (2026-06-08)
------------------

* Feature - Add Asset APIs for managing versioned assets and asset files in AWS DevOps Agent agent spaces.

1.7.0 (2026-05-27)
------------------

* Feature - Adding new BDD representation of endpoint ruleset

1.6.0 (2026-05-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.5.0 (2026-05-19)
------------------

* Feature - Added a new serviceType mcpserversigv4 service and association. This provides feature to register MCP sigv4 authorization based MCPs

1.4.0 (2026-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.3.0 (2026-04-16)
------------------

* Feature - Deprecate the userId from the Chat operations. This update also removes  support of AllowVendedLogDeliveryForResource API from AWS SDKs.

1.2.0 (2026-04-10)
------------------

* Feature - Devops Agent now supports associate Splunk, Datadog and custom MCP server to an Agent Space.

1.1.0 (2026-03-31)
------------------

* Feature - AWS DevOps Agent service General Availability release.

1.0.0 (2026-03-30)
------------------

* Feature - Initial release of `aws-sdk-devopsagent`.

