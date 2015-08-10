_managing use cases and linking them with implementation and tests_

# Use Case Documentation
RISE proposes a mechanism for managing and documenting Use Cases that fulfill the following requirements

* Link implementation with Use Cases (bidirectional)
* Link implementation with Tests Cases (bidirectional)

To achieve this, the built-in mechanisms of Eclipse (and hopefully other IDEs) are used. From annotations, it is possible to reference types, constant fields and enum members. Unfortunately, only enum members of a single enum can be referenced from an attribute of an annotation.

Implementation classes are typically referenced from many source code locations. If the use cases would reference the implementation, these incoming links would be mixed with all the others and therefore be difficult to separate. Therefore the implemenation links the use cases. Tests are treated the same way.

We therefore use types to represent use cases, and link to them using `@Implements` and `@Covers` annotations. 

Use cases should be represented as inner classes, implementing a single interface which defines the common use case structure.

