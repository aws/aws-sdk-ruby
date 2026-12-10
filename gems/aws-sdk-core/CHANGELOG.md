Unreleased Changes
------------------

* Issue - Sign requests that resolve the `aws.auth#sigv4a` auth scheme with SigV4a (ECDSA) and the endpoint-provided `signingRegionSet` instead of SigV4. Endpoint `disableDoubleEncoding` and `disableNormalizePath` signer properties are now also applied. Affects CloudFrontKeyValueStore, EventBridge, PartnerCentralChannel, PartnerCentralRevenueMeasurement, S3, SESv2, and Sustainability.

4.0.0.pre0 (TBD)
------------------
