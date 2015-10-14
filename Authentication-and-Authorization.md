_how security works in RISE_

RISE comes with it's own Authentication and Authorization framework. For architectural details, see JavaDocs.
Security is typically very application specific. Therefore RISE is less opinionated in this area than in others. 

A user or external system is represented by a `Principal`. This is just a marker interface, intended to be implemented by the application. Throughout your application, a certain right is required by the current principal. `Right` again is a marker interface, provide any representation which suits your application. 

We strongly believe that you should model your rights as lowest level, atomic permissions and add a role layer, again application specific, over it. Right authorization checking will be sprinkled all over your code. Experience shows that roles can quickly change in an organization, while the rights are tightly tied to your application logic. Separating roles and rights will make it easier for your software to follow the role changes. This is also the reason why you should not check for roles in your code.

# Authentication
Authentication is performed by the `AuthenticationManager` based on `AuthenticationRequest`s. The application has to provide an `AuthenticationProvider`:

    RestartableApplication{
      @Inject
      DefaultAuthenticationManager defaultAuthenticationManager;
      
      void startImpl(...) {
        Salta.createInjector({...}).injectMembers(this);
        ...
        defaultAuthenticationManager.addProvider(
          new InMemoryAuthenticationProvider<Principal>()
          .with("admin", "pass", null)
        );
        ...
      }
    }

The `AuthenticationProvider` interface is a simple interface intended to be implemented by the application.

To show the login dialog, the application has to provide an implementation of `LoginControllerBase`: 

    public class LoginController extends LoginControllerBase {
        public static class View extends ViewComponent<LoginController> {
            @Override
            protected Component createComponents() {
                return new CPage()
                        .add(new CController(controller.getLoginSubController()));
            }
        }
    }

## Remember-Me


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

## Annotation Based Authorization Specification
Required rights can be specified using annotations. First create an enum representing your rights:

    public enum Rights { MODIFY_DOCUMENT, UPLOAD_DOCUMENT, MANAGE_USERS ... }

Then create an annotation with the @`MetaRequiresRight`-annotation:

    @MetaRequiresRight
    @Retention(RetentionPolicy.RUNTIME)
    @interface RequiresRight {
        Right[] value();
    }

Now you can place this annotation on any method. The authorization will be checked on every invocation.

The right which will be passed to the authorization performer will be an instance of `RequiresRightAnnotationRight`.

## Programmatic Authorization Checking
To determine if the current principal (or a specified one) has certain authorizations, use the methods of the `AuthorizationManager`. In addition, you can simply throw an `AuthorizationException` with appropriate `AuthorizationFailures` to indicate a missing authorization. 

## Authorization Introspection
In many cases it is necessary to determine if the current principal is authorized to execute a method without executing the code of the method. This requires to isolate the authorization code. This is achieved by performing authorization at the very beginning of a method and wrapping it in a call to `Authz.doAuthChecks()`.



## Permissions