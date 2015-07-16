_how RISE simplifies CRUD operations_

# CRUD

In many applications, simple "Create Read Update Delete" operations of entities form a substantial part of the functionality. Often, these parts of the application are used infrequently by a few users. RISE's CRUD feature is intended to simplify the creation and maintenance of these parts.

In addition, the CRUD feature can be used for prototyping. It is designed to allow a gradual transition form a very generic UI derived form the domain entity model to a completely customized UI.

The CRUD UI covers the following core functionality
  * **Browse:** Browsing and searching through all instances of a certain type. The instances can be viewed, edited and deleted. New instances can be created. Certain actions can be triggered directly per instance.
  * **Display:** Show all properties of an instance. Allow in-place editing for certain types (at least text fields). Related instances can be displayed. If desired, the browser of the instance type can be opened, or the instance can be edited. Certain actions can be triggered.
  * **Edit:** Edit an instance, allowing modification of all available properties. Some properties can be read only. toOne relationships can be edited using a combo box or a picker. toMany relation ships are represented using a table.

To support above functionality additional facilities are present:
  * pick: Display all instances of a certain type, optionally pre-filtered with a fixed filter. Instances can be picked and are returned to the caller. Used for relation ship editing.
  * identify: Display sufficient information to identify an instance. 
  * identify-table: Used to display referenced instances in a table.

The following list describes the core abstractions:

* **UI Factory**: creates `ComponentController`s for the following tasks:
 