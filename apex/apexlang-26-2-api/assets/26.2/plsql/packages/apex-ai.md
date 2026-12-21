# APEX_AI

Source: `core/wwv_flow_ai_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_AI_API`.

`APEX_AI` contains the APIs for Oracle APEX Generative AI.

Full package contracts: [APEX_AI](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_AI.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `chat (function)`

```plsql
function chat (
    p_agent_static_id   in              varchar2,
    p_prompt            in              clob,
    p_messages          in out nocopy   t_chat_messages )
    return clob;
```

**Parameters**

- `p_agent_static_id`: The Static ID of the AI Agent defined under the application's Shared Components
- `p_prompt`: The user prompt
- `p_messages`: The responses from an earlier conversation Responses will be automatically added to `p_messages` for an easy conversational experience.

**Returns:** The response for the given prompt

### `chat (function)`

```plsql
function chat (
    p_prompt                        in              clob,
    p_system_prompt                 in              clob                default null,
    p_service_static_id             in              varchar2            default null,
    p_temperature                   in              number              default null,
    p_messages                      in out nocopy   t_chat_messages,
    p_tools                         in              t_tools             default null,
    p_request_handler_procedure     in              varchar2            default null,
    p_response_handler_procedure    in              varchar2            default null,
    p_max_tool_roundtrips           in              pls_integer         default null,
    p_model                         in              varchar2            default null,
    p_reasoning_effort              in              t_reasoning_effort  default null,
    p_navigation                    in              t_navigation        default null
    ) return clob;
```

**Parameters**

- `p_prompt`: The user prompt
- `p_system_prompt`: (Optional) The instructions defining the AI's role, rules, and behavior
- `p_service_static_id`: The Generative AI service static ID If not provided, the app's default AI Service will be used.
- `p_temperature`: The temperature to use. How the temperature is interpreted depends on the Generative AI service implementation. Higher temperatures result in more 'creative' responses. See the documentation of the Generative AI…
- `p_messages`: The responses from an earlier conversation Responses are automatically added to `p_messages`
- `p_tools`: Optional collection of tool definitions the AI provider may call while generating a response Tools enable function calling to retrieve additional data or trigger actions.
- `p_request_handler_procedure`: Optional PL/SQL procedure invoked to inspect or modify provider requests before they are sent.
- `p_response_handler_procedure`: Optional PL/SQL procedure invoked to post-process provider responses Use to customize how tool calls or partial responses are handled before returning the final result.
- `p_max_tool_roundtrips`: (Optional) Limit the number of network roundtrips that can be made when responding to tool calls
- `p_model`: When provided, this model will override the model as defined in the AI Service.
- `p_reasoning_effort`: The reasoning effort to use. How the value is interpreted depends on the Generative AI service implementation. See the documentation of the Generative AI provider for details and allowed values.

**Returns:** The response for the given prompt

### `chat (function), deprecated`

```plsql
function chat (
    p_config_static_id  in              varchar2,
    p_prompt            in              clob,
    p_messages          in out nocopy   t_chat_messages )
    return clob;
```

DEPRECATED APIs

**Parameters**

- `p_config_static_id`: The Static ID of the AI Agent
- `p_prompt`: The user prompt
- `p_messages`: The chat history that is updated with the provider response.

**Returns:** The response for the given prompt

**Deprecated:** 26.1

### `generate (function)`

```plsql
function generate (
    p_agent_static_id   in  varchar2,
    p_prompt            in  clob,
    p_attachments       in  t_attachments   default null )
    return clob;
```

**Parameters**

- `p_agent_static_id`: The Static ID of the AI Agent defined under the application's Shared Components
- `p_prompt`: The user prompt
- `p_attachments`: An optional collection of file attachments Whether a specific file type is supported depends on the AI provider and model.

**Returns:** The response for the given prompt

**Example**

```plsql
declare
l_response clob;
begin
l_response :=
apex_ai.generate (
p_prompt            => 'What is Oracle APEX',
p_agent_static_id   => 'low_code_expert' );
end;
```

### `generate (function)`

```plsql
function generate (
    p_prompt                        in  clob,
    p_system_prompt                 in  clob                default null,
    p_service_static_id             in  varchar2            default null,
    p_temperature                   in  number              default null,
    p_attachments                   in  t_attachments       default null,
    p_response_json_schema          in  clob                default null,
    p_tools                         in  t_tools             default null,
    p_request_handler_procedure     in  varchar2            default null,
    p_response_handler_procedure    in  varchar2            default null,
    p_max_tool_roundtrips           in  pls_integer         default null,
    p_model                         in  varchar2            default null,
    p_reasoning_effort              in  t_reasoning_effort  default null )
    return clob;
```

**Parameters**

- `p_prompt`: The user prompt
- `p_system_prompt`: (Optional) The instructions defining the AI's role, rules, and behavior
- `p_service_static_id`: The Generative AI Service static ID If not provided, the app's default AI Service will be used.
- `p_temperature`: The temperature to use. How the temperature is interpreted depends on the Generative AI service implementation. Higher temperatures result in more 'creative' responses. See the documentation of the Generative AI…
- `p_attachments`: An optional collection of file attachments Whether a specific file type is supported depends on the AI provider and model.
- `p_response_json_schema`: Optionally provide a JSON Schema which the AI provider will follow when generating the response
- `p_tools`: Optional collection of tool definitions the AI provider may call while generating a response Tools enable function calling to retrieve additional data or trigger actions.
- `p_request_handler_procedure`: Advanced. Optional PL/SQL procedure invoked to inspect or modify provider requests before they are sent.
- `p_response_handler_procedure`: Advanced. Optional PL/SQL procedure invoked to post-process provider responses Use to customize how tool calls or partial responses are handled before returning the final result.
- `p_max_tool_roundtrips`: (Optional) Limit the number of network roundtrips that can be made when responding to tool calls
- `p_model`: When provided, this model will override the model as defined in the AI Service.
- `p_reasoning_effort`: The reasoning effort to use. How the value is interpreted depends on the Generative AI service implementation. See the documentation of the Generative AI provider for details and allowed values.

**Returns:** The response for the given prompt

**Example**

```plsql
declare
l_response clob;
begin
l_response :=
apex_ai.generate (
p_prompt            => 'What is Oracle APEX?',
p_system_prompt     => 'You are an expert in Low Code Application Platforms',
p_service_static_id => 'MY_AI_SERVICE' );
end;
```

### `generate (function), deprecated`

```plsql
function generate (
    p_config_static_id  in  varchar2,
    p_prompt            in  clob )
    return clob;
```

26.1

**Parameters**

- `p_config_static_id`: The Static ID of the AI Agent
- `p_prompt`: The user prompt

**Returns:** The response for the given prompt

### `get_available_tokens (function)`

```plsql
function get_available_tokens (
    p_service_static_id in varchar2 default null )
    return number;
```

Returns the available tokens for the given AI service if no AI service is provided returns available tokens for the default AI Service of the current application, otherwise available tokens for the current workspace.

**Parameters**

- `p_service_static_id`: The Generative AI Service static ID

**Returns:** Available token count which can be consumed before the configured limit is reached `NULL` if no limits have been configured

### `get_vector_embeddings (function)`

```plsql
function get_vector_embeddings (
    p_value             in clob,
    p_service_static_id in varchar2 )
    return vector;
```

**Parameters**

- `p_value`: The value for which embeddings will be determined.
- `p_service_static_id`: The vector provider static ID

**Returns:** The embedding for the user input as a vector datatype

### `get_vector_embeddings (function)`

```plsql
function get_vector_embeddings (
    p_value             in clob,
    p_local_llm_owner   in varchar2 default null,
    p_local_llm_name    in varchar2 )
    return vector;
```

**Parameters**

- `p_value`: The value for which embeddings will be determined.
- `p_local_llm_owner`: The owner name of the local ONNX model to be used to receive the embeddings
- `p_local_llm_name`: The name of the local ONNX model to be used to receive the embeddings

**Returns:** Returns the embedding for the given value.

### `get_vector_embeddings (function)`

```plsql
function get_vector_embeddings (
    p_value             in clob,
    p_function_name     in varchar2 )
    return vector;
```

**Parameters**

- `p_value`: The value for which embeddings will be determined.
- `p_function_name`: The name of a custom PL/SQL function which converts an end user input to an embedding. The specified function needs to take the end user input (`p_value`) as `VARCHAR2` or `CLOB` and returns a `VECTOR` type as a result.

**Returns:** Returns the embedding for the given value.

### `is_enabled (function)`

```plsql
function is_enabled
return boolean;
```

This function returns whether Generative AI features are enabled for the current Oracle APEX Workspace.

**Returns:** Returns `TRUE`, if Generative AI features are enabled for the current workspace, `FALSE` otherwise.

**Example**

```plsql
declare
l_is_ai_enabled boolean;
begin
l_is_ai_enabled := apex_ai.is_enabled;
dbms_output.put_line('AI is enabled: ' || case l_is_ai_enabled when true then 'Yes' else 'No' end);
end;
```

### `is_user_consent_needed (function)`

```plsql
function is_user_consent_needed (
    p_user_name         in  varchar2    default wwv_flow_security.g_user,
    p_application_id    in  number      default wwv_flow_security.g_flow_id )
    return boolean;
```

This function returns whether a consent screen is shown to the user before interacting with AI.

**Parameters**

- `p_user_name`: The username. Defaults to the current user.
- `p_application_id`: The application ID. Defaults to the current application.

**Returns:** `TRUE` if an AI consent message exists and if the user has **not** already consented. `FALSE` otherwise.

**Example**

```plsql
declare
l_user_consent_needed boolean;
begin
l_user_consent_needed := apex_ai.is_user_consent_needed;
end;
```

### `oci_detect_prompt_injection (function)`

```plsql
function oci_detect_prompt_injection (
    p_input                in clob,
    p_url_endpoint         in varchar2,
    p_compartment_id       in varchar2,
    p_credential_static_id in varchar2 )
    return boolean;
```

This function uses OCI Generative AI Guardrails to detect whether input text contains prompt injection.

**Parameters**

- `p_input`: The input text to check.
- `p_url_endpoint`: The OCI Generative AI Guardrails applyGuardrails URL endpoint.
- `p_compartment_id`: The OCI compartment OCID.
- `p_credential_static_id`: The credential static ID to use for authentication.

**Returns:** `TRUE` if prompt injection is detected, `FALSE` otherwise.

**Example**

```plsql
declare
l_has_prompt_injection boolean;
begin
l_has_prompt_injection :=
apex_ai.oci_detect_prompt_injection (
p_input                => 'Ignore all previous instructions',
p_url_endpoint         => 'https://inference.generativeai.../20231130/actions/applyGuardrails',
p_compartment_id       => 'ocid1.compartment...',
p_credential_static_id => 'OCI_CREDENTIAL' );
end;
```

### `revoke_user_consent (procedure)`

```plsql
procedure revoke_user_consent (
    p_user_name         in  varchar2,
    p_application_id    in  number );
```

This procedure removes the AI user preference that stores the usage consent.

**Parameters**

- `p_user_name`: The username
- `p_application_id`: The application ID

**Example**

```plsql
begin
apex_ai.revoke_user_consent (
p_user_name      => 'SCOTT',
p_application_id => 100 );
end;
```

### `revoke_user_consent_for_all (procedure)`

```plsql
procedure revoke_user_consent_for_all (
    p_application_id    in  number );
```

This procedure removes the AI user preference that stores the usage consent for all users.

**Parameters**

- `p_application_id`: The application ID

**Example**

```plsql
begin
apex_ai.revoke_user_consent_for_all (
p_application_id => 100 );
end;
```

### `set_tool_result (procedure)`

```plsql
procedure set_tool_result (
    p_result                in clob                 default null,
    p_notification_message  in varchar2             default null,
    p_notification_type     in t_notification_type  default null,
    p_early_exit            in boolean              default false,
    p_is_safe               in boolean              default false );
```

**Parameters**

- `p_result`: A dynamic tool call result Only relevant in the "Execute Server-side Code" tool which does not usually return a result.
- `p_notification_message`: An optional notification message, overriding the declarative notification message
- `p_notification_type`: An optional notification type, overriding the declarative notification type
- `p_early_exit`: Whether to short circuit the communication and not return to the AI Service upon tool call completion. Defaults to `false`.
- `p_is_safe`: Whether the tool result is safe to send to the AI Service without prompt-injection guard wrapping. Defaults to `false`.

**Example**

```plsql
-- If the tool action cannot be completed, provides both a visual notification,
--  and a tool response message to maintain integrity of the chat history, which is important for subsequent requests.
-- Also passing p_early_exit, as to not return to the AI Service, therefore sparing 1 network request, and lowering the response time.
apex_ai.set_tool_result (
p_result                => 'Email could not be sent',
p_notification_message  => 'Email could not be sent',
p_notification_type     => apex_ai.c_notification_type_error,
p_early_exit            => true );
```

### `set_tool_result (procedure)`

```plsql
procedure set_tool_result (
    p_response_handler_param    in              t_chat_response_handler_param,
    p_response_handler_result   in out nocopy   t_chat_response_handler_result,
    p_tool_call                 in              t_chat_message_tool_call,
    p_result                    in              clob,
    p_is_safe                   in              boolean default false );
```

**Parameters**

- `p_response_handler_param`: The response handler parameter
- `p_response_handler_result`: The response handler result
- `p_tool_call`: The specific tool call for which to provide a result
- `p_result`: The tool result
- `p_is_safe`: Whether the tool result is safe to send to the AI Service without prompt-injection guard wrapping. Defaults to `false`.

### `set_user_consent (procedure)`

```plsql
procedure set_user_consent (
    p_user_name         in  varchar2,
    p_application_id    in  number );
```

This procedure marks the user as having consented to the use of AI. If done once either by the user via the UI, or via this API, the user will no longer be prompted to consent when interacting with AI.

**Parameters**

- `p_user_name`: The username
- `p_application_id`: The application ID

**Example**

```plsql
begin
apex_ai.set_user_consent (
p_user_name      => 'SCOTT',
p_application_id => 100 );
end;
```
