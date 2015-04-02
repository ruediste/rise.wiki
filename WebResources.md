_how web resources (.css, .js, images) are handled_
# Web Resources

Web pages contain various resouces such as style sheets, scripts and images. Usually, they come from different sources in individual files. During development, the most convenient way of handling them is to store them on disk as is and to reference them from the web page individually.

However, this leads to a problem when the page goes life. The browser has to request each file separately, paying the network round trip time for every file. In addition, the resources often contain unneeded content such as comments and formatting characters. In addition, resources are often cached which leads to problems when the resources are changed.

These issues can be solved by

* combining multiple resources of the same type
* minimizing the resources
* hashing the resources and including the hash in the file name

LAF contains the necessary infrastructure to perform these tasks, providing both good developer experience and optimal production performance.

