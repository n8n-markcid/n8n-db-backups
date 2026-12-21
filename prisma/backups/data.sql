SET session_replication_role = replica;

--
-- PostgreSQL database dump
--

-- \restrict WRAxhNSXdD36neutqxaYHQtfEMKAcs2JqImAy9pdUdiPOnI5ou6fQ0U2WzhneaP

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.12

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Data for Name: audit_log_entries; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."audit_log_entries" ("instance_id", "id", "payload", "created_at", "ip_address") FROM stdin;
\.


--
-- Data for Name: custom_oauth_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."custom_oauth_providers" ("id", "provider_type", "identifier", "name", "client_id", "client_secret", "acceptable_client_ids", "scopes", "pkce_enabled", "attribute_mapping", "authorization_params", "enabled", "email_optional", "issuer", "discovery_url", "skip_nonce_check", "cached_discovery", "discovery_cached_at", "authorization_url", "token_url", "userinfo_url", "jwks_uri", "created_at", "updated_at", "custom_claims_allowlist", "client_auth_method", "client_assertion_audience") FROM stdin;
\.


--
-- Data for Name: flow_state; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."flow_state" ("id", "user_id", "auth_code", "code_challenge_method", "code_challenge", "provider_type", "provider_access_token", "provider_refresh_token", "created_at", "updated_at", "authentication_method", "auth_code_issued_at", "invite_token", "referrer", "oauth_client_state_id", "linking_target_id", "email_optional") FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."users" ("instance_id", "id", "aud", "role", "email", "encrypted_password", "email_confirmed_at", "invited_at", "confirmation_token", "confirmation_sent_at", "recovery_token", "recovery_sent_at", "email_change_token_new", "email_change", "email_change_sent_at", "last_sign_in_at", "raw_app_meta_data", "raw_user_meta_data", "is_super_admin", "created_at", "updated_at", "phone", "phone_confirmed_at", "phone_change", "phone_change_token", "phone_change_sent_at", "email_change_token_current", "email_change_confirm_status", "banned_until", "reauthentication_token", "reauthentication_sent_at", "is_sso_user", "deleted_at", "is_anonymous") FROM stdin;
\.


--
-- Data for Name: identities; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."identities" ("provider_id", "user_id", "identity_data", "provider", "last_sign_in_at", "created_at", "updated_at", "id") FROM stdin;
\.


--
-- Data for Name: instances; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."instances" ("id", "uuid", "raw_base_config", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_clients" ("id", "client_secret_hash", "registration_type", "redirect_uris", "grant_types", "client_name", "client_uri", "logo_uri", "created_at", "updated_at", "deleted_at", "client_type", "token_endpoint_auth_method") FROM stdin;
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sessions" ("id", "user_id", "created_at", "updated_at", "factor_id", "aal", "not_after", "refreshed_at", "user_agent", "ip", "tag", "oauth_client_id", "refresh_token_hmac_key", "refresh_token_counter", "scopes") FROM stdin;
\.


--
-- Data for Name: mfa_amr_claims; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_amr_claims" ("session_id", "created_at", "updated_at", "authentication_method", "id") FROM stdin;
\.


--
-- Data for Name: mfa_factors; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_factors" ("id", "user_id", "friendly_name", "factor_type", "status", "created_at", "updated_at", "secret", "phone", "last_challenged_at", "web_authn_credential", "web_authn_aaguid", "last_webauthn_challenge_data") FROM stdin;
\.


--
-- Data for Name: mfa_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_challenges" ("id", "factor_id", "created_at", "verified_at", "ip_address", "otp_code", "web_authn_session_data") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_code_sets; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_code_sets" ("id", "user_id", "mfa_factor_id", "failed_verification_count", "verification_locked_until", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: mfa_recovery_codes; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."mfa_recovery_codes" ("id", "mfa_recovery_code_set_id", "code_hash", "consumed_at", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_authorizations; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_authorizations" ("id", "authorization_id", "client_id", "user_id", "redirect_uri", "scope", "state", "resource", "code_challenge", "code_challenge_method", "response_type", "status", "authorization_code", "created_at", "expires_at", "approved_at", "nonce") FROM stdin;
\.


--
-- Data for Name: oauth_client_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_client_states" ("id", "provider_type", "code_verifier", "created_at") FROM stdin;
\.


--
-- Data for Name: oauth_consents; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."oauth_consents" ("id", "user_id", "client_id", "scopes", "granted_at", "revoked_at") FROM stdin;
\.


--
-- Data for Name: one_time_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."one_time_tokens" ("id", "user_id", "token_type", "token_hash", "relates_to", "created_at", "updated_at", "expires_at", "link_token_hash") FROM stdin;
\.


--
-- Data for Name: refresh_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."refresh_tokens" ("instance_id", "id", "token", "user_id", "revoked", "created_at", "updated_at", "parent", "session_id") FROM stdin;
\.


--
-- Data for Name: sso_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_providers" ("id", "resource_id", "created_at", "updated_at", "disabled") FROM stdin;
\.


--
-- Data for Name: saml_providers; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_providers" ("id", "sso_provider_id", "entity_id", "metadata_xml", "metadata_url", "attribute_mapping", "created_at", "updated_at", "name_id_format", "dedicated_scope") FROM stdin;
\.


--
-- Data for Name: saml_relay_states; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."saml_relay_states" ("id", "sso_provider_id", "request_id", "for_email", "redirect_to", "created_at", "updated_at", "flow_state_id") FROM stdin;
\.


--
-- Data for Name: scim_tokens; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_tokens" ("id", "sso_provider_id", "token_hash", "prefix", "created_at", "expires_at", "revoked_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: scim_users; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."scim_users" ("id", "sso_provider_id", "user_id", "resource", "created_at", "updated_at", "deleted_at") FROM stdin;
\.


--
-- Data for Name: sso_domains; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."sso_domains" ("id", "sso_provider_id", "domain", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: webauthn_challenges; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_challenges" ("id", "user_id", "challenge_type", "session_data", "created_at", "expires_at") FROM stdin;
\.


--
-- Data for Name: webauthn_credentials; Type: TABLE DATA; Schema: auth; Owner: supabase_auth_admin
--

COPY "auth"."webauthn_credentials" ("id", "user_id", "credential_id", "public_key", "attestation_type", "aaguid", "sign_count", "transports", "backup_eligible", "backed_up", "friendly_name", "created_at", "updated_at", "last_used_at") FROM stdin;
\.


--
-- Data for Name: annotation_tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."annotation_tag_entity" ("id", "name", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role" ("slug", "displayName", "description", "roleType", "systemRole", "createdAt", "updatedAt") FROM stdin;
global:chatUser	Chat User	Chat User	global	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
global:owner	Owner	Owner	global	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:24.387+00
global:admin	Admin	Admin	global	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:24.387+00
global:member	Member	Member	global	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:24.387+00
project:admin	Project Admin	Full control of settings, members, workflows, credentials and executions	project	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:27.487+00
project:personalOwner	Project Owner	Project Owner	project	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:27.487+00
project:editor	Project Editor	Create, edit, and delete workflows, credentials, and executions	project	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:27.487+00
project:viewer	Project Viewer	Read-only access to workflows, credentials, and executions	project	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:27.487+00
project:chatUser	Project Chat User	Chat-only access to chatting with workflows that have n8n Chat enabled	project	t	2026-04-19 01:27:47.739+00	2026-04-19 01:39:27.487+00
credential:owner	Credential Owner	Credential Owner	credential	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
credential:user	Credential User	Credential User	credential	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
workflow:owner	Workflow Owner	Workflow Owner	workflow	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
workflow:editor	Workflow Editor	Workflow Editor	workflow	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
secretsProviderConnection:owner	Secrets Provider Connection Owner	Full control of secrets provider connection settings and secrets	secretsProviderConnection	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
secretsProviderConnection:user	Secrets Provider Connection User	Read-only access to use secrets from the connection	secretsProviderConnection	t	2026-04-19 01:39:21.139+00	2026-04-19 01:39:21.139+00
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user" ("id", "email", "firstName", "lastName", "password", "personalizationAnswers", "createdAt", "updatedAt", "settings", "disabled", "mfaEnabled", "mfaSecret", "mfaRecoveryCodes", "lastActiveAt", "roleSlug") FROM stdin;
cb6f6b95-671a-49fd-874e-2aa0908b46e7	markjosephcidro@yahoo.com	Mark	Cid	$2a$10$94e2azvmOisEA7GT3H8Xr.z8H06jt.sD.to8DHVG6pOO1OqDTZLQ2	{"version":"v4","personalization_survey_submitted_at":"2026-04-19T01:46:20.287Z","personalization_survey_n8n_version":"2.16.1","companyType":"saas"}	2026-04-19 01:23:07.314+00	2026-04-28 04:04:18.526+00	{"userActivated":true,"firstSuccessfulWorkflowId":"LTNzmHIZEnaJrUza","userActivatedAt":1777290158855,"easyAIWorkflowOnboarded":true}	f	f	\N	\N	2026-04-28	global:owner
\.


--
-- Data for Name: auth_identity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_identity" ("userId", "providerId", "providerType", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: auth_provider_sync_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."auth_provider_sync_history" ("id", "providerType", "runMode", "status", "startedAt", "endedAt", "scanned", "created", "updated", "disabled", "error") FROM stdin;
\.


--
-- Data for Name: binary_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."binary_data" ("fileId", "sourceType", "sourceId", "data", "mimeType", "fileName", "fileSize", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_resolver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_resolver" ("id", "name", "type", "config", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: credentials_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."credentials_entity" ("name", "data", "type", "createdAt", "updatedAt", "id", "isManaged", "isGlobal", "isResolvable", "resolvableAllowFallback", "resolverId") FROM stdin;
Airtable Personal Access Token account	U2FsdGVkX1/Ve4V0kwEoJDrTmdNDloAaotjvBhV28BOzL+9OAWY00Z1flXvrM2NIA2guEhdksiS5pODaz8nokwPKdAmxLn90q4P8UCpRKly2w+dq8UgplaYJF9fMiZ2dmR+LdnRiAVKYxL7flaaPnApovKLW8OGybBZqdFRI1/s=	airtableTokenApi	2026-04-26 02:28:35.058+00	2026-04-26 02:28:34.659+00	ECMnKDGlydQhXTAT	f	f	f	f	\N
Airtable Personal Access Token API	U2FsdGVkX1/Jogt1/q7JNHLn3yuDueOsDSR/7wjsdbaGeNgLE6XG7upvxT/1yb8rzF8OYcBZP/YEVllPaxq5Jb70UNepCFObXe6GheiNmt3Pj7MFveQ5rQ9wnAyvgXJTIUp9CMXatI4ID9c55zW1pw7v2triITDU9VyYejxtuwM=	airtableTokenApi	2026-04-26 02:43:32.156+00	2026-04-26 02:43:54.962+00	Siv1tzpvq7P4wmKc	f	f	f	f	\N
Shopify Access Token account	U2FsdGVkX19Lh/vLhC477yNhEClBsqbKVXqigScYmTVusSYkfAHjIAbixREALlUQ2K932kvvxUxBJFY3VykpdWJJ8fgIZfZesbDg+auOPy48stcT5cCVM9dHbZ1stWuJKRF7oAuPoGub6qINsP0jmlQA3wZ8bs5PRO8mEhdRXTcOgDMMezbE6VMQ8ynsgmiCFRx7ub5DVxGvCYvAdox1+lJV3s6hEth4QExazs46Wcb/KWcl0beyx1R8t0J7BF7kAYHq1cxuLFcC8D2YjFLO5M3tbW+/kwv2GfKf7AFJ1B14eCx42IrJ76Yt95D0Z1mC3I/ErkPVtKammjARKvl81uB3mjSdGVlvXWE/nfbCvqcOnIJjTfUT+5mqif+l4xEQkhg257nKghumXgVZmkZEWA92SR2fMSJu6Ix0+hqWYpdIpX97bknKPVBWr3kJvnTtikiOQ+cqYVyfLYHF5dNVpKUlfAgLhNhxJkvkLkozD6uWUllxlgsjthDMyxRMYl11xbGl56Y3aUxtjT+rR57BN6HNoROpjwZGOg/MERESu7CspT3Dhih/8E0AVhKPtEoRiFEhgIEuoM33lg2RJZjryu+6k8gNUAO6KD8W5bB0qKpeqhhGVUwqm1ad55iZD4Jx2ZWNDa5nktZ12WgiqtvcbVE0FmQ3gEj5uW2X/irLuVzc6/rtoHhPygELs2dKUYnIeQdiMj3Q/++SqRd2QEe7Og==	shopifyOAuth2Api	2026-04-26 05:00:40.565+00	2026-04-26 05:02:39.872+00	CNkqw3Z1bTRecWh9	f	f	f	f	\N
OpenAI account	U2FsdGVkX18x3jGDE5BAVeNb4XyGXdJbTYFKvLCAoUlzUaRSKJR0I5en87GZOLuhWOBf7vZd6GW3IUT229SDvum77RaOoJxRml5MiIho7FFoc5hWaDlVOrWYMD5mQlVbUecGBTJVtmBMk8TVRB4NZ+BkKsMDZHQjvgOLOWUIpmN1757OMOaICwuF/KaRC09bcEI23MdDZlZnqUrEFyHbPkBhBYhFS0MGCDk7sQQmHszuQ6VN0IzmhNNU7FXwrxTcxoUt5PUXAW+ZFHJVf8Ie4w==	openAiApi	2026-04-28 04:11:33.451+00	2026-04-28 04:11:33.097+00	EgItE6RtUrgtd5o1	f	f	f	f	\N
\.


--
-- Data for Name: chat_hub_agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_agents" ("id", "name", "description", "systemPrompt", "ownerId", "credentialId", "provider", "model", "createdAt", "updatedAt", "icon", "files", "suggestedPrompts") FROM stdin;
\.


--
-- Data for Name: chat_hub_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_tools" ("id", "name", "type", "typeVersion", "ownerId", "definition", "enabled", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: chat_hub_agent_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_agent_tools" ("agentId", "toolId") FROM stdin;
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project" ("id", "name", "type", "createdAt", "updatedAt", "icon", "description", "creatorId") FROM stdin;
2dpoJu4Ig1ei82ez	Mark Cid <markjosephcidro@yahoo.com>	personal	2026-04-19 01:25:38.964+00	2026-04-19 01:45:49.275+00	\N	\N	cb6f6b95-671a-49fd-874e-2aa0908b46e7
\.


--
-- Data for Name: folder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder" ("id", "name", "parentFolderId", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_entity" ("name", "active", "nodes", "connections", "createdAt", "updatedAt", "settings", "staticData", "pinData", "versionId", "triggerCount", "id", "meta", "parentFolderId", "isArchived", "versionCounter", "description", "activeVersionId") FROM stdin;
My workflow	f	[{"parameters":{"operation":"create","base":{"__rl":true,"value":"appNSRCpNs1BFui6e","mode":"list","cachedResultName":"AI Development Project Tracker","cachedResultUrl":"https://airtable.com/appNSRCpNs1BFui6e"},"table":{"__rl":true,"value":"tbloKBbYMaCfQupwG","mode":"list","cachedResultName":"Tasks","cachedResultUrl":"https://airtable.com/appNSRCpNs1BFui6e/tbloKBbYMaCfQupwG"},"columns":{"mappingMode":"defineBelow","value":{"Task Name":"Create Module for n8n Course","Description":"For everyone who wants to be familiar with n8n","Estimated Effort (hrs)":0,"Actual Effort (hrs)":0},"matchingColumns":[],"schema":[{"id":"Task Name","displayName":"Task Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Description","displayName":"Description","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Project","displayName":"Project","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Status","displayName":"Status","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Not Started","value":"Not Started"},{"name":"In Progress","value":"In Progress"},{"name":"Blocked","value":"Blocked"},{"name":"Completed","value":"Completed"},{"name":"To Do","value":"To Do"},{"name":"Done","value":"Done"}],"readOnly":false,"removed":false},{"id":"Due Date","displayName":"Due Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Assigned To","displayName":"Assigned To","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Priority","displayName":"Priority","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"High","value":"High"},{"name":"Medium","value":"Medium"},{"name":"Low","value":"Low"}],"readOnly":false,"removed":false},{"id":"Dependencies","displayName":"Dependencies","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Completion Date","displayName":"Completion Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Referenced Milestone","displayName":"Referenced Milestone","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Estimated Effort (hrs)","displayName":"Estimated Effort (hrs)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"number","readOnly":false,"removed":false},{"id":"Actual Effort (hrs)","displayName":"Actual Effort (hrs)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"number","readOnly":false,"removed":false},{"id":"Blocker Notes","displayName":"Blocker Notes","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"From field: Dependencies","displayName":"From field: Dependencies","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.2,"position":[208,0],"id":"9aee5a50-9ced-4100-9b1e-13fbb75abc24","name":"Create a record","credentials":{"airtableTokenApi":{"id":"Siv1tzpvq7P4wmKc","name":"Airtable Personal Access Token API"}}},{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.3,"position":[-32,0],"id":"e24b10f3-2359-47f4-a66e-33c50432260b","name":"Schedule Trigger","disabled":true}]	{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}}	2026-04-26 02:14:46.377+00	2026-04-26 03:19:50.437+00	{"executionOrder":"v1","binaryMode":"separate"}	\N	{}	cdc63629-0bdc-4aa3-b0c4-c7b7b131822c	0	uNANGd8ADwJpy3Uy	{"templateCredsSetupCompleted":true}	\N	f	32	\N	\N
My workflow 2	t	[{"parameters":{"authentication":"oAuth2","resource":"product","title":"=","additionalFields":{}},"type":"n8n-nodes-base.shopify","typeVersion":1,"position":[704,240],"id":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","name":"Create a product","credentials":{"shopifyOAuth2Api":{"id":"CNkqw3Z1bTRecWh9","name":"Shopify Access Token account"}}},{"parameters":{"httpMethod":"POST","path":"upload-product","options":{}},"type":"n8n-nodes-base.webhook","typeVersion":2.1,"position":[16,0],"id":"0de2efb2-b65b-4977-8120-69601fcb123d","name":"Webhook","webhookId":"42da89bc-1a31-4df0-bea0-06295d9eae1d"},{"parameters":{"operation":"binaryToPropery","binaryPropertyName":"file","options":{}},"type":"n8n-nodes-base.extractFromFile","typeVersion":1.1,"position":[256,0],"id":"f0fa8ed9-e61a-401e-b8c8-a6237c30b135","name":"Extract from File"},{"parameters":{"method":"POST","url":"http://host.docker.internal:11434","sendHeaders":true,"specifyHeaders":"json","jsonHeaders":"{\\n  \\"Content-Type\\": \\"application/json\\"\\n}","sendBody":true,"specifyBody":"json","jsonBody":"{\\n  \\"model\\": \\"llama3\\",\\n  \\"prompt\\": \\"Write a short product description for a shoe\\",\\n  \\"stream\\": false\\n}","options":{}},"type":"n8n-nodes-base.httpRequest","typeVersion":4.4,"position":[496,0],"id":"67f641fe-8bda-4a04-add4-799732f620ce","name":"HTTP Request"}]	{"Webhook":{"main":[[{"node":"Extract from File","type":"main","index":0}]]},"Create a product":{"main":[[]]},"Extract from File":{"main":[[]]}}	2026-04-26 04:09:19.341+00	2026-04-28 06:02:25.04+00	{"executionOrder":"v1","binaryMode":"separate"}	\N	{}	65e9545e-9c9e-4aa5-a6b4-8bbe2cb839f8	1	LTNzmHIZEnaJrUza	{"templateCredsSetupCompleted":true}	\N	f	92	\N	56a2a229-fa8c-4d51-8f79-cf01eb0622a1
\.


--
-- Data for Name: chat_hub_sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_sessions" ("id", "title", "ownerId", "lastMessageAt", "credentialId", "provider", "model", "workflowId", "createdAt", "updatedAt", "agentId", "agentName", "type") FROM stdin;
\.


--
-- Data for Name: execution_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_entity" ("id", "finished", "mode", "retryOf", "retrySuccessId", "startedAt", "stoppedAt", "waitTill", "status", "workflowId", "deletedAt", "createdAt", "storedAt") FROM stdin;
\.


--
-- Data for Name: chat_hub_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_messages" ("id", "sessionId", "previousMessageId", "revisionOfMessageId", "retryOfMessageId", "type", "name", "content", "provider", "model", "workflowId", "executionId", "createdAt", "updatedAt", "agentId", "status", "attachments") FROM stdin;
\.


--
-- Data for Name: chat_hub_session_tools; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."chat_hub_session_tools" ("sessionId", "toolId") FROM stdin;
\.


--
-- Data for Name: credential_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."credential_dependency" ("id", "credentialId", "dependencyType", "dependencyId", "createdAt") FROM stdin;
\.


--
-- Data for Name: data_table; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_table" ("id", "name", "projectId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: data_table_column; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."data_table_column" ("id", "name", "type", "index", "dataTableId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_entry" ("credential_id", "subject_id", "resolver_id", "data", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: dynamic_credential_user_entry; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."dynamic_credential_user_entry" ("credentialId", "userId", "resolverId", "data", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: event_destinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."event_destinations" ("id", "destination", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotations" ("id", "executionId", "vote", "note", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: execution_annotation_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_annotation_tags" ("annotationId", "tagId") FROM stdin;
\.


--
-- Data for Name: execution_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_data" ("executionId", "workflowData", "data", "workflowVersionId") FROM stdin;
\.


--
-- Data for Name: execution_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."execution_metadata" ("id", "executionId", "key", "value") FROM stdin;
\.


--
-- Data for Name: tag_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."tag_entity" ("name", "createdAt", "updatedAt", "id") FROM stdin;
\.


--
-- Data for Name: folder_tag; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."folder_tag" ("folderId", "tagId") FROM stdin;
\.


--
-- Data for Name: insights_metadata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_metadata" ("metaId", "workflowId", "projectId", "workflowName", "projectName") FROM stdin;
1	LTNzmHIZEnaJrUza	2dpoJu4Ig1ei82ez	My workflow 2	Mark Cid <markjosephcidro@yahoo.com>
\.


--
-- Data for Name: insights_by_period; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_by_period" ("id", "metaId", "type", "value", "periodUnit", "periodStart") FROM stdin;
1	1	0	0	0	2026-04-27 11:00:00+00
2	1	1	4	0	2026-04-27 11:00:00+00
3	1	2	1	0	2026-04-27 11:00:00+00
4	1	2	1	0	2026-04-28 03:00:00+00
5	1	0	0	0	2026-04-28 03:00:00+00
6	1	1	3	0	2026-04-28 03:00:00+00
\.


--
-- Data for Name: insights_raw; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."insights_raw" ("id", "metaId", "type", "value", "timestamp") FROM stdin;
\.


--
-- Data for Name: installed_packages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_packages" ("packageName", "installedVersion", "authorName", "authorEmail", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: installed_nodes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."installed_nodes" ("name", "type", "latestVersion", "package") FROM stdin;
\.


--
-- Data for Name: instance_ai_threads; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_threads" ("id", "resourceId", "title", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_iteration_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_iteration_logs" ("id", "threadId", "taskKey", "entry", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_messages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_messages" ("id", "threadId", "content", "role", "type", "resourceId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_observational_memory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_observational_memory" ("id", "lookupKey", "scope", "threadId", "resourceId", "activeObservations", "originType", "config", "generationCount", "lastObservedAt", "pendingMessageTokens", "totalTokensObserved", "observationTokenCount", "isObserving", "isReflecting", "observedMessageIds", "observedTimezone", "bufferedObservations", "bufferedObservationTokens", "bufferedMessageIds", "bufferedReflection", "bufferedReflectionTokens", "bufferedReflectionInputTokens", "reflectedObservationLineCount", "bufferedObservationChunks", "isBufferingObservation", "isBufferingReflection", "lastBufferedAtTokens", "lastBufferedAtTime", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_resources; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_resources" ("id", "workingMemory", "metadata", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_run_snapshots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_run_snapshots" ("threadId", "runId", "messageGroupId", "runIds", "tree", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_ai_workflow_snapshots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_ai_workflow_snapshots" ("runId", "workflowName", "resourceId", "status", "snapshot", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: instance_version_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."instance_version_history" ("id", "major", "minor", "patch", "createdAt") FROM stdin;
1	2	17	7	2026-04-26 02:03:25.856+00
\.


--
-- Data for Name: invalid_auth_token; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."invalid_auth_token" ("token", "expiresAt") FROM stdin;
\.


--
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."migrations" ("id", "timestamp", "name") FROM stdin;
1	1587669153312	InitialMigration1587669153312
2	1589476000887	WebhookModel1589476000887
3	1594828256133	CreateIndexStoppedAt1594828256133
4	1607431743768	MakeStoppedAtNullable1607431743768
5	1611144599516	AddWebhookId1611144599516
6	1617270242566	CreateTagEntity1617270242566
7	1620824779533	UniqueWorkflowNames1620824779533
8	1626176912946	AddwaitTill1626176912946
9	1630419189837	UpdateWorkflowCredentials1630419189837
10	1644422880309	AddExecutionEntityIndexes1644422880309
11	1646834195327	IncreaseTypeVarcharLimit1646834195327
12	1646992772331	CreateUserManagement1646992772331
13	1648740597343	LowerCaseUserEmail1648740597343
14	1652254514002	CommunityNodes1652254514002
15	1652367743993	AddUserSettings1652367743993
16	1652905585850	AddAPIKeyColumn1652905585850
17	1654090467022	IntroducePinData1654090467022
18	1658932090381	AddNodeIds1658932090381
19	1659902242948	AddJsonKeyPinData1659902242948
20	1660062385367	CreateCredentialsUserRole1660062385367
21	1663755770893	CreateWorkflowsEditorRole1663755770893
22	1664196174001	WorkflowStatistics1664196174001
23	1665484192212	CreateCredentialUsageTable1665484192212
24	1665754637025	RemoveCredentialUsageTable1665754637025
25	1669739707126	AddWorkflowVersionIdColumn1669739707126
26	1669823906995	AddTriggerCountColumn1669823906995
27	1671535397530	MessageEventBusDestinations1671535397530
28	1671726148421	RemoveWorkflowDataLoadedFlag1671726148421
29	1673268682475	DeleteExecutionsWithWorkflows1673268682475
30	1674138566000	AddStatusToExecutions1674138566000
31	1674509946020	CreateLdapEntities1674509946020
32	1675940580449	PurgeInvalidWorkflowConnections1675940580449
33	1676996103000	MigrateExecutionStatus1676996103000
34	1677236854063	UpdateRunningExecutionStatus1677236854063
35	1677501636754	CreateVariables1677501636754
36	1679416281778	CreateExecutionMetadataTable1679416281778
37	1681134145996	AddUserActivatedProperty1681134145996
38	1681134145997	RemoveSkipOwnerSetup1681134145997
39	1690000000000	MigrateIntegerKeysToString1690000000000
40	1690000000020	SeparateExecutionData1690000000020
41	1690000000030	RemoveResetPasswordColumns1690000000030
42	1690000000030	AddMfaColumns1690000000030
43	1690787606731	AddMissingPrimaryKeyOnExecutionData1690787606731
44	1691088862123	CreateWorkflowNameIndex1691088862123
45	1692967111175	CreateWorkflowHistoryTable1692967111175
46	1693491613982	ExecutionSoftDelete1693491613982
47	1693554410387	DisallowOrphanExecutions1693554410387
48	1694091729095	MigrateToTimestampTz1694091729095
49	1695128658538	AddWorkflowMetadata1695128658538
50	1695829275184	ModifyWorkflowHistoryNodesAndConnections1695829275184
51	1700571993961	AddGlobalAdminRole1700571993961
52	1705429061930	DropRoleMapping1705429061930
53	1711018413374	RemoveFailedExecutionStatus1711018413374
54	1711390882123	MoveSshKeysToDatabase1711390882123
55	1712044305787	RemoveNodesAccess1712044305787
56	1714133768519	CreateProject1714133768519
57	1714133768521	MakeExecutionStatusNonNullable1714133768521
58	1717498465931	AddActivatedAtUserSetting1717498465931
59	1720101653148	AddConstraintToExecutionMetadata1720101653148
60	1721377157740	FixExecutionMetadataSequence1721377157740
61	1723627610222	CreateInvalidAuthTokenTable1723627610222
62	1723796243146	RefactorExecutionIndices1723796243146
63	1724753530828	CreateAnnotationTables1724753530828
64	1724951148974	AddApiKeysTable1724951148974
65	1726606152711	CreateProcessedDataTable1726606152711
66	1727427440136	SeparateExecutionCreationFromStart1727427440136
67	1728659839644	AddMissingPrimaryKeyOnAnnotationTagMapping1728659839644
68	1729607673464	UpdateProcessedDataValueColumnToText1729607673464
69	1729607673469	AddProjectIcons1729607673469
70	1730386903556	CreateTestDefinitionTable1730386903556
71	1731404028106	AddDescriptionToTestDefinition1731404028106
72	1731582748663	MigrateTestDefinitionKeyToString1731582748663
73	1732271325258	CreateTestMetricTable1732271325258
74	1732549866705	CreateTestRun1732549866705
75	1733133775640	AddMockedNodesColumnToTestDefinition1733133775640
76	1734479635324	AddManagedColumnToCredentialsTable1734479635324
77	1736172058779	AddStatsColumnsToTestRun1736172058779
78	1736947513045	CreateTestCaseExecutionTable1736947513045
79	1737715421462	AddErrorColumnsToTestRuns1737715421462
80	1738709609940	CreateFolderTable1738709609940
81	1739549398681	CreateAnalyticsTables1739549398681
82	1740445074052	UpdateParentFolderIdColumn1740445074052
83	1741167584277	RenameAnalyticsToInsights1741167584277
84	1742918400000	AddScopesColumnToApiKeys1742918400000
85	1745322634000	ClearEvaluation1745322634000
86	1745587087521	AddWorkflowStatisticsRootCount1745587087521
87	1745934666076	AddWorkflowArchivedColumn1745934666076
88	1745934666077	DropRoleTable1745934666077
89	1747824239000	AddProjectDescriptionColumn1747824239000
90	1750252139166	AddLastActiveAtColumnToUser1750252139166
91	1750252139166	AddScopeTables1750252139166
92	1750252139167	AddRolesTables1750252139167
93	1750252139168	LinkRoleToUserTable1750252139168
94	1750252139170	RemoveOldRoleColumn1750252139170
95	1752669793000	AddInputsOutputsToTestCaseExecution1752669793000
96	1753953244168	LinkRoleToProjectRelationTable1753953244168
97	1754475614601	CreateDataStoreTables1754475614601
98	1754475614602	ReplaceDataStoreTablesWithDataTables1754475614602
99	1756906557570	AddTimestampsToRoleAndRoleIndexes1756906557570
100	1758731786132	AddAudienceColumnToApiKeys1758731786132
101	1758794506893	AddProjectIdToVariableTable1758794506893
102	1759399811000	ChangeValueTypesForInsights1759399811000
103	1760019379982	CreateChatHubTables1760019379982
104	1760020000000	CreateChatHubAgentTable1760020000000
105	1760020838000	UniqueRoleNames1760020838000
106	1760116750277	CreateOAuthEntities1760116750277
107	1760314000000	CreateWorkflowDependencyTable1760314000000
108	1760965142113	DropUnusedChatHubColumns1760965142113
109	1761047826451	AddWorkflowVersionColumn1761047826451
110	1761655473000	ChangeDependencyInfoToJson1761655473000
111	1761773155024	AddAttachmentsToChatHubMessages1761773155024
112	1761830340990	AddToolsColumnToChatHubTables1761830340990
113	1762177736257	AddWorkflowDescriptionColumn1762177736257
114	1762763704614	BackfillMissingWorkflowHistoryRecords1762763704614
115	1762771264000	ChangeDefaultForIdInUserTable1762771264000
116	1762771954619	AddIsGlobalColumnToCredentialsTable1762771954619
117	1762847206508	AddWorkflowHistoryAutoSaveFields1762847206508
118	1763047800000	AddActiveVersionIdColumn1763047800000
119	1763048000000	ActivateExecuteWorkflowTriggerWorkflows1763048000000
120	1763572724000	ChangeOAuthStateColumnToUnboundedVarchar1763572724000
121	1763716655000	CreateBinaryDataTable1763716655000
122	1764167920585	CreateWorkflowPublishHistoryTable1764167920585
123	1764276827837	AddCreatorIdToProjectTable1764276827837
124	1764682447000	CreateDynamicCredentialResolverTable1764682447000
125	1764689388394	AddDynamicCredentialEntryTable1764689388394
126	1765448186933	BackfillMissingWorkflowHistoryRecords1765448186933
127	1765459448000	AddResolvableFieldsToCredentials1765459448000
128	1765788427674	AddIconToAgentTable1765788427674
129	1765804780000	ConvertAgentIdToUuid1765804780000
130	1765886667897	AddAgentIdForeignKeys1765886667897
131	1765892199653	AddWorkflowVersionIdToExecutionData1765892199653
132	1766064542000	AddWorkflowPublishScopeToProjectRoles1766064542000
133	1766068346315	AddChatMessageIndices1766068346315
134	1766500000000	ExpandInsightsWorkflowIdLength1766500000000
135	1767018516000	ChangeWorkflowStatisticsFKToNoAction1767018516000
136	1768402473068	ExpandModelColumnLength1768402473068
137	1768557000000	AddStoredAtToExecutionEntity1768557000000
138	1768901721000	AddDynamicCredentialUserEntryTable1768901721000
139	1769000000000	AddPublishedVersionIdToWorkflowDependency1769000000000
140	1769433700000	CreateSecretsProviderConnectionTables1769433700000
141	1769698710000	CreateWorkflowPublishedVersionTable1769698710000
142	1769784356000	ExpandSubjectIDColumnLength1769784356000
143	1769900001000	AddWorkflowUnpublishScopeToCustomRoles1769900001000
144	1770000000000	CreateChatHubToolsTable1770000000000
145	1770000000000	ExpandProviderIdColumnLength1770000000000
146	1770220686000	CreateWorkflowBuilderSessionTable1770220686000
147	1771417407753	AddScalingFieldsToTestRun1771417407753
148	1771500000000	MigrateExternalSecretsToEntityStorage1771500000000
150	1771500000001	AddUnshareScopeToCustomRoles1771500000001
151	1771500000002	AddFilesColumnToChatHubAgents1771500000002
152	1772000000000	AddSuggestedPromptsToAgentTable1772000000000
153	1772619247761	AddRoleColumnToProjectSecretsProviderAccess1772619247761
154	1772619247762	ChangeWorkflowPublishedVersionFKsToRestrict1772619247762
155	1772700000000	AddTypeToChatHubSessions1772700000000
156	1772800000000	CreateRoleMappingRuleTable1772800000000
157	1773000000000	CreateCredentialDependencyTable1773000000000
158	1774280963551	AddRestoreFieldsToWorkflowBuilderSession1774280963551
159	1774854660000	CreateInstanceVersionHistoryTable1774854660000
160	1775000000000	CreateInstanceAiTables1775000000000
161	1775116241000	CreateTokenExchangeJtiTable1775116241000
162	1775740765000	ChangeWorkflowPublishHistoryVersionIdToSetNull1775740765000
163	1776000000000	CreateTrustedKeyTables1776000000000
\.


--
-- Data for Name: oauth_clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_clients" ("id", "name", "redirectUris", "grantTypes", "clientSecret", "clientSecretExpiresAt", "tokenEndpointAuthMethod", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_access_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_access_tokens" ("token", "clientId", "userId") FROM stdin;
\.


--
-- Data for Name: oauth_authorization_codes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_authorization_codes" ("code", "clientId", "userId", "redirectUri", "codeChallenge", "codeChallengeMethod", "expiresAt", "state", "used", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_refresh_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_refresh_tokens" ("token", "clientId", "userId", "expiresAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: oauth_user_consents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."oauth_user_consents" ("id", "userId", "clientId", "grantedAt") FROM stdin;
\.


--
-- Data for Name: processed_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."processed_data" ("workflowId", "context", "createdAt", "updatedAt", "value") FROM stdin;
\.


--
-- Data for Name: project_relation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project_relation" ("projectId", "userId", "role", "createdAt", "updatedAt") FROM stdin;
2dpoJu4Ig1ei82ez	cb6f6b95-671a-49fd-874e-2aa0908b46e7	project:personalOwner	2026-04-19 01:25:38.964+00	2026-04-19 01:25:38.964+00
\.


--
-- Data for Name: secrets_provider_connection; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."secrets_provider_connection" ("id", "providerKey", "type", "encryptedSettings", "isEnabled", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: project_secrets_provider_access; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."project_secrets_provider_access" ("secretsProviderConnectionId", "projectId", "createdAt", "updatedAt", "role") FROM stdin;
\.


--
-- Data for Name: role_mapping_rule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_mapping_rule" ("id", "expression", "role", "type", "order", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: role_mapping_rule_project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_mapping_rule_project" ("roleMappingRuleId", "projectId") FROM stdin;
\.


--
-- Data for Name: scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."scope" ("slug", "displayName", "description") FROM stdin;
workflow:unpublish	Unpublish Workflow	Allows unpublishing workflows.
workflow:unshare	Unshare Workflow	Allows removing workflow shares.
credential:unshare	Unshare Credential	Allows removing credential shares.
aiAssistant:manage	Manage AI Usage	Allows managing AI Usage settings.
aiAssistant:*	aiAssistant:*	\N
annotationTag:create	Create Annotation Tag	Allows creating new annotation tags.
annotationTag:read	annotationTag:read	\N
annotationTag:update	annotationTag:update	\N
annotationTag:delete	annotationTag:delete	\N
annotationTag:list	annotationTag:list	\N
annotationTag:*	annotationTag:*	\N
auditLogs:manage	auditLogs:manage	\N
auditLogs:*	auditLogs:*	\N
banner:dismiss	banner:dismiss	\N
banner:*	banner:*	\N
community:register	community:register	\N
community:*	community:*	\N
communityPackage:install	communityPackage:install	\N
communityPackage:uninstall	communityPackage:uninstall	\N
communityPackage:update	communityPackage:update	\N
communityPackage:list	communityPackage:list	\N
communityPackage:manage	communityPackage:manage	\N
communityPackage:*	communityPackage:*	\N
credential:share	credential:share	\N
credential:shareGlobally	credential:shareGlobally	\N
credential:move	credential:move	\N
credential:create	credential:create	\N
credential:read	credential:read	\N
credential:update	credential:update	\N
credential:delete	credential:delete	\N
credential:list	credential:list	\N
credential:*	credential:*	\N
externalSecretsProvider:sync	externalSecretsProvider:sync	\N
externalSecretsProvider:create	externalSecretsProvider:create	\N
externalSecretsProvider:read	externalSecretsProvider:read	\N
externalSecretsProvider:update	externalSecretsProvider:update	\N
externalSecretsProvider:delete	externalSecretsProvider:delete	\N
externalSecretsProvider:list	externalSecretsProvider:list	\N
externalSecretsProvider:*	externalSecretsProvider:*	\N
externalSecret:list	externalSecret:list	\N
externalSecret:*	externalSecret:*	\N
eventBusDestination:test	eventBusDestination:test	\N
eventBusDestination:create	eventBusDestination:create	\N
eventBusDestination:read	eventBusDestination:read	\N
eventBusDestination:update	eventBusDestination:update	\N
eventBusDestination:delete	eventBusDestination:delete	\N
eventBusDestination:list	eventBusDestination:list	\N
eventBusDestination:*	eventBusDestination:*	\N
ldap:sync	ldap:sync	\N
ldap:manage	ldap:manage	\N
ldap:*	ldap:*	\N
license:manage	license:manage	\N
license:*	license:*	\N
logStreaming:manage	logStreaming:manage	\N
logStreaming:*	logStreaming:*	\N
orchestration:read	orchestration:read	\N
orchestration:list	orchestration:list	\N
orchestration:*	orchestration:*	\N
project:create	project:create	\N
project:read	project:read	\N
project:update	project:update	\N
project:delete	project:delete	\N
project:list	project:list	\N
project:*	project:*	\N
saml:manage	saml:manage	\N
saml:*	saml:*	\N
securityAudit:generate	securityAudit:generate	\N
securityAudit:*	securityAudit:*	\N
securitySettings:manage	securitySettings:manage	\N
securitySettings:*	securitySettings:*	\N
sourceControl:pull	sourceControl:pull	\N
sourceControl:push	sourceControl:push	\N
sourceControl:manage	sourceControl:manage	\N
sourceControl:*	sourceControl:*	\N
tag:create	tag:create	\N
tag:read	tag:read	\N
tag:update	tag:update	\N
tag:delete	tag:delete	\N
tag:list	tag:list	\N
tag:*	tag:*	\N
user:resetPassword	user:resetPassword	\N
user:changeRole	user:changeRole	\N
user:enforceMfa	user:enforceMfa	\N
user:generateInviteLink	user:generateInviteLink	\N
user:create	user:create	\N
user:read	user:read	\N
user:update	user:update	\N
user:delete	user:delete	\N
user:list	user:list	\N
user:*	user:*	\N
variable:create	variable:create	\N
variable:read	variable:read	\N
variable:update	variable:update	\N
variable:delete	variable:delete	\N
variable:list	variable:list	\N
variable:*	variable:*	\N
projectVariable:create	projectVariable:create	\N
projectVariable:read	projectVariable:read	\N
projectVariable:update	projectVariable:update	\N
projectVariable:delete	projectVariable:delete	\N
projectVariable:list	projectVariable:list	\N
projectVariable:*	projectVariable:*	\N
workersView:manage	workersView:manage	\N
workersView:*	workersView:*	\N
workflow:share	workflow:share	\N
workflow:execute	workflow:execute	\N
workflow:execute-chat	workflow:execute-chat	\N
workflow:move	workflow:move	\N
workflow:activate	workflow:activate	\N
workflow:deactivate	workflow:deactivate	\N
workflow:updateRedactionSetting	workflow:updateRedactionSetting	\N
workflow:create	workflow:create	\N
workflow:read	workflow:read	\N
workflow:update	workflow:update	\N
workflow:delete	workflow:delete	\N
workflow:list	workflow:list	\N
workflow:*	workflow:*	\N
folder:create	folder:create	\N
folder:read	folder:read	\N
folder:update	folder:update	\N
folder:delete	folder:delete	\N
folder:list	folder:list	\N
folder:move	folder:move	\N
folder:*	folder:*	\N
insights:list	insights:list	\N
insights:read	Read Insights	Allows reading insights data.
insights:*	insights:*	\N
oidc:manage	oidc:manage	\N
oidc:*	oidc:*	\N
provisioning:manage	provisioning:manage	\N
provisioning:*	provisioning:*	\N
dataTable:create	dataTable:create	\N
dataTable:read	dataTable:read	\N
dataTable:update	dataTable:update	\N
dataTable:delete	dataTable:delete	\N
dataTable:list	dataTable:list	\N
dataTable:readRow	dataTable:readRow	\N
dataTable:writeRow	dataTable:writeRow	\N
dataTable:listProject	dataTable:listProject	\N
dataTable:*	dataTable:*	\N
execution:delete	execution:delete	\N
execution:read	execution:read	\N
execution:retry	execution:retry	\N
execution:list	execution:list	\N
execution:get	execution:get	\N
execution:reveal	execution:reveal	\N
execution:*	execution:*	\N
workflowTags:update	workflowTags:update	\N
workflowTags:list	workflowTags:list	\N
workflowTags:*	workflowTags:*	\N
role:manage	role:manage	\N
role:*	role:*	\N
mcp:manage	mcp:manage	\N
mcp:oauth	mcp:oauth	\N
mcp:*	mcp:*	\N
mcpApiKey:create	mcpApiKey:create	\N
mcpApiKey:rotate	mcpApiKey:rotate	\N
mcpApiKey:*	mcpApiKey:*	\N
chatHub:manage	chatHub:manage	\N
chatHub:message	chatHub:message	\N
chatHub:*	chatHub:*	\N
chatHubAgent:create	chatHubAgent:create	\N
chatHubAgent:read	chatHubAgent:read	\N
chatHubAgent:update	chatHubAgent:update	\N
chatHubAgent:delete	chatHubAgent:delete	\N
chatHubAgent:list	chatHubAgent:list	\N
chatHubAgent:*	chatHubAgent:*	\N
breakingChanges:list	breakingChanges:list	\N
breakingChanges:*	breakingChanges:*	\N
apiKey:manage	apiKey:manage	\N
apiKey:*	apiKey:*	\N
credentialResolver:create	credentialResolver:create	\N
credentialResolver:read	credentialResolver:read	\N
credentialResolver:update	credentialResolver:update	\N
credentialResolver:delete	credentialResolver:delete	\N
credentialResolver:list	credentialResolver:list	\N
credentialResolver:*	credentialResolver:*	\N
instanceAi:message	instanceAi:message	\N
instanceAi:manage	instanceAi:manage	\N
instanceAi:gateway	instanceAi:gateway	\N
instanceAi:*	instanceAi:*	\N
roleMappingRule:create	roleMappingRule:create	\N
roleMappingRule:read	roleMappingRule:read	\N
roleMappingRule:update	roleMappingRule:update	\N
roleMappingRule:delete	roleMappingRule:delete	\N
roleMappingRule:list	roleMappingRule:list	\N
roleMappingRule:*	roleMappingRule:*	\N
*	*	\N
workflow:publish	Publish Workflow	Allows publishing workflows.
\.


--
-- Data for Name: role_scope; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."role_scope" ("roleSlug", "scopeSlug") FROM stdin;
global:owner	workflow:unpublish
global:owner	workflow:unshare
global:owner	credential:unshare
global:owner	aiAssistant:manage
global:owner	annotationTag:create
global:owner	annotationTag:read
global:owner	annotationTag:update
global:owner	annotationTag:delete
global:owner	annotationTag:list
global:owner	auditLogs:manage
global:owner	banner:dismiss
global:owner	community:register
global:owner	communityPackage:install
global:owner	communityPackage:uninstall
global:owner	communityPackage:update
global:owner	communityPackage:list
global:owner	credential:share
global:owner	credential:shareGlobally
global:owner	credential:move
global:owner	credential:create
global:owner	credential:read
global:owner	credential:update
global:owner	credential:delete
global:owner	credential:list
global:owner	externalSecretsProvider:sync
global:owner	externalSecretsProvider:create
global:owner	externalSecretsProvider:read
global:owner	externalSecretsProvider:update
global:owner	externalSecretsProvider:delete
global:owner	externalSecretsProvider:list
global:owner	externalSecret:list
global:owner	eventBusDestination:test
global:owner	eventBusDestination:create
global:owner	eventBusDestination:read
global:owner	eventBusDestination:update
global:owner	eventBusDestination:delete
global:owner	eventBusDestination:list
global:owner	ldap:sync
global:owner	ldap:manage
global:owner	license:manage
global:owner	logStreaming:manage
global:owner	orchestration:read
global:owner	project:create
global:owner	project:read
global:owner	project:update
global:owner	project:delete
global:owner	project:list
global:owner	saml:manage
global:owner	securityAudit:generate
global:owner	securitySettings:manage
global:owner	sourceControl:pull
global:owner	sourceControl:push
global:owner	sourceControl:manage
global:owner	tag:create
global:owner	tag:read
global:owner	tag:update
global:owner	tag:delete
global:owner	tag:list
global:owner	user:resetPassword
global:owner	user:changeRole
global:owner	user:enforceMfa
global:owner	user:generateInviteLink
global:owner	user:create
global:owner	user:read
global:owner	user:update
global:owner	user:delete
global:owner	user:list
global:owner	variable:create
global:owner	variable:read
global:owner	variable:update
global:owner	variable:delete
global:owner	variable:list
global:owner	projectVariable:create
global:owner	projectVariable:read
global:owner	projectVariable:update
global:owner	projectVariable:delete
global:owner	projectVariable:list
global:owner	workersView:manage
global:owner	workflow:share
global:owner	workflow:execute
global:owner	workflow:execute-chat
global:owner	workflow:move
global:owner	workflow:updateRedactionSetting
global:owner	workflow:create
global:owner	workflow:read
global:owner	workflow:update
global:owner	workflow:delete
global:owner	workflow:list
global:owner	folder:create
global:owner	folder:read
global:owner	folder:update
global:owner	folder:delete
global:owner	folder:list
global:owner	folder:move
global:owner	insights:list
global:owner	insights:read
global:owner	oidc:manage
global:owner	provisioning:manage
global:owner	dataTable:create
global:owner	dataTable:read
global:owner	dataTable:update
global:owner	dataTable:delete
global:owner	dataTable:list
global:owner	dataTable:readRow
global:owner	dataTable:writeRow
global:owner	dataTable:listProject
global:owner	execution:reveal
global:owner	role:manage
global:owner	mcp:manage
global:owner	mcp:oauth
global:owner	mcpApiKey:create
global:owner	mcpApiKey:rotate
global:owner	chatHub:manage
global:owner	chatHub:message
global:owner	chatHubAgent:create
global:owner	chatHubAgent:read
global:owner	chatHubAgent:update
global:owner	chatHubAgent:delete
global:owner	chatHubAgent:list
global:owner	breakingChanges:list
global:owner	apiKey:manage
global:owner	credentialResolver:create
global:owner	credentialResolver:read
global:owner	credentialResolver:update
global:owner	credentialResolver:delete
global:owner	credentialResolver:list
global:owner	instanceAi:message
global:owner	instanceAi:manage
global:owner	instanceAi:gateway
global:owner	roleMappingRule:create
global:owner	roleMappingRule:read
global:owner	roleMappingRule:update
global:owner	roleMappingRule:delete
global:owner	roleMappingRule:list
global:owner	workflow:publish
global:admin	workflow:unpublish
global:admin	workflow:unshare
global:admin	credential:unshare
global:admin	aiAssistant:manage
global:admin	annotationTag:create
global:admin	annotationTag:read
global:admin	annotationTag:update
global:admin	annotationTag:delete
global:admin	annotationTag:list
global:admin	auditLogs:manage
global:admin	banner:dismiss
global:admin	community:register
global:admin	communityPackage:install
global:admin	communityPackage:uninstall
global:admin	communityPackage:update
global:admin	communityPackage:list
global:admin	credential:share
global:admin	credential:shareGlobally
global:admin	credential:move
global:admin	credential:create
global:admin	credential:read
global:admin	credential:update
global:admin	credential:delete
global:admin	credential:list
global:admin	externalSecretsProvider:sync
global:admin	externalSecretsProvider:create
global:admin	externalSecretsProvider:read
global:admin	externalSecretsProvider:update
global:admin	externalSecretsProvider:delete
global:admin	externalSecretsProvider:list
global:admin	externalSecret:list
global:admin	eventBusDestination:test
global:admin	eventBusDestination:create
global:admin	eventBusDestination:read
global:admin	eventBusDestination:update
global:admin	eventBusDestination:delete
global:admin	eventBusDestination:list
global:admin	ldap:sync
global:admin	ldap:manage
global:admin	license:manage
global:admin	logStreaming:manage
global:admin	orchestration:read
global:admin	project:create
global:admin	project:read
global:admin	project:update
global:admin	project:delete
global:admin	project:list
global:admin	saml:manage
global:admin	securityAudit:generate
global:admin	securitySettings:manage
global:admin	sourceControl:pull
global:admin	sourceControl:push
global:admin	sourceControl:manage
global:admin	tag:create
global:admin	tag:read
global:admin	tag:update
global:admin	tag:delete
global:admin	tag:list
global:admin	user:resetPassword
global:admin	user:changeRole
global:admin	user:enforceMfa
global:admin	user:generateInviteLink
global:admin	user:create
global:admin	user:read
global:admin	user:update
global:admin	user:delete
global:admin	user:list
global:admin	variable:create
global:admin	variable:read
global:admin	variable:update
global:admin	variable:delete
global:admin	variable:list
global:admin	projectVariable:create
global:admin	projectVariable:read
global:admin	projectVariable:update
global:admin	projectVariable:delete
global:admin	projectVariable:list
global:admin	workersView:manage
global:admin	workflow:share
global:admin	workflow:execute
global:admin	workflow:execute-chat
global:admin	workflow:move
global:admin	workflow:updateRedactionSetting
global:admin	workflow:create
global:admin	workflow:read
global:admin	workflow:update
global:admin	workflow:delete
global:admin	workflow:list
global:admin	folder:create
global:admin	folder:read
global:admin	folder:update
global:admin	folder:delete
global:admin	folder:list
global:admin	folder:move
global:admin	insights:list
global:admin	insights:read
global:admin	oidc:manage
global:admin	provisioning:manage
global:admin	dataTable:create
global:admin	dataTable:read
global:admin	dataTable:update
global:admin	dataTable:delete
global:admin	dataTable:list
global:admin	dataTable:readRow
global:admin	dataTable:writeRow
global:admin	dataTable:listProject
global:admin	execution:reveal
global:admin	role:manage
global:admin	mcp:manage
global:admin	mcp:oauth
global:admin	mcpApiKey:create
global:admin	mcpApiKey:rotate
global:admin	chatHub:manage
global:admin	chatHub:message
global:admin	chatHubAgent:create
global:admin	chatHubAgent:read
global:admin	chatHubAgent:update
global:admin	chatHubAgent:delete
global:admin	chatHubAgent:list
global:admin	breakingChanges:list
global:admin	apiKey:manage
global:admin	credentialResolver:create
global:admin	credentialResolver:read
global:admin	credentialResolver:update
global:admin	credentialResolver:delete
global:admin	credentialResolver:list
global:admin	instanceAi:message
global:admin	instanceAi:manage
global:admin	instanceAi:gateway
global:admin	roleMappingRule:create
global:admin	roleMappingRule:read
global:admin	roleMappingRule:update
global:admin	roleMappingRule:delete
global:admin	roleMappingRule:list
global:admin	workflow:publish
global:member	annotationTag:create
global:member	annotationTag:read
global:member	annotationTag:update
global:member	annotationTag:delete
global:member	annotationTag:list
global:member	eventBusDestination:test
global:member	eventBusDestination:list
global:member	tag:create
global:member	tag:read
global:member	tag:update
global:member	tag:list
global:member	user:list
global:member	variable:read
global:member	variable:list
global:member	insights:read
global:member	dataTable:list
global:member	mcp:oauth
global:member	mcpApiKey:create
global:member	mcpApiKey:rotate
global:member	chatHub:message
global:member	chatHubAgent:create
global:member	chatHubAgent:read
global:member	chatHubAgent:update
global:member	chatHubAgent:delete
global:member	chatHubAgent:list
global:member	apiKey:manage
global:member	credentialResolver:list
global:member	instanceAi:message
global:member	instanceAi:gateway
global:chatUser	chatHub:message
global:chatUser	chatHubAgent:create
global:chatUser	chatHubAgent:read
global:chatUser	chatHubAgent:update
global:chatUser	chatHubAgent:delete
global:chatUser	chatHubAgent:list
project:admin	workflow:unpublish
project:admin	credential:unshare
project:admin	credential:share
project:admin	credential:move
project:admin	credential:create
project:admin	credential:read
project:admin	credential:update
project:admin	credential:delete
project:admin	credential:list
project:admin	project:read
project:admin	project:update
project:admin	project:delete
project:admin	project:list
project:admin	sourceControl:push
project:admin	projectVariable:create
project:admin	projectVariable:read
project:admin	projectVariable:update
project:admin	projectVariable:delete
project:admin	projectVariable:list
project:admin	workflow:execute
project:admin	workflow:execute-chat
project:admin	workflow:move
project:admin	workflow:updateRedactionSetting
project:admin	workflow:create
project:admin	workflow:read
project:admin	workflow:update
project:admin	workflow:delete
project:admin	workflow:list
project:admin	folder:create
project:admin	folder:read
project:admin	folder:update
project:admin	folder:delete
project:admin	folder:list
project:admin	folder:move
project:admin	dataTable:create
project:admin	dataTable:read
project:admin	dataTable:update
project:admin	dataTable:delete
project:admin	dataTable:readRow
project:admin	dataTable:writeRow
project:admin	dataTable:listProject
project:admin	execution:reveal
project:admin	workflow:publish
project:personalOwner	workflow:unpublish
project:personalOwner	workflow:unshare
project:personalOwner	credential:unshare
project:personalOwner	credential:share
project:personalOwner	credential:move
project:personalOwner	credential:create
project:personalOwner	credential:read
project:personalOwner	credential:update
project:personalOwner	credential:delete
project:personalOwner	credential:list
project:personalOwner	project:read
project:personalOwner	project:list
project:personalOwner	workflow:share
project:personalOwner	workflow:execute
project:personalOwner	workflow:execute-chat
project:personalOwner	workflow:move
project:personalOwner	workflow:updateRedactionSetting
project:personalOwner	workflow:create
project:personalOwner	workflow:read
project:personalOwner	workflow:update
project:personalOwner	workflow:delete
project:personalOwner	workflow:list
project:personalOwner	folder:create
project:personalOwner	folder:read
project:personalOwner	folder:update
project:personalOwner	folder:delete
project:personalOwner	folder:list
project:personalOwner	folder:move
project:personalOwner	dataTable:create
project:personalOwner	dataTable:read
project:personalOwner	dataTable:update
project:personalOwner	dataTable:delete
project:personalOwner	dataTable:readRow
project:personalOwner	dataTable:writeRow
project:personalOwner	dataTable:listProject
project:personalOwner	execution:reveal
project:personalOwner	workflow:publish
project:editor	workflow:unpublish
project:editor	credential:create
project:editor	credential:read
project:editor	credential:update
project:editor	credential:delete
project:editor	credential:list
project:editor	project:read
project:editor	project:list
project:editor	projectVariable:create
project:editor	projectVariable:read
project:editor	projectVariable:update
project:editor	projectVariable:delete
project:editor	projectVariable:list
project:editor	workflow:execute
project:editor	workflow:execute-chat
project:editor	workflow:create
project:editor	workflow:read
project:editor	workflow:update
project:editor	workflow:delete
project:editor	workflow:list
project:editor	folder:create
project:editor	folder:read
project:editor	folder:update
project:editor	folder:delete
project:editor	folder:list
project:editor	dataTable:create
project:editor	dataTable:read
project:editor	dataTable:update
project:editor	dataTable:delete
project:editor	dataTable:readRow
project:editor	dataTable:writeRow
project:editor	dataTable:listProject
project:editor	workflow:publish
project:viewer	credential:read
project:viewer	credential:list
project:viewer	project:read
project:viewer	project:list
project:viewer	projectVariable:read
project:viewer	projectVariable:list
project:viewer	workflow:execute-chat
project:viewer	workflow:read
project:viewer	workflow:list
project:viewer	folder:read
project:viewer	folder:list
project:viewer	dataTable:read
project:viewer	dataTable:readRow
project:viewer	dataTable:listProject
project:chatUser	workflow:execute-chat
credential:owner	credential:unshare
credential:owner	credential:share
credential:owner	credential:move
credential:owner	credential:read
credential:owner	credential:update
credential:owner	credential:delete
credential:user	credential:read
workflow:owner	workflow:unpublish
workflow:owner	workflow:unshare
workflow:owner	workflow:share
workflow:owner	workflow:execute
workflow:owner	workflow:execute-chat
workflow:owner	workflow:move
workflow:owner	workflow:read
workflow:owner	workflow:update
workflow:owner	workflow:delete
workflow:owner	workflow:publish
workflow:editor	workflow:unpublish
workflow:editor	workflow:execute
workflow:editor	workflow:execute-chat
workflow:editor	workflow:read
workflow:editor	workflow:update
workflow:editor	workflow:publish
secretsProviderConnection:owner	externalSecretsProvider:sync
secretsProviderConnection:owner	externalSecretsProvider:read
secretsProviderConnection:owner	externalSecretsProvider:update
secretsProviderConnection:owner	externalSecretsProvider:delete
secretsProviderConnection:owner	externalSecretsProvider:list
secretsProviderConnection:owner	externalSecret:list
secretsProviderConnection:user	externalSecretsProvider:read
secretsProviderConnection:user	externalSecretsProvider:list
secretsProviderConnection:user	externalSecret:list
\.


--
-- Data for Name: settings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."settings" ("key", "value", "loadOnStartup") FROM stdin;
ui.banners.dismissed	["V1"]	t
features.ldap	{"loginEnabled":false,"loginLabel":"","connectionUrl":"","allowUnauthorizedCerts":false,"connectionSecurity":"none","connectionPort":389,"baseDn":"","bindingAdminDn":"","bindingAdminPassword":"","firstNameAttribute":"","lastNameAttribute":"","emailAttribute":"","loginIdAttribute":"","ldapIdAttribute":"","userFilter":"","synchronizationEnabled":false,"synchronizationInterval":60,"searchPageSize":0,"searchTimeout":60,"enforceEmailUniqueness":true}	t
userManagement.isInstanceOwnerSetUp	true	t
license.cert	eyJsaWNlbnNlS2V5IjoiLS0tLS1CRUdJTiBMSUNFTlNFIEtFWS0tLS0tXG5TMlpPcTk0bVB5M2l0MXVLYUtmalgwaEw2MDlkU0tFa2dJcE9SSVlqMDdsMkpyYTlYVHR5RVNncHZrcTVnL29zXG5vc2MwS2o0RS92bTlRdm9QMGNkcDdVbkhXRDFVK3o3SUFHZjVTRit4NFB1S25Ld2dBNXI3bWt5dTRPeFlMblJDXG5YaEx2Qk9EUTY5ZWhzUzdwZ0JJU3R1bU84WEZ1cEZLTXdwU1dkZkZ6eElkZEpqMWZuaGk3UEo5K0xKOGpMckJiXG5EZng5YWRzeTQ3UGEva3A5UWlzVk5OZTFRYVo1OVFwSlo2TVI0bVk0cVpBZEN3cGJHVkxvbVV6VUc3c0hqTnFjXG5HUmVFbUl0Tlh0MUxCM0FJSWswcWlDbCtMbGw0azFlaUdsUWlhVlhqUWpnbGY2NSsvVGRsSzQxa0JSeFJXcmh3XG4yLy8wN1BCcDZWU0hKRHBHMEJCcDZRPT18fFUyRnNkR1ZrWDEvUVoxeVliWjJjUDAxdkhMdXNvZ2cyL2VWRzVQXG56blp6WGlOOUFWc2ZEUm5LVWlHZWpMdkVTeGhKaHpXMFRXVlZpQ0FlQ2o5MFQzYjNJWlJjMHhXL0Ztd3VPalJLXG5oTmlCbHRiczAxMkZkbHhxWlV5ZmhnbGk3OVhaV3dpSkgyeTZPN21rVWxSVEZRdGw5RDhaWlNGbmdtVm1kWkZlXG5ZRDlyV3ExSVlQWEtRSFExUk9ROTM3VW0wNXB2Z3oybXhoL3JlNnBIMjJYZHR5d1NjbVdnR2J5UEd6enVoWFJNXG5Fei9CSm1rRHFuOWpqTlhnUUVCSmh1OWgrbm9sODJjdVp4Wmt1T25zVDhpR3E3RHlEM0E4eWQvbGhDNTMrS0pyXG56MW5nVHByZFdrV2JuYlFmRStJSUNsM2ZaMks3YnBLdWljZXlzRTdIVnh6OVVrQ0ZlbjU1M3VmRzNYOE5DMGlzXG4wUTRJcnljNFFqTUs4MS90ditrKzFsQTFLSXFoUm9ZK29PWlJmd1N5dFJ2ZmtlU3ROcVJoVkxCYVhxRDdGTmtQXG5UK2VqeXJWbitXQ2xjMTJTUE9haWxBalZmL1M1dVpjT1ZxMERaRjhBci9LaDFROGdZRjlrNzk3ekZHdE5HbGoxXG5mSnVXWjNMbEJLd0dZdGREL1NyMXYyb2RmSXgrZVYvSU4yWXJLTFBjVmdqUG9yWjFIaC91bVV5RmpiK3d3QzlIXG4xUVRmdDNvMEVlMUNmVjF3azlXMjBNdDFzeFBtdjBWRm9XWjVGNlJ5YldlbHVtWFJOdFdVY1RHaVhQMGg2R3ZiXG4vZzlMNXdicjVXS05sQTVkelY4cGJpd1lKcGxRaG5oWVIzRFhRNXo0REtDZk9ZandjMTBiQ2p1VlJ3VElqcHRnXG5PdDNIQzJCNjdCVmhsbXBsN1ZjeEZuRkFWdFc1cVFsemJOWDE1d2FiK3liZmI4UHJTT21QMm4rbnJJZmgzSFFrXG5lUGFnS1grYkVCeEhMeGw5WGw4Y29qMGt3RU1pbXU4UXBZZ1dWN1h3cFNmaittZFBkY1o2bmRNR3dld0wvQ0xJXG5mb2ZhbDhvK2ZCdDZjQlRNVlcwQks0UXhVWGgwRTdVZmYyZkhnRWlDbENQd3pYUkNjRDB6RlBZeXJvZjE2SlJRXG5STWFiUTU2ZThjRjMrZGxYNG1RLysrOFgwN3BRWjd1L3lpdGhyWUE3YWxWMG9GS3VXajhvck9XL0p3OUl4MVJEXG5tRHZhQndHNlNWWlNSYWYxS05LaTZNL3ZUcHg2S3h5eTA3NjZFT1NWdG1RSkpsWW5qUFJ5RGdJMmo0WDVUak1aXG5jbHhSUXFYaWx0QUM2S1JlajhDOVdjaFlsZHNKT2FkZ0N3aFNqM0dzMHBjWi84MFdud3cxMXBMRzErYWdVNDBTXG50SnREM0k1Z2NZKytNdksxeXp1aEorMjQ0cEVpeEI1T1R2cFNUM1FnSW5IV1lqQ3pLVTZYNXYvVk5YcEZCVVdhXG50MWZIZm9SOEovOHpkdWxZcDFZRXI1dVB0aEREbUdTTXlQcFdjOE03QmczWnVUUFphR0tVN1cyNUJseTl2SnNSXG5PSnQzREwrY2NBMXpKV2UvMnBQVkNDV2YvM01wZVMramxucy92ZWlMbGtJSDREQ3BFTnJSN0lZdkVhaURPWWVOXG5HV2h4UCtMSU5ZRWU2SXVwNUUySjd3V1NRUW9rT0gyejlodVlnODBGck9zK05EMC9SMHNVaVFKSW82amg1MUFqXG4yYzFwVFZFbHJlZU91U0lwbmVZdk1LcGRJd2ozTDJhdnBTanNYNW5YeVhBdFVzR0YwdHpJYWs5MjlyODJ4RU1MXG55VTFlZnhQUktvTFpMdkExVlVuRENSMnhlS2JqYXFJTmVNeEp1UHJEYVZiZGZMbElZN2srUlIrd1Q5cmxaZEZWXG44QTZSVnB4amdJa0NhNlhBMW91bmJZOHYwVjM0RzVSOUFlQkEySEhLTjRIQXBOcDY4TXJ5aThzZVJzKzMrdmJDXG5oVFZlZVNMYjlEWFJMWkJjRms5Qmc4bE54VWtmQ1lkRjNjRGJTUFZJdkw4QS9DNDA4WnJpVDNVNVdWT3BWVHIyXG51RGpWSXdvRmZLTGdQTW15dGtzUXJrZjBaZ1JMbTJQSmozS2xjZ3NmKzdHVmtwQ25xcm5jbXhaaGRkeU9BWE1tXG50L1kyRXZsaW91cmZZa0M2aFc1ekliVDRFRkV1SW5COEYycFd5Q04vVDUxUy9Qd3hWOHZCWnZEZmh5VUR4c0NwXG5yUmcvOEtBdHNCZi9rRzdJakxoVjRtcUh1amVPRFoyMlNVNEhhYlFjbmhLcGswQ1FDQzlUUThwTksrKzBQM3NYXG5pNlNYRzF2QlRabU1IL3JyUmMvcHp5ODhxMEwzK25yaGRJdHhxZ1ZEcWN1aHI3UDlRSmZmQ25Fb0M3ZFRDQ1VEXG5pazhsY0RxUjVXbjcrSGY3MGM2T01UQWFQL1Fxa1JIcnVWVlBBZ3NWSEx6VktiNFI4TXlzY3N4blFLSGRSUVdNXG5PL2F2U1BDeXJ1NkZkbEhuQ2hTY2RFZHZxTlV3aW1iREJHZnVESUFHZUdpUlgxL044dyt6VlAxWDd0QlAwd1BqXG5OcXVUQkxSZHlncXl6YldhR0tNY015VEo2N1A3QWM5RTFoU2l5cmE5UTVYUm5UT3BYRUd4N3BWM21ZbkEvc1o3XG5Ba1NQd0c4NmdPcERHT0h2dExzbHQvUi9CaXlOSmpJTzJTN2FsTmxuTkFwKzI5U2I1a3ZWeXNwaEJWaG5ieUcxXG55RUlIbFRDdFdwZThmaFRsbEhzTlUrM1BtMVJJRlpkbWZXdUNPZ2krU3ZPWWI2VVVwS2cxYWxZMjRXUnhFU2tNXG5zZXI3ckUxYnVXekRIcWI3YmdsMWk0M2RLMXRnTzRIWGx1cGVoNm1LM0pjRG55eThvTm83cG1pN3N0Zy9taWVOXG5Zd1E0YzFYL3AzWXZDc0tONmNJcE5PclVaMFNjbWtIUVdMVG8xZ05YVjQyY1FPUmJqNWVJRmdBVVNKOTV6WVpWXG5ZZWpXQVJrUTNMSEZuRFh3ZTdjR0Nsb0M4N29oU0ZnY2w5cmdrQ2MxbXRlVk1MZlE9PXx8QUNieXVIVEROc1ZFXG4zdjZhQXB1L2JWRGM1OU1GNmpwTzRHODRodGx5bDAwZm1zbXFhVXZYOVl5WEhLa21oMEs4UDdwY3NDakc4SDRlXG45WUt3OW9HV1pMMk02N295R2N3M29hQlFuMGNsbEdtUW44eWpGcjVTdDBxREJPeGhQRlB3SFBMQnFBNWpxODdoXG5rS1hzTlJSWEh6eVFPaXdxREJ1RnZzY1FsUjRKemtNWUlOUDNyaDczUkg1K2tIU2QrS0NiKzByZG1Gdm1vcXhPXG5wLzBEWWtPcHhpb21ubmFJakpoOFRReFgzQWEvMm1JYi9VMzk5b2pUL1gwTFNibHFNL1I4SUVOLzRRNDhXNmVZXG5LTUd3UzJtWmFqM0xsOEV4L3dmQWVjbGp0QllhOHpxZ092eDY3SGNoQThkNXExMGFhQmRpR0hUSGlWbGFCaWZSXG5IeWFWK1F4N1BnPT1cbi0tLS0tRU5EIExJQ0VOU0UgS0VZLS0tLS0iLCJ4NTA5IjoiLS0tLS1CRUdJTiBDRVJUSUZJQ0FURS0tLS0tXG5NSUlFb1RDQ0FvbWdBd0lCQWdJUUJxaXdCeHp6aTZPSi8xa2JMdXJWRXpBTkJna3Foa2lHOXcwQkFRc0ZBREJJXG5NUXN3Q1FZRFZRUUdFd0pFUlRFUE1BMEdBMVVFQ0F3R1FtVnliR2x1TVE4d0RRWURWUVFIREFaQ1pYSnNhVzR4XG5GekFWQmdOVkJBTU1EbXhwWTJWdWMyVXViamh1TG1sdk1CNFhEVEkyTVRJeE1EQTROREUwTUZvWERUTTJNVEl3XG5OekE0TkRFME1Gb3dTREVMTUFrR0ExVUVCaE1DUkVVeER6QU5CZ05WQkFnTUJrSmxjbXhwYmpFUE1BMEdBMVVFXG5Cd3dHUW1WeWJHbHVNUmN3RlFZRFZRUUREQTVzYVdObGJuTmxMbTQ0Ymk1cGJ6Q0NBU0l3RFFZSktvWklodmNOXG5BUUVCQlFBRGdnRVBBRENDQVFvQ2dnRUJBTUJNMDVYQjQ0ZzV4Zm1DTHdkcFVUd0FUOCtDQmt5TEtGc2V6a0Q1XG5LLzZXaGFYL1hyc2QvUWQwMjBKN3dsNVdkSFU0Y1ZCbUZSalZ3VnprbENLMnlZSmk4bWp4OHNYc0dxOVExbGJVXG5lTUtmVjlkc2dmdWhubEFTdG5RWmdsdWdPbkYyRmdSaFhiL2pLMHR4VG9hbytiTkU2cjRnSUV6cGt0SExCVFl2XG52aXVKbXJlZjdXYlBSdDRJbmQ5RDdsaHliZWJ5aFY3a3V6alFBL3BQS0hURnM4TVRIWjhoWVV4UnlycG0zK01ZXG56UUQrYmpBMlUxRkljdGFVd1FYWVdhTjd0MnVUd0N0OXpBS3NtWS9XZU9idmwzVFpONU9OTEF6eVdHQ3VsbTVjXG53S1IzeGJsQlp6WG5CNmdzT25OMk9BZFN0Y3pUVkN5Y204cGNGVXJ5dEtTS2tHRUNBd0VBQWFPQmhqQ0JnekFkXG5CZ05WSFE0RUZnUVVrQTd4TDg4VmJWVFIwTDVKT0NoMVlERWlydUl3WWdZRFZSMGpCRnN3V2FGTXBFb3dTREVMXG5NQWtHQTFVRUJoTUNSRVV4RHpBTkJnTlZCQWdNQmtKbGNteHBiakVQTUEwR0ExVUVCd3dHUW1WeWJHbHVNUmN3XG5GUVlEVlFRRERBNXNhV05sYm5ObExtNDRiaTVwYjRJSkFKWVlGN0NWWnVuUU1BMEdDU3FHU0liM0RRRUJDd1VBXG5BNElDQVFBN2xZc0g2cHpWcTFZOEthWTUyVktlTGV0eGNLQVNpRXJ4ME1BSGlKRGVPS3V4NVdxL3l2NGd5L1ZzXG5VcHgxa0RRTWZIdWdHTTNoS01WcEZRY2duOURJK3JoWXBhQ0hKTE40RDZtd3NLTTdsWXM4TTlIUXhUeVk5ck1mXG5JSHJ2SW5kMG5oMGgzb1QzWlJxUGZGSjdOMlVOV1hjM1RoejN6eU90YVFkajVDSGtGK3ZDcjUvQkRGcGVvVkduXG5Jd2dhRFdQUHM4YmJLMkd1ZFNnN0Y5ZHNCT1VtaU5Zcml1MVc5VHFnaXg2Rm16akJYbEFqZkJ2ZlBvTTBlWFg3XG5jNlkrVWJadWRNNUU0TzM3akFwOVRIaWRSUm5qTnBIQklVQmRIdkwzVGlFNWhVd3l5OTRNb0s3bXliczdoSE5zXG5YdEwzVGF0cDd3d2hUcCtNbXFtVzkyMmx5M1Q4cm9kb0J5VG11OFRTN0lORm4wKy9lcGYxNlFCQm9wZzkzaFZtXG42NTQvSU1QNTdEQXlvSk8wM3dQdTFpMThabFkvaS9Pbm9EaE5NZWNFeDd0VFJaZk4vUjlpUitLQXJ0RG5YK1ErXG5oazhtdDJjZDRNY2tQK2IrUDRrcGIrTlJTZjJpa0VhR3FONmlWRExhSmJjczVRRlp5Z2E3MHBXVW9xa3VsdjlHXG5Da3hBRWp4S05OWVBxeGNibzd6RXFObFEwdFF6eElnV0sybC9aM2VFTmlkVnFKVHBKbEgzTzBsQWZ2K0VCNUFwXG4rVFZWbkRTdG5wb01vUUlBbHdIWHVIV3c3KzVBWVAxTFJqUGk5bjR5OFZkNkdESXNPS052eHZPN2tMTnN0RDVFXG5wRTVSa05jUkRzTlhxdjIxcHlTclphOHpiNkxhOFpkQzJFOGFVdXhOWERIUXhlc1F1dz09XG4tLS0tLUVORCBDRVJUSUZJQ0FURS0tLS0tXG4ifQ==	f
\.


--
-- Data for Name: shared_credentials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_credentials" ("credentialsId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
ECMnKDGlydQhXTAT	2dpoJu4Ig1ei82ez	credential:owner	2026-04-26 02:28:35.058+00	2026-04-26 02:28:35.058+00
Siv1tzpvq7P4wmKc	2dpoJu4Ig1ei82ez	credential:owner	2026-04-26 02:43:32.156+00	2026-04-26 02:43:32.156+00
CNkqw3Z1bTRecWh9	2dpoJu4Ig1ei82ez	credential:owner	2026-04-26 05:00:40.565+00	2026-04-26 05:00:40.565+00
EgItE6RtUrgtd5o1	2dpoJu4Ig1ei82ez	credential:owner	2026-04-28 04:11:33.451+00	2026-04-28 04:11:33.451+00
\.


--
-- Data for Name: shared_workflow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."shared_workflow" ("workflowId", "projectId", "role", "createdAt", "updatedAt") FROM stdin;
uNANGd8ADwJpy3Uy	2dpoJu4Ig1ei82ez	workflow:owner	2026-04-26 02:14:46.377+00	2026-04-26 02:14:46.377+00
LTNzmHIZEnaJrUza	2dpoJu4Ig1ei82ez	workflow:owner	2026-04-26 04:09:19.341+00	2026-04-26 04:09:19.341+00
\.


--
-- Data for Name: test_run; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_run" ("id", "workflowId", "status", "errorCode", "errorDetails", "runAt", "completedAt", "metrics", "createdAt", "updatedAt", "runningInstanceId", "cancelRequested") FROM stdin;
\.


--
-- Data for Name: test_case_execution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."test_case_execution" ("id", "testRunId", "executionId", "status", "runAt", "completedAt", "errorCode", "errorDetails", "metrics", "createdAt", "updatedAt", "inputs", "outputs") FROM stdin;
\.


--
-- Data for Name: token_exchange_jti; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."token_exchange_jti" ("jti", "expiresAt", "createdAt") FROM stdin;
\.


--
-- Data for Name: trusted_key_source; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."trusted_key_source" ("id", "type", "config", "status", "lastError", "lastRefreshedAt", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: trusted_key; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."trusted_key" ("sourceId", "kid", "data", "createdAt") FROM stdin;
\.


--
-- Data for Name: user_api_keys; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."user_api_keys" ("id", "userId", "label", "apiKey", "createdAt", "updatedAt", "scopes", "audience") FROM stdin;
\.


--
-- Data for Name: variables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."variables" ("key", "type", "value", "id", "projectId") FROM stdin;
\.


--
-- Data for Name: webhook_entity; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."webhook_entity" ("webhookPath", "method", "node", "webhookId", "pathLength", "workflowId") FROM stdin;
upload-product	POST	Webhook	\N	\N	LTNzmHIZEnaJrUza
\.


--
-- Data for Name: workflow_builder_session; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_builder_session" ("id", "workflowId", "userId", "messages", "previousSummary", "createdAt", "updatedAt", "activeVersionCardId", "resumeAfterRestoreMessageId") FROM stdin;
\.


--
-- Data for Name: workflow_dependency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_dependency" ("id", "workflowId", "workflowVersionId", "dependencyType", "dependencyKey", "dependencyInfo", "indexVersionId", "createdAt", "publishedVersionId") FROM stdin;
92	uNANGd8ADwJpy3Uy	32	nodeType	n8n-nodes-base.airtable	{"nodeId":"9aee5a50-9ced-4100-9b1e-13fbb75abc24","nodeVersion":2.2}	1	2026-04-26 03:19:53.522+00	\N
93	uNANGd8ADwJpy3Uy	32	credentialId	Siv1tzpvq7P4wmKc	{"nodeId":"9aee5a50-9ced-4100-9b1e-13fbb75abc24","nodeVersion":2.2}	1	2026-04-26 03:19:53.522+00	\N
94	uNANGd8ADwJpy3Uy	32	nodeType	n8n-nodes-base.scheduleTrigger	{"nodeId":"e24b10f3-2359-47f4-a66e-33c50432260b","nodeVersion":1.3}	1	2026-04-26 03:19:53.522+00	\N
158	LTNzmHIZEnaJrUza	25	nodeType	n8n-nodes-base.shopify	{"nodeId":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","nodeVersion":1}	1	2026-04-27 11:41:24.539+00	56a2a229-fa8c-4d51-8f79-cf01eb0622a1
159	LTNzmHIZEnaJrUza	25	credentialId	CNkqw3Z1bTRecWh9	{"nodeId":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","nodeVersion":1}	1	2026-04-27 11:41:24.539+00	56a2a229-fa8c-4d51-8f79-cf01eb0622a1
160	LTNzmHIZEnaJrUza	25	nodeType	n8n-nodes-base.webhook	{"nodeId":"0de2efb2-b65b-4977-8120-69601fcb123d","nodeVersion":2.1}	1	2026-04-27 11:41:24.539+00	56a2a229-fa8c-4d51-8f79-cf01eb0622a1
161	LTNzmHIZEnaJrUza	25	webhookPath	upload-product	{"nodeId":"0de2efb2-b65b-4977-8120-69601fcb123d","nodeVersion":2.1}	1	2026-04-27 11:41:24.539+00	56a2a229-fa8c-4d51-8f79-cf01eb0622a1
517	LTNzmHIZEnaJrUza	91	nodeType	n8n-nodes-base.shopify	{"nodeId":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","nodeVersion":1}	1	2026-12-17 23:57:14.515+00	\N
518	LTNzmHIZEnaJrUza	91	credentialId	CNkqw3Z1bTRecWh9	{"nodeId":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","nodeVersion":1}	1	2026-12-17 23:57:14.515+00	\N
519	LTNzmHIZEnaJrUza	91	nodeType	n8n-nodes-base.webhook	{"nodeId":"0de2efb2-b65b-4977-8120-69601fcb123d","nodeVersion":2.1}	1	2026-12-17 23:57:14.515+00	\N
520	LTNzmHIZEnaJrUza	91	webhookPath	upload-product	{"nodeId":"0de2efb2-b65b-4977-8120-69601fcb123d","nodeVersion":2.1}	1	2026-12-17 23:57:14.515+00	\N
521	LTNzmHIZEnaJrUza	91	nodeType	n8n-nodes-base.extractFromFile	{"nodeId":"f0fa8ed9-e61a-401e-b8c8-a6237c30b135","nodeVersion":1.1}	1	2026-12-17 23:57:14.515+00	\N
522	LTNzmHIZEnaJrUza	91	nodeType	n8n-nodes-base.httpRequest	{"nodeId":"67f641fe-8bda-4a04-add4-799732f620ce","nodeVersion":4.4}	1	2026-12-17 23:57:14.515+00	\N
\.


--
-- Data for Name: workflow_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_history" ("versionId", "workflowId", "authors", "createdAt", "updatedAt", "nodes", "connections", "name", "autosaved", "description") FROM stdin;
cdc63629-0bdc-4aa3-b0c4-c7b7b131822c	uNANGd8ADwJpy3Uy	Mark Cid	2026-04-26 03:19:50.763+00	2026-04-26 03:19:50.763+00	[{"parameters":{"operation":"create","base":{"__rl":true,"value":"appNSRCpNs1BFui6e","mode":"list","cachedResultName":"AI Development Project Tracker","cachedResultUrl":"https://airtable.com/appNSRCpNs1BFui6e"},"table":{"__rl":true,"value":"tbloKBbYMaCfQupwG","mode":"list","cachedResultName":"Tasks","cachedResultUrl":"https://airtable.com/appNSRCpNs1BFui6e/tbloKBbYMaCfQupwG"},"columns":{"mappingMode":"defineBelow","value":{"Task Name":"Create Module for n8n Course","Description":"For everyone who wants to be familiar with n8n","Estimated Effort (hrs)":0,"Actual Effort (hrs)":0},"matchingColumns":[],"schema":[{"id":"Task Name","displayName":"Task Name","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Description","displayName":"Description","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Project","displayName":"Project","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Status","displayName":"Status","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"Not Started","value":"Not Started"},{"name":"In Progress","value":"In Progress"},{"name":"Blocked","value":"Blocked"},{"name":"Completed","value":"Completed"},{"name":"To Do","value":"To Do"},{"name":"Done","value":"Done"}],"readOnly":false,"removed":false},{"id":"Due Date","displayName":"Due Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Assigned To","displayName":"Assigned To","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Priority","displayName":"Priority","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"options","options":[{"name":"High","value":"High"},{"name":"Medium","value":"Medium"},{"name":"Low","value":"Low"}],"readOnly":false,"removed":false},{"id":"Dependencies","displayName":"Dependencies","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false},{"id":"Completion Date","displayName":"Completion Date","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"dateTime","readOnly":false,"removed":false},{"id":"Referenced Milestone","displayName":"Referenced Milestone","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"Estimated Effort (hrs)","displayName":"Estimated Effort (hrs)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"number","readOnly":false,"removed":false},{"id":"Actual Effort (hrs)","displayName":"Actual Effort (hrs)","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"number","readOnly":false,"removed":false},{"id":"Blocker Notes","displayName":"Blocker Notes","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"string","readOnly":false,"removed":false},{"id":"From field: Dependencies","displayName":"From field: Dependencies","required":false,"defaultMatch":false,"canBeUsedToMatch":true,"display":true,"type":"array","readOnly":false,"removed":false}],"attemptToConvertTypes":false,"convertFieldsToString":false},"options":{}},"type":"n8n-nodes-base.airtable","typeVersion":2.2,"position":[208,0],"id":"9aee5a50-9ced-4100-9b1e-13fbb75abc24","name":"Create a record","credentials":{"airtableTokenApi":{"id":"Siv1tzpvq7P4wmKc","name":"Airtable Personal Access Token API"}}},{"parameters":{"rule":{"interval":[{}]}},"type":"n8n-nodes-base.scheduleTrigger","typeVersion":1.3,"position":[-32,0],"id":"e24b10f3-2359-47f4-a66e-33c50432260b","name":"Schedule Trigger","disabled":true}]	{"Schedule Trigger":{"main":[[{"node":"Create a record","type":"main","index":0}]]}}	\N	t	\N
56a2a229-fa8c-4d51-8f79-cf01eb0622a1	LTNzmHIZEnaJrUza	Mark Cid	2026-04-27 11:33:56.648+00	2026-04-27 11:41:24.548+00	[{"parameters":{"authentication":"oAuth2","resource":"product","title":"=","additionalFields":{}},"type":"n8n-nodes-base.shopify","typeVersion":1,"position":[208,0],"id":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","name":"Create a product","credentials":{"shopifyOAuth2Api":{"id":"CNkqw3Z1bTRecWh9","name":"Shopify Access Token account"}}},{"parameters":{"httpMethod":"POST","path":"upload-product","options":{}},"type":"n8n-nodes-base.webhook","typeVersion":2.1,"position":[0,32],"id":"0de2efb2-b65b-4977-8120-69601fcb123d","name":"Webhook","webhookId":"42da89bc-1a31-4df0-bea0-06295d9eae1d"}]	{}	Test Workflow	t	
65e9545e-9c9e-4aa5-a6b4-8bbe2cb839f8	LTNzmHIZEnaJrUza	Mark Cid	2026-04-28 06:02:16.843+00	2026-04-28 06:02:16.843+00	[{"parameters":{"authentication":"oAuth2","resource":"product","title":"=","additionalFields":{}},"type":"n8n-nodes-base.shopify","typeVersion":1,"position":[704,240],"id":"4c9ee5c2-69b3-4d0d-b8f8-820f8e4f0983","name":"Create a product","credentials":{"shopifyOAuth2Api":{"id":"CNkqw3Z1bTRecWh9","name":"Shopify Access Token account"}}},{"parameters":{"httpMethod":"POST","path":"upload-product","options":{}},"type":"n8n-nodes-base.webhook","typeVersion":2.1,"position":[16,0],"id":"0de2efb2-b65b-4977-8120-69601fcb123d","name":"Webhook","webhookId":"42da89bc-1a31-4df0-bea0-06295d9eae1d"},{"parameters":{"operation":"binaryToPropery","binaryPropertyName":"file","options":{}},"type":"n8n-nodes-base.extractFromFile","typeVersion":1.1,"position":[256,0],"id":"f0fa8ed9-e61a-401e-b8c8-a6237c30b135","name":"Extract from File"},{"parameters":{"method":"POST","url":"http://host.docker.internal:11434","sendHeaders":true,"specifyHeaders":"json","jsonHeaders":"{\\n  \\"Content-Type\\": \\"application/json\\"\\n}","sendBody":true,"specifyBody":"json","jsonBody":"{\\n  \\"model\\": \\"llama3\\",\\n  \\"prompt\\": \\"Write a short product description for a shoe\\",\\n  \\"stream\\": false\\n}","options":{}},"type":"n8n-nodes-base.httpRequest","typeVersion":4.4,"position":[496,0],"id":"67f641fe-8bda-4a04-add4-799732f620ce","name":"HTTP Request"}]	{"Webhook":{"main":[[{"node":"Extract from File","type":"main","index":0}]]},"Create a product":{"main":[[]]},"Extract from File":{"main":[[]]}}	\N	t	\N
\.


--
-- Data for Name: workflow_publish_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_publish_history" ("id", "workflowId", "versionId", "event", "userId", "createdAt") FROM stdin;
1	LTNzmHIZEnaJrUza	56a2a229-fa8c-4d51-8f79-cf01eb0622a1	activated	cb6f6b95-671a-49fd-874e-2aa0908b46e7	2026-04-27 11:41:24.103+00
\.


--
-- Data for Name: workflow_published_version; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_published_version" ("workflowId", "publishedVersionId", "createdAt", "updatedAt") FROM stdin;
\.


--
-- Data for Name: workflow_statistics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflow_statistics" ("count", "latestEvent", "name", "workflowId", "rootCount", "id", "workflowName") FROM stdin;
1	2026-04-26 02:46:46.283+00	data_loaded	uNANGd8ADwJpy3Uy	1	2	\N
1	2026-04-26 02:58:53.966+00	manual_error	uNANGd8ADwJpy3Uy	0	5	My workflow
9	2026-04-26 03:19:49.856+00	manual_success	uNANGd8ADwJpy3Uy	0	1	My workflow
1	2026-04-27 11:42:34.702+00	data_loaded	LTNzmHIZEnaJrUza	1	13	\N
2	2026-04-28 03:57:41.235+00	production_success	LTNzmHIZEnaJrUza	2	14	My workflow 2
3	2026-04-28 04:07:04.347+00	manual_success	LTNzmHIZEnaJrUza	0	12	My workflow 2
11	2026-04-28 06:02:39.157+00	manual_error	LTNzmHIZEnaJrUza	0	18	My workflow 2
\.


--
-- Data for Name: workflows_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY "public"."workflows_tags" ("workflowId", "tagId") FROM stdin;
\.


--
-- Data for Name: buckets; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets" ("id", "name", "owner", "created_at", "updated_at", "public", "avif_autodetection", "file_size_limit", "allowed_mime_types", "owner_id", "type") FROM stdin;
\.


--
-- Data for Name: buckets_analytics; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_analytics" ("name", "type", "format", "created_at", "updated_at", "id", "deleted_at") FROM stdin;
\.


--
-- Data for Name: buckets_vectors; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."buckets_vectors" ("id", "type", "created_at", "updated_at") FROM stdin;
\.


--
-- Data for Name: objects; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."objects" ("id", "bucket_id", "name", "owner", "created_at", "updated_at", "last_accessed_at", "metadata", "version", "owner_id", "user_metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads" ("id", "in_progress_size", "upload_signature", "bucket_id", "key", "version", "owner_id", "created_at", "user_metadata", "metadata") FROM stdin;
\.


--
-- Data for Name: s3_multipart_uploads_parts; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."s3_multipart_uploads_parts" ("id", "upload_id", "size", "part_number", "bucket_id", "key", "etag", "owner_id", "version", "created_at") FROM stdin;
\.


--
-- Data for Name: vector_indexes; Type: TABLE DATA; Schema: storage; Owner: supabase_storage_admin
--

COPY "storage"."vector_indexes" ("id", "name", "bucket_id", "data_type", "dimension", "distance_metric", "metadata_configuration", "created_at", "updated_at") FROM stdin;
\.


--
-- Name: refresh_tokens_id_seq; Type: SEQUENCE SET; Schema: auth; Owner: supabase_auth_admin
--

SELECT pg_catalog.setval('"auth"."refresh_tokens_id_seq"', 1, false);


--
-- Name: auth_provider_sync_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."auth_provider_sync_history_id_seq"', 1, false);


--
-- Name: credential_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."credential_dependency_id_seq"', 1, false);


--
-- Name: execution_annotations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_annotations_id_seq"', 1, false);


--
-- Name: execution_entity_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_entity_id_seq"', 26, true);


--
-- Name: execution_metadata_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."execution_metadata_temp_id_seq"', 1, false);


--
-- Name: insights_by_period_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_by_period_id_seq"', 6, true);


--
-- Name: insights_metadata_metaId_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_metadata_metaId_seq"', 1, true);


--
-- Name: insights_raw_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."insights_raw_id_seq"', 6, true);


--
-- Name: instance_version_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."instance_version_history_id_seq"', 1, true);


--
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."migrations_id_seq"', 163, true);


--
-- Name: oauth_user_consents_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."oauth_user_consents_id_seq"', 1, false);


--
-- Name: secrets_provider_connection_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."secrets_provider_connection_id_seq"', 1, false);


--
-- Name: workflow_dependency_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_dependency_id_seq"', 522, true);


--
-- Name: workflow_publish_history_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_publish_history_id_seq"', 1, true);


--
-- Name: workflow_statistics_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('"public"."workflow_statistics_id_seq"', 28, true);


--
-- PostgreSQL database dump complete
--

-- \unrestrict WRAxhNSXdD36neutqxaYHQtfEMKAcs2JqImAy9pdUdiPOnI5ou6fQ0U2WzhneaP

RESET ALL;
