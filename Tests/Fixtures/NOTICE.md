# Notice

`openapi.json` in this folder is Akamai's description of its Property Manager API, copied from
https://github.com/akamai/akamai-apis at commit `9105c85a088f259eebdfa121fc4c3aaafc69a501` (18 December 2026), where it is
`apis/papi/v1/openapi.json`. That file was last changed there in commit `2480ec421c4e9874070d43bfd457bb967b7644a9`
(6 December 2023). It was copied on 28 December 2026.
It is licensed under the Apache License 2.0, the text of which is in `LICENSE`, unchanged from that commit. The repository has no NOTICE file.

The file was not changed: it is byte-identical to the one at that commit.

## Corrections

The generator reads the description with the corrections of `profile.json`. "The client" is Akamai's own Go client,
https://github.com/akamai/AkamaiOPEN-edgegrid-golang at commit `8128540641c630d6eee1ee5dc812b33495fbed7b`, folder `pkg/papi`;
the replies its tests hold were compared with the corrected description.

| Correction | Source |
|---|---|
| each type that the description repeats at every place it is used stands once, under a name | the file that `x-akamai` names at each place |
| the rules within a rule, and its criteria, have the type of a rule and of a behavior; the description leaves them open | `rule.go` |
| a rule has `comments` (not `comment`), `criteriaMustSatisfy`, `templateUuid` and `templateLink`; `locked` is a flag | `rule.go`, `rule_test.go` |
| a rule tree comes with `comments`, `errors` and `warnings` | `rule.go`, `include_rule.go` |
| a rule tree is JSON, where the description says `*/*` | `rule.go`, the description's own examples |
| `/versions/latest` leads to the version, which a client that follows the redirect reads | `propertyversion_test.go` |
| the XML form of a version is left out | the README |
| an operation of a JSON Patch is one of three kinds, and `value` and `from` belong to the kinds that take them, also in a bulk patch | RFC 6902, the description's own examples |
| an activation takes a `complianceRecord` | `activation.go`, `include_activations.go` |
| a bulk activation takes `acknowledgeAllWarnings` and `notifyEmails` for each version | the description's own example |
| the activation of hostnames is read and cancelled under `hostnameActivations`, with the hostnames it changes | `property_hostname_activation.go` |
| the activation of an include has one type, whether listed, read or cancelled, and `validationProgressItemList` | `include_activations.go` |
| hostnames have the certificate type `CCM`, their certificates, mutual TLS, a TLS configuration and the check of who owns the domain | `propertyhostname.go`, `active_property_hostname.go` |
| a hostname of an account has the fields of both networks, each of which may be absent | `active_property_hostname.go` |
| the difference between two networks may lack either side, and names the certificate type `…CertProvisioningType` | `active_property_hostname.go` |
| an edge hostname has its map, its delivery policy and `httpsServiceBinding` | `edgehostname.go` |
| the states `PENDING_CANCELLATION` and `NEEDS_VALIDATION` | the client's tests |
| times are date-times | the descriptions of the fields, and every example and recorded reply |
| fields the client's recorded replies lack, such as `note`, are not required | the client's tests |
| a refusal has the fields of every problem the description states, and `behaviorName`, `errorLocation`, `warnings` and the links | `errors.go` |

`x-lists` is no correction: it says which calls give a list, and so are named `list`.
