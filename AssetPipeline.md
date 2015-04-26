_how web resources (.css, .js, images) are handled_
# Asset Pipeline

Web pages contain various assets such as style sheets, scripts and images. Usually, they come from different sources in individual files. During development, the most convenient way of handling them is to store them on disk as is and to reference them from the web page individually.

However, this leads to a problem when the page goes life. The browser has to request each file separately, paying the network round trip time for every file. In addition, the resources often contain unneeded content such as comments and formatting characters. In addition, assets are often cached which leads to problems when they are changed.

These issues can be solved by

* combining multiple assets of the same type
* minimizing the assets
* hashing the assets and including the hash in the file name

LAF contains the necessary infrastructure to perform these tasks, providing both good developer experience and optimal production performance.

## Asset Bundles
The assets served by an application are statically referenced by `AssetBundles`. They declare which assets are to be loaded and how they are to be served, depending on the project stage (development or production). Finally, they are made available via an `AssetOutput`. The utility functions in the view accept such asset outputs and generate the corresponding html referencing the assets.

## Asset Sources
Assets are served from the classpath. This enables easy integration with build systems. They are referenced from the `AssetBundles` using the `paths()` function. The function takes any number of asset paths as strings. Depending on how the assets are used, there are multiple places to put them:

 * if the path starts with a `/`, the path is absolute, based on the root of the classpath
 * if the path starts with a `./`, the path is interpreted relative to the package the asset bundle is located in
 * if the path startign with a `.`, the full name of the bundle class is prepended to the path.
 * otherwise, the asset path is interpreted relative to the asset base path configured in `AssetPipelineConfiguration#assetBasePath`. By default, this is `/assets/`.

For example, within the asset bundle `sample.MyBundle`
 * `/foo.css` references `/foo.css`
 * `./foo.css` references `/sample/foo.css`
 * `.-foo.css` references `/sample/MyBundle-foo.css`
 * `foo.css` references `/assets/foo.css`

## Asset Request Handler
Requests to asssets are handled by the asset request handler.

