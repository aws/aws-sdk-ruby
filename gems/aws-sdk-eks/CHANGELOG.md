Unreleased Changes
------------------

1.200.0 (2026-12-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.199.0 (2026-12-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.198.0 (2026-12-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.197.0 (2026-12-14)
------------------

* Feature - Adds the PlatformVersionUpdate update type and the PreviousPlatformVersion update parameter to the Amazon EKS ListUpdates and DescribeUpdate APIs.

1.196.0 (2026-12-09)
------------------

* Feature - Adds support for worker node Certificate Authorities (CA) cluster insights.

1.195.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.194.0 (2026-12-01)
------------------

* Feature - Adds workload identity support for EKS Pod Identity associations. Use the new workloadIdentityConfig field to give each workload a SPIFFE ID in addition to its IAM role permissions. The SPIFFE ID is delivered in the workload's AWS credentials, or as an X.509 certificate or JWT.

1.193.0 (2026-11-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.192.0 (2026-11-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.191.0 (2026-11-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.190.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.189.0 (2026-11-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.188.0 (2026-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.187.0 (2026-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.186.0 (2026-10-29)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.185.0 (2026-10-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.184.0 (2026-10-26)
------------------

* Feature - This release adds support for EKS management of Gateway API CRDs (Custom Resource Definitions)

1.183.0 (2026-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.182.0 (2026-10-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.181.0 (2026-10-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.180.0 (2026-10-08)
------------------

* Feature - Configurations support for EKS ACK Capabilities, including EnableCrossNamespace and DisableServices configuration.

1.179.0 (2026-09-28)
------------------

* Feature - An optional customer provided prefix used to construct the hostname of the Argo CD server endpoint for EKS Argo CD Capability.

1.178.0 (2026-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.177.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.176.0 (2026-09-03)
------------------

* Feature - Deprecate EncryptionConfig resources field. Amazon EKS encrypts all Kubernetes API data with envelope encryption by default for clusters running Kubernetes version 1.28 or higher, so this field no longer affects which resources are encrypted.

1.175.0 (2026-08-25)
------------------

* Feature - This feature would give customers the ability to tune TerminatedPodGcThreshold configuration in an Amazon EKS cluster.

1.174.0 (2026-08-19)
------------------

* Feature - Adds support for EKS cluster certificate authorities (CA)

1.173.0 (2026-08-11)
------------------

* Feature - This feature would give customers the ability to selectively tune certain configurations of Kubernetes control plane components in an Amazon EKS cluster.

1.172.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.171.0 (2026-06-30)
------------------

* Feature - Adds Kubernetes version rollback support, including the CancelUpdate operation to cancel an in-progress VersionRollback update, the RollbackConfig structure with a timeoutMinutes field, and the Cancellation structure surfaced via the new cancellation field on the Update object.

1.170.0 (2026-06-18)
------------------

* Feature - Adds support for configurable control plane egress routing in Amazon EKS, allowing you to route control plane egress traffic through your VPC and control how the control plane reaches resources in your network such as webhook servers and OIDC providers.

1.169.0 (2026-06-12)
------------------

* Feature - Patches missing enum values for EKS updates

1.168.0 (2026-06-11)
------------------

* Feature - Introduce new CreateCluster parameters for Amazon EKS local clusters on AWS Outposts. Added etcdInstanceType for configuring the EC2 instance type for dedicated etcd instances, and spreadLevel for configuring the placement group spread level for Kubernetes control plane and etcd instances.

1.167.0 (2026-05-21)
------------------

* Feature - Adding new BDD representation of endpoint ruleset

1.166.0 (2026-05-19)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.165.0 (2026-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.164.0 (2026-04-30)
------------------

* Feature - Vended logs update param for capability vended logs feature

1.163.0 (2026-04-07)
------------------

* Feature - EKS MNG WarmPool feature to support ASG WarmPool feature.

1.162.0 (2026-03-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.161.0 (2026-03-11)
------------------

* Feature - Adds support for a new tier in controlPlaneScalingConfig on EKS Clusters.

1.160.0 (2026-02-11)
------------------

* Feature - This release adds support for Windows Server 2025 in Amazon EKS Managed Node Groups.

1.159.0 (2026-02-10)
------------------

* Feature - Introducing an optional policy field, an IAM policy applied to pod identity associations in addition to IAM role policies. When specified, pod permissions are the intersection of IAM role policies and the policy field, ensuring the principle of least privilege.

1.158.0 (2026-02-09)
------------------

* Feature - Amazon EKS adds a new DescribeUpdate update type, VendedLogsUpdate, to support an integration between EKS Auto Mode and Amazon CloudWatch Vended Logs.

1.157.0 (2026-02-04)
------------------

* Feature - Update delete cluster description

1.156.0 (2026-01-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.155.0 (2026-01-14)
------------------

* Feature - Added support for BOTTLEROCKET NVIDIA FIPS AMIs to AMI types in US regions.

1.154.0 (2026-01-08)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.153.0 (2026-01-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.152.0 (2025-12-01)
------------------

* Feature - This release adds support for EKS Capabilities

1.151.0 (2025-11-21)
------------------

* Feature - Adds support for controlPlaneScalingConfig on EKS Clusters.

1.150.0 (2025-10-24)
------------------

* Feature - Update endpoint ruleset parameters casing

1.149.0 (2025-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.148.0 (2025-09-22)
------------------

* Feature - Adds support for RepairConfig overrides and configurations in EKS Managed Node Groups.

1.147.0 (2025-08-27)
------------------

* Feature - Add support for on-demand refresh of EKS cluster insights

1.146.0 (2025-08-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.145.0 (2025-08-25)
------------------

* Feature - Remove incorrect endpoint tests

1.144.0 (2025-08-20)
------------------

* Feature - EKS Add-ons Custom Namespace Support

1.143.0 (2025-08-05)
------------------

* Feature - Add support for deletion protection on EKS clusters

1.142.0 (2025-08-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.141.0 (2025-07-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.140.0 (2025-07-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.139.0 (2025-06-11)
------------------

* Feature - Release for EKS Pod Identity Cross Account feature and disableSessionTags flag.

1.138.0 (2025-06-02)
------------------

* Feature - Add support for filtering ListInsights API calls on MISCONFIGURATION insight category

1.137.0 (2025-05-12)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.136.0 (2025-05-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.135.0 (2025-04-16)
------------------

* Feature - Added support for new AL2023 ARM64 NVIDIA AMIs to the supported AMITypes.

1.134.0 (2025-03-31)
------------------

* Feature - Add support for updating RemoteNetworkConfig for hybrid nodes on EKS UpdateClusterConfig API

1.133.0 (2025-03-27)
------------------

* Feature - Added support for BOTTLEROCKET FIPS AMIs to AMI types in US regions.

1.132.0 (2025-03-25)
------------------

* Feature - Added support to override upgrade-blocking readiness checks via force flag when updating a cluster.

1.131.0 (2025-02-28)
------------------

* Feature - Adding licenses to EKS Anywhere Subscription operations response.

1.130.0 (2025-02-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.129.0 (2025-02-07)
------------------

* Feature - Introduce versionStatus field to take place of status field in EKS DescribeClusterVersions API

1.128.0 (2025-02-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.127.0 (2025-01-24)
------------------

* Feature - Adds support for UpdateStrategies in EKS Managed Node Groups.

1.126.0 (2025-01-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.125.0 (2024-12-23)
------------------

* Feature - This release adds support for DescribeClusterVersions API that provides important information about Kubernetes versions along with end of support dates

1.124.0 (2024-12-20)
------------------

* Feature - This release expands the catalog of upgrade insight checks

1.123.0 (2024-12-13)
------------------

* Feature - Add NodeRepairConfig in CreateNodegroupRequest and UpdateNodegroupConfigRequest

1.122.0 (2024-12-02)
------------------

* Feature - Added support for Auto Mode Clusters, Hybrid Nodes, and specifying computeTypes in the DescribeAddonVersions API.

1.121.0 (2024-11-08)
------------------

* Feature - Adds new error code `Ec2InstanceTypeDoesNotExist` for Amazon EKS managed node groups

1.120.0 (2024-10-21)
------------------

* Feature - This release adds support for Amazon Application Recovery Controller (ARC) zonal shift and zonal autoshift with EKS that enhances the resiliency of multi-AZ cluster environments

1.119.0 (2024-10-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.118.0 (2024-09-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.117.0 (2024-09-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.116.0 (2024-09-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.115.0 (2024-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.114.0 (2024-09-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.113.0 (2024-09-03)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.112.0 (2024-08-12)
------------------

* Feature - Added support for new AL2023 GPU AMIs to the supported AMITypes.

1.111.0 (2024-07-25)
------------------

* Feature - This release adds support for EKS cluster to manage extended support.

1.110.0 (2024-07-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.109.0 (2024-07-01)
------------------

* Feature - Updates EKS managed node groups to support EC2 Capacity Blocks for ML

1.108.0 (2024-06-26)
------------------

* Feature - Added support for disabling unmanaged addons during cluster creation.

1.107.0 (2024-06-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.106.0 (2024-06-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.105.0 (2024-06-18)
------------------

* Feature - This release adds support to surface async fargate customer errors from async path to customer through describe-fargate-profile API response.

1.104.0 (2024-06-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.103.0 (2024-06-03)
------------------

* Feature - Adds support for EKS add-ons pod identity associations integration

1.102.0 (2024-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.101.0 (2024-04-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.100.0 (2024-03-28)
------------------

* Feature - Add multiple customer error code to handle customer caused failure when managing EKS node groups

1.99.0 (2024-02-29)
------------------

* Feature - Added support for new AL2023 AMIs to the supported AMITypes.

1.98.0 (2024-01-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.97.0 (2023-12-20)
------------------

* Feature - Add support for cluster insights, new EKS capability that surfaces potentially upgrade impacting issues.

1.96.0 (2023-12-18)
------------------

* Feature - Add support for EKS Cluster Access Management.

1.95.0 (2023-11-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.94.0 (2023-11-27)
------------------

* Feature - This release adds support for EKS Pod Identity feature. EKS Pod Identity makes it easy for customers to obtain IAM permissions for the applications running in their EKS clusters.

1.93.0 (2023-11-22)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.92.0 (2023-11-09)
------------------

* Feature - Adding EKS Anywhere subscription related operations.

1.91.0 (2023-10-24)
------------------

* Feature - Added support for Cluster Subnet and Security Group mutability.

1.90.0 (2023-09-27)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.89.0 (2023-07-27)
------------------

* Feature - Add multiple customer error code to handle customer caused failure when managing EKS node groups

1.88.0 (2023-07-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.87.0 (2023-07-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.86.0 (2023-06-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.85.0 (2023-06-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.84.0 (2023-05-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.83.0 (2023-01-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

* Issue - Replace runtime endpoint resolution approach with generated ruby code.

1.82.0 (2022-12-15)
------------------

* Feature - Add support for Windows managed nodes groups.

1.81.0 (2022-12-07)
------------------

* Feature - Adds support for EKS add-ons configurationValues fields and DescribeAddonConfiguration function

1.80.0 (2022-11-29)
------------------

* Feature - Adds support for additional EKS add-ons metadata and filtering fields

1.79.0 (2022-11-16)
------------------

* Feature - Adds support for customer-provided placement groups for Kubernetes control plane instances when creating local EKS clusters on Outposts

1.78.0 (2022-10-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.77.0 (2022-09-12)
------------------

* Feature - Adding support for local Amazon EKS clusters on Outposts

1.76.0 (2022-09-07)
------------------

* Feature - Adds support for EKS Addons ResolveConflicts "preserve" flag. Also adds new update failed status for EKS Addons.

1.75.0 (2022-05-10)
------------------

* Feature - Adds BOTTLEROCKET_ARM_64_NVIDIA and BOTTLEROCKET_x86_64_NVIDIA AMI types to EKS managed nodegroups

1.74.0 (2022-03-08)
------------------

* Feature - Introducing a new enum for NodeGroup error code: Ec2SubnetMissingIpv6Assignment

1.73.0 (2022-02-24)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.72.0 (2022-02-03)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.71.0 (2022-01-05)
------------------

* Feature - Amazon EKS now supports running applications using IPv6 address space

1.70.0 (2021-12-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.69.0 (2021-11-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.68.0 (2021-11-22)
------------------

* Feature - Adding missing exceptions to RegisterCluster operation

1.67.0 (2021-11-15)
------------------

* Feature - Adding Tags support to Cluster Registrations.

1.66.0 (2021-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.65.0 (2021-10-27)
------------------

* Feature - EKS managed node groups now support BOTTLEROCKET_x86_64 and BOTTLEROCKET_ARM_64 AMI types.

1.64.0 (2021-10-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.63.0 (2021-09-07)
------------------

* Feature - Adding RegisterCluster and DeregisterCluster operations, to support connecting external clusters to EKS.

1.62.0 (2021-09-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.61.0 (2021-08-20)
------------------

* Feature - Adds support for EKS add-ons "preserve" flag, which allows customers to maintain software on their EKS clusters after removing it from EKS add-ons management.

1.60.0 (2021-07-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.59.0 (2021-07-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.58.0 (2021-07-12)
------------------

* Feature - Documentation updates for Wesley to support the parallel node upgrade feature.

1.57.0 (2021-07-08)
------------------

* Feature - Added waiters for EKS FargateProfiles.

1.56.0 (2021-07-06)
------------------

* Feature - Adding new error code UnsupportedAddonModification for Addons in EKS

1.55.0 (2021-06-07)
------------------

* Feature - Added updateConfig option that allows customers to control upgrade velocity in Managed Node Group.

1.54.0 (2021-05-19)
------------------

* Feature - Update the EKS AddonActive waiter.

1.53.0 (2021-05-10)
------------------

* Feature - This release updates create-nodegroup and update-nodegroup-config APIs for adding/updating taints on managed nodegroups.

1.52.0 (2021-04-26)
------------------

* Feature - This release updates existing Amazon EKS input validation so customers will see an InvalidParameterException instead of a ParamValidationError when they enter 0 for minSize and/or desiredSize. It also adds LaunchTemplate information to update responses and a new "CUSTOM" value for AMIType.

1.51.0 (2021-03-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.50.0 (2021-03-01)
------------------

* Feature - Adding new error code AdmissionRequestDenied for Addons in EKS

1.49.0 (2021-02-26)
------------------

* Feature - Amazon EKS now supports adding KMS envelope encryption to existing clusters to enhance security for secrets

1.48.0 (2021-02-12)
------------------

* Feature - Amazon EKS now supports OpenId Connect (OIDC) compatible identity providers as a user authentication option

1.47.0 (2021-02-02)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.46.0 (2020-12-01)
------------------

* Feature - Amazon EKS now allows you to define and manage the lifecycle for Kubernetes add-ons for your clusters. This release adds support for the AWS VPC CNI (vpc-cni).

1.45.0 (2020-10-09)
------------------

* Feature - This release introduces a new Amazon EKS error code: "ClusterUnreachable"

1.44.0 (2020-09-30)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.43.0 (2020-09-24)
------------------

* Feature - Amazon EKS now supports configuring your cluster's service CIDR during cluster creation.

1.42.0 (2020-09-15)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.41.0 (2020-08-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.40.0 (2020-08-13)
------------------

* Feature - Adding support for customer provided EC2 launch templates and AMIs to EKS Managed Nodegroups. Also adds support for Arm-based instances to EKS Managed Nodegroups.

1.39.0 (2020-06-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.38.1 (2020-06-11)
------------------

* Issue - Republish previous version with correct dependency on `aws-sdk-core`.

1.38.0 (2020-06-10)
------------------

* Issue - This version has been yanked. (#2327).
* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.37.0 (2020-05-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.36.0 (2020-05-07)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.35.0 (2020-03-24)
------------------

* Feature - Adding new error codes: Ec2SubnetInvalidConfiguration and NodeCreationFailure for Nodegroups in EKS

1.34.0 (2020-03-23)
------------------

* Feature - Adding new error code IamLimitExceeded for Nodegroups in EKS

1.33.0 (2020-03-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.32.0 (2020-03-05)
------------------

* Feature - Amazon EKS now supports adding a KMS key to your cluster for envelope encryption of Kubernetes secrets.

1.31.0 (2020-01-24)
------------------

* Feature - Adding new error codes for Nodegroups in EKS

1.30.0 (2019-12-20)
------------------

* Feature - Amazon EKS now supports restricting access to the API server public endpoint by applying CIDR blocks

1.29.0 (2019-12-03)
------------------

* Feature - Introducing Amazon EKS with Fargate. Customers can now use Amazon EKS to launch pods directly onto AWS Fargate, the serverless compute engine built for containers on AWS.

1.28.0 (2019-11-15)
------------------

* Feature - Introducing Amazon EKS managed node groups, a new feature that lets you easily provision worker nodes for Amazon EKS clusters and keep them up to date using the Amazon EKS management console, CLI, and APIs.

1.27.0 (2019-10-23)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.26.0 (2019-09-16)
------------------

* Feature - This release lets customers add tags to an Amazon EKS cluster. These tags can be used to control access to the EKS API for managing the cluster using IAM. The Amazon EKS TagResource API allows customers to associate tags with their cluster. Customers can list tags for a cluster using the ListTagsForResource API and remove tags from a cluster with the UntagResource API. Note: tags are specific to the EKS cluster resource, they do not propagate to other AWS resources used by the cluster.

1.25.0 (2019-09-04)
------------------

* Feature - Amazon EKS DescribeCluster API returns a new OIDC issuer field that can be used to create OIDC identity provider for IAM for Service Accounts feature.

1.24.0 (2019-07-25)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.23.0 (2019-07-01)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.22.0 (2019-06-25)
------------------

* Feature - Changing Amazon EKS full service name to Amazon Elastic Kubernetes Service.

1.21.0 (2019-06-19)
------------------

* Feature - Changing Amazon EKS full service name to Amazon Elastic Kubernetes Service.

1.20.0 (2019-06-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.19.0 (2019-05-21)
------------------

* Feature - API update.

1.18.0 (2019-05-15)
------------------

* Feature - API update.

1.17.0 (2019-05-14)
------------------

* Feature - API update.

1.16.0 (2019-05-08)
------------------

* Feature - API update.

1.15.0 (2019-04-04)
------------------

* Feature - API update.

1.14.0 (2019-03-22)
------------------

* Feature - API update.

1.13.0 (2019-03-21)
------------------

* Feature - API update.

1.12.0 (2019-03-19)
------------------

* Feature - API update.

1.11.0 (2019-03-18)
------------------

* Feature - API update.

1.10.0 (2019-03-14)
------------------

* Feature - API update.

1.9.0 (2018-12-12)
------------------

* Feature - API update.

1.8.0 (2018-11-20)
------------------

* Feature - API update.

1.7.0 (2018-11-05)
------------------

* Feature - API update.

1.6.0 (2018-10-24)
------------------

* Feature - API update.

1.5.0 (2018-10-23)
------------------

* Feature - API update.

1.4.0 (2018-09-06)
------------------

* Feature - Adds code paths and plugins for future SDK instrumentation and telemetry.

1.3.0 (2018-09-05)
------------------

* Feature - API update.

1.2.0 (2018-08-31)
------------------

* Feature - API update.

1.1.0 (2018-06-26)
------------------

* Feature - API update.

1.0.0 (2018-06-04)
------------------

* Feature - Initial release of `aws-sdk-eks`.
