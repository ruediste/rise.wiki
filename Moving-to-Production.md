_how to move from development to production_

# Moving to Production
When you start your project, everything is about implementing new features. But soon the need for test systems will arise, and finally you need to deploy your application to a productive server.

Rise comes with different defaults for these stages:

* In development, the database is dropped-and-created and filled with your development fixture. In the other stages, the data is migrated (see [[Persistence]]).
* In production, detailed error messages are hidden from the user (see [[ErrorHandling]])

# Setting the Stage
The stage is represented by the `ApplicationStage` and should be set early during startup, to present the correct error detail information in the error screens. This is achieved by calling `setStage()` from `FrontServlet.initImpl()` before creating the Salta injector. The stage has to be provided by the created injector. The following example shows a possible implementation:

    public class FrontServlet extends FrontServletBase {
    ...
        @Override
        protected void initImpl() throws Exception {
        // set stage in the super class
        setStage(ApplicationStage.DEVELOPMENT);
        Salta.createInjector(getStage().getSaltaStage(),
                new AbstractModule() {
                    @Override 
                    protected void configure() throws Exception { ... }

                    @Provides
                    ApplicationStage stage() {
                        // get the stage from the super class
                        return getStage();
                    }
                }, ...);
        }
    }

# Stage Ribbon

Besides clearly indicating in which stage you are, the stage ribbon presents system information and utility functions during testing and development. For development, the most important functionality is to drop-and-create the database and initialize it with development fixture data.

To use the ribbon, you first have to create a controller which serves the ribbon page which is shown when you click the ribbon. 

    public class StageRibbonController extends
            StageRibbonControllerBase<StageRibbonController> {
    
        @Inject
        SampleBundle bundle;
    
        @Override
        protected AssetBundleOutput getAssets() {
            return bundle.out;
        }
    }

The assets of `getAssets()` are used to style the page. (see the javadoc of the parent method for details).

Then make sure all your pages include the ribbon markup:

    html.render(pageRenderer.stageRibbon(x -> go(StageRibbonController.class).index(x)));

