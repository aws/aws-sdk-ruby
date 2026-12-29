Unreleased Changes
------------------

1.113.0 (2026-12-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.112.0 (2026-12-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.111.0 (2026-12-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.110.0 (2026-12-14)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.109.0 (2026-12-09)
------------------

* Feature - Adds subscribedLocation (account ID and Region) support for identity-based subscriptions. Adds defaultSubscribedLocation to CreateSubscriptionRequest and subscribedLocation to CreateSubscriptionGrant, and returns them in the subscription, subscription request, and subscription grant APIs.

1.108.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.107.0 (2026-11-20)
------------------

* Feature - Amazon DataZone now supports detaching a project from its project profile via UpdateProject, specifying the environment blueprint ID in environment configuration user parameters, and transferring asset ownership from a source project to a target project via UpdateAssetOwner.

1.106.0 (2026-11-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.105.0 (2026-11-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.104.0 (2026-11-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.103.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.102.0 (2026-11-09)
------------------

* Feature - Adds support for Workday Data Connect and Workday Live Data Query connection types in Amazon DataZone connection APIs.

1.101.0 (2026-11-06)
------------------

* Feature - Adds support for updating OAuth 2.0 connection settings with UpdateConnection.

1.100.0 (2026-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.99.0 (2026-10-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.98.0 (2026-10-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.97.0 (2026-10-21)
------------------

* Feature - Added custom designations support with new CRUD APIs. The designation field in project membership and policy grant APIs supports a new enum for custom designations. These APIs also support a new field for custom designation id.

1.96.0 (2026-10-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.95.0 (2026-10-19)
------------------

* Feature - Adds SDK and CLI support for the Iceberg REST catalog connection types already available in Amazon SageMaker Unified Studio - ICEBERGRESTCATALOG, SNOWFLAKEICEBERGRESTCATALOG, and DATABRICKSICEBERGRESTCATALOG.

1.94.0 (2026-10-08)
------------------

* Feature - Adds support for multi-file notebook import. StartNotebookImport now accepts an s3Files source location with an ordered list of Amazon S3 objects, creating one notebook cell per file, plus a type field to create either a DATA or SQL notebook.

1.93.0 (2026-09-30)
------------------

* Feature - Support for setting notebook run notification configurations

1.92.0 (2026-09-24)
------------------

* Feature - Amazon DataZone now supports the TOOLING blueprint category on CreateEnvironmentBlueprint, UpdateEnvironmentBlueprint, GetEnvironmentBlueprint, and ListEnvironmentBlueprints, for custom tooling blueprints. CreateConnection now accepts roleArn in iamProperties.

1.91.0 (2026-09-18)
------------------

* Feature - Adds support for specifying Notebook type

1.90.0 (2026-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.89.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.88.0 (2026-08-27)
------------------

* Feature - Add cascadeDelete to DeleteDomain. When specified, DataZone recursively deletes all projects, environments, subscriptions, and their underlying AWS resources before removing the domain. Deletion progress is reported via deleteProgress and resource failures via failureReasons on GetDomain.

1.87.0 (2026-08-11)
------------------

* Feature - GetSubscriptionGrant now returns materialized asset scope name for mapping Lake Formation data cell filters or Redshift views to subscription grants.

1.86.0 (2026-07-31)
------------------

* Feature - Adding support for enhanced Git experience in Sagemaker Unified Studio.

1.85.0 (2026-07-23)
------------------

* Feature - Adds support for notebook sync with S3 ipynb files

1.84.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.83.0 (2026-06-30)
------------------

* Feature - Amazon DataZone now supports SNOWFLAKE as a connection type in the CreateConnection API, enabling metadata and lineage retrieval from Snowflake databases. Specify snowflakeProperties with connection details, a Secrets Manager secret, an Athena spill bucket, and an identity mapping for Snowflake.

1.82.0 (2026-06-15)
------------------

* Feature - Adds support for deleting lineage events in Amazon DataZone.

1.81.0 (2026-05-26)
------------------

* Feature - Added resourceConfigurations and allowUserProvidedConfigurations fields to environment blueprint configuration APIs, enabling customers who migrated from V1 to V2 domains to update resource configurations (such as lineage schedules) programmatically via the SDK.

1.80.0 (2026-05-22)
------------------

* Feature - Add support for VPC connection

1.79.0 (2026-05-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.78.0 (2026-05-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.77.0 (2026-05-14)
------------------

* Feature - Adds support for SageMaker Unified Studio notebook operations, including notebook import and export

1.76.0 (2026-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.75.0 (2026-04-30)
------------------

* Feature - Adds support for asynchronous notebook runs

1.74.0 (2026-04-23)
------------------

* Feature - Releasing For LakehouseProperties attributes in the Connections API's

1.73.0 (2026-04-16)
------------------

* Feature - Launching SMUS IAM domain SDK support

1.72.0 (2026-04-07)
------------------

* Feature - Update Configurations and registerS3AccessGrantLocation as public attributes for cfn

1.71.0 (2026-03-31)
------------------

* Feature - Adds environmentConfigurationName field to CreateEnvironmentInput and UpdateEnvironmentInput, so that Domain Owners can now recover orphaned environments by recreating deleted configurations with the same name, and will auto-recover orphaned environments

1.70.0 (2026-03-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.69.0 (2026-03-03)
------------------

* Feature - Adding QueryGraph operation to DataZone SDK

1.68.0 (2026-02-23)
------------------

* Feature - Add workflow properties support to connections APIs

1.67.0 (2026-01-23)
------------------

* Feature - Added api for deleting data export configuration for a domain

1.66.0 (2026-01-16)
------------------

* Feature - This release adds support for numeric filtering and complex free-text searches cases for the Search and SearchListings APIs.

1.65.0 (2026-01-13)
------------------

* Feature - Adds support for IAM role subscriptions to Glue table listings via CreateSubscriptionRequest API. Also adds owningIamPrincipalArn filter to List APIs and subscriptionGrantCreationMode parameter to subscription target APIs for controlling grant creation behavior.

1.64.0 (2026-01-08)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.63.0 (2026-01-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.62.0 (2025-12-02)
------------------

* Feature - Amazon DataZone now supports exporting Catalog datasets as Amazon S3 tables, and provides automatic business glossary term suggestions for data assets.

1.61.0 (2025-11-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.60.0 (2025-11-19)
------------------

* Feature - Amazon DataZone now supports business metadata (readme and metadata forms) at the individual attribute (column) level, a new rule type for glossary terms, and the ability to update the owner of the root domain unit.

1.59.0 (2025-11-14)
------------------

* Feature - Adds support for granting read and write access to Amazon S3 general purpose buckets using CreateSubscriptionRequest and AcceptSubscriptionRequest APIs. Also adds search filters for SSOUser and SSOGroup to ListSubscriptions APIs and deprecates "sortBy" parameter for ListSubscriptions APIs.

1.58.0 (2025-11-10)
------------------

* Feature - Remove trackingServerName from DataZone Connection MLflowProperties

1.57.0 (2025-11-05)
------------------

* Feature - Added support for Project Resource Tags

1.56.0 (2025-10-24)
------------------

* Feature - This release adds support for MLflow connections Creation in DataZone

1.55.0 (2025-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.54.0 (2025-10-14)
------------------

* Feature - Support creating scoped and trustedIdentityPropagation enabled connections.

1.53.0 (2025-09-30)
------------------

* Feature - This release adds support for creation of EMR on EKS Connections in Amazon DataZone.

1.52.0 (2025-09-11)
------------------

* Feature - adding IAM principal id to IAM user profile details

1.51.0 (2025-09-09)
------------------

* Feature - Adds support for custom blueprints

1.50.0 (2025-08-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.49.0 (2025-08-25)
------------------

* Feature - Releasing the following features - Asset classification that lets users use restricted terms for classifying assets if they have the right permissions. Also adding a new enum value "Moving" to project status.

1.48.0 (2025-08-20)
------------------

* Feature - This release supports policy grant identifier for cloud formation integration

1.47.0 (2025-08-13)
------------------

* Feature - Adds support for account pools and project profile account decoupling

1.46.0 (2025-08-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.45.0 (2025-07-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.44.0 (2025-07-24)
------------------

* Feature - This release adds support for 1) highlighting relevant text in returned results for Search and SearchListings APIs and 2) returning aggregated counts of values for specified attributes for SearchListings API.

1.43.0 (2025-07-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.42.0 (2025-07-15)
------------------

* Feature - Removing restriction of environment profile identifier as required field, S3 feature release

1.41.0 (2025-07-01)
------------------

* Feature - Add support for the new optional domain-unit-id parameter in the UpdateProject API.

1.40.0 (2025-06-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.39.0 (2025-05-12)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.38.0 (2025-05-05)
------------------

* Feature - This release adds a new authorization policy to control the usage of custom AssetType when creating an Asset. Customer can now add new grant(s) of policyType USE_ASSET_TYPE for custom AssetTypes to apply authorization policy to projects members and domain unit owners.

1.37.0 (2025-05-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.36.0 (2025-04-11)
------------------

* Feature - Raise hard limit of authorized principals per SubscriptionTarget from 10 to 20.

1.35.0 (2025-03-27)
------------------

* Feature - This release adds new action type of Create Listing Changeset for the Metadata Enforcement Rule feature.

1.34.0 (2025-03-21)
------------------

* Feature - Add support for overriding selection of default AWS IAM Identity Center instance as part of Amazon DataZone domain APIs.

1.33.0 (2025-03-13)
------------------

* Feature - This release adds support to update projects and environments

1.32.0 (2025-02-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.31.0 (2025-02-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.30.0 (2025-01-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.29.0 (2024-12-03)
------------------

* Feature - Adds support for Connections, ProjectProfiles, and JobRuns APIs. Supports the new Lineage feature at GA. Adjusts optionality of a parameter for DataSource and SubscriptionTarget APIs which may adjust types in some clients.

1.28.0 (2024-11-20)
------------------

* Feature - This release supports Metadata Enforcement Rule feature for Create Subscription Request action.

1.27.0 (2024-10-18)
------------------

* Feature - Adding the following project member designations: PROJECT_CATALOG_VIEWER, PROJECT_CATALOG_CONSUMER and PROJECT_CATALOG_STEWARD in the CreateProjectMembership API and PROJECT_CATALOG_STEWARD designation in the AddPolicyGrant API.

1.26.0 (2024-09-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.25.0 (2024-09-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.24.0 (2024-09-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.23.0 (2024-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.22.0 (2024-09-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.21.0 (2024-09-03)
------------------

* Feature - Add support to let data publisher specify a subset of the data asset that a subscriber will have access to based on the asset filters provided, when accepting a subscription request.

1.20.0 (2024-08-30)
------------------

* Feature - Amazon DataZone now adds new governance capabilities of Domain Units for organization within your Data Domains, and Authorization Policies for tighter controls.

1.19.0 (2024-08-28)
------------------

* Feature - Update regex to include dot character to be consistent with IAM role creation in the authorized principal field for create and update subscription target.

1.18.0 (2024-08-05)
------------------

* Feature - This releases Data Product feature. Data Products allow grouping data assets into cohesive, self-contained units for ease of publishing for data producers, and ease of finding and accessing for data consumers.

1.17.0 (2024-07-25)
------------------

* Feature - Introduces GetEnvironmentCredentials operation to SDK

1.16.0 (2024-07-23)
------------------

* Feature - This release removes the deprecated dataProductItem field from Search API output.

1.15.0 (2024-07-22)
------------------

* Feature - This release adds 1/ support of register S3 locations of assets in AWS Lake Formation hybrid access mode for DefaultDataLake blueprint. 2/ support of CRUD operations for Asset Filters.

1.14.0 (2024-07-09)
------------------

* Feature - This release deprecates dataProductItem field from SearchInventoryResultItem, along with some unused DataProduct shapes

1.13.0 (2024-07-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.12.0 (2024-06-27)
------------------

* Feature - This release supports the data lineage feature of business data catalog in Amazon DataZone.

1.11.0 (2024-06-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.10.0 (2024-06-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.9.0 (2024-06-14)
------------------

* Feature - This release introduces a new default service blueprint for custom environment creation.

1.8.0 (2024-06-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.7.0 (2024-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.6.0 (2024-04-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.5.0 (2024-04-03)
------------------

* Feature - This release supports the feature of dataQuality to enrich asset with dataQualityResult in Amazon DataZone.

1.4.0 (2024-01-30)
------------------

* Feature - Add new skipDeletionCheck to DeleteDomain. Add new skipDeletionCheck to DeleteProject which also automatically deletes dependent objects

1.3.0 (2024-01-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.2.0 (2023-11-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.1.0 (2023-11-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.0.0 (2023-10-04)
------------------

* Feature - Initial release of `aws-sdk-datazone`.

