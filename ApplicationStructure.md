_how LAF application are structured, packaged and deployed_

# Application Structure
LAF applications are designed to be started in the following contexts:

 * IDE standalone application
 * IDE integration test
 * maven run:run
 * packaged runnable jar file
 * packaged war file

In addition, the project can be split into multiple modules.

This is achieved by implementing the application in `jar` maven modules. A front `jar` module is used to combine the different modules. A single `war` module, depending on the front `jar`, is used to package it to a war archive. Assets are all put into the classpath.

TODO: Idea: Controller Interfaces for sharing between modules.