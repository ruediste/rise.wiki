# Web Framework

The LAF is a framework supporting different client-server paradigms and different 
client side technologies.


## Overview

There are different client-server paradigms:

* **MVC**: Requests are mapped to controllers which perform modifications and 
load the data required by the view. Then the view is rendered, using the data
from the controller.

* **Component**: A page tree is constructed, consisting of components. This tree
is rendered and sent to the client (browser). The user interacts with the components
and triggers a page refresh. The modified data is sent back to the server and is
applied to the components. Then some event handlers are executed and the page is
rendered again.

* **Rich Client**: The UI lives completely in the client (browser). Service calls are used
to load more data and to perform modifications.

Each of these paradigms has some strenghts and weaknesses:


                              | MVC        | Component           | Rich client
------                        | ---        | ---------           | -----------
Security                      |            |                     | -
Complex User Interactions     | -          |                     | +
Simple User Interactions      | +          |                     |
Persistence Integration       |            |                     | -
Scalability                   |            | -                   |


The MVC paradigm is great to render complex pages with little user interaction.
Complex user interactions are hard to implement. Especially form validation
easily becomes messy. The MVC paradigm uses little state on the server and is 
therefore especially suited for high traffic. 

The component paradigm leads to a simple programming model. Only views with very 
complex user interactions pose a difficulty. Due to the amount of data which
has to be held on the server, scalability is not as good as for the other
paradigms.

The Rich Client paradigm is great for very complex user interactions. But security
checks have to be implemented for every service call and the persistence
integration is not as good as for the other paradigms.

Since a typical business application contains views with all of the different
characteristics, the LAF contains a hybrid framework, providing components for 
all three paradigms.

### Client Technology
The client-server paradigms are independent of the client side technology involved.
Clients could be using anything from text terminals over HTML/JavaScript to Swing, JavaFx
or .NET/WPF

Since the different client technologies each come with unique features and constraints,
most of the actual API used by applications is exposed by the component for the respective
client technology. However, large parts of the underlying client-server paradigm component
and of the core component can be reused.

## Getting Started
One of the key goals for the Light Web Framework is customizability. To enable seamless integration of custom concepts, an application skeleton is provided, which is to be copied for each application in source form. It contains the main API entry points, which can then be modified at will to adopt the framework to the requirements of the particular application.


## MVC Web Component
Clients of the MVC Web Component are running in a browser using HTML and CSS. Some advanced
interactions can be implemented using Java Script.

### Web Resource
## Component Web Component

## Request Signing

# I18n
## Current Locale
