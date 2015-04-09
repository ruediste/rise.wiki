# Core Module
The core module contains infrastructure which is common between the different paradigms.

## Front Servlet
The front servlet handles all requests for the application and dispatches them to the right controller. In addition, it takes care of reloading the `ApplicationInstance` when classes of the application have been modified (see [[Class Reloading|ClassReloading]]).

Each application has to provide a subclass of `FrontServletBase` and register it with the container. By overriding `initImpl()` the framework can be customized.

## Initialization
Application is performed in the following steps

1. the `FrontServlet` is initialized
1. `initImpl()` is invoked and needs to set up Salta for the application
1. `initImpl()` can tweak the configuration
1. the initializers are executed
1. the `ApplicationInstance` is created or reloaded
1. `ApplicationInstnce.initImpl()` sets up Salta for the application instance
1. the application instance configuration can be tweaked
1. the initializers are executed
1. the application is ready

The initializer classes are registered in the modules for later execution. Each initializer class is instantiated and invoked only once.

## Request Parsing
The core module provides the entry point to the request parsing. The provided infrastructure
allows the integration of different framework paradigms, without showing the paradigm used in the URL.

![Overview](plantuml/coreRequestParsing.png)

### Request Parser Chain
To parse a request, the `RequestParser`s are invoked until the first one returns a non-`null` result. By default, the only registered parser is a `PathInfoIndexRequestParser`, which used the path info index (see next section)

### Path Info Index
The path info is the part of an URL which defines which controller of the application should handle a request. It may also contain parameters.

In LAF, all controllers are registered during application startup with the path infos they handle. 

There are two maps in the path info index: the info map is used to match complete path infos. The info prefix map contains only prefixes. When parsing a request, the info map is evaluated first. If no match is found, the prefix map is evaluated. 

The prefixes need to be unique. No registered prefix may be a prefix of another prefix.

### Checking generated URLs
When generating URLs, at least in development mode, the different frameworks are 
responsible to pass the URLs to the parser chain and check that the `ParseResult`
is as expected.

## HTTP Request
The **HttpServletRequest** is a rather large interface and many methods are not used
by LAF. To simplify testing and request handling, the Http Request module provides a
narrowed interface with standalone and delegating implementations.

## Argument Serializer
In multiple paradigms URLs are mapped to method invocations. The argument serializers
are used to map between the string representation of method arguments and the argument
values.

While parsing a request, depending on the client-server paradigm, the database 
transaction might not yet have started. Since deserializing might involve loading data 
from the database, argument deserialization results in an object `Supplier`, which can
be used at a later time to load the actual argument value. 

## Class Name Mapping
For multiple paradigms URLs are mapped to invocations of methods of a certain
underlying class. The class name mapping is used to map between the name of the class
and the string which is part of the URL.

## Persistence
Unfortunately, Java EE does not provide sufficient flexibility in management of
persistence contexts for the needs of the component paradigm. Therefore the framework
provides a custom way to access and manage EntityManagers.  

## Web Resource Processing and Optimization
To reduce page loading times, web applications concatenate multiple CSS and JavaScript files to a single file and remove comments and whitespaces as far as possible. This reduces the amount of data which has to be transferred and the number of time consuming server requests. For details see **ResourceRequestHandler**
