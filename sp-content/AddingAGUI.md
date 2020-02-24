OGEMA Widgets
=============

The SDK contains the OGEMA widgets framework, a small web framework for
the creation of browser pages. It automatically generates the Html and
Javascript files from pure Java code. At its core are the so-called
*widgets, *graphical elements that can be added to a page
programmatically, which represent various different types of data. There
are different types of widgets, such as TextFields, Tables, Buttons,
Popups, etc.

Every widget consists of a server-side component (Java code) and a
client-side component (Javascript code). Synchronization between client
and server takes place through Http requests initiated by the client;
GET requests in order to update the client with new server data, and
POST requests to update the server side with new client data. POST
requests are typically sent when the user interacts with a widget, e.g.
clicks on a button, enters some text in a text field, or selects a
choice from a dropdown menu. GET requests can be sent periodically, or
can be triggered by other actions such as POST requests of other
widgets.

Creating a widget page
======================

In order to use the widgets in an app, it is necessary to retrieve the
OgemaGuiService in the app's main class:

*@Reference*  
*private OgemaGuiService widgetService;*

It allows the creation of a WidgetApp, which in turn may consist of
several widget pages:

*WidgetApp widgetApp =
widgetService.createWidgetApp("/org/smartrplace/apps/example/app",
appManager);*

The first argument passed to the app creation method is a common URL
prefix for all pages belonging to the app. In the creation of the pages,
a relative URL is specified, which together with the widget app URL
determines the page's full URL:

*WidgetPage&lt;?&gt; page = widgetApp.createStartPage();*

*WidgetPage&lt;?&gt; page2 = widgetApp.createWidgetPage("page2.html");*

Several pages can be added to the same widget app; the start page gets
assigned the relative URL "index.html", for other pages it can be
selected freely.

Adding widgets to the page
==========================

Once we have created a widget page, we can add widgets to it. A typical
start is to add a header:

*Header header = new Header(page, "header", "This is a widget page");*  
*page.append(header).linebreak();*

It is a very simple widget, which simply displays a static text. The
constructor takes as arguments the page it belongs to, a unique widget
id, and in this case the default text. Let's add in addition an Alert
widget, and a text field. The latter allows the user to enter a value,
which we will display in the alert field.

\*  
final TextField text = new TextField(page,"text","Lorem Ipsum");  
Alert alert  = new Alert(page, "alert") {*

\*    @Override  
     public void onGET(OgemaHttpRequest req) {  
           showAlert("Text: " + text.getValue(req), success, req);  
     }*

*};*  
*page.append(alert).linebreak();*  
*page.append(text).linebreak();*  
*text.triggerAction(alert, TriggeringAction.POST\_REQUEST,
TriggeredAction.GET\_REQUEST);*

In this case, the onGET method of the alert is overridden; it is
executed every time a GET request is sent from the alert, and before the
answer is returned. The alert is normally invisible, but will be
displayed for a short period of time when the showAlert method is
called. Changes in the text field by the user trigger a POST request of
the text field, which hence triggers a GET of the alert.

Debugging
=========

The widget framework offerts commands for the OGEMA OSGi console for
debugging:

-   listapps : shows all widget apps in the framework
-   listwidgets -a &lt;APP-BASE-PATH&gt; shows all widgets in a an app
    in the order in which they are loaded in the page (no sorting is
    done before the page is called for the first time after start-up of
    the framework)
-   listwidgets -a &lt;APP-BASE-PATH&gt; -p &lt;PAGE-RELATIVE-URL&gt;
    shows the same as above, but limits output to the page specified
