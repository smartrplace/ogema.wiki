For the general Widget Framework Documenation see <span
class="wikilink">[The OGEMA Widgets framework
page](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/)</span>.

User name currently logged in
=============================

The following code can be used to get the user currently logged in:

<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.accesscontrol.Constants</span><span
style="color: #666666; ">;</span>  
  
HttpSession session <span style="color: #666666; ">=</span> req<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getReq</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getSession</span><span
style="color: #666666; ">();</span>  
SessionAuth sauth <span style="color: #666666; ">=</span> <span
style="color: #666666; ">(</span>SessionAuth<span
style="color: #666666; ">)</span> session<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getAttribute</span><span
style="color: #666666; ">(</span>Constants<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">AUTH\_ATTRIBUTE\_NAME</span><span
style="color: #666666; ">);</span>  
<span style="font-weight: bold; color: #008000; ">final</span> String
user <span style="color: #666666; ">=</span> sauth<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getName</span><span
style="color: #666666; ">();</span>  

Note that this requires access to the bundle internal-api.

See also LoginInitSingelEmpty for an init widget that provides a user
context based on this.

Datepicker and ProgressBar
==========================

Simple page providing a <span
class="wikiexternallink">[Datepicker](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/calendar/datepicker/Datepicker.html)</span>
that allows to choose a new framework time. Setting the framework time
can be activated via a Button. If the operation is not possible a
message is shown in an <span
class="wikiexternallink">[Alert](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/alert/Alert.html)</span>.
Progress of moving forward to the new framework time is shown in a <span
class="wikiexternallink">[ProgressBar](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/html5/ProgressBar.html)</span>.
See code on <span
class="wikiexternallink">[Github](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/DatePickerAndProgressBar.java)</span>.

ScheduleViewerBasic widget
==========================

Simple page providing a widget of type <span
class="wikiexternallink">[ScheduleViewerBasic](https://ogema-source.net/apidocsextended/de/iwes/widgets/reswidget/scheduleviewer/ScheduleViewerBasic.html)</span>.
The widgets displays hard coded schedules provided as resource paths.
See code on <span
class="wikiexternallink">[Github](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/ScheduleViewerWidgetMinimal.java)</span>.

From version 2.1.2 the <span
class="wikiexternallink">[ScheduleViewerConfigurationBuilder](https://www.ogema-source.net/apidocsextended/de/iwes/widgets/reswidget/scheduleviewer/api/ScheduleViewerConfigurationBuilder.html)</span>
class contains an extensive documentation on the ScheduleViewer
capabilities and options.

Generate pages and tables for viewing and editing resources
===========================================================

Automated viewing and editing of resources can be realized with
PatternEditor / PatternCreator (see <span class="wikilink">[widget
reference](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/)</span>,
TODO CN: Add example code / tutorial). If this concept does not offer
enough flexibility, using the ResourceGUIHelper should be checked if
resources need to be displayed/edited in a edit mask form. There are two
options for usage:

-   Setting up a ResourceEditPage that allows to choose the resource of
    the type specified via a dropdown. An example is given in the <span
    class="wikiexternallink">[OGEMA tutorial in
    ogema-snippets.ResourceEditPageExample](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/ResourceEditPageExample.java)</span>.
-   Generating a table showing a set of resources of the type specified.
    An example is given also in <span
    class="wikiexternallink">[ogema-snippets.ResourceGUITablePageExample](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/ResourceGUITablePageExample.java)</span>.  
    A more complex and low-level example for the generation of a table
    via this mechnism is given in <span
    class="wikiexternallink">[ogema-snippets.ResourceGUITableProviderExample](https://github.com/ogema/tutorial/blob/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/gui/ResourceGUITableProviderExample.java)</span>.

Please note that the ResourceGUIHelper requires an additional bundle
from the OGEMA Alliance Repository:

*&lt;bundle dir="bin/apps" groupId="org.smartrplace.apps"
artifactId="smartrplace-util-proposed" version="&widgets-version;"
startLevel="30" /&gt;*

The bundle is available on Github at <span
class="wikiexternallink"><https://github.com/smartrplace/api-draft/tree/master/src/util-public/smartrplace-util-public></span>.
See the <span class="wikiexternallink">[Repository
Documentation](https://github.com/smartrplace/api-draft)</span> for more
information.

These examples also show how you can mix the simple widget generation
via ResourceGUIHelper with the conventional generation of widgets that
are not supported by the ResourceGUIHelper itself.

Facelifting of your widget page
===============================

### Provide navigation between pages of your application

If your application contains more than one page you may want to add a
navigation entry into the top navigation bar. The code required for this
looks like this:

  widgetApp <span style="color: #666666; ">=</span> guiService<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetApp</span><span
style="color: #666666; ">(</span>urlPath<span
style="color: #666666; ">,</span> appManager<span
style="color: #666666; ">);</span>  
  WidgetPage page <span style="color: #666666; ">=</span> widgetApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createStartPage</span><span
style="color: #666666; ">();</span>  
  mainPage <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> MainPage<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> appMan<span
style="color: #666666; ">);</span>  
  WidgetPage page2 <span style="color: #666666; ">=</span>
widgetApp<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetPage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"users.html"</span><span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">new</span>
UserPage<span style="color: #666666; ">(</span>page2<span
style="color: #666666; ">,</span> appMan<span
style="color: #666666; ">);</span>  
  WidgetPage page3 <span style="color: #666666; ">=</span>
widgetApp<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetPage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"comments.html"</span><span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">new</span>
CommentPage<span style="color: #666666; ">(</span>page3<span
style="color: #666666; ">,</span> appMan<span
style="color: #666666; ">);</span>  
   
  NavigationMenu customMenu <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span>
NavigationMenu<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">" Select page"</span><span
style="color: #666666; ">);</span>  
  customMenu<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addEntry</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Apps"</span><span
style="color: #666666; ">,</span> page<span
style="color: #666666; ">);</span>  
  customMenu<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addEntry</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Users"</span><span
style="color: #666666; ">,</span> page2<span
style="color: #666666; ">);</span>  
  customMenu<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addEntry</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Comments"</span><span
style="color: #666666; ">,</span> page3<span
style="color: #666666; ">);</span>  
  MenuConfiguration mc <span style="color: #666666; ">=</span> page<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMenuConfiguration</span><span
style="color: #666666; ">();</span>  
  mc<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setCustomNavigation</span><span
style="color: #666666; ">(</span>customMenu<span
style="color: #666666; ">);</span>  
  mc <span style="color: #666666; ">=</span> page<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMenuConfiguration</span><span
style="color: #666666; ">();</span>  
  mc<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setCustomNavigation</span><span
style="color: #666666; ">(</span>customMenu<span
style="color: #666666; ">);</span>  
  mc <span style="color: #666666; ">=</span> page2<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMenuConfiguration</span><span
style="color: #666666; ">();</span>  
  mc<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setCustomNavigation</span><span
style="color: #666666; ">(</span>customMenu<span
style="color: #666666; ">);</span>  
  mc <span style="color: #666666; ">=</span> page3<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMenuConfiguration</span><span
style="color: #666666; ">();</span>  
  mc<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setCustomNavigation</span><span
style="color: #666666; ">(</span>customMenu<span
style="color: #666666; ">);</span>  

In this example we have three pages. The entries in the navigation menu
are determined by the Strings given in *customMenu.addEntry*.

### Set Button styles

To give your page some color and to highlight the buttons, which are
usually one of the most important elements of the page for the user,
give all buttons on a page the same color:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span>
WidgetStyle<span style="color: #666666; ">&lt;</span>Button<span
style="color: #666666; ">&gt;</span> ButtonStdStyle <span
style="color: #666666; ">=</span> ButtonData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">BOOTSTRAP\_GREEN</span><span
style="color: #666666; ">;</span>  

Add the style to each button on the page, e.g.:

  RedirectButton backButton <span style="color: #666666; ">=</span>  
   <span style="font-weight: bold; color: #008000; ">new</span>
RedirectButton<span style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"backButton"</span><span
style="color: #666666; ">,</span>  
   <span style="color: #BA2121; ">"back"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"index.html"</span><span
style="color: #666666; ">);</span>  
  backButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDefaultOpenInNewTab</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
  backButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addDefaultStyle</span><span
style="color: #666666; ">(</span>ButtonStdStyle<span
style="color: #666666; ">);</span>  
   
  Button checkForUpdatesButton <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"checkForUpdates"</span><span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"Check
for Updates now"</span><span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="color: #666666; ">...</span>  
 <span style="color: #666666; ">};</span>  
  checkForUpdatesButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addDefaultStyle</span><span
style="color: #666666; ">(</span>ButtonStdStyle<span
style="color: #666666; ">);</span>

In this example the RedirectButton is also configured NOT to open a new
tab by *backButton<span style="color:#666666">.</span><span
style="color:#7d9029">setDefaultOpenInNewTab</span><span
style="color:#666666">(</span>**<span
style="color:#008000; font-weight:bold">false</span>**<span
style="color:#666666">)</span>*, which is more user friendly in many
cases.

### Additional Widget Styles

Styles that can be applied to all widgets (especially to Tables, Labels
and Headers) to determine alignment:

TEXT\_ALIGNMENT\_CENTERED

TEXT\_ALIGNMENT\_LEFT

TEXT\_ALIGNMENT\_RIGHT

If applied to a table the respective setting is applied to all cells,
but can be overwritten for single cells when another alignment is
applied to therespective widget.Setting a style is done like this:

  commentTable<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addDefaultStyle</span><span
style="color: #666666; ">(</span>DynamicTableData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">TEXT\_ALIGNMENT\_LEFT</span><span
style="color: #666666; ">);</span>  

or

  header<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">addDefaultStyle</span><span
style="color: #666666; ">(</span>HeaderData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">TEXT\_ALIGNMENT\_CENTERED</span><span
style="color: #666666; ">);</span>  

### Configure Menu Bar and User Access

To configure the menu bar with a custom logo, first register a web
resource (the custom logo should be in the app in the folder
*src/main/resources/webresources* ):

<span style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> String
URL\_PATH\_WEBRESOURCES <span style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"/appstore/resources"</span><span
style="color: #666666; ">;</span>  
  
appMan<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getWebAccessManager</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">registerWebResource</span><span
style="color: #666666; ">(</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">URL\_PATH\_WEBRESOURCES</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"webresources"</span><span
style="color: #666666; ">);</span>  

When the application is stopped, do not forget to unregister the web
resource:

 <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
   appMan<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getWebAccessManager</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">unregisterWebResource</span><span
style="color: #666666; ">(</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">URL\_PATH\_WEBRESOURCES</span><span
style="color: #666666; ">);</span>  
 <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">catch</span> <span
style="color: #666666; ">(</span>Exception ignore<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{}</span>  

To configure a menu configuration without navigation between apps,
messages and language selection call this:

<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">configureMenu</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">final</span> WidgetPage
page<span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    <span style="font-weight: bold; color: #008000; ">final</span>
MenuConfiguration menuConfig <span style="color: #666666; ">=</span>
page<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMenuConfiguration</span><span
style="color: #666666; ">();</span>  
  menuConfig<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setLanguageSelectionVisible</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
  menuConfig<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setShowMessages</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
  menuConfig<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setNavigationVisible</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
  menuConfig<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setIconPath</span><span
style="color: #666666; ">(</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">URL\_PATH\_WEBRESOURCES</span> <span
style="color: #666666; ">+</span> <span
style="color: #BA2121; ">"/custom\_logo.png"</span><span
style="color: #666666; ">);</span>  
<span style="color: #666666; ">}</span>  

Now you should set up a user that can only access the custom app and you
should close the REST access to provide an OGEMA system that offers just
a defined set of applications to a customer or to the public.

### Add Icons

Give the most important elements in your application icons and even
allow the user to upload icons for relevant elements. Generally there
are two types of icons: App-cons that are provided in the jar-File of an
OGEMA-App and FlexIcons that are provided from the run directory and/or
can be uploaded by the user. App-Icons should also be placed in a folder
registered as web resource (see Configure Menu Bar above). You can now
set the icon as backgound image:

   WidgetPage page4 <span style="color: #666666; ">=</span>
widgetApp<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetPage</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"editApp.html"</span><span
style="color: #666666; ">);</span>  
   configureMenu<span style="color: #666666; ">(</span>page4<span
style="color: #666666; ">,</span> isViewer<span
style="color: #666666; ">);</span>  
   page4<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setBackgroundImg</span><span
style="color: #666666; ">(</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">URL\_PATH\_WEBRESOURCES</span> <span
style="color: #666666; ">+</span> <span
style="color: #BA2121; ">"/"</span><span
style="color: #666666; ">+</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">BACKGROUND\_IMAGE</span><span
style="color: #666666; ">);</span>  

or insert the icon into your widget page (append the icon to the page,
to a table cell etc.):

  Icon downloadIcon <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Icon<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"downloadIcon"</span><span
style="color: #666666; ">);</span>  
  downloadIcon<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDefaultIconType</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">new</span> IconType<span
style="color: #666666; ">(</span>AppstoreGuiDevApp<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">URL\_PATH\_WEBRESOURCES</span> <span
style="color: #666666; ">+</span> <span
style="color: #BA2121; ">"/download-arrow-down.png"</span><span
style="color: #666666; ">));</span>  
  downloadIcon<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setWidth</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"48px"</span><span
style="color: #666666; ">);</span>  

You can also use the use <span
class="wikiexternallink">[IconService](https://www.ogema-source.net/apidocsextended/de/iwes/widgets/api/services/IconService.html)</span>
instead:

  Icon descriptionIcon <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Icon<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"descriptionIcon"</span><span
style="color: #666666; ">);</span>  
  String url <span style="color: #666666; ">=</span> iconService<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getIcon</span><span
style="color: #666666; ">(</span>Resource<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>  
  descriptionIcon<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDefaultIconType</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">new</span> IconType<span
style="color: #666666; ">(</span>url<span
style="color: #666666; ">));</span>  

The standard implementation of the IconService contains icons for the
following resource types: TemperatureSensor, HumiditySensor, Schedule,
Room, Sensor, Thermostat, Radiator, ElectricityMeter, Vehicle,
PhysicalElement, ElectricLight, CoolingDevice, Resource and Actor.

### Optimize user interaction (basic)

-   Provide a message in the page Alert when values cannot be processed
    and other relevant information that help users to understand what
    they could/should do next and what is going on
-   Consider using a ButtonConfirm instead of a simple Button when a
    user confirmation makes sense before the action is performed
-   Disable buttons / widgets when they have no functionality / cannot
    be used

### Optimize user interaction (advanced)

-   Provide a ProgressBar that is activated for any process that takes
    some time until the page displays the result (TODO: Provide
    ProgressBarSimple that automatically displays/hides itself and shows
    time-based progress)
-   Optimize widget polling: Do not poll when no values can be expected,
    but perform polling when updated values might be available and would
    help the user

FlexIcons (not fully available yet, to be completed)
====================================================

To load an icon fron the rundir you have to define the storage location.
Usually this is the bundle storage of a central data management bundle
of your application where also users might be able to upload additional
icons for the categories using icons in your appliation. You should
attach the icon to a category (e.g. a resource type) by which it can be
found later on. The category is given as a String here, so in principle
this is very flexible:

  PictureFileSetter.setPicture("LegalEntity",
ResourceUtils.getValidResourceName("Max\_Mustermann"),  
    Paths.get("icons", "MM\_icon.svg.png"), null,
FrameworkUtil.getBundle(MyBundleApp.class),  
   "destinationBundle", "", appMan);

You can access the icon later on like this

TODO (requires implementation of
org.smartrplace.store.picwriter.IconById)

Debugging
=========

see <span class="wikilink">[Concepts of the Widget Framework, Section
Debugging](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/)</span>.
