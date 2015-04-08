# Base Component
The Base modules contain basic infrastructure, which is not even very web
framework specific.

## Module System
The LAF uses JabSaw, which is a simple static modularization tool. Modules
are defined in the source code and the tool checks statically if all dependencies
are allowed by the module definition. 

## Logging
Logging is based on **slf4j**. Unfortunately, the **Logger** interface provided
is not Serializable, and can therefore not be used in passivation capable scopes.
The **LafLogger** interface fills that gap.

In addition, producers are provided for both **Logger** and **LafLogger**, each
producing loggers named after the class the logger is injected into.
In addition, loggers can be produced using the LafLoggerProducer.

## Configuration
The Laf contains a modular, typesafe configuration framework.
See **ConfigurationModule** for details.

## Attached Properties
Attached properties allow values to be attached to objects without cluttering the
class of the object with a field. See **AttachedPropertiesModule** for details
