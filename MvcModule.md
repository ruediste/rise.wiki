
# MVC Paradigm Component
In the MVC paradigm requests are mapped to action methods. An action method is a
method on a controller. The action method processes any data associated with the request, 
handles the request, loads the data to be shown by the view and then forwards to the
view. Then the view is sent back to the client and rendered. 

A view is typically static. When the user performs an interaction which requires a modification of the view, a new request is sent to the server which responds with the appropriate view.

Each request is handled within a single transaction and persistence context. Neither
are ever shared or reused between requests.

These properties make it possible to keep the server stateless which simplifies and
improves scalability.

## Embedded Controllers
Embedded controllers are a way to reuse a single controller in multiple contexts. Multiple
action method invocations are chained together. The first method instantiates and returns
an embedded controller. This gives the first controller full freedom to customize the
controller. The last controller in the chain triggers the rendering of the view.
