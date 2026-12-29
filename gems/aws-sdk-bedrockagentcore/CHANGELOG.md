Unreleased Changes
------------------

1.81.0 (2026-12-29)
------------------

* Feature - Adds a completionCode parameter to CompleteResourceTokenAuth. Pass back the single-use code that is appended to the authorization redirect, so that completing a session requires having received that redirect rather than only knowing the session URI.

1.80.0 (2026-12-22)
------------------

* Feature - Deprecates the legacy Amazon Bedrock AgentCore Registry SearchRegistryRecords operation, which reached end of support on 2026-10-30. Use AWS Agent Registry instead.

1.79.0 (2026-12-17)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.78.0 (2026-12-15)
------------------

* Feature - Adds enableScopeDiscovery to the shared OAuth credential provider configuration. Scope discovery isn't supported for outbound authentication from a harness to a gateway.

1.77.0 (2026-12-14)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.76.0 (2026-12-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.75.0 (2026-11-30)
------------------

* Feature - Amazon Bedrock AgentCore payments now supports traditional commerce. Your shopping agent or app can take buyer-approved payments through your own Payment Service Provider, with AgentCore handling credentials, buyer approval, and the audit trail.

1.74.0 (2026-11-24)
------------------

* Feature - Adds the optional userLocation parameter to InvokeWebSearch. Specify a two-letter ISO 3166-1 alpha-2 country code to refine web search results for that country. InvokeWebSearch also accepts search queries in languages other than English.

1.73.0 (2026-11-19)
------------------

* Feature - Adds the AWS Billing x402 payment type to ProcessPayment. Agents can purchase x402-enabled AWS Marketplace products and have the charges billed to the AWS account, without a wallet. Requests use the service-managed payment instrument ID aws.agentcorepayments.awsbilling.v1.

1.72.0 (2026-11-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.71.0 (2026-11-17)
------------------

* Feature - Adds support for continuous insights and automatic dataset generation

1.70.0 (2026-11-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.69.0 (2026-11-11)
------------------

* Feature - Support SigV4 request signing (cryptographically signed) in the Bedrock AgentCore Harness MCP connector tool.

1.68.0 (2026-11-10)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.67.0 (2026-11-09)
------------------

* Feature - Adds the InvokeWebSearch API, which searches the web using the AWS-managed web search and returns ranked results with a text extract from each page. Results can be filtered by domain and by publication time.

1.66.0 (2026-11-06)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.65.0 (2026-11-04)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.64.0 (2026-10-29)
------------------

* Feature - Adds AgentCore Runtime session endpoint support, including sessionEndpointUrl on the InvokeAgentRuntime response

1.63.0 (2026-10-28)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.62.0 (2026-10-22)
------------------

* Feature - Adds the dimension name to evaluation results and batch evaluation summaries. For multi-dimensional LLM-as-a-Judge evaluators, each result and summary now identifies which dimension it corresponds to.

1.61.0 (2026-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.60.0 (2026-10-20)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.59.0 (2026-10-19)
------------------

* Feature - Adds the Builtin.FailureAnalysis evaluator for batch evaluations. GetBatchEvaluation now returns insightResults that group session failures into insights with root causes and suggested fixes.

1.58.0 (2026-10-12)
------------------

* Feature - AgentCore Memory now supports Long-Term Memory Time-to-Live on Batch APIs.

1.57.0 (2026-09-21)
------------------

* Feature - Amazon Bedrock AgentCore Harness now supports lifecycle hooks for invocations and tool calls, with Lambda, SNS, and EventBridge targets. This release also adds apiBase for custom OpenAI-compatible endpoints.

1.56.0 (2026-09-17)
------------------

* Feature - Batch evaluation now supports evaluating specific traces within a session. Each session can specify up to 100 trace IDs to evaluate.

1.55.0 (2026-09-11)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.54.0 (2026-09-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.53.0 (2026-09-03)
------------------

* Feature - Adds log group name prefix trace source selection, custom or source log group result destinations, and metrics namespace customization

1.52.0 (2026-09-02)
------------------

* Feature - Batch evaluation now supports up to 10 CloudWatch log groups per CloudWatchLogsSource

1.51.0 (2026-08-28)
------------------

* Feature - AgentCore Memory now supports direct ingestion into long-term memory via IngestData API

1.50.0 (2026-08-21)
------------------

* Feature - Increase spans count from 1k to 20k

1.49.0 (2026-08-19)
------------------

* Feature - AgentCore Memory now supports Flexible Namespaces and Non-Conversational Payloads in CreateEvent API

1.48.0 (2026-08-14)
------------------

* Feature - Add support for the Machine Payments Protocol (MPP) and x402 upto scheme payments protocol in Amazon Bedrock AgentCore Payments. Customers can now pay for MPP-gated resources and also pay services which requires upto scheme in x402

1.47.0 (2026-08-11)
------------------

* Feature - Adding online eval arn as input for recommendation API

1.46.0 (2026-08-06)
------------------

* Feature - Add support for capacity provider sessions in Amazon Bedrock AgentCore. Customers can now delete an active session running on a runtime instance launched through their capacity provider.

1.45.0 (2026-07-23)
------------------

* Feature - Adds support for the Bring Your Own Storage(BYOS) feature in AgentCore Browser and Code Interpreter. Enables mounting S3Files and EFS File Systems via Access points.

1.44.0 (2026-07-20)
------------------

* Feature - Add W3C trace context headers (traceparent, tracestate, baggage) and X-Amzn-Trace-Id to InvokeHarness request for end-to-end observability propagation. Add toolResultMetadata to the streaming content block delta for MCP tool result meta delivery without oversized SSE frames.

1.43.0 (2026-07-09)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.42.0 (2026-06-22)
------------------

* Feature - Adds an optional extractionMode field to CreateEvent. SKIP retains the event in short-term memory but excludes it from long-term memory extraction.

1.41.0 (2026-06-17)
------------------

* Feature - AgentCore Harness service will be Generally Available at NYS 2026 with this Treb release. Harness will support invoking specific endpoints via the qualifier parameter, AWS Skills for pre-built agent capabilities, and improved validation for skill git source URLs.

1.40.0 (2026-06-12)
------------------

* Feature - Added tagging and CMK support across optimization, an explanation field in recommendation output, and an insights feature to identify failure patterns, extract user intents, and summarize execution behavior

1.39.0 (2026-06-11)
------------------

* Feature - Adds support to perform cross account data plane actions on an AgentCore Memory resource

1.38.0 (2026-06-09)
------------------

* Feature - Add RetryableConflictException (HTTP 409) to InvokeAgentRuntimeCommand and GetAgentCard to prevent orphaned VMs during concurrent session access. The SDK automatically retries this exception with backoff. Enforcement is not yet active and will be enabled in a future service update.

1.37.0 (2026-05-28)
------------------

* Feature - Added Harness support for LiteLLM model configuration for third-party model providers. Added S3 and Git skill source types. Added Responses API format for OpenAI and Bedrock models. Added runtimeUserId and runtimeClientError to InvokeHarness.

1.36.0 (2026-05-26)
------------------

* Feature - Adding new BDD representation of endpoint ruleset

1.35.0 (2026-05-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.34.0 (2026-05-19)
------------------

* Feature - Add RetryableConflictException (HTTP 409) to InvokeAgentRuntime and StopRuntimeSession to prevent orphaned VMs during concurrent session access. The SDK automatically retries this exception with backoff. Enforcement is not yet active and will be enabled in a future service update.

1.33.0 (2026-05-13)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.32.0 (2026-05-07)
------------------

* Feature - Launching AgentCore payments - a capability that provides secure, instant microtransaction payments for AI agents to access paid APIs, MCP servers, and content. It handles payment processing for x402 protocol, payment limits, and 3P wallet integrations with Coinbase CDP and Stripe (Privy).

1.31.0 (2026-04-30)
------------------

* Feature - AgentCore Identity now supports on-behalf-of token exchange OAuth2. AgentCore Memory now supports metadata for LongTerm Memory Records.

1.30.0 (2026-04-29)
------------------

* Feature - Adds batch evaluation for running evaluators against multiple agent sessions with server-side orchestration, AI-powered recommendations for optimizing system prompts and tool descriptions, and AB testing with controlled traffic splitting and statistical significance reporting

1.29.0 (2026-04-22)
------------------

* Feature - Adds support for Amazon Bedrock AgentCore Harness data plane APIs, enabling customers to invoke managed agent loops and execute commands on live agent sessions with streaming responses.

1.28.0 (2026-04-16)
------------------

* Feature - Introducing NamespacePath in AgentCore Memory to support hierarchical prefix based memory record retrieval.

1.27.0 (2026-04-09)
------------------

* Feature - Introducing support for SearchRegistryRecords API on AgentCoreRegistry

1.26.0 (2026-04-07)
------------------

* Feature - This release includes support for 1) InvokeBrowser API, enabling OS-level control of AgentCore Browser Tool sessions through mouse actions, keyboard input, and screenshots. 2) Added documentation noting that empty sessions are automatically deleted after one day in the ListSessions API.

1.25.0 (2026-04-01)
------------------

* Feature - Added the ability to filter out empty sessions when listing sessions. Customers can now retrieve only sessions that still contain events, eliminating the need to check each session individually. No changes required for existing integrations.

1.24.0 (2026-03-30)
------------------

* Feature - Adds Ground Truth support for AgentCore Evaluations (Evaluate)

1.23.0 (2026-03-27)
------------------

* Feature - Adding AgentCore Code Interpreter Node.js Runtime Support with an optional runtime field

1.22.0 (2026-03-19)
------------------

* Feature - This release includes SDK support for the following new features on AgentCore Built In Tools.  1. Enterprise Policies for AgentCore Browser Tool. 2. Root CA Configuration Support for AgentCore Browser Tool and Code Interpreter. 3. API changes to AgentCore Browser Profile APIs

1.21.0 (2026-03-18)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.20.0 (2026-03-16)
------------------

* Feature - Provide support to perform deterministic operations on agent runtime through shell command executions via the new InvokeAgentRuntimeCommand API

1.19.0 (2026-02-10)
------------------

* Feature - Added AgentCore browser proxy configuration support, allowing routing of browser traffic through HTTP and HTTPS proxy servers with authentication and bypass rules.

1.18.0 (2026-02-05)
------------------

* Feature - Support Browser profile persistence (cookies and local storage) across sessions for AgentCore Browser.

1.17.0 (2026-01-21)
------------------

* Feature - Supports custom browser extensions for AgentCore Browser and increased message payloads up to 100KB per message in an Event for AgentCore Memory

1.16.0 (2026-01-16)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.15.0 (2026-01-08)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.14.0 (2026-01-05)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.13.0 (2025-12-02)
------------------

* Feature - Support for AgentCore Evaluations and Episodic memory strategy for AgentCore Memory.

1.12.0 (2025-11-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.11.0 (2025-11-20)
------------------

* Feature - Bedrock AgentCore Memory release for redriving memory extraction jobs (StartMemoryExtractionJob and ListMemoryExtractionJob)

1.10.0 (2025-10-23)
------------------

* Feature - Fixing the service documentation name

1.9.0 (2025-10-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.8.0 (2025-10-13)
------------------

* Feature - Updated InvokeAgentRuntime API to accept account id optionally and added CompleteResourceTokenAuth API.

1.7.0 (2025-10-10)
------------------

* Feature - Bedrock AgentCore release for Runtime, and Memory.

1.6.0 (2025-10-06)
------------------

* Feature - Add support for batch memory management, agent card retrieval and session termination

1.5.0 (2025-08-27)
------------------

* Feature - Remove incorrect endpoint tests

1.4.0 (2025-08-26)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.3.0 (2025-08-04)
------------------

* Feature - Remove superfluous field from API

1.2.0 (2025-07-31)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.1.0 (2025-07-21)
------------------

* Feature - Code Generated Changes, see `./build_tools` or `aws-sdk-core`'s CHANGELOG.md for details.

1.0.0 (2025-07-16)
------------------

* Feature - Initial release of `aws-sdk-bedrockagentcore`.

