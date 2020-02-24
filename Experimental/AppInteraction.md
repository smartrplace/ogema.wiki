Introduction
============

The possibility to extend existing applications is expected to develop
into a major feature of OGEMA. Basic applications like heat control or
basic light control, security that cover state-of-the-art
functionalities in the respective area can be extended by very specific
apps like heat control for bathing children, specific light alarm and
dimming functionalities etc. It is also very important to understand
that the extension points required for this are quite simple and are
very easily accessible and documented via the OGEMA Resource mechanisms
and database view. It also important in this context that changes in the
data structure of the parent app in most cases do not require changes in
the contributing child apps as it could be the case when using
traditional service mechanisms. It is even not necessary to define MAVEN
/ Java dependencies of the children apps to the parent app as it is
shown in the examples mentioned below. In this way optional dependencies
can be realizied very efficiently.

The OGEMA Security concept can also a major concern with third-party
plugins and extensions. In the Firefox, for example, plugins are a major
source for software vulnerabilities, malware etc. When plugins have very
well defined permissions such threats can be controlled effectively.

The option to add tiles into the GUI of the parent app is a feature that
is not stimulated/offered by any major operation system today including
Windows, Linux, Android and iOS. This is a bit similar to the plugin
strategy of Firefox and Eclipse, but support of this by the operating
system could make such plugins much easier to implement, install,
operate etc. and could make such concepts available also for much
smaller parent apps with much less development effort behind. This could
be a major step towards a new era of interconnected software.

Overview
========

There are 4 types of app interaction that are based on
ResourceAdministration interaction mechanisms currently supported:

-   Standard interaction via database (e.g. driver provides sensor
    value, application receives ResourceValueListener callback)  
    Also ResourcePatterns are part of this category.  
    We do not cover this here. This is is not a real extension point
    concept.
-   Adding configurations to an application. This can be done by adding
    a resource to the configuration resource list of the application,
    but typically an application should find any resource of its
    configuration resouce type by registering a demand on the type (e.g.
    datalog-resadmin). To add such a resource the extending application
    needs to "know" the application resource type which typically
    requires a MAVEN dependency on the parent app. This could be avoided
    by getting the resource type from the element type of the resource
    list. Apps that are frequently extended might offer their
    confguration types also in a standard model place.  
    This does only provide a very limited functionality, though, as no
    logic can be added to the application in this way.
-   Adding GUI elements: Concept is still under developmen:
    -   Concept 1: currently the resources GUIExtension,
        GUIPageExtension GUIExtensionElement should be used. The
        Smartrplace Heat Control App allows to add tiles defined by
        GUIExtensionElement to its extension page. This has been
        implemented into the tutorial app heat-control-extension (TODO:
        make avilable on Gitub) and into the app datalog-bathing (the
        latter is available in source code to OGEMA Alliance
        Participants only in
        git/fhg-alliance-internal\\src\\widgets\\widget-apps\\datalog-bathing
        ).  
        The child app provides some content (title, some short variable
        text, link into app) that fits into a foreseen place of the
        parent app's GUI and a link to open a page of the child GUI for
        more specific interaction.  
        TODO: Improve pattern not to register demand on all resources of
        prototype Configuration, show icons of child apps in the parent
        app
    -   Conecpt 2: It can also be helpful to also allow for a mechanism
        "the other way round". Apps could declare in a newly defined
        resource model an extension with relevant topics (like heating,
        HVAC, family, security, ...) and could also declare sub elements
        based on common linking resource types and similiar data types
        that would have to be defined by each topic. The advantage is
        that such "link offers" could be included as tiles into every
        relevant application and that the offering application do not
        have to know the structure of the pages they will be linked by.
        If a very special linking is intended this may not work out,
        though.  
        See resource type
        git\\ogema-alliance\\src\\models\\fhg-proposed\\src\\main\\java\\org\\ogema\\model\\action\\guilink\\GUILinkData
        for this.
-   Using org.ogema.model.action.Action:
    Use ActionHelper for finding and executing Actions  
    Use ActionCreator, ActionPattern/SubactionPattern for offering
    Actions  
    As examples see datalog-resadmin-app (available to OGEMA Alliance
    participants) and the tutorial app
    <img src="/xwiki/resources/icons/silk/help.png" class="wikimodel-freestanding" alt="help" /> action-admin
    that shows all Actions available on the system.

There are 2 more mechanisms that can be used in the OGEMA / OSGi
environment:

-   Using an OSGi service (see below): Requires MAVEN dependency and
    exact method signature matching (see below)
-   Interaction via REST interface or via future OGEMA messaging (not
    recommended for applications running in the same OGEMA instance)

General application requirements and quality criteria
=====================================================

-   Test your application with relevant existing applications and
    standard test rundirs. Check whether your driver provides resources
    and data that is actually used by relevant existing applications and
    that your application can work with existing relevant drivers and
    interacts with other existing applications if applicable.  
    TODO: Standard test-rundirs have to be provided. In the future such
    rundirs could even be operated on cloud servers for efficient
    testing.
-   This includes testing the app with activated security. Check the
    permissions required by your app and avoid dangerous permissions
    (see <span class="wikilink">[Setting permissions and criticality
    levels](/xwiki/bin/view/Tutorial%20Collection/Setting%20Permissions%20and%20Configure%20OGEMA%20for%20Secure%20Operation/)</span>-TODO).
    Avoid writing configuration files, save your configuration data into
    the OGEMA database. Also use OGEMA GUI machanisms, do not register
    your own web service, network connections etc. if not really
    required.
-   Test clean and unclean start, especially installation of an app
    update via appstore. Test that new relevant resources and data are
    recognized and processed correctly also during operation of the app,
    not only during start-up
-   Check Processor load, number of resources in the database created
    (TODO: Which tool to use for checking?) Can we also check RAM load?
-   Check that driver and application functionality are separate OGEMA
    apps. For initial development it may be a suitable solution to
    include some logic into your driver, but you should separate this
    before making available to others.
-   After initial development, also consider extensibility of your app
    (see below). This is not the first step to get started, but also
    very important when becoming more mature. An initial step is to
    provide well documented configuration custom resource types.  
    TODO: Define where/how to provide this

How to make your application well extensible
============================================

-   Listen to new configuration resources, do not just read them at
    start-up and mangage changes that are made via GUI
-   Let your GUI interact with your application via the resource
    database. In this way you make sure that also other applications can
    interact with your application like the GUI via the database.  
    Sometimes this requires too much extra code or would not be feasible
    from the perspective of GUI performance. In this case make sure that
    only those functionalities that really require direct interaction
    between logic and GUI are processed via shared memory and all other
    data flow is made via the resource database.
-   Provide Actions where applicable. When you insert a button into the
    GUI check whether this could be an Action of your application
    (Buttons that just send data, perform direct add/delete operations
    in the database, open a pop-up etc. are usually not candidates for
    Actions, of course).
-   Define GUI extensions: TODO provide Util class to make pages easily
    extensible and provide example documentation for heat-control-app
    how to realize typical extensions

Declare an OSGi service in an OGEMA app
=======================================

-   Define a Java interface containing exactly the methods you want to
    offer to other apps including documentation
-   Provide implementing class,e.g.  
    <span class="box"><span class="code"> @Component(immediate = true,
    specVersion = "1.2")  
     @Service(SimulationService.class)  
     public class SimulationServiceImpl implements SimulationService {  
       ...  
     }</span></span>
-   !Note that such a class uses the default constructor and there is
    not a nice way to inject the ApplicationManager. So this is done
    like this:  
    <span class="box"><span class="code"> <span
    style="font-weight: bold; color: #008000; ">import</span> <span
    style="font-weight: bold; color: #0000FF; ">org.osgi.framework.BundleContext</span><span
    style="color: #666666; ">;</span>  
    <span style="font-weight: bold; color: #008000; ">import</span>
    <span
    style="font-weight: bold; color: #0000FF; ">org.osgi.framework.ServiceRegistration</span><span
    style="color: #666666; ">;</span>  
    <span style="font-weight: bold; color: #008000; ">import</span>
    <span
    style="font-weight: bold; color: #0000FF; ">org.apache.felix.scr.annotations.Activate</span><span
    style="color: #666666; ">;</span>  
    <span style="font-weight: bold; color: #008000; ">import</span>
    <span
    style="font-weight: bold; color: #0000FF; ">org.apache.felix.scr.annotations.Component</span><span
    style="color: #666666; ">;</span>  
    <span style="font-weight: bold; color: #008000; ">import</span>
    <span
    style="font-weight: bold; color: #0000FF; ">org.apache.felix.scr.annotations.Service</span><span
    style="color: #666666; ">;</span>    
      
    <span style="font-weight: bold; color: #008000; ">private</span>
    BundleContext bc<span style="color: #666666; ">;</span>  
    <span style="font-weight: bold; color: #008000; ">protected</span>
    ServiceRegistration<span
    style="color: #666666; ">&lt;</span>RoomSimulationService<span
    style="color: #666666; ">&gt;</span> sr <span
    style="color: #666666; ">=</span> <span
    style="font-weight: bold; color: #008000; ">null</span><span
    style="color: #666666; ">;</span>  
      
       <span style="color: #AA22FF; ">@Activate</span>  
       <span style="color: #B00040; ">void</span> <span
    style="color: #0000FF; ">activate</span><span
    style="color: #666666; ">(</span>BundleContext bc<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
        <span
    style="font-weight: bold; color: #008000; ">this</span><span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">bc</span> <span
    style="color: #666666; ">=</span> bc<span
    style="color: #666666; ">;</span>  
       <span style="color: #666666; ">}</span>  
      
       <span style="color: #AA22FF; ">@Override</span>  
       <span style="font-weight: bold; color: #008000; ">public</span>
    <span style="color: #B00040; ">void</span> <span
    style="color: #0000FF; ">start</span><span
    style="color: #666666; ">(</span>ApplicationManager am<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
           <span style="color: #666666; ">...</span>  
            sr <span style="color: #666666; ">=</span> bc<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">registerService</span><span
    style="color: #666666; ">(</span>RoomSimulationService<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">class</span><span
    style="color: #666666; ">,</span> RoomClimateSimulationsApp<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">this</span><span
    style="color: #666666; ">,</span> <span
    style="font-weight: bold; color: #008000; ">null</span><span
    style="color: #666666; ">);</span>  
       <span style="color: #666666; ">}</span>  
      
       <span style="color: #AA22FF; ">@Override</span>  
       <span style="font-weight: bold; color: #008000; ">public</span>
    <span style="color: #B00040; ">void</span> <span
    style="color: #0000FF; ">stop</span><span
    style="color: #666666; ">(</span>AppStopReason reason<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
           <span style="font-weight: bold; color: #008000; ">if</span>
    <span style="color: #666666; ">(</span>sr <span
    style="color: #666666; ">!=</span> <span
    style="font-weight: bold; color: #008000; ">null</span><span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
                sr<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">unregister</span><span
    style="color: #666666; ">();</span>  
           <span style="color: #666666; ">}</span>  
           <span style="color: #666666; ">...</span>  
       <span style="color: #666666; ">}</span>  
      
    <span style="color: #666666; ">}</span></span></span>

<!-- -->

-   Add service export to permission.perm

Access an OSGi service in an OGEMA App
--------------------------------------

-   Add providing app as dependency to your app
-    Access service with a statement like this in a class  
    <span class="box"><span class="code">   @Reference  
       private SimulationService simulationService;</span></span>
-   Add serverice import to permission.perm
-   To collect multiple implementations of a service interface
    defintitions you can use a @References declaration above the main
    app class as shown in the <span class="wikiexternallink">[Multi
    Service Page Example
    App](https://github.com/ogema/tutorial/blob/master/src/multi-services-pages-example/src/main/java/com/example/app/evaluationofflinecontrol/MultiServicePageApp.java)</span>
    in the tutorial app collection.

Declare an OGEMA Action
=======================

Note: The following description assumes that an existing config model
shall be enabled to be executed as Action by adding an Action "run". It
is also possible to create configuration models by extending the Action
model. In the case the ActionPattern has to be used instead of the
SubActionPattern. It has to be discussed whether both options shall be
supported in the future. The latter way is probably more intuitive but
the structure described below is the only option when existing models
shall be extended to support Actions. So if only one standard way is
supported adding an Action should be the choice.

-   Add "Action run" to the custom config model that contains most of
    the relevant parameters  
    Note: Calling applications typically register a demand on Action to
    find this element. To allow a more specific demand choose a public
    model derived from Action that is most suitable and allows for more
    specific demands - even if only elements of Action are used.
-   Add SubActionPattern with listener for this custom config model
-   Make sure the Action run is created for new instances of the custom
    config model and added for existing instances (TODO: provide small
    util)
-   Add ResourceType permission for Action to permission.perm

Access an OGEMA Action
----------------------

-   The relevant Action can be stored in the resource database as
    reference
-   Use a util that provides the following code to call the Action:  
    <span class="box"><span class="code">  final
    ResourceValueListener&lt;BooleanResource&gt; listener = new
    ResourceValueListener&lt;BooleanResource&gt;() {  
       @Override  
       public void resourceChanged(BooleanResource arg0) {  
        if(!arg0.getValue()) {  
         //perform action after return of call  
         arg0.removeValueListener(this);  
        }  
       }  
      };  
      bp.resAdminBackupAction.addValueListener(listener);  
      bp.resAdminBackupAction.stateControl().setValue(true);</span></span>
-   Add ResourceType permission for Action to permission.perm

Comparison of OSGi service versus OGEMA Action
==============================================

\+ OSGi service offers full syntax checks, arguments can be passed
without writing into the database  
+ When the OSGi service just takes one resource as argument it is very
similar in behaviour as the Action, but much more flexible  
+ OSGi service is accepted standard

\- App dependency required ot access interface. This is especially a
problem when several versions of an App are around or an App has forked,
both forks provide the same service, but need to be installed in
parallel and similar situations  
- When API changes the interaction does not work anymore =&gt; we can
try to define a common signature, but then a lot of the advantages is
lost and it is hard to enforce

\- OGEMA Actions allow protected actions (some parameters are fixed and
cannot be changed by application, some parameters can be changed by
application - and this his highly configurable via resources)

=&gt; Proposal: OSGi services are a good idea for quasi-API-extensions,
but not for any quick inter-app-interaction some people want to set up

Now your are familiar with the fundamental OGEMA elements and you have
tested your application on a real OGEMA Gateway - now it is time to
<span class="wikiexternallink">[learn about Helpers and other things
that improve your OGEMA development
efficiency](http://88.198.127.166:8080/xwiki/wiki/public/view/Tutorial+Collection/Optimize+your+OGEMA+Development+Experience/)</span>
