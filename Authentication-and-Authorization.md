RISE uses Spring Security [Spring Security](http://projects.spring.io/spring-security/) for authentication and for integration with security related systems (LDAP, OAuth). Using this data, an authorization framework based on concepts from [Attribute-based Access Control](https://en.wikipedia.org/wiki/Attribute-based_access_control).

The core concept is the `AuthorizationRequest` which consists of 

* subject: the entity (user, system, etc) requesting access. Called principal in some frameworks
* resource: data, service, entity etc. beeing accessed
* action: the type of access requested on the resource
* environment: can optionally provide additional information

