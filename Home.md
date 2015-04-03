
# Web Framework

The LAF is a framework supporting different client-server paradigms and different 
client side technologies.


## Overview

There are different client-server paradigms:

* **MVC**: Requests are mapped to controllers which perform modifications and 
load the data required by the view. Then the view is rendered, using the data
from the controller.

* **Component**: A page tree is constructed, consisting of components. This tree
is rendered and sent to the client (browser). The user interacts with the components
and triggers a page refresh. The modified data is sent back to the server and is
applied to the components. Then some event handlers are executed and the page is
rendered again.

* **Rich Client**: The UI lives completely in the client (browser). Service calls are used
to load more data and to perform modifications.

Each of these paradigms has some strenghts and weaknesses:

-----------------------------------------------------
                               MVC         Component            Rich client
------                         ---         ---------            -----------
Security                                                        -

Complex User Interactions      -                                +

Simple User Interactions       +

Persistence Integration                                         -

Scalability                                -

-----------------------------------------------------

The MVC paradigm is great to render complex pages with little user interaction.
Complex user interactions are hard to implement. Especially form validation
easily becomes messy. The MVC paradigm uses little state on the server and is 
therefore especially suited for high traffic. 

The component paradigm leads to a simple programming model. Only views with very 
complex user interactions pose a difficulty. Due to the amount of data which
has to be held on the server, scalability is not as good as for the other
paradigms.

The Rich Client paradigm is great for very complex user interactions. But security
checks have to be implemented for every service call and the persistence
integration is not as good as for the other paradigms.

Since a typical business application contains views with all of the different
characteristics, the LAF contains a hybrid framework, providing components for 
all three paradigms.

### Client Technology
The client-server paradigms are independent of the client side technology involved.
Clients could be using anything from text terminals over HTML/JavaScript to Swing, JavaFx
or .NET/WPF

Since the different client technologies each come with unique features and constraints,
most of the actual API used by applications is exposed by the component for the respective
client technology. However, large parts of the underlying client-server paradigm component
and of the core component can be reused.

## Getting Started
One of the key goals for the Light Web Framework is customizability. To enable seamless integration of custom concepts, an application skeleton is provided, which is to be copied for each application in source form. It contains the main API entry points, which can then be modified at will to adopt the framework to the requirements of the particular application.

### Components
The following diagram shows the top level components:

![](images/gen/mainComponents.png)

The components are described in detail in the following sections.

## Base Component
The Base modules contain basic infrastructure, which is not even very web
framework specific.

### Module System
The LAF uses JabSaw, which is a simple static modularization tool. Modules
are defined in the source code and the tool checks statically if all dependencies
are allowed by the module definition. 

### Logging
Logging is based on **slf4j**. Unfortunately, the **Logger** interface provided
is not Serializable, and can therefore not be used in passivation capable scopes.
The **LafLogger** interface fills that gap.

In addition, producers are provided for both **Logger** and **LafLogger**, each
producing loggers named after the class the logger is injected into.
In addition, loggers can be produced using the LafLoggerProducer.

### Configuration
The Laf contains a modular, typesafe configuration framework.
See **ConfigurationModule** for details.

### Attached Properties
Attached properties allow values to be attached to objects without cluttering the
class of the object with a field. See **AttachedPropertiesModule** for details

## Core Component
The core component contains infrastructure which is common between the different paradigms.

### Request Parser Chain
The LAF allows to integrate views implemented using different framework paradigms.
To hide this from the user the URLs may not indicate which paradigm is used.

The request parsers of the different framework paradigms are registered with a
**RequestParserChain**. When triggered, the chain invokes the different parsers 
until a parser returns a **RequestParseResult**. While handling a request, the 
**handle** method of the result is invoked.

When generating URLs, at least in development mode, the different frameworks are 
responsible to pass the URLs to the parser chain and make sure they are parsed 
correctly. Therefore the parsers of a chain have to agree on a common representation
of requests which is easy to generate.

### HTTP Request
The **HttpServletRequest** is a rather large interface and many methods are not used
by LAF. To simplify testing and request handling, the Http Request module provides a
narrowed interface with standalone and delegating implementations.

### Argument Serializer
In multiple paradigms URLs are mapped to method invocations. The argument serializers
are used to map between the string representation of method arguments and the argument
values.

While parsing a request, depending on the client-server paradigm, the database 
transaction might not yet have started. Since deserializing might involve loading data 
from the database, argument deserialization results in an object **Supplier**, which can
be used at a later time to load the actual argument value. 

### Class Name Mapping
For multiple paradigms URLs are mapped to invocations of methods of a certain
underlying class. The class name mapping is used to map between the name of the class
and the string which is part of the URL.

### Persistence
Unfortunately, Java EE does not provide sufficient flexibility in management of
persistence contexts for the needs of the component paradigm. Therefore the framework
provides a custom way to access and manage EntityManagers.  

### Web Resource Processing and Optimization
To reduce page loading times, web applications concatenate multiple CSS and JavaScript files to a single file and remove comments and whitespaces as far as possible. This reduces the amount of data which has to be transferred and the number of time consuming server requests. For details see **ResourceRequestHandler**

## MVC Paradigm Component
In the MVC paradigm requests are mapped to action methods. An action method is a
method on a controller. The action method processes any data associated with the request, 
handles the request, loads the data to be shown by the view and then forwards to the
view. Then the view is sent back to the client and rendered. 

A view is typically static. When the user performs an interaction which requires a modification of the view, a new request is sent to the server which responds with the appropriate view.

Each request is handled within a single transaction and persistence context. Neither
are ever shared or reused between requests.

These properties make it possible to keep the server stateless which simplifies and
improves scalability.

### Embedded Controllers
Embedded controllers are a way to reuse a single controller in multiple contexts. Multiple
action method invocations are chained together. The first method instantiates and returns
an embedded controller. This gives the first controller full freedom to customize the
controller. The last controller in the chain triggers the rendering of the view.

## MVC Web Component
Clients of the MVC Web Component are running in a browser using HTML and CSS. Some advanced
interactions can be implemented using Java Script.

## Component Paradigm Component
In the component paradigm, the client requests a page using an action method of a component controller. First a fresh page is created, the requested controller is instantiated and associated with the page. After executing the action method a view is instantiated. During it's initialization, the view constructs the components it is composed of. Then the view is registered with the page and the render result of the view is sent back to the client.

![Initial](images/gen/sequenceInitial.png)

The page along with all referenced objects (controller, view etc) is stored in the user session. When any significant event (such as the user clicking on a button or selecting a different item in a list) occurs, the client triggers a page reload. The reload request contains along with the respective page id the state of all rendered components and information identifying the event that occured. 

First the components are updated according to the information from the reload request. Then the component which triggered the event performs it's server side event handling logic which typically changes the components of the page. Then the page is rendered again and the result is sent back to the client.

![](images/gen/sequenceReload.png)

The page periodically sends a keep alive request to the server. If the user navigates away from the page or if the keep alive requests are absent for too long, the page is removed from the session.

### Page Scope
A CDI scope is used to manage instances associated with a page. See **PageScopeModule**.

### Persistence
The persistence integration makes heavy use of extended persistence contexts to provide a very comfortable programming model. A page is constructed using a fresh persistence context bound to a transaction in repeatable read mode. After the view is instantiated, this transaction is commited. It is not recommended to perform any database modifications during this initial request. 

For reload requests, the same persistence context is used, but it is not bound to any transaction. Thus no changes will be written to disk. Any additional data is read using individual short transactions.

At any time, the controller can commit the changes using **ControllerUtil.commit()**. For a commit, a new transaction with serializable isolation mode is started. A checker runnable can be supplied which will be executed within the transaction, but using a fresh persistence context. This allows checks to be performed without the risk of using stale data from the persistence context. Then the the inTransaction runnable is executed using the page persistence context. Finally the transaction is commited.

![](images/gen/sequenceCommit.png)

If any error occurs during the transaction or the commit, the transaction is rolled back. This causes all entities to be detached. In this case the page should be destroyed and be replaced with a fresh page.  

### Component Tree
When a view is initialized, it constructs a component tree. The components represent the UI. Components are not tied to any client side technology. It is the responsibility of the client technology component to find a suitable way of sending the components to the client and read back the data. For details see **ComponentTreeModule**  

### Data Binding
Data binding is used to move data between the domain objects and the view components. Properties are bound together in a typesafe manner using lambda expressions. For details see **BindingModule**.

### Web Resource
## Component Web Component

## Request Signing

# I18n
## Current Locale
