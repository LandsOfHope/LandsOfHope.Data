# Modules

LandsOfHope.Data: the game's static data, JSON schemas and generated TypeScript API — modules

<a id="cdn-data"></a>

## cdn-data

```nix
imports = [ inputs.<flake>.nixosModules.cdn-data ];
```

*Type:* NixOS module

Serves the generated landsofhope-cdn-data tree from Caddy under a host name.

*Source:* [modules/nixos/cdn-data.nix](nixos/cdn-data.nix)

<a id="Options"></a>

### Options

<a id="option-services.landsofhope.cdn-data.corsOrigins"></a>
#### services.landsofhope.cdn-data.corsOrigins

Origins to import the `cors` snippet for.

*Type:* list of string

*Default:*

```nix
[ ]
```


<a id="option-services.landsofhope.cdn-data.hostname"></a>
#### services.landsofhope.cdn-data.hostname

The host name Caddy serves the generated data under.

*Type:* string

*Default:*

```nix
"lohdata.dev"
```


<a id="option-services.landsofhope.cdn-data.package"></a>
#### services.landsofhope.cdn-data.package

The generated data tree to serve, e.g. this flake's `landsofhope-cdn-data` package.

*Type:* package

*Default:*

```nix
<derivation landsofhope-cdn-data-1.0.0>
```


<a id="option-services.landsofhope.cdn-data.useACMEHost"></a>
#### services.landsofhope.cdn-data.useACMEHost

ACME certificate to serve under; null means plain HTTP.

*Type:* null or string

*Default:*

```nix
"lohdata.dev"
```


<a id="option-synackdoche.cookies.access"></a>
#### synackdoche.cookies.access

The name of the access cookie

*Type:* string

*Default:*

```nix
"__Secure-LOH_ACCESS"
```


<a id="option-synackdoche.cookies.refresh"></a>
#### synackdoche.cookies.refresh

The name of the refresh cookie

*Type:* string

*Default:*

```nix
"__Secure-LOH_REFRESH"
```


<a id="option-synackdoche.headers.accessHost"></a>
#### synackdoche.headers.accessHost

The header name to use for passing access check hostname

*Type:* string

<a id="option-synackdoche.headers.internalPrefix"></a>
#### synackdoche.headers.internalPrefix

The prefix to append to the start of all internal headers

*Type:* string

<a id="option-synackdoche.headers.randomSeed"></a>
#### synackdoche.headers.randomSeed

The header name for the requests random seed value.

*Type:* string

<a id="option-synackdoche.headers.userClientId"></a>
#### synackdoche.headers.userClientId

The header name to use for user client ID

*Type:* string

<a id="option-synackdoche.headers.userCredits"></a>
#### synackdoche.headers.userCredits

The header name to use for user credits

*Type:* string

<a id="option-synackdoche.headers.userEmail"></a>
#### synackdoche.headers.userEmail

The header name to use for user email

*Type:* string

<a id="option-synackdoche.headers.userEmailVerified"></a>
#### synackdoche.headers.userEmailVerified

The header name to use for user email verified status

*Type:* string

<a id="option-synackdoche.headers.userGroups"></a>
#### synackdoche.headers.userGroups

The header name to use for user groups

*Type:* string

<a id="option-synackdoche.headers.userId"></a>
#### synackdoche.headers.userId

The header name to use for user ID

*Type:* string

<a id="option-synackdoche.headers.userName"></a>
#### synackdoche.headers.userName

The header name to use for user name

*Type:* string

<a id="option-synackdoche.headers.userPrefix"></a>
#### synackdoche.headers.userPrefix

The prefix to append to the start of all internal user headers

*Type:* string

<a id="option-synackdoche.headers.userReturningPlayerId"></a>
#### synackdoche.headers.userReturningPlayerId

The header name to use for user returning player ID

*Type:* string

<a id="option-synackdoche.headers.userSecret"></a>
#### synackdoche.headers.userSecret

The header name to use for user secret

*Type:* string

<a id="option-synackdoche.headers.userSessionId"></a>
#### synackdoche.headers.userSessionId

The header name to use for user session ID

*Type:* string

<a id="option-synackdoche.headers.userSubscriptionStatus"></a>
#### synackdoche.headers.userSubscriptionStatus

The header name to use for user subscription status

*Type:* string

<a id="option-synackdoche.reverseProxy.auth.enable"></a>
#### synackdoche.reverseProxy.auth.enable

Whether to enable Auth.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.auth.hostName"></a>
#### synackdoche.reverseProxy.auth.hostName

*Type:* string

*Default:*

```nix
"access"
```


<a id="option-synackdoche.reverseProxy.auth.importContent"></a>
#### synackdoche.reverseProxy.auth.importContent

*Type:* string

<a id="option-synackdoche.reverseProxy.auth.url"></a>
#### synackdoche.reverseProxy.auth.url

*Type:* string

*Default:*

```nix
"https://access.example"
```


<a id="option-synackdoche.reverseProxy.cors.allowedOrigins"></a>
#### synackdoche.reverseProxy.cors.allowedOrigins

The list of allowed origins to use in the CORS configuration.

*Type:* list of string

<a id="option-synackdoche.reverseProxy.cors.enable"></a>
#### synackdoche.reverseProxy.cors.enable

Whether to enable CORS.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.cors.importContent"></a>
#### synackdoche.reverseProxy.cors.importContent

*Type:* string

*Default:*

```nix
''
  (cors) {
      @cors{args[0]} header Origin {args[0]}
      header @cors{args[0]} {
        Vary Origin
        ?Access-Control-Allow-Methods "GET, PUT, POST, DELETE, OPTIONS"
        ?Access-Control-Allow-Headers "Authorization,Content-Type,traceparent,x-b3-traceid,x-b3-spanid,x-b3-sampled"
        ?Access-Control-Max-Age "3600"
        >Access-Control-Allow-Origin "{args[0]}"
        ?Access-Control-Allow-Credentials "true"
        defer
      }
      handle_errors {
        header @cors{args[0]} {
          Vary Origin
          ?Access-Control-Allow-Methods "GET, PUT, POST, DELETE, OPTIONS"
          ?Access-Control-Allow-Headers "Authorization,Content-Type,traceparent,x-b3-traceid,x-b3-spanid,x-b3-sampled"
          ?Access-Control-Max-Age "3600"
          >Access-Control-Allow-Origin "{args[0]}"
          ?Access-Control-Allow-Credentials "true"
          defer
        }
      }
  
      @cors_preflight{args[0]} {
        method OPTIONS
        header Origin {args[0]}
      }
      handle @cors_preflight{args[0]} {
        respond 204
      }
  }
  
  (cors_passthrough) {
      @cors_preflight{args[0]} {
        method OPTIONS
        header Origin {args[0]}
      }
  
      @cors{args[0]} header Origin {args[0]}
      header @cors{args[0]} {
        +Vary Origin
        ?Access-Control-Allow-Methods "GET, PUT, POST, DELETE, OPTIONS"
        +Access-Control-Allow-Headers "Authorization,Content-Type,traceparent,x-b3-traceid,x-b3-spanid,x-b3-sampled"
        ?Access-Control-Max-Age "3600"
        Access-Control-Allow-Origin "{args[0]}"
        ?Access-Control-Allow-Credentials "true"
        defer
      }
      handle_errors {
        header @cors{args[0]} {
          Vary Origin
          ?Access-Control-Allow-Methods "GET, PUT, POST, DELETE, OPTIONS"
          ?Access-Control-Allow-Headers "Authorization,Content-Type,traceparent,x-b3-traceid,x-b3-spanid,x-b3-sampled"
          ?Access-Control-Max-Age "3600"
          >Access-Control-Allow-Origin "{args[0]}"
          ?Access-Control-Allow-Credentials "true"
          defer
        }
      }
   }
''
```


<a id="option-synackdoche.reverseProxy.importsDir"></a>
#### synackdoche.reverseProxy.importsDir

The directory to use for Caddy configuration imports related to the reverse proxy.

*Type:* string

*Default:*

```nix
"/etc/synackdoche/caddy/imports"
```


<a id="option-synackdoche.reverseProxy.importsDirForEtcConfig"></a>
#### synackdoche.reverseProxy.importsDirForEtcConfig

The directory to use for Caddy configuration imports related to the reverse proxy in the case where /etc is used for configuration.

*Type:* string

*Default:*

```nix
"synackdoche/caddy/imports"
```


<a id="option-synackdoche.reverseProxy.layer4.dbEndpoints"></a>
#### synackdoche.reverseProxy.layer4.dbEndpoints

*Type:* list of (submodule)

*Default:*

```nix
[ ]
```


<a id="option-synackdoche.reverseProxy.layer4.enable"></a>
#### synackdoche.reverseProxy.layer4.enable

Whether to enable layer4.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.layer4.endpoints"></a>
#### synackdoche.reverseProxy.layer4.endpoints

*Type:* list of (submodule)

*Default:*

```nix
[ ]
```


<a id="option-synackdoche.reverseProxy.logLevel"></a>
#### synackdoche.reverseProxy.logLevel

The log level to use for the reverse proxy server.

*Type:* one of "TRACE", "DEBUG", "INFO", "WARN", "ERROR", "FATAL"

*Default:*

```nix
"WARN"
```


<a id="option-synackdoche.reverseProxy.metrics.enable"></a>
#### synackdoche.reverseProxy.metrics.enable

Whether to enable Metrics.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.metrics.port"></a>
#### synackdoche.reverseProxy.metrics.port

*Type:* signed integer

*Default:*

```nix
2019
```


<a id="option-synackdoche.reverseProxy.mtls.enable"></a>
#### synackdoche.reverseProxy.mtls.enable

Whether to enable mTLS Client Auth.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.mtls.importContent"></a>
#### synackdoche.reverseProxy.mtls.importContent

*Type:* string

*Default:*

```nix
''
  (tls_client_cert_required) {
    client_auth {
      mode require_and_verify
      trust_pool file {args[0]}
      verifier san_dns {
        names [ "*.example" ]
      }
      import revocation {args[0]}
    }
  }
  
  (enforce_single_dns_name) {
    @no_dns_names {
      expression `{http.request.tls.client.san.dns_names}.size() == 0`
    }
    @over_one_dns_name {
      expression `{http.request.tls.client.san.dns_names}.size() > 1`
    }
    handle @no_dns_names {
      error "NO_DNS_NAMES_IN_CLIENT_CERT" 400
    }
    handle @over_one_dns_name {
      error "MULTIPLE_DNS_NAMES_IN_CLIENT_CERT" 400
    }
  }
  
  (tls_client_optional) {
    client_auth {
      mode verify_if_given
      trust_pool file {args[0]}
      verifier san_dns {
        names [ "*.example" ]
      }
      import revocation {args[0]}
    }
  }
  
  (tls_client_cert_to_user_id) {
    @client_host_{args[0]} {
      expression `{http.request.tls.client.san.dns_names}[0] == "{args[0]}.example"`
    }
  
    vars @client_host_{args[0]} {
      http.auth.user.id {args[0]}
    }
  }
''
```


<a id="option-synackdoche.reverseProxy.mtls.trustAnchor"></a>
#### synackdoche.reverseProxy.mtls.trustAnchor

PEM CA bundle used as the client-auth trust pool and revocation signature anchor.

*Type:* absolute path

<a id="option-synackdoche.reverseProxy.nix-cache.enable"></a>
#### synackdoche.reverseProxy.nix-cache.enable

Whether to enable Nix Cache Proxy.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.nix-cache.hostName"></a>
#### synackdoche.reverseProxy.nix-cache.hostName

*Type:* string

*Default:*

```nix
"data"
```


<a id="option-synackdoche.reverseProxy.nix-cache.localBindAddress"></a>
#### synackdoche.reverseProxy.nix-cache.localBindAddress

*Type:* string

*Default:*

```nix
"127.0.0.1"
```


<a id="option-synackdoche.reverseProxy.nix-cache.ports.local"></a>
#### synackdoche.reverseProxy.nix-cache.ports.local

*Type:* signed integer

*Default:*

```nix
8080
```


<a id="option-synackdoche.reverseProxy.nix-cache.ports.remote"></a>
#### synackdoche.reverseProxy.nix-cache.ports.remote

*Type:* signed integer

*Default:*

```nix
8080
```


<a id="option-synackdoche.reverseProxy.package"></a>
#### synackdoche.reverseProxy.package

Caddy package with the revocation plugin.

*Type:* package

*Default:*

```nix
pkgs.callPackage ../../packages/caddy.nix { }
```


<a id="option-synackdoche.reverseProxy.postgres.enable"></a>
#### synackdoche.reverseProxy.postgres.enable

Whether to enable Postgres Proxy.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.postgres.hostName"></a>
#### synackdoche.reverseProxy.postgres.hostName

*Type:* string

*Default:*

```nix
"postgres"
```


<a id="option-synackdoche.reverseProxy.postgres.localBindAddress"></a>
#### synackdoche.reverseProxy.postgres.localBindAddress

*Type:* string

*Default:*

```nix
"127.0.0.1"
```


<a id="option-synackdoche.reverseProxy.postgres.ports.local"></a>
#### synackdoche.reverseProxy.postgres.ports.local

*Type:* signed integer

*Default:*

```nix
5432
```


<a id="option-synackdoche.reverseProxy.postgres.ports.remote"></a>
#### synackdoche.reverseProxy.postgres.ports.remote

*Type:* signed integer

*Default:*

```nix
5432
```


<a id="option-synackdoche.reverseProxy.publicDomain"></a>
#### synackdoche.reverseProxy.publicDomain

The public domain name to use for the reverse proxy.  This should be the root domain, not including any subdomains (e.g. landsofhope.com)

*Type:* string

<a id="option-synackdoche.reverseProxy.ratelimit.enable"></a>
#### synackdoche.reverseProxy.ratelimit.enable

Whether to enable Rate Limit.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.ratelimit.importContent"></a>
#### synackdoche.reverseProxy.ratelimit.importContent

*Type:* string

<a id="option-synackdoche.reverseProxy.ratelimit.path"></a>
#### synackdoche.reverseProxy.ratelimit.path

The path to use for rate limit state storage in the Caddy configuration.

*Type:* absolute path

*Default:*

```nix
"/run/synackdoche/caddy/ratelimit"
```


<a id="option-synackdoche.reverseProxy.redis.enable"></a>
#### synackdoche.reverseProxy.redis.enable

Whether to enable Redis Proxy.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.redis.hostName"></a>
#### synackdoche.reverseProxy.redis.hostName

*Type:* string

*Default:*

```nix
"redis"
```


<a id="option-synackdoche.reverseProxy.redis.localBindAddress"></a>
#### synackdoche.reverseProxy.redis.localBindAddress

*Type:* string

*Default:*

```nix
"127.0.0.1"
```


<a id="option-synackdoche.reverseProxy.redis.ports.local"></a>
#### synackdoche.reverseProxy.redis.ports.local

*Type:* signed integer

*Default:*

```nix
6379
```


<a id="option-synackdoche.reverseProxy.redis.ports.remote"></a>
#### synackdoche.reverseProxy.redis.ports.remote

*Type:* signed integer

*Default:*

```nix
6379
```


<a id="option-synackdoche.reverseProxy.revocation.crlUrls"></a>
#### synackdoche.reverseProxy.revocation.crlUrls

URLs of the CRLs checked against every client certificate. At least one is required when revocation checking is enabled.

*Type:* list of string

*Default:*

```nix
[ ]
```


<a id="option-synackdoche.reverseProxy.revocation.enable"></a>
#### synackdoche.reverseProxy.revocation.enable

Whether to enable client certificate revocation checking.

*Type:* boolean

*Default:*

```nix
true
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.revocation.importContent"></a>
#### synackdoche.reverseProxy.revocation.importContent

*Type:* string

*Default:*

```nix
''
  (revocation) {
    verifier revocation {
      mode prefer_ocsp
      crl_config {
        work_dir "/var/lib/caddy/revocation"
        storage_type memory
        update_interval 30m
        signature_validation_mode verify
        trusted_signature_cert_file "{args[0]}"
        
        cdp_config {
          crl_fetch_mode fetch_actively
          crl_cdp_strict true
        }
      }
      ocsp_config {
        ocsp_aia_strict true
      }
    }
  }
''
```


<a id="option-synackdoche.reverseProxy.revocation.updateInterval"></a>
#### synackdoche.reverseProxy.revocation.updateInterval

*Type:* string matching the pattern [0-9]+(ns|us|µs|ms|s|m|h)

*Default:*

```nix
"30m"
```


<a id="option-synackdoche.reverseProxy.revocation.workDir"></a>
#### synackdoche.reverseProxy.revocation.workDir

*Type:* absolute path

*Default:*

```nix
"/var/lib/caddy/revocation"
```


<a id="option-synackdoche.reverseProxy.robots.enable"></a>
#### synackdoche.reverseProxy.robots.enable

Whether to enable Robots.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.robots.header"></a>
#### synackdoche.reverseProxy.robots.header

The value of the X-Robots-Tag header to be served by the reverse proxy.

*Type:* string

*Default:*

```nix
"noindex, nofollow, nosnippet, noarchive"
```


<a id="option-synackdoche.reverseProxy.robots.importContent"></a>
#### synackdoche.reverseProxy.robots.importContent

*Type:* string

*Default:*

```nix
''
  (robots) {
    header {
      >X-Robots-Tag: noindex, nofollow, nosnippet, noarchive
    }
    handle /robots.txt {
      respond {file./etc/synackdoche/caddy/robots/robots.txt} 200
    }
  }
  
  (robots_deny_all) {
    header {
      >X-Robots-Tag: noindex, nofollow, nosnippet, noarchive
    }
  
    handle /robots.txt {
      header {
        Content-Type: text/plain; charset=UTF-8
        Cache-Control: public, max-age=604800, immutable
      }
  
      respond <<ROBOTS
      User-agent: *
      Disallow: /
      ROBOTS 200 {
        close
      }
    }
  }
''
```


<a id="option-synackdoche.reverseProxy.robots.path"></a>
#### synackdoche.reverseProxy.robots.path

*Type:* absolute path

*Default:*

```nix
"/etc/synackdoche/caddy/robots/robots.txt"
```


<a id="option-synackdoche.reverseProxy.robots.pathForEtcConfig"></a>
#### synackdoche.reverseProxy.robots.pathForEtcConfig

*Type:* string

*Default:*

```nix
"synackdoche/caddy/robots/robots.txt"
```


<a id="option-synackdoche.reverseProxy.robots.txt"></a>
#### synackdoche.reverseProxy.robots.txt

Contents of the robots.txt file to be served by the reverse proxy.

*Type:* string

*Default:*

```nix
''
  User-agent: *
  Disallow: /
''
```


<a id="option-synackdoche.reverseProxy.services"></a>
#### synackdoche.reverseProxy.services

*Type:* attribute set of (submodule)

*Default:*

```nix
{ }
```


<a id="option-synackdoche.reverseProxy.smtp.enable"></a>
#### synackdoche.reverseProxy.smtp.enable

Whether to enable SMTP Proxy.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.smtp.hostName"></a>
#### synackdoche.reverseProxy.smtp.hostName

*Type:* string

*Default:*

```nix
"smtp"
```


<a id="option-synackdoche.reverseProxy.smtp.localBindAddress"></a>
#### synackdoche.reverseProxy.smtp.localBindAddress

*Type:* string

*Default:*

```nix
"127.0.0.1"
```


<a id="option-synackdoche.reverseProxy.smtp.ports.local"></a>
#### synackdoche.reverseProxy.smtp.ports.local

*Type:* signed integer

*Default:*

```nix
25
```


<a id="option-synackdoche.reverseProxy.smtp.ports.remote"></a>
#### synackdoche.reverseProxy.smtp.ports.remote

*Type:* signed integer

*Default:*

```nix
25
```


<a id="option-synackdoche.reverseProxy.sqlserver.enable"></a>
#### synackdoche.reverseProxy.sqlserver.enable

Whether to enable SqlServer Proxy.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.sqlserver.hostName"></a>
#### synackdoche.reverseProxy.sqlserver.hostName

*Type:* string

*Default:*

```nix
"sqlserver"
```


<a id="option-synackdoche.reverseProxy.sqlserver.localBindAddress"></a>
#### synackdoche.reverseProxy.sqlserver.localBindAddress

*Type:* string

*Default:*

```nix
"127.0.0.1"
```


<a id="option-synackdoche.reverseProxy.sqlserver.ports.local"></a>
#### synackdoche.reverseProxy.sqlserver.ports.local

*Type:* signed integer

*Default:*

```nix
1433
```


<a id="option-synackdoche.reverseProxy.sqlserver.ports.remote"></a>
#### synackdoche.reverseProxy.sqlserver.ports.remote

*Type:* signed integer

*Default:*

```nix
1433
```


<a id="option-synackdoche.reverseProxy.tracing.importContent"></a>
#### synackdoche.reverseProxy.tracing.importContent

*Type:* string

*Default:*

```nix
''
  (tracing) {
    tracing {
      span "caddy-nixos {http.request.method} {http.request.uri}"
    }
  }
''
```


<a id="option-synackdoche.reverseProxy.tracing.url"></a>
#### synackdoche.reverseProxy.tracing.url

OTLP endpoint for Caddy's OpenTelemetry exporter. When set, tracing is enabled on every virtual host.

*Type:* null or string

<a id="option-synackdoche.reverseProxy.waf.blockingParanoiaLevel"></a>
#### synackdoche.reverseProxy.waf.blockingParanoiaLevel

The OWASP CRS blocking paranoia level to use in the Caddy configuration.

*Type:* signed integer

*Default:*

```nix
1
```


<a id="option-synackdoche.reverseProxy.waf.coreruleset.initPath"></a>
#### synackdoche.reverseProxy.waf.coreruleset.initPath

*Type:* absolute path

*Default:*

```nix
"/etc/synackdoche/caddy/initruleset"
```


<a id="option-synackdoche.reverseProxy.waf.coreruleset.initPathForEtcConfig"></a>
#### synackdoche.reverseProxy.waf.coreruleset.initPathForEtcConfig

*Type:* string

*Default:*

```nix
"synackdoche/caddy/initruleset"
```


<a id="option-synackdoche.reverseProxy.waf.coreruleset.path"></a>
#### synackdoche.reverseProxy.waf.coreruleset.path

*Type:* absolute path

*Default:*

```nix
"/etc/synackdoche/caddy/coreruleset"
```


<a id="option-synackdoche.reverseProxy.waf.coreruleset.pathForEtcConfig"></a>
#### synackdoche.reverseProxy.waf.coreruleset.pathForEtcConfig

*Type:* string

*Default:*

```nix
"synackdoche/caddy/coreruleset"
```


<a id="option-synackdoche.reverseProxy.waf.coreruleset.rev"></a>
#### synackdoche.reverseProxy.waf.coreruleset.rev

The OWASP coreruleset git revision to use.

*Type:* string

*Default:*

```nix
"bb64941f9beb3382fecd215c9ef032c427884ff0"
```


<a id="option-synackdoche.reverseProxy.waf.detectionParanoiaLevel"></a>
#### synackdoche.reverseProxy.waf.detectionParanoiaLevel

The OWASP CRS detection paranoia level to use in the Caddy configuration.

*Type:* signed integer

*Default:*

```nix
2
```


<a id="option-synackdoche.reverseProxy.waf.enable"></a>
#### synackdoche.reverseProxy.waf.enable

Whether to enable WAF.

*Type:* boolean

*Default:*

```nix
false
```


*Example:*

```nix
true
```


<a id="option-synackdoche.reverseProxy.waf.importContent"></a>
#### synackdoche.reverseProxy.waf.importContent

*Type:* string

*Default:*

```nix
''
  (waf_directives) {
    directives <<DIRECTIVES
      Include /etc/synackdoche/caddy/initruleset/@config
      Include /etc/synackdoche/caddy/initruleset/@setup
      SecDefaultAction "phase:3,log,auditlog,deny,status:500"
      SecDefaultAction "phase:4,log,auditlog,deny,status:500"
  
      SecAction "id:900000,phase:1,pass,t:none,nolog,tag:'OWASP_CRS',setvar:tx.blocking_paranoia_level=1"
      SecAction "id:900001,phase:1,pass,t:none,nolog,tag:'OWASP_CRS',setvar:tx.detection_paranoia_level=2"
      SecAction \
          "id:900110,\
          phase:1,\
          pass,\
          t:none,\
          nolog,\
          tag:'OWASP_CRS',\
          setvar:tx.inbound_anomaly_score_threshold=5,\
          setvar:tx.outbound_anomaly_score_threshold=4"
      SecAction \
          "id:900950,\
          phase:1,\
          pass,\
          t:none,\
          nolog,\
          tag:'OWASP_CRS',\
          setvar:tx.crs_validate_utf8_encoding=1"
  
      Include /etc/synackdoche/caddy/coreruleset/rules/*.conf
  
      {args[0]}
  
      SecRuleEngine On
      SecAuditLog {$LOGS_DIRECTORY}/waf/audit.log
      SecAuditLogStorageDir {$LOGS_DIRECTORY}/waf/audit
      SecAuditLogType concurrent
      SecAuditLogFormat JSON
      SecAuditLogParts ABIJDEFHKZ
    DIRECTIVES
  }
''
```


<a id="option-synackdoche.reverseProxy.waf.inboundAnomalyScoreThreshold"></a>
#### synackdoche.reverseProxy.waf.inboundAnomalyScoreThreshold

The OWASP CRS inbound anomaly score threshold to use in the Caddy configuration.

*Type:* signed integer

*Default:*

```nix
5
```


<a id="option-synackdoche.reverseProxy.waf.outboundAnomalyScoreThreshold"></a>
#### synackdoche.reverseProxy.waf.outboundAnomalyScoreThreshold

The OWASP CRS outbound anomaly score threshold to use in the Caddy configuration.

*Type:* signed integer

*Default:*

```nix
4
```


<a id="option-synackdoche.reverseProxy.waf.outboundErrorAction"></a>
#### synackdoche.reverseProxy.waf.outboundErrorAction

The OWASP CRS outbound error action to use in the Caddy configuration.

*Type:* string

*Default:*

```nix
"deny,status:500"
```



