_how RISE simplifies CRUD operations_

# CRUD

In many applications, simple "Create Read Update Delete" operations of entities form a substantial part of the functionality. Often, these parts of the application are used infrequently by a few users. RISE's CRUD feature is intended to simplify the creation and maintenance of these parts.

In addition, the CRUD feature can be used for prototyping. It is designed to allow a gradual transition form a very generic UI derived form the domain entity model to a completely customized UI.

The following list describes the core abstractions:

* **UI Factory**: creates `ComponentController`s for the following tasks:
  * browse: display instances of a certain type (with an optional filter) and present a set of actions for each instance
  * display: show a subset of an instance's properties, optionally with in-place editing
  * edit: show an edit screen for an instance, allowing modification of all available properties
  * identify: show information suitable for identifying an instance
* **CRUD Model**: represents all information about an entity class required by the UI Factory and the created controllers
* **CRUD Model Factory**: creates CRUD Models for an entity classes.