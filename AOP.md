_how RISE enables AOP_

# Aspect Oriented Programming

RISE contains simple support for AOP. It is intended to be suited for common, relatively simple tasks like logging, transaction handling or security. It allows to create advices around method bodies. For more feature-rich AOP, the use of a framwork like AspectJ is recommended.

RISE's AOP is based on dynamically created subclasses. Only overrideable methods can be intercepted (non private, non final). All objects instantiated by the dependency injection framework are enhanced.

Interceptors have to be registered typically with the `Injector` of the restartable application part. 