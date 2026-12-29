Unreleased Changes
------------------

1.267.0 (2026-12-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.266.0 (2026-12-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.265.0 (2026-12-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.264.0 (2026-12-16)
------------------

* Feature - Managed Instances now lets you configure the volume type, IOPS, and throughput of the Amazon EBS data volume on each instance. Match storage performance to your containerized workloads, speeding up I-O-intensive apps while avoiding paying for performance you don't need.

1.263.0 (2026-12-14)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.262.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.261.0 (2026-11-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.260.0 (2026-11-16)
------------------

* Feature - Amazon ECS gateway connectors now support a configurable deregistration delay (0-3600 seconds, default 300 seconds).

1.259.0 (2026-11-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.258.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.257.0 (2026-11-09)
------------------

* Feature - Amazon ECS Managed Instances now supports isolated and confidential tasks, which run in AWS Nitro Sandboxes. Configure them with trustedExecutionConfiguration in task definitions and nitroEnclavesEnabled in capacity providers.

1.256.0 (2026-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.255.0 (2026-11-04)
------------------

* Feature - Amazon ECS Managed Instances now supports the json-file log driver in task definitions. Daemon task definition volumes also support logDriverVolumeConfiguration, letting managed daemons read those logs.

1.254.0 (2026-10-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.253.0 (2026-10-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.252.0 (2026-10-27)
------------------

* Feature - ECS now supports GPU sharing via NVIDIA Multi-Process Service (MPS) on ECS Managed Instances and ECS EC2, allowing multiple ECS tasks to share a single Nvidia GPU for improved utilization.

1.251.0 (2026-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.250.0 (2026-10-20)
------------------

* Feature - ECS Service Gateway makes it easier for developers to deploy ECS services without having to worry about complex ingress networking constructs.

1.249.0 (2026-10-19)
------------------

* Feature - Adds support for configurable envoy application log levels. Customers can now debug network connectivity issues with their task's sidecar envoys.

1.248.0 (2026-09-30)
------------------

* Feature - Releasing VPCL for BlueGreen ecs deployments.

1.247.0 (2026-09-11)
------------------

* Feature - This feature adds support for setting the cpu architecture type that should be used to launch tasks for an Express Gateway Service.

1.246.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.245.0 (2026-09-03)
------------------

* Feature - Adds a critical parameter to the Amazon ECS managed daemon APIs that controls whether a daemon task failure drains the container instance. Non-critical daemon failures no longer drain the instance or block instance registration.

1.244.0 (2026-08-28)
------------------

* Feature - Amazon Elastic Container Service - This release adds support for early success criteria on ECS rolling deployments, letting deployment complete once a configurable percentage of tasks are healthy, with configurable BLOCKING (required) or DEFERRED (asynchronous) cleanup of previous service revisions.

1.243.0 (2026-08-05)
------------------

* Feature - New enum values added for Agent Connectivity issues

1.242.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.241.0 (2026-07-08)
------------------

* Feature - Amazon ECS now automatically detects the correct CPU architecture for Express Mode services.

1.240.0 (2026-06-30)
------------------

* Feature - Updated threshold configuration documentation.

1.239.0 (2026-06-29)
------------------

* Feature - Amazon ECS now supports customizable deployment circuit breaker configurations. Customers can now define the failure threshold or control the failure counting mechanism.

1.238.0 (2026-06-18)
------------------

* Feature - Amazon ECS services now support high resolution (20 second) CloudWatch metrics for CPUUtilization and MemoryUtilization. Use these metrics for faster service auto scaling.

1.237.0 (2026-06-17)
------------------

* Feature - Releasing the ability to bring-your-own task-definition for CreateExpressGatewayService and UpdateGatewayExpressService

1.236.0 (2026-06-10)
------------------

* Feature - Amazon ECS Managed Daemon task definitions now support pidMode and ipcMode parameters. Set shared to allow daemons to share PID or IPC namespaces with co-located tasks on Managed Instances, enabling process tracing and shared memory communication.

1.235.0 (2026-06-01)
------------------

* Feature - Adding new BDD representation of endpoint ruleset

1.234.0 (2026-05-27)
------------------

* Feature - Add support for Neuron device resource requirements for Amazon ECS

1.233.0 (2026-05-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.232.0 (2026-05-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.231.0 (2026-05-18)
------------------

* Feature - Amazon ECS now supports Pause lifecycle hooks for service deployments, allowing customers to automatically pause deployments at specified stages and use the new ContinueServiceDeployment API to continue or roll back with confidence.

1.230.0 (2026-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.229.0 (2026-04-22)
------------------

* Feature - GPU health monitoring and auto-repair for ECS Managed Instances

1.228.0 (2026-04-10)
------------------

* Feature - Minor updates to exceptions for completeness

1.227.0 (2026-04-07)
------------------

* Feature - This release provides the functionality of mounting Amazon S3 Files to Amazon ECS tasks by adding support for the new S3FilesVolumeConfiguration parameter in ECS RegisterTaskDefinition API.

1.226.0 (2026-04-01)
------------------

* Feature - Amazon ECS now supports Managed Daemons with dedicated APIs for registering daemon task definitions, creating daemons, and managing daemon deployments.

1.225.0 (2026-03-30)
------------------

* Feature - Adding Local Storage support for ECS Managed Instances by introducing a new field "localStorageConfiguration" for CreateCapacityProvider and UpdateCapacityProvider APIs.

1.224.0 (2026-03-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.223.0 (2026-03-16)
------------------

* Feature - Amazon ECS now supports configuring whether tags are propagated to the EC2 Instance Metadata Service (IMDS) for instances launched by the Managed Instances capacity provider. This gives customers control over tag visibility in IMDS when using ECS Managed Instances.

1.222.0 (2026-02-26)
------------------

* Feature - Adding support for Capacity Reservations for ECS Managed Instances by introducing a new "capacityOptionType" value of "RESERVED" and new field "capacityReservations" for CreateCapacityProvider and UpdateCapacityProvider APIs.

1.221.0 (2026-02-20)
------------------

* Feature - Migrated to Smithy. No functional changes

1.220.0 (2026-01-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.219.0 (2026-01-15)
------------------

* Feature - Adds support for configuring FIPS in AWS GovCloud (US) Regions via a new ECS Capacity Provider field fipsEnabled. When enabled, instances launched by the capacity provider will use a FIPS-140 enabled AMI. Instances will use FIPS-140 compliant cryptographic modules and AWS FIPS endpoints.

1.218.0 (2026-01-08)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.217.0 (2026-01-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.216.0 (2025-12-18)
------------------

* Feature - Adding support for Event Windows via a new ECS account setting "fargateEventWindows". When enabled, ECS Fargate will use the configured event window for patching tasks. Introducing "CapacityOptionType" for CreateCapacityProvider API, allowing support for Spot capacity for ECS Managed Instances.

1.215.0 (2025-12-05)
------------------

* Feature - Updating stop-task API to encapsulate containers with custom stop signal

1.214.0 (2025-11-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.213.0 (2025-11-20)
------------------

* Feature - Launching Amazon ECS Express Mode - a new feature that enables developers to quickly launch highly available, scalable containerized applications with a single command.

1.212.0 (2025-11-19)
------------------

* Feature - Added support for Amazon ECS Managed Instances infrastructure optimization configuration.

1.211.0 (2025-11-03)
------------------

* Feature - Documentation-only update for LINEAR and CANARY deployment strategies.

1.210.0 (2025-10-30)
------------------

* Feature - Amazon ECS Service Connect now supports Envoy access logs, providing deeper observability into request-level traffic patterns and service interactions.

1.209.0 (2025-10-28)
------------------

* Feature - Amazon ECS supports native linear and canary service deployments, allowing you to shift traffic in increments for more control.

1.208.0 (2025-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.207.0 (2025-10-01)
------------------

* Feature - This is a documentation only Amazon ECS release that adds additional information for health checks.

1.206.0 (2025-09-30)
------------------

* Feature - This release adds support for Managed Instances on Amazon ECS.

1.205.0 (2025-09-11)
------------------

* Feature - This release supports hook details for Amazon ECS lifecycle hooks.

1.204.0 (2025-09-05)
------------------

* Feature - This is a documentation only release that adds additional information for Amazon ECS Availability Zone rebalancing.

1.203.0 (2025-08-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.202.0 (2025-08-21)
------------------

* Feature - This is a documentation only release that adds additional information for the update-service request parameters.

1.201.0 (2025-08-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.200.0 (2025-07-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.199.0 (2025-07-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.198.0 (2025-07-16)
------------------

* Feature - This release removes hookDetails for the Amazon ECS native blue/green deployments.

1.197.0 (2025-07-15)
------------------

* Feature - Amazon ECS supports native blue/green deployments, allowing you to validate new service revisions before directing production traffic to them.

1.196.0 (2025-06-25)
------------------

* Feature - Updates for change to Amazon ECS default log driver mode from blocking to non-blocking

1.195.0 (2025-06-20)
------------------

* Feature - Add ECS support for Windows Server 2025

1.194.0 (2025-06-12)
------------------

* Feature - This Amazon ECS  release supports updating the capacityProviderStrategy parameter in update-service.

1.193.0 (2025-06-02)
------------------

* Feature - Updates Amazon ECS documentation to include note for upcoming default log driver mode change.

1.192.0 (2025-05-16)
------------------

* Feature - This is an Amazon ECs documentation only release to support the change of the container exit "reason" field from 255 characters to 1024 characters.

1.191.0 (2025-05-13)
------------------

* Feature - This release extends functionality for Amazon EBS volumes attached to Amazon ECS tasks by adding support for the new EBS volumeInitializationRate parameter in ECS RunTask/StartTask/CreateService/UpdateService APIs.

1.190.0 (2025-05-12)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.189.0 (2025-05-05)
------------------

* Feature - Add support to roll back an In_Progress ECS Service Deployment

1.188.0 (2025-05-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.187.0 (2025-04-25)
------------------

* Feature - Documentation only release for Amazon ECS.

1.186.0 (2025-04-24)
------------------

* Feature - Documentation only release for Amazon ECS

1.185.0 (2025-04-23)
------------------

* Feature - Add support to roll back an In_Progress ECS Service Deployment

1.184.0 (2025-04-17)
------------------

* Feature - Adds a new AccountSetting - defaultLogDriverMode for ECS.

1.183.0 (2025-04-02)
------------------

* Feature - This is an Amazon ECS documentation only update to address various tickets.

1.182.0 (2025-03-28)
------------------

* Feature - This is an Amazon ECS documentation only release that addresses tickets.

1.181.0 (2025-03-11)
------------------

* Feature - This is a documentation only update for Amazon ECS to address various tickets.

1.180.0 (2025-02-19)
------------------

* Feature - This is a documentation only release for Amazon ECS that supports the CPU task limit increase.

1.179.0 (2025-02-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.178.0 (2025-02-13)
------------------

* Feature - This is a documentation only release to support migrating Amazon ECS service ARNs to the long ARN format.

1.177.0 (2025-02-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.176.0 (2025-01-16)
------------------

* Feature - The release addresses Amazon ECS documentation tickets.

1.175.0 (2025-01-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.174.0 (2025-01-03)
------------------

* Feature - Adding SDK reference examples for Amazon ECS operations.

1.173.0 (2024-12-17)
------------------

* Feature - Added support for enableFaultInjection task definition parameter which can be used to enable Fault Injection feature on ECS tasks.

1.172.0 (2024-12-09)
------------------

* Feature - This is a documentation only update to address various tickets for Amazon ECS.

1.171.0 (2024-12-02)
------------------

* Feature - This release adds support for Container Insights with Enhanced Observability for Amazon ECS.

1.170.0 (2024-11-20)
------------------

* Feature - This release adds support for the Availability Zone rebalancing feature on Amazon ECS.

1.169.0 (2024-11-19)
------------------

* Feature - This release introduces support for configuring the version consistency feature for individual containers defined within a task definition. The configuration allows to specify whether ECS should resolve the container image tag specified in the container definition to an image digest.

1.168.0 (2024-11-18)
------------------

* Feature - This release adds support for adding VPC Lattice configurations in ECS CreateService/UpdateService APIs. The configuration allows for associating VPC Lattice target groups with ECS Services.

1.167.0 (2024-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.166.0 (2024-10-30)
------------------

* Feature - This release supports service deployments and service revisions which provide a comprehensive view of your Amazon ECS service history.

1.165.0 (2024-10-24)
------------------

* Feature - This release adds support for EBS volumes attached to Amazon ECS Windows tasks running on EC2 instances.

1.164.0 (2024-10-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.163.0 (2024-10-17)
------------------

* Feature - This is an Amazon ECS documentation only update to address tickets.

1.162.0 (2024-10-10)
------------------

* Feature - This is a documentation only release that updates to documentation to let customers know that Amazon Elastic Inference is no longer available.

1.161.0 (2024-09-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.160.0 (2024-09-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.159.0 (2024-09-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.158.0 (2024-09-17)
------------------

* Feature - This is a documentation only release to address various tickets.

1.157.0 (2024-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.156.0 (2024-09-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.155.0 (2024-09-03)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.154.0 (2024-08-20)
------------------

* Feature - Documentation only release to address various tickets

1.153.0 (2024-08-15)
------------------

* Feature - This release introduces a new ContainerDefinition configuration to support the customer-managed keys for ECS container restart feature.

1.152.0 (2024-08-02)
------------------

* Feature - Add v2 smoke tests and smithy smokeTests trait for SDK testing.

1.151.0 (2024-07-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.150.0 (2024-06-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.149.0 (2024-06-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.148.0 (2024-06-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.147.0 (2024-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.146.0 (2024-04-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.145.0 (2024-04-02)
------------------

* Feature - Documentation only update for Amazon ECS.

1.144.0 (2024-03-26)
------------------

* Feature - This is a documentation update for Amazon ECS.

1.143.0 (2024-03-25)
------------------

* Feature - Documentation only update for Amazon ECS.

1.142.0 (2024-02-09)
------------------

* Feature - Documentation only update for Amazon ECS.

1.141.0 (2024-02-06)
------------------

* Feature - This release is a documentation only update to address customer issues.

1.140.0 (2024-01-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.139.0 (2024-01-24)
------------------

* Feature - Documentation updates for Amazon ECS.

1.138.0 (2024-01-22)
------------------

* Feature - This release adds support for Transport Layer Security (TLS) and Configurable Timeout to ECS Service Connect. TLS facilitates privacy and data security for inter-service communications, while Configurable Timeout allows customized per-request timeout and idle timeout for Service Connect services.

1.137.0 (2024-01-11)
------------------

* Feature - This release adds support for adding an ElasticBlockStorage volume configurations in ECS RunTask/StartTask/CreateService/UpdateService APIs. The configuration allows for attaching EBS volumes to ECS Tasks.

1.136.0 (2024-01-04)
------------------

* Feature - This release adds support for managed instance draining which facilitates graceful termination of Amazon ECS instances.

1.135.0 (2023-11-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.134.0 (2023-11-27)
------------------

* Feature - Adds a new 'type' property to the Setting structure. Adds a new AccountSetting - guardDutyActivate for ECS.

1.133.0 (2023-11-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.132.0 (2023-11-13)
------------------

* Feature - Adds a Client Token parameter to the ECS RunTask API. The Client Token parameter allows for idempotent RunTask requests.

1.131.0 (2023-10-17)
------------------

* Feature - Documentation only updates to address Amazon ECS tickets.

1.130.0 (2023-09-27)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.129.0 (2023-09-05)
------------------

* Feature - Documentation only update for Amazon ECS.

1.128.0 (2023-08-31)
------------------

* Feature - This release adds support for an account-level setting that you can use to configure the number of days for AWS Fargate task retirement.

1.127.0 (2023-08-04)
------------------

* Feature - This is a documentation update to address various tickets.

1.126.0 (2023-07-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.125.0 (2023-07-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.124.0 (2023-06-30)
------------------

* Feature - Added new field  "credentialspecs" to the ecs task definition to support gMSA of windows/linux in both domainless and domain-joined mode

1.123.0 (2023-06-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.122.0 (2023-06-19)
------------------

* Feature - Documentation only update to address various tickets.

1.121.0 (2023-06-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.120.0 (2023-05-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.119.0 (2023-05-18)
------------------

* Feature - Documentation only release to address various tickets.

1.118.0 (2023-05-04)
------------------

* Feature - Documentation update for new error type NamespaceNotFoundException for CreateCluster and UpdateCluster

1.117.0 (2023-05-02)
------------------

* Feature - Documentation only update to address Amazon ECS tickets.

1.116.0 (2023-04-21)
------------------

* Feature - Documentation update to address various Amazon ECS tickets.

1.115.0 (2023-04-19)
------------------

* Feature - This release supports the Account Setting "TagResourceAuthorization" that allows for enhanced Tagging security controls.

1.114.0 (2023-04-14)
------------------

* Feature - This release supports  ephemeral storage for AWS Fargate Windows containers.

1.113.0 (2023-04-10)
------------------

* Feature - This release adds support for enabling FIPS compliance on Amazon ECS Fargate tasks

1.112.0 (2023-04-05)
------------------

* Feature - This is a document only updated to add information about Amazon Elastic Inference (EI).

1.111.0 (2023-02-23)
------------------

* Feature - This release supports deleting Amazon ECS task definitions that are in the INACTIVE state.

1.110.0 (2023-01-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

* Issue - Replace runtime endpoint resolution approach with generated ruby code.

1.109.0 (2022-12-19)
------------------

* Feature - This release adds support for alarm-based rollbacks in ECS, a new feature that allows customers to add automated safeguards for Amazon ECS service rolling updates.

1.108.0 (2022-12-15)
------------------

* Feature - This release adds support for container port ranges in ECS, a new capability that allows customers to provide container port ranges to simplify use cases where multiple ports are in use in a container. This release updates TaskDefinition mutation APIs and the Task description APIs.

1.107.0 (2022-12-02)
------------------

* Feature - Documentation updates for Amazon ECS

1.106.0 (2022-11-28)
------------------

* Feature - This release adds support for ECS Service Connect, a new capability that simplifies writing and operating resilient distributed applications. This release updates the TaskDefinition, Cluster, Service mutation APIs with Service connect constructs and also adds a new ListServicesByNamespace API.

1.105.0 (2022-11-10)
------------------

* Feature - This release adds support for task scale-in protection with updateTaskProtection and getTaskProtection APIs. UpdateTaskProtection API can be used to protect a service managed task from being terminated by scale-in events and getTaskProtection API to get the scale-in protection status of a task.

1.104.0 (2022-10-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.103.0 (2022-10-13)
------------------

* Feature - Documentation update to address tickets.

1.102.0 (2022-10-04)
------------------

* Feature - Documentation updates to address various Amazon ECS tickets.

1.101.0 (2022-09-16)
------------------

* Feature - This release supports new task definition sizes.

1.100.0 (2022-06-21)
------------------

* Feature - Amazon ECS UpdateService now supports the following parameters: PlacementStrategies, PlacementConstraints and CapacityProviderStrategy.

1.99.0 (2022-03-22)
------------------

* Feature - Documentation only update to address tickets

1.98.0 (2022-03-15)
------------------

* Feature - Documentation only update to address tickets

1.97.0 (2022-03-07)
------------------

* Feature - Amazon ECS UpdateService API now supports additional parameters: loadBalancers, propagateTags, enableECSManagedTags, and serviceRegistries

1.96.0 (2022-02-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.95.0 (2022-02-03)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.94.0 (2022-01-05)
------------------

* Feature - Documentation update for ticket fixes.

1.93.0 (2021-12-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.92.0 (2021-11-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.91.0 (2021-11-23)
------------------

* Feature - Documentation update for ARM support on Amazon ECS.

1.90.0 (2021-11-10)
------------------

* Feature - This release adds support for container instance health.

1.89.0 (2021-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.88.0 (2021-10-28)
------------------

* Feature - Amazon ECS now supports running Fargate tasks on Windows Operating Systems Families which includes Windows Server 2019 Core and Windows Server 2019 Full.

1.87.0 (2021-10-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.86.0 (2021-10-12)
------------------

* Feature - Documentation only update to address tickets.

1.85.0 (2021-09-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.84.0 (2021-08-11)
------------------

* Feature - Documentation updates for ECS.

1.83.0 (2021-07-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.82.0 (2021-07-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.81.0 (2021-07-15)
------------------

* Feature - Documentation updates for support of awsvpc mode on Windows.

1.80.0 (2021-06-02)
------------------

* Feature - Documentation updates for Amazon ECS.

1.79.0 (2021-05-26)
------------------

* Feature - The release adds support for registering External instances to your Amazon ECS clusters.

1.78.0 (2021-05-10)
------------------

* Feature - This release contains updates for Amazon ECS.

1.77.0 (2021-04-29)
------------------

* Feature - Add support for EphemeralStorage on TaskDefinition and TaskOverride

1.76.0 (2021-03-15)
------------------

* Feature - This is for ecs exec feature release which includes two new APIs - execute-command and update-cluster and an AWS CLI customization for execute-command API

1.75.0 (2021-03-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.74.0 (2021-02-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.73.0 (2021-01-19)
------------------

* Feature - This release adds support to include task definition metadata information such as registeredAt, deregisteredAt, registeredBy as part of DescribeTaskDefinition API.

1.72.0 (2020-11-23)
------------------

* Feature - This release adds support for updating capacity providers, specifying custom instance warmup periods for capacity providers, and using deployment circuit breaker for your ECS Services.

1.71.0 (2020-11-09)
------------------

* Feature - This release provides native support for specifying Amazon FSx for Windows File Server file systems as volumes in your Amazon ECS task definitions.

1.70.0 (2020-09-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.69.0 (2020-09-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.68.0 (2020-08-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.67.0 (2020-07-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.66.0 (2020-06-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.65.0 (2020-06-11)
------------------

* Feature - This release adds support for deleting capacity providers.

* Issue - Republish previous version with correct dependency on `aws-sdk-core`.

1.64.0 (2020-06-10)
------------------

* Issue - This version has been yanked. (#2327).
* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.63.0 (2020-05-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.62.0 (2020-05-18)
------------------

* Feature - This release adds support for specifying environment files to add environment variables to your containers.

1.61.0 (2020-05-07)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.60.0 (2020-04-08)
------------------

* Feature - This release provides native support for specifying Amazon EFS file systems as volumes in your Amazon ECS task definitions.

1.59.0 (2020-03-16)
------------------

* Feature - This release adds the ability to update the task placement strategy and constraints for Amazon ECS services.

1.58.0 (2020-03-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.57.0 (2020-01-24)
------------------

* Feature - This release provides support for tagging Amazon ECS task sets for services using external deployment controllers.

1.56.0 (2020-01-17)
------------------

* Feature - This release provides a public preview for specifying Amazon EFS file systems as volumes in your Amazon ECS task definitions.

1.55.0 (2019-12-17)
------------------

* Feature - Documentation updates for Amazon ECS.

1.54.0 (2019-12-03)
------------------

* Feature - This release supports ECS Capacity Providers, Fargate Spot, and ECS Cluster Auto Scaling.  These features enable new ways for ECS to manage compute capacity used by tasks.

1.53.0 (2019-11-20)
------------------

* Feature - Added support for CPU and memory task-level overrides on the RunTask and StartTask APIs.  Added location information to Tasks.

1.52.0 (2019-10-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.51.0 (2019-09-27)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) removes FirelensConfiguration from the DescribeTask output during the FireLens public preview.

1.50.0 (2019-09-19)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for container image manifest digests. This enables you to identify all tasks launched using a container image pulled from ECR in order to correlate what was built with where it is running.

1.49.0 (2019-09-03)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for attaching Amazon Elastic Inference accelerators to your containers. This enables you to run deep learning inference workloads with hardware acceleration in a more efficient way.

1.48.0 (2019-08-30)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for modifying the cluster settings for existing clusters, which enables you to toggle whether Container Insights is enabled or not. Support is also introduced for custom log routing using the ECS FireLens integration.

1.47.0 (2019-08-29)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for including Docker container IDs in the API response when describing and stopping tasks. This enables customers to easily map containers to the tasks they are associated with.

1.46.0 (2019-08-16)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for controlling the usage of swap space on a per-container basis for Linux containers.

1.45.0 (2019-07-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.44.0 (2019-07-18)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for cluster settings. Cluster settings specify whether CloudWatch Container Insights is enabled or disabled for the cluster.

1.43.0 (2019-07-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.42.0 (2019-06-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.41.0 (2019-06-06)
------------------

* Feature - This release of Amazon Elastic Container Service (Amazon ECS) introduces support for launching container instances using supported Amazon EC2 instance types that have increased elastic network interface density. Using these instance types and opting in to the awsvpcTrunking account setting provides increased elastic network interface (ENI) density on newly launched container instances which allows you to place more tasks on each container instance.

1.40.0 (2019-05-21)
------------------

* Feature - API update.

1.39.0 (2019-05-15)
------------------

* Feature - API update.

1.38.0 (2019-05-14)
------------------

* Feature - API update.

1.37.0 (2019-05-01)
------------------

* Feature - API update.

1.36.0 (2019-03-27)
------------------

* Feature - API update.

1.35.0 (2019-03-22)
------------------

* Feature - API update.

1.34.0 (2019-03-21)
------------------

* Feature - API update.

1.33.0 (2019-03-18)
------------------

* Feature - API update.

1.32.0 (2019-03-14)
------------------

* Feature - API update.

1.31.0 (2019-03-07)
------------------

* Feature - API update.

1.30.0 (2019-02-08)
------------------

* Feature - API update.

1.29.0 (2019-02-04)
------------------

* Feature - API update.

1.28.0 (2019-01-04)
------------------

* Feature - API update.

1.27.0 (2018-12-11)
------------------

* Feature - API update.

1.26.0 (2018-11-28)
------------------

* Feature - API update.

1.25.0 (2018-11-20)
------------------

* Feature - API update.

1.24.0 (2018-11-16)
------------------

* Feature - API update.

1.23.1 (2018-11-16)
------------------

* Issue - Update version dependency on `aws-sdk-core` to support endpoint discovery.

1.23.0 (2018-11-15)
------------------

* Feature - API update.

1.22.0 (2018-10-24)
------------------

* Feature - API update.

1.21.0 (2018-10-23)
------------------

* Feature - API update.

1.20.0 (2018-09-17)
------------------

* Feature - API update.

1.19.0 (2018-09-06)
------------------

* Feature - Adds code paths and plugins for future SDK instrumentation and telemetry.

1.18.0 (2018-09-05)
------------------

* Feature - API update.

1.17.0 (2018-08-09)
------------------

* Feature - API update.

1.16.0 (2018-07-25)
------------------

* Feature - API update.

1.15.0 (2018-06-26)
------------------

* Feature - API update.

1.14.0 (2018-06-12)
------------------

* Feature - API update.

1.13.0 (2018-05-22)
------------------

* Feature - API update.

1.12.0 (2018-03-22)
------------------

* Feature - API update.

1.11.0 (2018-03-20)
------------------

* Feature - API update.

1.10.0 (2018-03-08)
------------------

* Feature - API update.

1.9.0 (2018-03-06)
------------------

* Feature - API update.

1.8.0 (2017-12-22)
------------------

* Feature - API update.

1.7.0 (2017-12-08)
------------------

* Feature - API update.

1.6.0 (2017-12-04)
------------------

* Feature - API update.

1.5.0 (2017-11-29)
------------------

* Feature - API update.

1.4.0 (2017-11-15)
------------------

* Feature - API update.

1.3.0 (2017-11-03)
------------------

* Feature - API update.

1.2.0 (2017-09-22)
------------------

* Feature - API update.

1.1.0 (2017-09-13)
------------------

* Feature - API update.

* Issue - Update `aws-sdk-ecs` gemspec metadata.

1.0.0 (2017-08-29)
------------------

1.0.0.rc14 (2017-08-15)
------------------

* Feature - API update.

1.0.0.rc13 (2017-08-01)
------------------

* Feature - API update.

1.0.0.rc12 (2017-07-25)
------------------

* Feature - API update.

1.0.0.rc11 (2017-07-13)
------------------

* Feature - API update.

1.0.0.rc10 (2017-07-06)
------------------

* Feature - API update.

1.0.0.rc9 (2017-06-29)
------------------

* Feature - API update.

1.0.0.rc8 (2017-06-26)
------------------

* Feature - API update.

1.0.0.rc7 (2017-05-23)
------------------

* Feature - API update.

1.0.0.rc6 (2017-05-09)
------------------

* Feature - API update.

1.0.0.rc5 (2017-05-09)
------------------

* Feature - API update.

1.0.0.rc4 (2017-05-05)
------------------

* Feature - API update.

1.0.0.rc3 (2017-04-21)
------------------

* Feature - API update.

1.0.0.rc2 (2017-01-24)
------------------

* Feature - API update.

1.0.0.rc1 (2016-12-05)
------------------

* Feature - Initial preview release of the `aws-sdk-ecs` gem.
