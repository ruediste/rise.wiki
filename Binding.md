# Binding

Data binding is used to move data between the domain objects and the view components. Properties are bound together in a typesafe manner using lambda expressions.

![Overview](plantuml/binding/overview.png)

The controller creates one ore more `BindingGroup`s to manage the bindings. During view creation, properties of the components can be bound to a property of an entity.

To create the binding, the supplied lambda expression is invoked. While the lambda expressions are evaluated, the accessed properties are recorded. 

![Overview](plantuml/binding/executionLogging.png)


