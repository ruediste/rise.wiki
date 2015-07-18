_how RISE simplifies CRUD operations_

# CRUD

In many applications, simple "Create Read Update Delete" operations of entities form a substantial part of the functionality. Often, these parts of the application are used infrequently by a few users. RISE's CRUD feature is intended to simplify the creation and maintenance of these parts.

In addition, the CRUD feature can be used for prototyping. It is designed to allow a gradual transition form a very generic UI derived form the domain entity model to a completely customized UI.

The CRUD UI covers the following core functionality
  * **Browse:** Browsing and searching through all instances of a certain type. The instances can be viewed, edited and deleted. New instances can be created. Certain actions can be triggered directly per instance.
  * **Display:** Show all properties of an instance. Allow in-place editing for certain types (at least text fields). Related instances can be displayed. The browser of the instance type can be opened. The instance can be edited. Certain actions can be triggered.
  * **Edit:** Edit an instance, allowing modification of all available properties. Some properties can be read only. toOne relationships can be edited using a combo box or a picker. toMany relation ships are represented using a table.

To support above functionality additional facilities are present:
  * **pick:** Display all instances of a certain type. Instances can be picked and are returned to the caller. Used for relation ship editing. This is very similar to the browser, only the available actions are diferent.
  * **identify:** Display sufficient information to identify an instance. This is used to display toOne relationships.
  * **identify-table**: Used to display referenced instances in a table. Return the columns to be displayed. Used to display toMany relationships.

The necessary information to provide above functionality is placed in the entity classes:
 * **@CrudIdentifying**: Mark a property as identifying. It is shown in 'identify' and 'identify-table'. Also implies `@CrudColumn`.
 * **@CrudColumn**: Property is shown as column in the browser and can be filtered and sorted.
 * **@CrudReadOnly**: Property cannot be edited.
 * **@CrudAction**: Method available as action from the display view. 
 * **@CrudQuickAction**: Method available as action from the browser. Implies `@CrudAction` 

## CRUD Action Methods
CRUD action methods can take any numbers of parameters. They will be injected. 

Since action methods will typically invoke services, they are a major violation of the dependency structure. To mitigate the issue, they must be private if they accept parameters. This keeps other code from invoking them. In addition keep them short and simple, typically just one service call. 

CRUD action methods will be execute in an updating transaction.

## Core Abstractions

* **CRUD Factory**: There is a CRUD factory for each operation (browse, display, etc...). The factories
can be overridden on a by-entity-basis using the `@CrudFactory` annotation. This allows the customization of the CRUD UI.

* **UI Factory**: creates `ComponentController`s for the following tasks:
 