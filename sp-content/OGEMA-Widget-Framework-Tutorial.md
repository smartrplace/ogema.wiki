Note: Some more basic conceptual considerations, but some also outdated,
can be found in the <span class="wikiexternallink">[Confluence OGEMA
Wiki](https://www.ogema-source.net/wiki/display/OV/GUI+Widget+Collection+Project)</span>

**Content**

1.  <span class="wikilink">[Getting Started](#HGettingStarted)</span>
2.  <span class="wikilink">[General
    Recommendations](#HGeneralRecommendations)</span>
3.  <span class="wikilink">[General Structure (provided by the
    SDK)](#HGeneralStructure28providedbytheSDK29)</span>
4.  <span class="wikilink">[Adding a header to your widget
    page](#HAddingaheadertoyourwidgetpage)</span>
5.  <span class="wikilink">[Position of widgets
    displayed](#HPositionofwidgetsdisplayed)</span>
6.  <span class="wikilink">[User session
    management](#HUsersessionmanagement)</span>
7.  <span class="wikilink">[Apps with more than one widget page and
    linking between widget
    pages](#HAppswithmorethanonewidgetpageandlinkingbetweenwidgetpages)</span>
8.  <span class="wikilink">[Widget
    Dependencies](#HWidgetDependencies)</span>
9.  <span class="wikilink">[Thread
    Synchronization](#HThreadSynchronization)</span>
10. <span class="wikilink">[Provide parameterized links from one page to
    another: RedirectButton and
    InitWidget](#HProvideparameterizedlinksfromonepagetoanother:RedirectButtonandInitWidget)</span>
11. <span class="wikilink">[TemplateWidgets and
    SelectorWidgets](#HTemplateWidgetsandSelectorWidgets)</span>
12. <span class="wikilink">[SubmitWidgets](#HSubmitWidgets)</span>
13. <span class="wikilink">[Widgets that are not visible from the
    beginning by
    default](#HWidgetsthatarenotvisiblefromthebeginningbydefault)</span>
14. <span class="wikilink">[Widgets providing a page / html canvas:
    PageSnippet](#HWidgetsprovidingapage2Fhtmlcanvas:PageSnippet)</span>
15. <span class="wikilink">[Localisation](#HLocalisation)</span>
16. <span class="wikilink">[Debugging](#HDebugging)</span>

Getting Started
===============

A "Getting Started" example is provided in the <span
class="wikiexternallink">[Sample Dynamic Table
App](https://github.com/ogema/tutorial/tree/master/src/sample-dynamic-table)</span>.
It shows how to build a dynamic table. A more complex example with a
meaningful application integration is given in <span
class="wikiexternallink">[Window-Heat Control GUI
tutorial](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20GUI%20to%20the%20Window-Heat-Battery%20application/)</span>
.

General Recommendations
=======================

-   Use TemplateDropdown, ResourceDropdown and PatternDropdown - do not
    instantiate the widget class Dropdown directly.  
    When accessing the current selection of a dropdown or multiselect
    use getSelectedItem(s), not getSelectedLabel or getSelectedValue.
-   When using MultiSelect consider to use MultiSelectExtended that
    allows the user to enable / disable all options with one click.

General Structure (provided by the SDK)
=======================================

In order to use the widgets in an app, it is necessary to retrieve the
OgemaGuiService in the app's main class:

<span style="color: #AA22FF; ">@Reference</span>  
<span style="font-weight: bold; color: #008000; ">private</span>
OgemaGuiService widgetService<span style="color: #666666; ">;</span>

Note that the SDK takes care of adding the basic structure for the user
interface to an application (if the option "with GUI" is selected upon
creation of the app), so you shouldn't normally need to write this code
yourself, which also applies to the WidgetApp creation below.

### WidgetApp, WidgetPage, OgemaWidget

The basic building block of an application providing a user interface
using OGEMA widgets is a WidgetApp, which can be created from the
OgemaGuiService:

WidgetApp widgetApp <span style="color: #666666; ">=</span>
widgetService<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetApp</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"/org/smartrplace/apps/example/app"</span><span
style="color: #666666; ">,</span> appManager<span
style="color: #666666; ">);</span>

Each WidgetApp allows the creation of one or multiple WidgetPages, which
can be viewed in the browser when the system is running. All pages
belonging to one WidgetApp share a common URL prefix, which is passed to
the WidgetApp's constructor.

WidgetPage<span style="color: #666666; ">&lt;?&gt;</span> page <span
style="color: #666666; ">=</span> widgetApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createStartPage</span><span
style="color: #666666; ">();</span>  
WidgetPage<span style="color: #666666; ">&lt;?&gt;</span> page2 <span
style="color: #666666; ">=</span> widgetApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetPage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"page2.html"</span><span
style="color: #666666; ">);</span>

### Components of an OgemaWidget

Each widget consists of two main components, a Java class extending
OgemaWidgetBase (and another one extending WidgetData, which should not
be relevant to most users, see User session management below), and an
Html plus Javascript template. The latter are called the client-side
components (the browser is the client), and the former the server-side
components (the OGEMA gateway is the server). Whereas the users viewing
a page in their browser only interact directly with the Html and
Javascript parts, the application developer normally only ever interacts
with the Java components. The full Html and Javascript of the page is
then generated dynamically from the Java code and the templates.

In order to reflect dynamic behaviour of a widget, for instance changes
in the value it displays, the client sends HTTP requests (GET and POST)
to the server. Normally, POST requests are used to update the server
with data from the client (examples: the user changes the selection in a
dropdown, clicks a button, enters new text in a TextField, etc.), and
GET requests are used to update the client with data from the server
(example: a Label displays the value of a StringResource, and needs to
update its value if this changes). Note that the server cannot by itself
trigger an update of the client-side widget components. I.e. if you set
a new value of a widget in your Java code, this will not become visible
to existing user sessions, unless they trigger a GET request for this
widget.

TODO a graphic to illustrate this

If a widget value depends on some other widget (think of a label that
displays the value of a Resource, and the Resource can be selected by
the user from a Dropdown), we need to make sure that the dependent
widget is updated whenever the governing widget changes its value
(typically through some user interaction). This is explained in the
Section <span class="wikiexternallink">[Widget
Dependencies](https://community.ogema-source.net/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/#HWidgetDependencies)</span>
below.

Adding a header to your widget page
===================================

Once a page has been created, widgets can be added to it, using the
page's \#*append(OgemaWidget) *method.

Header header <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Header<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"header"</span><span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"This
is a widget page"</span><span style="color: #666666; ">);</span>  
page<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>header<span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">linebreak</span><span
style="color: #666666; ">();</span>

Position of widgets displayed
=============================

When using page.append to add a widget to a page it is placed below the
previous widget appended (or on top right below the navigation bar if it
is the first widget appended). If you want to place the widgets with
more structure, you can use a StaticTable as in the example below:

       <span style="font-weight: bold; color: #008000; ">final</span>
TextField editNewProgramName <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span>
TextField<span style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"editNewProgramName"</span><span
style="color: #666666; ">);</span>  
       <span style="font-weight: bold; color: #008000; ">final</span>
Button buttonSaveAsNewProgram<span style="color: #666666; ">;</span>  
  
        StaticTable table2 <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> StaticTable<span
style="color: #666666; ">(</span><span
style="color: #666666; ">1</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">2</span><span
style="color: #666666; ">);</span>  
        page<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>table2<span
style="color: #666666; ">);</span>  
        table2<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setContent</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span style="color: #666666; ">,</span>
 <span style="color: #666666; ">0</span><span
style="color: #666666; ">,</span>  editNewProgramName<span
style="color: #666666; ">);</span>  
        table2<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setContent</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">1</span><span
style="color: #666666; ">,</span> buttonSaveAsNewProgram<span
style="color: #666666; ">);</span>

In this case the size of each column will be equally distributed over
the width of the page. To set the column width explicitly (in 1/12 of
the window width as specified by the Bootstrap framwork), use e.g.

   StaticTable table2 <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> StaticTable<span
style="color: #666666; ">(</span><span
style="color: #666666; ">1</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">2</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">new</span> <span
style="color: #B00040; ">int</span><span
style="color: #666666; ">\[\]</span> <span
style="color: #666666; ">{</span> <span
style="color: #666666; ">3</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">2</span> <span
style="color: #666666; ">});</span>

### Moren than one widget per cell / nested tables

If you add two widgets into the same cell of a StaticTable they are
usually placed below each other. If you want to place them in a row you
can nest another small StaticTable into the cell of your major
StaticTable. It is more reommended to use a FlexBox here, though. See
the <span class="wikiexternallink">[StaticTableExample on
GitHub](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/StaticTableExample.java)</span>
for an example.

### More options

There are also several widget types which allow for the addition of
subwidgets, and which can be used to structure the page. Examples are
*DynamicTable *(a table with a variable number of rows, as opposed
to* StaticTable*),* Accordion* (displays a set of collapsable
tabs),* Flexbox, Popup* and *PageSnippet*. If you add a widget as a
subwidget to some other widget, you must not add it to the page
directly, any more.

The PageSnippet widget is special in that it servers as a generic
container for other widgets, it can be thought of as a sub page of the
full page. See <span
class="wikilink">[PageSnippet](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/#HWidgetsprovidingapagehtmlcanvasPageSnippet)</span>.

User session management
=======================

Normally, data entered or selected by one user shall not be visible to
other users. Therefore, for each user session and widget a separate data
container is created, which contains all data and settings of the
respective widget for the given user. The base class for these
containers is WidgetData, and the different widget types define their
own derived class. The session from which a request is sent is
identified by its OgemaHttpRequest object, which is passed to such
widget methods as \#onGET(OgemaHttpRequest) and \#onPOSTComplete(String,
OgemaHttpRequest), and which are triggered whenever a GET respectively
POST-Http Request is executed.So in order to set the value of a label
for the current session only, you should override onGET:

Label myLabel <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Label<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"myLabel"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
      
<span style="color: #AA22FF; ">@Override</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       setText<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Hello World"</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
<span style="color: #666666; ">}</span>  
      
<span style="color: #666666; ">};</span>

If one wants to introduce a variable which is specific for each user
session in a derived widget class, this can be done in a special
WidgetData class, or, alternatively, in a ThreadLocal variable of the
widget, since requests for one session are always executed in a
dedicated thread (except for global widgets, see below).

In some cases, using a global widget with one data container per user
session becomes inefficient or even impossible, in particular when
dealing with nested widgets. Think of a table which shows a different
set of rows depending on some selection of the user. If the rows contain
widgets again, these must only exist for the specific session. On the
other hand, widgets that only define the structure of the page, or which
simply show static content, do not require multiple data containers.

Therefore, three types of widgets exist:

1.  global widgets: visible to all sessions, same content for all
    sessions (a single WidgetData object is used for all sessions)
2.  non-global widgets (default): visible to all sessions, content is
    session-specific (one WidgetData object per session)
3.  session-specific widget: widget is only visible to one session.

The type is determined by the constructor used. The default constructor
with first two arguments (WidgetPage&lt;?&gt; page, String id) leads to
non-global widgets, a global widget can be created by passing the
argument globalWidget=true to a suitable constructor. Constructors for
session-specific widgets can be recognized by the session identifier
argument OgemaHttpRequest req.

A rule of thumb for determining the right session type of a widget:

-   Make your widget as global as possible, i.e. prefer type 1 (global)
    over 2 (non-global) over 3 (session-specific), and as specific as
    necessary so that different users cannot interfere with each other's
    data.

The reason is that the subtype of any subwidgets must always be on the
same level, or more specific. For instance, a non-global table in
general shows different rows for each user, so that all subwidgets must
be session-specific. Table rows are created from a RowTemplate (see
<span class="wikilink">[Widgets
Reference](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/)</span>),
which has a method \#addRow(Object item, OgemaHttpRequest req). If the
table itself is non-global, the widgets created in the \#addRow-method
must be session-specific, if the table is global, then they can be
global or non-global.

**Example: RowTemplate for non-global table (session-specific
subwidgets)**

 RowTemplate<span style="color: #666666; ">&lt;</span>Object<span
style="color: #666666; ">&gt;</span> rowTemplate <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> RowTemplate<span
style="color: #666666; ">&lt;</span>Object<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  
       <span style="color: #AA22FF; ">@Override</span>  
       <span style="font-weight: bold; color: #008000; ">public</span>
Row <span style="color: #0000FF; ">addRow</span><span
style="color: #666666; ">(</span>Object object<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
            Row row <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Row<span
style="color: #666666; ">();</span>  
            String id <span style="color: #666666; ">=</span>
object<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">toString</span><span
style="color: #666666; ">();</span>  
            Label label<span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Label<span
style="color: #666666; ">(</span>dynamicTable<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"col0\_"</span> <span
style="color: #666666; ">+</span> id<span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"This
is row "</span> <span style="color: #666666; ">+</span> id<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
            row<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addCell</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"col0"</span><span
style="color: #666666; ">,</span> label<span
style="color: #666666; ">);</span>  
            Button btn <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>dynamicTable<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"col1\_"</span> <span
style="color: #666666; ">+</span> id<span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"Click
me"</span><span style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
            row<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addCell</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"col1"</span><span
style="color: #666666; ">,</span> btn<span
style="color: #666666; ">);</span>  
           <span
style="font-weight: bold; color: #008000; ">return</span> row<span
style="color: #666666; ">;</span>  
       <span style="color: #666666; ">}</span>  
  
       <span style="color: #666666; ">...</span>  
  
<span style="color: #666666; ">};</span>

**Example: RowTemplate for global table (non-global subwidgets)**

RowTemplate<span style="color: #666666; ">&lt;</span>String<span
style="color: #666666; ">&gt;</span> rowTemplate <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> RowTemplate<span
style="color: #666666; ">&lt;</span>String<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  
      <span style="color: #AA22FF; ">@Override</span>  
      <span style="font-weight: bold; color: #008000; ">public</span>
Row <span style="color: #0000FF; ">addRow</span><span
style="color: #666666; ">(</span>String object<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
            Row row <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Row<span
style="color: #666666; ">();</span>  
            String id <span style="color: #666666; ">=</span>
object<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">toString</span><span
style="color: #666666; ">();</span>  
            Label label<span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Label<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"col0\_"</span> <span
style="color: #666666; ">+</span> id<span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"This
is row "</span> <span style="color: #666666; ">+</span> id<span
style="color: #666666; ">);</span>  
            row<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addCell</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"col0"</span><span
style="color: #666666; ">,</span> label<span
style="color: #666666; ">);</span>  
            Button btn <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"col1\_"</span> <span
style="color: #666666; ">+</span> id<span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"Click
me"</span><span style="color: #666666; ">);</span>  
            row<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addCell</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"col1"</span><span
style="color: #666666; ">,</span> btn<span
style="color: #666666; ">);</span>  
           <span
style="font-weight: bold; color: #008000; ">return</span> row<span
style="color: #666666; ">;</span>  
      <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">};</span>

Apps with more than one widget page and linking between widget pages
====================================================================

An example how to provide one page with an overview table that contains
a link in each row to another page providing a detail view for the item
that was used to create the row can be found in the <span
class="wikiexternallink">[Multi Service Page Example
App](https://github.com/ogema/tutorial/tree/master/src/multi-services-pages-example/src/main/java/com/example/app/evaluationofflinecontrol)</span>
(classes gui/MainPage and gui/DetailPage).

Widget Dependencies
===================

Typical dependencies between widgets occur when data from one widget is
used to set a value of another widget. For instance, Label text may
depend on the selection of an option in a Dropdown. Another typical case
is that a Button triggers some action of other widgets, for instance to
fade in a Popup, save some data entered in a TextField, update the value
shown by another widget, etc. Such dependencies can be resolved either
client-side or server-side, but changing the value of one widget cannot
affect another widget without involving server communication.

### Standard method: client side update

The basic method to trigger an update of a second widget through a
submit action client-side is 

widget1<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>widget2<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">);</span>

As triggering by POST a GET method is more than 90% of the triggering
actions from OGEMA 2.1.3 the following has equal meaning compared to the
statement above:

widget1<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerOnPOST</span><span
style="color: #666666; ">(</span>widget2<span
style="color: #666666; ">);</span>

In this case, whenever a POST request by widget1 has been executed,
another GET request is sent by widget2, which will hence update its
values from the server. In the application, the value of the dependent
widget should be updated in its onGET method, which can can be
overridden:

           <span style="color: #AA22FF; ">@Override</span>  
           <span
style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
               <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>widget1<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">,</span>req<span
style="color: #666666; ">);</span>  
           <span style="color: #666666; ">}</span>

Or, if the second widget is a popup that shall be faded in:

widget1<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>popup<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">SHOW\_WIDGET</span><span
style="color: #666666; ">);</span>

### Alternative: server side update

Alternatively, the dependencies can be processed purely server-side.
This approach can avoid the exchange of a lot of small HTTP connections
between browser and server by bundling most of the update communication
of each user interaction into a single request/reply pair. This can
improve performance but can also cost performance as the browser has to
wait for the entire server processing before it receives any page
information whereas during client side update information for initial
rendering may be available earlier in client side update. Due to the
higher complexcity server side update is currently not actively
maintained so this is only recommended if you are familiar with the
details of the widget framework implementation. For server side update
widget2 must be declared a dependency of widget1:

widget1<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">registerDependentWidget</span><span
style="color: #666666; ">(</span>widget2<span
style="color: #666666; ">);</span>

When a request from widget1 is processed, its \#updateDependentWidgets
method is called, which can be overwritten in the application to update
the value of widget2:

           <span style="color: #AA22FF; ">@Override</span>  
           <span
style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">updateDependentWidgets</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
                widget2<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>getValue<span
style="color: #666666; ">(),</span>req<span
style="color: #666666; ">);</span>  
           <span style="color: #666666; ">}</span>

It is very important to understand that server side and client side
update cannot be mixed on the same widget. Problems can also occur then
the two client-side and server-side update are mixed on the same page.
For this reason as mentioned above the server-side depedency mechanism
is usually not recommended to be used at the moment.

### Organizing complex dependencies

For pages with only a few dependencies you register these as described
above and make sure that each widget updates itself in its onGET method.
This is called the Bottom-Up approach and is the standard dependency
update mechanism for widget pages. In more complex widget pages
situations occur where the values offered in one dependent widget may be
set by various different actions and the widget itself cannot set this
information in its onGET method without knowing which other widget
initiated the update or whether it is the initial page setup of the
browser. In this case the states of dependent widgets should be set by
the "parent" widgets in their updateDependentWidget method.

There are several indications for which the top-down approach is
required or very helpful, which is explained in detail below. An example
for this is provided on <span class="wikiexternallink">[Github in
ComplexDependencyExamplePage](https://github.com/ogema/tutorial/blob/master/src/multi-services-pages-example/src/main/java/com/example/app/evaluationofflinecontrol/gui/complex/ComplexDependencyExamplePage.java)</span>.
The widget dependencies implemented there are shown in the example graph
below. Green arrows indicate classical bottom-up implementations of the
dependency. The other colors indicate top-down implementations with
different indications.  
The indications for the top-down approach are the following:

-   Required for dependencies on stateless widgets and dependencies that
    are affected by the order of changes/actions made on other widgets
    (Black arrows in the example graph): Pressing the "Select All" and
    "Deselect All" buttons of the MultiSelect widgets changes the items
    to be selected, but the current state of the MultiSelect cannot be
    calculated from the states of the governing widgets (since the
    buttons do not have a state). So all direct governors of the widgets
    have to perform their impact on the widget "top-down".
-   De-facto necessary for widget dependencies that require
    time-consuming calculations (Red arrows in the example graph). In
    this case the re-calculation should only be triggered when an input
    value changes and only be performed once for all widgets that need
    that calculation. So the update needs to be triggered by the
    governing widget(s) when the changes occur. Usually the calculation
    has to be triggered in the onPOSTComplete method of the widget where
    the relevant user action was made as only one such method is called
    on each user action. In an init widget also the init method can be
    used, for the MultiSelectExtended the onSelectionEvent has to be
    overwritten. This has to be made by all governing widgets in the
    upwards tree of the widgets affected by the critical calculation.
-   Advantageous when a lot of widgets depend on a single widget, e.g. a
    dropdown that selects a an object for which all other widgets on a
    page display values (Blue Arrows in the example graph). In this case
    setting the selected item into the dependent widgets top-down can
    save overwriting onGET methods in all the dependent widgets. In this
    case the bottom-approach is also feasible, though.

<img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/WebHome/WidgetComplexDep.png?width=900" width="900" alt="WidgetComplexDep.png" />

*Dependency graph for the ComplexDependencyExamplePage*

##### Implementation recommendations for widget dependencies

For complex pages it is reommended to draw a picture of the widget
dependencies like the graph given above. You have to register the
triggerActions (TriggeringAction.POST, TriggeredAction.GET) and you have
to make sure for each dependency that the value of the dependent widget
is updated (either via bottom-up in the onGET method of the dependent
widget or via top-down in the
updateDependentWidget/onPrePOST/onPOSTComplete method(s) of the govering
widget(s). To set the triggerActions it is recommended to set them all
together at the bottom of the page constructor or in a separate
registerDependencies method. You have to register the triggerAction for
all direct and indirect dependencies. To organize indirect dependencies
you should define sub methods like triggerMultiSelectDependencies in the
ComplexDependencyExample page.

##### Summary on widget dependencies

-   Generally there are currently two concepts for handling widget
    dependencies:
    -   Bottom-Up: In the onGET method each widget draws the current
        value(s) of its governing widget(s) and calculates its own value
        accordingly
    -   Top-down: In the updateDependentWidget method each governing
        widget calculates and sets the values of its dependent widgets.
        In many cases the dependent widgets do not need to overwrite
        their onGET method.
-   For simple widget pages usually the bottom-up approch is reommended:
    setting the value of each widget in its own method may be more
    intuitive; if a recalculation can be triggered by multiple governing
    widgets, then the value needs to be set only once in the own onGET
    method, as opposed to setting the value in each governor's
    updateDepdendentWidget method (object-oriented approach)
-   For pages with a lot of widgets with dependencies you should
    consider the top-down approach: If the page contains less governing
    widgets than dependent widgets usually less methods have to
    overwritten. Logic to set widget values is concentrated in a few
    updateDependentWidget methods.
-   In contrast to the client-side/server-side concepts the bottom-up
    and top-down approaches can be mixed on a page.
-   Other advantages/disadvantes depend on detailed framework
    behaviour/specification.

Thread Synchronization
======================

### OGEMA Thread handling

Synchronization between different threads is, generally speaking, a
typical source of errors that occur only sporadically and are difficult
to trace down. OGEMA tries to simplify the synchronization task for the
app developer by issuing all callbacks (from resource listeners, pattern
listeners, timer listeners, etc., see <span
class="wikiexternallink"><https://www.ogema-source.net/wiki/display/OGEMA/Working+with+OGEMA+Resources></span>
and <span
class="wikiexternallink"><https://www.ogema-source.net/wiki/pages/viewpage.action?pageId=7242167></span>)
in a single thread. This implies that an application only ever gets one
callback at a time, and concurrent access to shared data does not
normally occur. In more complex applications it may be necessary to
start additional threads, but oftentimes this is not necessary, and
hence synchronisation is not an issue for the developer.

### Widgets Thread handling

A similar concept is used for widgets: all Http requests that belong to
a single user session are processed in a single thread, so that
concurrency is not an issue when accessing widget data in the callback
methods only. (Note: this does not apply to global widgets, see above.
The standard widgets use a ReentrantReadWriteLock to guard their
internal variables in the case of requests from a global widget, which
can be used for application-specific variables as well. TODO: more
details).

### Shared access by application and widget thread

If you need to access a variable both from the widget thread and the
application thread, then it will be necessary to synchronize the access,
for instance using the Java *synchronized *or *volatile *keywords,
dedicated locks, atomic variables, etc. It is therefore recommended to
avoid such shared access, where possible. As an example, consider the
case where the application manages devices of a specific type, according
to configuration Resources stored in the Resource database, and a user
interface allows to edit these configurations. Then it may be possible
to completely separate the application logic from the GUI, in fact to
even place them in different apps, by only sharing information through
the database: whereas the app will often register a set of listeners to
get informed about new and lost configuration resources, or changed
ones, the GUI only needs to access the database whenever the page is
loaded, and can determine the set of relevant configurations
instantaneously, because it need not be informed about changes when no
user is logged in. Note however, that this approach may become
inefficient if the respective page is viewed very often and by different
users. Caching would be the traditional approach to this problem, but a
listener-based approach can make sense as well. Furthermore, if the GUI
is to display app data not stored in a Resource, shared access is
required as well. Then synchronization is unavoidable.

Provide parameterized links from one page to another: RedirectButton and InitWidget
===================================================================================

-   This concept is used to open from a widget page another widget page
    with a single or multiple parameters.
-   The widget RedirectButton can be used to open a new page
-   The derived widgets ResourceRedirectButton and PatternRedirectButton
    set the parameter and open the new page.
-   On the new page an ResourceInitSingleEmpty widget can be used that
    holds the resource specified by RedirectButton.setResourceParameter
    on the calling page. Similar options can be used for a pattern
    (PatternInitSingleEmpty widget). It is also possible to specifiy
    mulitple resources or patterns and use ResourceMultiEmptyInit etc.  
    Usage of MultiInit-widgets is not supported by the standard
    Resource/PatternRedirectButton, but you should use the
    MultiResourceRedirectButton / MulitPatternRedirectButton resp.

TemplateWidgets and SelectorWidgets
===================================

-   TemplateWidgets are mainly tables, accordions, dropdowns,
    multiselect. All these widgets get a list of objects of a specific
    type as input, with the type specified as generic parameter, and
    show a row, a tab, or a dropdown entry for each object. The form of
    the element shown is determined by a template that needs to be
    passed to the widget before it can process any objects.
-   Special TemplateWidgets are ResourceWidgets and PatternWidgets. In
    principle, they are not very different from the former, the only
    main additional functionality is that the set of objects to be
    displayed need not be passed explicitly to the widget (although this
    is possible as well), but they can determine the objects themselves
    from the resource database. For this purpose, they must be passed
    the relevant OGEMA access object, such as ApplicationManager,
    ResourceAccess or ResourcePatternAccess. The operating mode of the
    widget (MANUAL -&gt; set objects explicitly in the app,
    AUTO\_ON\_GET -&gt; let widget determine the objects from the
    database, updated whenever a GET request is processed,
    AUTO\_USE\_LISTENER -&gt; let widget determine the objects from the
    database, register a listener to get informed about updates -&gt;
    not yet implemented) is set in the constructor, either explicitly,
    or implicitly, according to the documentation of the constructor.
-   SelectorWidgets in addtion allow to select one or even several
    (multiselect) objects from such a list. Typical examples are
    TemplateDropdown and TemplateMultiselect.

SubmitWidgets
=============

-   Submit widgets are used to trigger a submit action also for other
    widgets or entire forms. These are usually Buttons, but in principal
    this could be almost any widget able to trigger a POST (but other
    standard widgets do not implement the interface)

Widgets that are not visible from the beginning by default
==========================================================

-   Some widgets are only intended to be made visible when they receive
    content or other events occur.
-   Note that such widgets need to be made visible explicitly if not a
    convenience method is used.
-   This is mainly Alert, Popup
-   Example: open a popup upon clicking a button:

Button button<span style="color: #666666; ">;</span>  
Popup popup<span style="color: #666666; ">;</span>  
button<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>popup<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">SHOW\_WIDGET</span><span
style="color: #666666; ">);</span>

-   Example: show an Alert message after clicking a button:

<span style="font-weight: bold; color: #008000; ">final</span>
WidgetPage<span style="color: #666666; ">&lt;?&gt;</span> page<span
style="color: #666666; ">;</span><span
style="font-weight: italic; color: #408080; ">//  
</span><span style="font-weight: bold; color: #008000; ">final</span>
Alert alert<span style="color: #666666; ">;</span>  
Button button  <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"buttonId"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"buttonLabel"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPOSTComplete</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span style="color: #666666; ">...</span> <span
style="color: #666666; ">~/~/</span> <span
style="font-weight: bold; color: #008000; ">do</span> something  
       <span style="color: #0000FF; ">if</span> <span
style="color: #666666; ">(</span> <span
style="color: #666666; ">&lt;</span>SOME\_CONDITION<span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
            alert<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">showMessage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Operation successful"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span> <span
style="font-weight: italic; color: #408080; ">// true: green alert  
</span>        <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">else</span> <span
style="color: #666666; ">{</span>  
            alert<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">showMessage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Operation failed"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  <span
style="font-weight: italic; color: #408080; ">// false: red alert  
</span>        <span style="color: #666666; ">}</span>  
  
   <span style="color: #666666; ">};</span>  
  
<span style="color: #666666; ">};</span>  
  
button<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>alert<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">);</span> 

Note: the method *Alert\#showAlert(String,boolean,OgemaHttpRequest)* is
a convience method that simplifies the Alert handling. In particular, it
sets the Alert's visibility to true (for a couple of seconds), so that
after the Alert's GET request that is triggered when the button's POST
is completed, the message will actually be shown on the page.

Widgets providing a page / html canvas: PageSnippet
===================================================

-   It is possible to arrange several existing widgets into a
    PageSnippet. Such a snippet is basically a subpage, and allows
    further widgets to be appended. 
-   Besides <span
    class="wikiexternallink">[PageSnippet](https://ogema-source.net/apidocsextended/de/iwes/widgets/api/extended/html/bricks/PageSnippet.html)</span>
    itself, there are a few composite widgets which also extend
    PageSnippet, such as <span
    class="wikiexternallink">[PatternEditor](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/patternedit/PatternEditor.html)</span>,
    <span
    class="wikiexternallink">[PatternCreator](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/patternedit/PatternCreator.html)</span>.,
    <span
    class="wikiexternallink">[ScheduleManipulator](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/schedulemanipulator/ScheduleManipulator.html)</span>,
    or <span
    class="wikiexternallink">[ScheduleViewerBasic](https://ogema-source.net/apidocsextended/de/iwes/widgets/reswidget/scheduleviewer/ScheduleViewerBasic.html)</span>.
-   PageSnippet is used more or less like a WidgetPage, i.e. it has
    append methods for widgets and static html like StaticTable.
    However, like for all widgets, the methods take an additional
    session argument, so in contrast to <span class="box"><span
    class="code">WidgetPage<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">append</span><span
    style="color: #666666; ">(</span>OgemaWidget widget<span
    style="color: #666666; ">)</span></span></span> there is a method
    <span class="box"><span class="code">PageSnippet<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">append</span><span
    style="color: #666666; ">(</span>OgemaWidget widget<span
    style="color: #666666; ">,</span> OgemaHttpRequest req<span
    style="color: #666666; ">)</span></span></span>. Usually,
    PageSnippet widgets are global though (third argument* true* in the
    constructor, see also the section<span class="wikilink">[ Session
    management](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/#HUsersessionmanagement)</span>),
    in which case you can pass null as session argument:

PageSnippet snippet <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> PageSnippet<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"mySnippet"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
Dropdown dropdown <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Dropdown<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"sampleDropdown"</span><span
style="color: #666666; ">);</span>  
snippet<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>dropdown<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>

-   A major use case for PageSnippet is as subwidget for other complex
    widgets, such as Popup or Accordion. Take a Popup for example; it
    allows us to set one widget as main content. However, we might want
    to implement some complex user interface within the Popup itself, so
    we need to be able to add more than one widget. In this case, create
    a PageSnippet, build your sub-interface within the PageSnippet, and
    set it as the Popup content.  
      
    ![samplePopup.png](/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/WebHome/samplePopup.png)  
      
    *Example of a Popup with a PageSnippet content  
      
    *The code for the example shown here looks roughly like this:

Popup editRoomPopup <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Popup<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"editRoomPopup"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
PageSnippet editSnippet  <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> PageSnippet<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"editSnippet"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
StaticTable tab <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> StaticTable<span
style="color: #666666; ">(</span><span
style="color: #666666; ">5</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">2</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">new</span> <span
style="color: #B00040; ">int</span><span
style="color: #666666; ">\[\]{</span><span
style="color: #666666; ">5</span><span
style="color: #666666; ">,</span><span
style="color: #666666; ">7</span><span
style="color: #666666; ">});</span>  
editSnippet<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>tab<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>  
editRoomPopup<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setBody</span><span
style="color: #666666; ">(</span>editSnippet<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>  
   
Label roomSelectorLabel <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Label<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"roomSelectorLabel"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>de<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">iwes</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">widgets</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">api</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">widgets</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">sessionmanagement</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">OgemaHttpRequest</span> req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        setText<span style="color: #666666; ">(</span>page<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getDictionary</span><span
style="color: #666666; ">(</span>req<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLocaleString</span><span
style="color: #666666; ">()).</span><span
style="color: #7D9029; ">roomSelectorLabel</span><span
style="color: #666666; ">(),</span> req<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">};</span>  
  
<span style="font-weight: bold; color: #008000; ">final</span> Dropdown
roomSelector <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Dropdown<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"roomSelector"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
    
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: italic; color: #408080; ">// setting
the room options  
</span>    <span style="color: #666666; ">}</span>  
    
<span style="color: #666666; ">};</span>  
tab<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setContent</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">0</span><span
style="color: #666666; ">,</span> roomSelectorLabel<span
style="color: #666666; ">);</span>  
tab<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setContent</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span style="color: #666666; ">,</span>
<span style="color: #666666; ">1</span><span
style="color: #666666; ">,</span> roomSelector<span
style="color: #666666; ">);</span>  
  
<span style="color: #666666; ">...</span>  

Another example how to include a popup into a widget page with an HTML
snippet is provided on <span class="wikilink">[widget
snippets](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widget%20example%20code%20and%20snippets/)</span>

Localisation
============

-   Provide different language content based on client language. Widget
    pages come along with a menu bar on the top of the page, where the
    user can, among others, switch between different languages.
    Currently only English, French, German and are Chinese supported.  
      
    <img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/WebHome/localisation.png?width=900" width="900" alt="localisation.png" />  
      
    Of course, localisation support must be built into the app in order
    to actually display content based on the selected locale. In order
    to support different locales for your page, define a dictionary
    class or interface that implements or extends LocaleDictionary.
    Example:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">RoomLinkDictionary</span>
<span style="font-weight: bold; color: #008000; ">implements</span>
LocaleDictionary <span style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> String <span
style="color: #0000FF; ">header</span><span
style="color: #666666; ">();</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> String <span
style="color: #0000FF; ">newRoomNameLabel</span><span
style="color: #666666; ">();</span>  
  
       <span style="color: #666666; ">...</span>  
<span style="color: #666666; ">}</span>

and implementation classes for all languages that you want to support;
note that they need to have a default constructor. Example:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">RoomLinkDictionary\_en</span>
<span style="font-weight: bold; color: #008000; ">extends</span>
RoomLinkDictionary <span style="color: #666666; ">{</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span>
OgemaLocale <span style="color: #0000FF; ">getLocale</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: bold; color: #008000; ">return</span>
OgemaLocale<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">ENGLISH</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span>
String <span style="color: #0000FF; ">header</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: bold; color: #008000; ">return</span>
<span style="color: #BA2121; ">"Device-room links"</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span>
String <span style="color: #0000FF; ">newRoomNameLabel</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: bold; color: #008000; ">return</span>
<span style="color: #BA2121; ">"New room"</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  
<span style="color: #666666; ">}</span>

Create the page with generic type equal to your dictionary
class/interface:

<span style="font-weight: bold; color: #008000; ">final</span>
WidgetPage<span
style="color: #666666; ">&lt;</span>RoomLinkDictionary<span
style="color: #666666; ">&gt;</span> widgetPage <span
style="color: #666666; ">=</span> widgetApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createStartPage</span><span
style="color: #666666; ">();</span> 

and register the dictionary implementation classes with the new page:

widgetPage<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">registerLocalisation</span><span
style="color: #666666; ">(</span>RoomLinkDictionary\_en<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">registerLocalisation</span><span
style="color: #666666; ">(</span>RoomLinkDictionary\_fr<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">registerLocalisation</span><span
style="color: #666666; ">(</span>RoomLinkDictionary\_de<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>

Now let's assume there is a widget on our page whose content shall be
set depending on the language selected by the user.

Header header <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Header<span
style="color: #666666; ">(</span>widgetPage<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"header"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
          
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        setText<span style="color: #666666; ">(</span>widgetPage<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getDictionary</span><span
style="color: #666666; ">(</span>req<span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">header</span><span
style="color: #666666; ">(),</span> req<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">};</span>

The selecetd locale is encoded in the session-identifier (the
*req*-Argument of the *onGET *method in this example), and allows the
getDictionary method to identify the appropriate dictionary class to be
used.

Note: you can query the standard <span class="wikiexternallink">[Java
locale](https://docs.oracle.com/javase/8/docs/api/java/util/Locale.html)</span>
from the request-argument as req.getLocale().getLocale(). Based on this
information it is also possible to use the standard Java localisation
mechanism based on <span
class="wikiexternallink">[ResourceBundles](https://docs.oracle.com/javase/8/docs/api/java/util/ResourceBundle.html)</span>,
if you are familiar with it.

Debugging
=========

The widget framework offers some commands for the OSGi console for
debugging:

-   *listapps* - shows all widget apps in the framework
-   *listwidgets -a &lt;APP-BASE-PATH&gt;* - shows all widgets in a an
    app in the order in which they are loaded in the page (no sorting is
    done before the page is called for the first time after start-up of
    the framework)
-   *listwidgets -a &lt;APP-BASE-PATH&gt; -p
    &lt;PAGE-RELATIVE-URL&gt;* - shows the same as above, but limits
    output to the page specified
-   *getSessions* - print the number of active user sessions
-   *getSessions -a &lt;APP-BASE-PATH&gt; -p
    &lt;PAGE-RELATIVE-URL&gt;* - print the number of active user
    sessions for a specific page
-   *deleteAllSessions* - remove all cached user sessions; users will
    have to reload the pages in the browser
-   *widgetThreadCount* - print the number of threads currently in use
    by the widgets framework. The number should be similar to the one
    returned by *getSessions*, but may be lower due to pages containing
    only global widgets (tbc)
