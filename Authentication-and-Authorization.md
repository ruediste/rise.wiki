RISE uses Spring Security [Spring Security](http://projects.spring.io/spring-security/) for authentication and for integration with security related systems (LDAP, OAuth). Using this data, an authorization framework based on concepts from [Attribute-based Access Control](https://en.wikipedia.org/wiki/Attribute-based_access_control).

The core concept is the `AuthorizationRequest` which consists of 

* subject: the entity (user, system, etc) requesting access. Called principal in some frameworks
* operation: typically combines a resource and an action
* environment: can optionally provide additional information

`AuthorizationRequest`s are passed to the `AuthorizationManager` to determine if an authorization should be granted or not.

A subject will almost always be of some application specific `User` class. There might be two or three classes, but not many.

Operations can take more diverse forms:
* entity instances on which a set of actions (typically Read, Update, Delete) can be preformed. There might be specific actions for entities of a certain type.
* entity classes on which a set of actions (typically Create) can be performed. There might be specific actions for a certain class.
* REST resources on which GET, UPDATE, CREATE, DELETE, META actions can be preformed
* action Methods which can be requested
* controller classes on which GET or POST requests can be performed

Depending on your application various other operations can make sense.

For the environment, there will typically be a single class.

The `AuthenticationManager` allows the registration of a single `AuthenticationStrategy` per combination of subject, operation and environment class. 

With the help of the `AuthenticationStrategies` you can directly model the security aspects of your application. The `User` should represent a user of your system. Model it's role, his work place. Using this information, you can determine what the user is allowed to do.