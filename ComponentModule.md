# Component Paradigm Component
In the component paradigm, the client requests a page using an action method of a component controller. First a fresh page is created, the requested controller is instantiated and associated with the page. After executing the action method a view is instantiated. During it's initialization, the view constructs the components it is composed of. Then the view is registered with the page and the render result of the view is sent back to the client.

![Initial](plantuml/sequenceInitial.png)

The page along with all referenced objects (controller, view etc) is stored in the user session. When any significant event (such as the user clicking on a button or selecting a different item in a list) occurs, the client triggers a page reload. The reload request contains along with the respective page id the state of all rendered components and information identifying the event that occured. 

First the components are updated according to the information from the reload request. Then the component which triggered the event performs it's server side event handling logic which typically changes the components of the page. Then the page is rendered again and the result is sent back to the client.

![](plantuml/sequenceReload.png)

The page periodically sends a keep alive request to the server. If the user navigates away from the page or if the keep alive requests are absent for too long, the page is removed from the session.

## Page Scope
A CDI scope is used to manage instances associated with a page. See **PageScopeModule**.

## Persistence
The persistence integration makes heavy use of extended persistence contexts to provide a very comfortable programming model. A page is constructed using a fresh persistence context bound to a transaction in repeatable read mode. After the view is instantiated, this transaction is commited. It is not recommended to perform any database modifications during this initial request. 

For reload requests, the same persistence context is used, but it is not bound to any transaction. Thus no changes will be written to disk. Any additional data is read using individual short transactions.

At any time, the controller can commit the changes using **ControllerUtil.commit()**. For a commit, a new transaction with serializable isolation mode is started. A checker runnable can be supplied which will be executed within the transaction, but using a fresh persistence context. This allows checks to be performed without the risk of using stale data from the persistence context. Then the the inTransaction runnable is executed using the page persistence context. Finally the transaction is commited.

![](plantuml/sequenceCommit.png)

If any error occurs during the transaction or the commit, the transaction is rolled back. This causes all entities to be detached. In this case the page should be destroyed and be replaced with a fresh page.  

## Component Tree
When a view is initialized, it constructs a component tree. The components represent the UI. Components are not tied to any client side technology. It is the responsibility of the client technology component to find a suitable way of sending the components to the client and read back the data. For details see **ComponentTreeModule**  

## Data Binding
Data binding is used to move data between the domain objects and the view components. Properties are bound together in a typesafe manner using lambda expressions. For details see **BindingModule**.

## Reload Data
When a reload is triggered, the state of all components has to be included in the request. First, JQuery's `.serializeArray()` method is used. This captures the values of all form input elements. Then each element is checked for the presence of a `data-rise-send` attribute. The value of the attribute is a space separated list of attribute names which should be sent. 

If such an attribute is found, the number of the component is taken from the `data-rise-component-nr` attribute. Then All `data-<xxx>` attributes specified by `data-rise-send` are added to the request array. For each attribute, key is build using the component number and the the attribute name.
