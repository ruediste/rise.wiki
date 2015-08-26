RISE comes with it's own Authentication and Authorization framework. 

# Authentication
The authentication framework is conceptually similar to Spring. The current principal can be obtained from the `AuthenticationHolder`

# Authorization
The core of mechanism is to use the `AuthenticationHolder` to access the current principal and to determine if the underlying subject is authorized to perform an operation. These checks can be placed where they fit best (controller, service, repository, entity, ...).

In addition RISE provides the following functionality:

## Authorization Introspection
In many cases it is necessary to determine if the current principal is authorized to execute a method without executing the code of the method. This requires to separate the authorization code from the rest.

## Permissions