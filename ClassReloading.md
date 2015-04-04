_how LAF allows for a short modify-test cycle_

# Class Reloading

To improve developer productivity, a short modify-test cycle is essential. To see modifications to a web page it is typically sufficient to hit the reload button of the browser and changes are visible in fractions of seconds. In contrast java server applications typically have to be built, deployed and restarted. This can easily take a few minutes.  LAF tries hard to reduce or eliminate this pain point.

Modern IDEs support incremental recompilation, which eliminates the need to perform a build if the application can be started directly from the output folders of the IDE. The problem of the restart is solved by making sure the parts of the application which are frequently modified can be reloaded very quickly. Services which need a long time to start can be left running. They are reused by the reloaded part of the application.

### Class Spaces
All classes in a LAF application are located in either the permanent or the dynamic class space. Classes from the dynamic class space may freely use classes from the permanent space, but not vice-versa. 

To determine the class space of a class, the class itself, followed by containing classes and containing packages (recursively to the root package) are checked for `@DynamicSpace` or `@PermanentSpace` annotations. (packages are annotated in the `package-info.java` class). The first annotation found determines the class space of the class.

When a modification of a class in the dynamic space is detected, all classes of the dynamic space are reloaded and the dynamic part of the application is restarted.

### Efficient Classpath Scanning
Many features of a convenient framework rely on classpath scanning. To allow for a quick restart of the dynamic part of an application, LAF uses information caches located in the permanent space. These caches observe the file system and keep themselves up to date using the `FilesystemChangeNotifier`.

After a restart, the dynamic part can use the information in the caches to start quickly.

In addition, the `ClassChangeNotifier` parses classes using ASM and notifies the caches about updates to classes.