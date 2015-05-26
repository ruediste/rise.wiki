_how persistence works in LAF_

# Persistence
Persistence is deeply integrated into the LAF framework. It uses JPA and JTA to provide a simple programming model. Transactions and EnitityManagers are mostly controlled by the framework, with some help of the controllers.

LAF supports the use of multiple databases using multiple `PersistenceUnit`s within a single application. The combination of a persistence unit and a `DataSource` is called `DataBaseLink` and is identified by a qualifier annotation. Transactions are managed via a standalone JTA implementation (Bitronix). The database isolation level can be chosen per transaction. The following diagram shows how the the components are wired together:

![](plantuml/persistence/persistenceWiring.png)

In this example there are two persistence units June and August, served by the `PersistenceUnitManager`s Bob and Alice. Each PUM has its own `DataSources` using the same database Max. It would be easy to switch one of the PUMs to a different database. 

Database links are registered in the non-restartable part of the application and initialized during startup. 

![](plantuml/persistence/dataBaseLinkRegistry.png)

Each DB link has a `DataSourceFactory` to create the datasources of the required isolation levels. They are combined in a `IsolationLevelDataSourceRouter` and used for the `EntityManagerFactories` created by the `PersistenceUnitManager`. The `PersistenceUnitManagers` are opened and closed with each application restart. This allows to pick up modified entity classes.

The following diagram shows how EntityManagers are handled:

![](plantuml/persistence/entityManagerResolution.png)

EnitiyManagers are injected into Services, Controllers, Repositories or other objects. The `EntityManagerCreationRule` creates an EntityManager proxy which knows the qualifier it was injected with. The `EntityManagerHolder` manages an `EntityManagerSet` per thread. When a proxy requests the entity manager, the manager set of the thread is checked if a corresponding entity manager is already present. If not, it is created using the `PersistenceUnitRegistry`. During startup, the `EntityManagerFactories` are registered with the `PersistenceUnitRegistry`.

## Attaching `EntityManager`s to Objects
It is possible to attach an `EntityManagerSet` to an instance, simply by annotating the class with `@OwnEntityManagers`. Using [[AOP]], the current entity manager set is always set to the entity managers of the instance during method invocations. This is especially useful to allow component subcontrollers to manage their persistence.

## Metamodel Generation
TODO: The annotation processor has to be declared in the maven build. In addition, `m2e-apt` has to be installed from the Eclipse marketplace. [[guide|https://immutables.github.io/apt.html]] If this does not help,
configure anntation processor manually in Eclipse.

## DB Schema Management
RISE proposes to use a combination of the JPA schema generation feature and [Flyway](http://flywaydb.org/).

For development, relying on automatic schema generation provides maximal flexibility. Schema changes are as easy as modifying the JPA entities and regenerating the schema. Test data is kept in the form of `TestDataFactories`. These factories consist of executable java code which creates and persists the test data entities. This enables automatic refactoring and correctness checks by the compiler.

The underlying DB can be an embedded H2 DB or a MySQL DB. Using an embedded DB reduces the administration overhead. Getting started with development can be as easy as checking out the project, importing it into eclipse and running the main class. 

The database can be reloaded from the [[Stage Ribbon | Moving-to-Production#stage-ribbon]] and from the [[error screen | ErrorHandling]]. During application startup, the schema is not validated.

For testing and production, Flyway scripts need to be created. During startup, the DB schema version is checked and migrated if necessary. This has to be triggered by the application startup logic through an `Initializer`. This allows to find the right point where enough is initialized for the migrators (think of Java migrators) and where the non-migrated DB does not yet cause any problems (due to initial loading of stuff).

    @Inject
    DataBaseLinkRegistry registry;
    ...
    registry.runSchemaMigrations();

The different links can also be migrated individually.

The DB reload functionality is disabled to avoid accidential wipe outs of the production DB.