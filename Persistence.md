_how persistence works in LAF_

# Persistence
Persistence is deeply integrated into the LAF framework. It uses JPA and JTA to provide a simple programming model. Transactions and EnitityManagers are mostly controlled by the framework, with some help of the controllers.

LAF supports the use of multiple databases using multiple `PersistenceUnit`s within a single application. Every combination of a persistence unit and a `DataSource` is identified by a qualifier. Transactions are managed via a standalone JTA implementation (Bitronix). The database isolation level can be chosen per transaction. The following diagram shows how the the components are wired together:

![](plantuml/persistenceWiring.png)

There are two persistence units June and August, served by the `EntityManagerFactories` Bob and Alice. Each EMF has its own `DataSources` using the same database Max. It would be easy to switch one of the EMFs to a different database. 

The following diagram shows how EntityManagers are handled:

![](plantuml/entityManagerResolution.png)

EnitiyManagers are injected into Services, Controllers, Repositories or other objects. The `EntityManagerCreationRule` creates an EntityManager proxy which knows the qualifier it was injected with. The `EntityManagerHolder` manages an `EntityManagerSet` per thread. When a proxy requests the entity manager, the manager set of the thread is checked if a corresponding entity manager is already present. If not, it is created using the `PersistenceUnitRegistry`. During startup, the `EntityManagerFactories` are registered with the `PersistenceUnitRegistry`.

## Attaching `EntityManager`s to Objects
It is possible to attach an `EntityManagerSet` to an instance, simply by annotating the class with `@OwnEntityManagers`. Using [[AOP]], the current entity manager set is always set to the entity managers of the instance during method invocations. This is especially useful to allow component subcontrollers to manage their persistence.

## Metamodel Generation
TODO: The annotation processor has to be declared in the maven build. In addition, `m2e-apt` has to be installed from the eclipse marketplace. [[guide|https://immutables.github.io/apt.html]] If this does not help,
configure anntation processor manually in eclipse.