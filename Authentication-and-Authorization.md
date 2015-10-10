_how authorization works in RISE_

RISE comes with it's own Authentication and Authorization framework. For details, see JavaDocs.

# Authentication
Authentication is performed by the `AuthenticationManager` based on `AuthenticationRequest`s. The application has to provide an `AuthenticationProvider`:

    RestartableApplication{
      @Inject
      DefaultAuthenticationManager defaultAuthenticationManager;
      
      void startImpl(...) {
        Salta.createInjector({...}).injectMembers(this);
        ...
        defaultAuthenticationManager.add

# Authorization
The core of mechanism is to use the `AuthenticationHolder` to access the current principal and to determine if the underlying subject is authorized to perform an operation. These checks can be placed where they fit best (controller, service, repository, entity, ...).

In addition RISE provides the following functionality:

## Authorization Introspection
In many cases it is necessary to determine if the current principal is authorized to execute a method without executing the code of the method. This requires to separate the authorization code from the rest.

## Permissions