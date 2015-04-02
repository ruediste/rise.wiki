% Light Application Platform

# Introduction
The goal of the Light Application Framework (LAP) is to provide a platform for
the development of typical business applications. The following list characterises
such an application: 

* many domain entities, with associations between them
* entities stored in a relational database
* interfaces to other systems via message queues
* mail sending
* file management
* rich business logic
* many screens for CRUD operations
* 100s to a few thousand concurrent users
* high availability required

Based on these characteristics, the platform provides the following infrastructure

* UI framework, providing support for MVC, Component and RIA style user interfaces
* Primary view Technology Web/HTML, but extensible to other technologies (Swing, JavaFX)
* Setup instructions for VM host
* Clustered application and database servers as virtual machines (VMs)
* VMs for Development Tools: 
  * git (gitolite)
  * continous integration (jenkins)
  * build slaves
  * wiki (???) 
  * code review (???)
  * issue tracking (bugzilla)
 
* backup and recovery strategy 

* UML diagrams (plantUML)