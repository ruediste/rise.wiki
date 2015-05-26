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

#Navigation
