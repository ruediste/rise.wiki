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
Authorization is performed by the `AuthorizationPerformer` which has to be registered with the `AuthorizationManager`:

    RestartableApplication{
      @Inject
      AuthorizationManager authorizationManager;
      
      void startImpl(...) {
        Salta.createInjector({...}).injectMembers(this);
        ...
        authorizationManager.setAuthorizationPerformer((
                        Set<? extends Right> rights,
                        Optional<AuthenticationSuccess> authentication) -> {
                    ....
        });
        ...
      }
    }

The authorization performer receives the set of rights which are requested and the optional `AuthenticationSuccess`, providing access to the principal and the way the principal was authenticated. The authorization performer has to return an appropriate `AuthorizationResult`.

## Annotation Based Authorization
Required rights can be specified using annotations. First create an enum representing your rights:

    public enum Rights { MODIFY_DOCUMENT, UPLOAD_DOCUMENT, MANAGE_USERS ... }

Then create an annotation with the @`MetaRequiresRight`-annotation:

    @MetaRequiresRight
    @Retention(RetentionPolicy.RUNTIME)
    @interface RequiresRight {
        Right[] value();
    }

Now you can place this annotation on any method. The authorization will be checked on every invocation.

The core of mechanism is to use the `AuthenticationHolder` to access the current principal and to determine if the underlying subject is authorized to perform an operation. These checks can be placed where they fit best (controller, service, repository, entity, ...).

In addition RISE provides the following functionality:

## Authorization Introspection
In many cases it is necessary to determine if the current principal is authorized to execute a method without executing the code of the method. This requires to separate the authorization code from the rest.

## Permissions