# APEX_JWT

Source: `core/wwv_flow_jwt.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_JWT`.

This package provides APIs to work with JSON Web Tokens (JWT). JWTs can be used to pass a number of signed claims between client and server. Token values are URL-safe strings that consist of 3 parts, separated by `.`.…

Full package contracts: [APEX_JWT](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_JWT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `decode (function)`

```plsql
function decode (
    p_value         in varchar2,
    p_signature_key in raw       default null )
    return t_token;
```

This function decodes a raw token value.

**Parameters**

- `p_value`: A raw token value contains 3 base64-encoded parts, which are separated by '.'. The parts are header, payload and signature.
- `p_signature_key`: If not `NULL`, validate `p_value`'s signature using this key and the algorithm specified in header. The algorithms `HS256` and `none` are supported, but `HS256` requires 12c or higher.

### `encode (function)`

```plsql
function encode (
    p_iss           in varchar2                 default null,
    p_sub           in varchar2                 default null,
    p_aud           in varchar2                 default null,
    p_nbf_ts        in timestamp with time zone default null,
    p_iat_ts        in timestamp with time zone default systimestamp,
    p_exp_sec       in pls_integer              default null,
    p_jti           in varchar2                 default null,
    p_other_claims  in varchar2                 default null,
    p_signature_key in raw                      default null )
    return varchar2;
```

This function encodes and optionally encrypts payload.

**Parameters**

- `p_iss`: Optional `iss` (Issuer) claim.
- `p_sub`: Optional `sub` (Subject) claim.
- `p_aud`: Optional `aud` (Audience) claim.
- `p_nbf_ts`: Optional `nbf` (Not Before) claim.
- `p_iat_ts`: Optional `iat` (Issued At) claim (default `SYSTIMESTAMP`).
- `p_exp_sec`: Optional `exp` (Expiration Time) claim, in seconds. The start time is taken from `nbf`, `iat` or current time.
- `p_jti`: Optional `jti` (JWT ID) Claim.
- `p_other_claims`: Optional raw JSON with additional claims.
- `p_signature_key`: Optional MAC key for the signature. If not null, a `HS256` signature is added. This requires Oracle 12c or higher. Other signature algorithms are not supported.

**Returns:** A `VARCHAR2`, the encoded token value.

### `encode_and_sign (function)`

```plsql
function encode_and_sign (
    p_private_key  in varchar2,
    p_certificate  in varchar2,
    p_kid          in varchar2,
    p_iss          in varchar2,
    p_sub          in varchar2,
    p_aud          in varchar2,
    p_nbf          in timestamp with time zone default systimestamp,
    p_iat          in timestamp with time zone default systimestamp,
    p_exp          in pls_integer              default 3600,
    p_jti          in varchar2                 default rawtohex(sys_guid()),
    p_other_claims in varchar2                 default null )
    return varchar2;
```

This function generates and signs an encoded JWT using the SHA 256 bit hash function with RSA. Can be used by trusted clients to present a signed client or user assertion to an OAuth token server.

**Parameters**

- `p_private_key`: Private key with which to sign the assertion.
- `p_certificate`: Client certificate matching the private key.
- `p_kid`: Key ID header claim. Indicates which key, from those registered with the Identity Provider, was used to secure the JWT. May also be referred to as the Certificate Alias.
- `p_iss`: Issuer claim. For example, an OAuth client ID.
- `p_sub`: Subject claim. For example, the current APEX user.
- `p_aud`: Audience claim. Valid values depend upon the Identity Provider being used. Consult the relevant documentation. Valid values are a simple string or a list of audiences in the format of a JSON array.
- `p_nbf`: Not Before claim. Token not valid before this time.
- `p_iat`: Issued At claim. Defaults to the current system time.
- `p_exp`: Expiration Time claim, in seconds. The start time is taken from `nbf`, `iat` or current time. Defaults to one hour.
- `p_jti`: JWT ID Claim. Should be a unique value for each token. Defaults to a value generated with the `sys_guid` function.
- `p_other_claims`: Optional string, in JSON object format, containing additional claims.

**Returns:** A `VARCHAR2` containing an encoded and signed JWT.

### `encode_and_sign (function)`

```plsql
function encode_and_sign (
    p_credential_static_id in varchar2,
    p_iss                  in varchar2,
    p_sub                  in varchar2,
    p_nbf                  in timestamp with time zone default systimestamp,
    p_iat                  in timestamp with time zone default systimestamp,
    p_exp                  in pls_integer              default 3600,
    p_jti                  in varchar2                 default rawtohex(sys_guid()),
    p_other_claims         in varchar2                 default null )
    return varchar2;
```

This function generates and signs an encoded JWT using the SHA 256 bit hash function with RSA. Can be used by trusted clients to present a signed User Assertion to an OAuth token server. The key identifier, private key and public certificate are obtained…

**Parameters**

- `p_credential_static_id`: Static identifier of the "User Assertion Signing Certificate" type Web Credential from which to obtain the private key and public certificate with which the token will be signed. As well as the Key ID (`kid`) and…
- `p_iss`: Issuer claim. For example, an OAuth client ID.
- `p_sub`: Subject claim. For example, the current APEX user.
- `p_nbf`: Not Before claim. Token not valid before this time.
- `p_iat`: Issued At claim. Defaults to the current system time.
- `p_exp`: Expiration Time claim, in seconds. The start time is taken from `nbf`, `iat` or current time. Defaults to one hour.
- `p_jti`: JWT ID Claim. Should be a unique value for each token. Defaults to a value generated with the `sys_guid` function.
- `p_other_claims`: Optional string, in JSON object format containing additional claims.

**Returns:** A `VARCHAR2` containing an encoded and signed JWT.

### `validate (procedure)`

```plsql
procedure validate (
    p_token          in t_token,
    p_iss            in varchar2    default null,
    p_aud            in varchar2    default null,
    p_leeway_seconds in pls_integer default 0 );
```

This procedure validates the given token.

**Parameters**

- `p_token`: The JWT.
- `p_iss`: If not `NULL`, verify that the `iss` claim equals `p_iss`.
- `p_aud`: If not `NULL`, verify that the single `aud` value equals `p_aud`. If `aud` is an array, verify that the `azp` (Authorized Party) claim equals `p_aud`. This is an OpenID extension.
- `p_leeway_seconds`: Fudge factor (in seconds) for comparing `exp` (Expiration Time), `nbf` (Not Before) and `iat` (Issued At) claims.
