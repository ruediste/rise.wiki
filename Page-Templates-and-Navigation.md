# Page Templates and Navigation

You generally want a consistent look for all pages of your application. This best achieved by creating a page template class. The following shows a simple skeleton

    public class SamplePageTemplate extends PageTemplateBase {
    
        @Inject
        SampleBundle bundle;
    
        @Inject
        RisePageTemplate risePageTemplate;
    
        public void renderOn(HtmlCanvas canvas,
                SamplePageTemplateParameters parameters) throws IOException {
            // your drawing code
            risePageTemplate.renderOn(canvas, new RisePageTemplateParameters() {
    
                @Override
                protected void renderJsLinks(HtmlCanvas html) throws IOException {
                    html.render(jsLinks(bundle.out));
                }
    
                @Override
                protected void renderCssLinks(HtmlCanvas html) throws IOException {
                    html.render(cssLinks(bundle.out));
                }
    
                @Override
                protected void renderHead(HtmlCanvas html) throws IOException {
                    // YOUR DRAWING CODE
                }
    
                @Override
                protected void renderBody(HtmlCanvas html) throws IOException {
                    // YOUR DRAWING CODE
                }
            });
        }
    
        public interface SamplePageTemplateParameters {
            // flags and callback methods
        }
    }

The skeleton uses the `RisePageTemplate`, which renders a very basic page with all the setup required for working RISE pages.

# Navigation
Closely related to the page tamplate is the navigation, which is typically shown on all pages. While you can implement any navigation you like, RISE includes support for hierarchical navigation of any depth. The core class is the `NavigationItem`, which defines a optional target, the appearance (text, color, background, icon ...) and can have children (recursively). 

The root items of a navigation are grouped in a `Navigation` instance. The `NavigationBuilder` helps creating navigations and adding items and sub-items to it.

## Creation and Caching
To define navigations, create a subclass of `NavigationFactory`. You'll inherit a bunch of utility functions. Create a factory method for each navigation in your application. Whenever you need a navigation instance, invoke the corresponding factory method. In the method you can take care of creating exactly the items you need, typically based on the permissons of the current user.

Since permission calculation can be expensive, it might be a good idea to cache the navigation instances per user in a global cache. TODO: create navigatino cache.

## The Current Item
Each `NavigationItem` has a rule to determine if it is currently selected (based on the current page). An item is also selected if one of it's children is selected. To avoid repeatedly evaluating the selection rule, use a `NavigationItemSelectionCache`.