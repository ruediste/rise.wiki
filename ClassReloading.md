_how LAF allows for a short modify-test cycle_

# Class Reloading

To improve developer productivity, a short modify-test cycle is essential. To see modifications to a web page it is typically sufficient to hit the reload button of the browser and changes are visible in fractions of seconds. In contrast Java server applications typically have to be built, deployed and restarted. This can easily take a few minutes. 

Rise avoids this problem: Modern IDEs support incremental recompilation, which eliminates the need to perform a build if the application can be started directly from the output folders of the IDE. The restart time is kept low by by making sure the parts of the application which are frequently modified can be restarted very quickly. Services which need a long time to start can be left running. They are reused by the restarted part of the application.

## Reloadable Classes
All classes in a Rise application are tagged as either reloadable or non-reloadable. Reloadable classes may freely use non-reloadable classes, but not vice-versa. To determine if a class is reloadable, the class itself, followed by containing classes and containing packages (recursively to the root package) are checked for `@Reloadable` or `@NonReloadable` annotations. (packages are annotated in the `package-info.java` class). The first annotation found determines if a class is reloadable or not.

Reloadable classes are loaded by a separate classloader, which is thrown away before each application restart.

## Application Startup

![](plantuml/startup.png)

A Rise application is started either by using the `StandaloneRiseApplication` or by deploying the application as a WAR archive into a container. The `StandaloneRiseApplication` starts a Jetty servlet container, which in turn starts the front servlet.

The `FrontServlet` starts the non-restartable part of the application, followed by the restartable part.

## Efficient Classpath Scanning
Many features of a convenient framework rely on classpath scanning. To allow for a quick restart of the restartable part of an application, Rise uses indexes located in the permanent space. These caches observe the file system and keep themselves up to date using the `FilesystemChangeNotifier`.

After a restart, the dynamic part can use the information in the caches to start quickly.

In addition, the `ClassChangeNotifier` parses classes using ASM and notifies the caches about updates to classes.