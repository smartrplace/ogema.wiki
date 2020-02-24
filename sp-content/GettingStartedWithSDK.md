Set up your first project
=========================

After finishing the <span
class="wikilink">[installation, ](/xwiki/bin/view/Main/Download/)</span>we
will take a quick tour of the SDK:

-   Go to File (top Menu Bar)-&gt;New-&gt;Project. A new dialog opens.
    Choose OGEMA -&gt;App there. Only now the OGEMA SDK Plugin is
    started by Eclipse.
-   The plugin generates the standard rundir in the workspace (this is
    only done with the first start up as you usually need only one
    rundir even if you develop several apps that run together.
-   You can enter data as given in the screenshot below

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/Wizard1.png" style="width:55.0%;height:55.0%" alt="Wizard1.png" />

-   Click next. On the second page you do not need any changes, on the
    third page select "Pattern Package" and "Use standard pattern".
    Select the GenericWindowContactPattern, otherwise keep default
    values
-   Click Finish. The SDK generates the project for you.

Recommendation: Close the views "Task List" and "Outline" on the right
side of the Eclipse window. They are usually not very helpful when
getting started with OGEMA and just cost you space on the screen.

Note: After creation of the project Eclipse has to build the project.
During this phase the project may be marked red for errors. Wait until
the status (at the right bottom of the Eclipse window) does not show
"building workspace" anymore. Now Eclipse still may show several errors
within the new project. To get rid of them you have to download more
dependencies via MAVEN by building the project - but even if you have no
errors, you have to build the project before you can start it with your
rundir. Right-click on the project-&gt;Run as-&gt;Maven install, which
should download everything you need. Afterwards you might need a Right
click-&gt;Maven-&gt;Update project (or mark the project and press
Alt+F5) to get a project without marked errors.

Your workspace should now look like this:

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/Eclipse%20start2.png" style="width:100.0%" alt="Eclipse initial screen" />

Start OGEMA
===========

To start the run configuration for the first time, right click on
stdRundir-&gt;default\_clean.launch, choose Run As-&gt;default clean.
Later on the run configuration will also be shown when opening run/debug
in the menu icon bar at the top of the Eclipse Window (the green arrow).
The first time you start the run configuration it downloads several open
source binaries via MAVEN that are required to run the OGEMA framework,
so be patient.

After starting the rundir you should get several messages in the Console
window of Eclipse. You can now open the user web interface by entering

<span
class="wikiexternallink"><https://localhost:8443/ogema/index.html></span>

into the address field of a web browser of your choice. On the first
start, the browser will display a message that the certificate of the
page is invalid: this is a problem that occurs with every web page
loaded from your own computer (address localhost) - it is not possible
to create a trusted certificate for this address, but it is not a
security risk either to ignore the warning. While OGEMA can be
configured to run without https, in which case all data is transferred
unencrypted and the warning disappears, we recommend to rather add an
exception for the local site.In Firefox or Chrome click on* Advanced*,
and *proceed to localhost*.

Login with the standard credentials "master / master". Now you should
see the OGEMA Home Screen with several apps that are part of the
standard rundir:

![HomeScreen.png](/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/HomeScreen.png)

Understand the Resource tree and prepare the standard rundir for the first project
==================================================================================

 From the OGEMA Home Screen open "OGEMA framework administration". Here
you see all OGEMA apps installed, not only those offering a web GUI. You
can perform several administration tasks on this page. Go to tab
"Resource View". This presents the content of the OGEMA Database to you.
Database entries are called "Resources" in OGEMA. Several top-level
resources you see now are custom configuration models of apps installed
(we will come back to this later).

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/ResoureViewIcon.png?width=170&amp;height=229" width="170" height="229" alt="ResoureViewIcon.png" />

*OGEMA Framework Administration Tile in the Home Screen.*

The initial resource database contains several empty configuration
resources and test resources. The resource testRoom describes a room,
which also has a name, type identifier, and contains a temperature
sensor.

![resource\_view.png](/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/resource_view.png)

Important to understand for now:

-   Every Resource has a type, a name and a path (see right hand side of
    the screenshot). Furthermore, every Resource can have subresources.
    The path of a subresource consists of its parent's path, the path
    separator "/" and the resource's name. For instance, a Resource path
    could be "/myRoom/temperatureSensor", then a subresource named
    "reading" would have path "/myRoom/temperatureSensor/reading".
-   The Resource types are defined as interfaces in OGEMA; applications
    can define their own types as well. All resource types inherit from
    the base  <span class="wikiexternallink">[interface
    Resource](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html)</span>.
-   There are ValueResources like <span
    class="wikiexternallink">[StringResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/StringResource.html)</span>,
    <span
    class="wikiexternallink">[FloatResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/FloatResource.html)</span>,
    <span
    class="wikiexternallink">[IntegerResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/IntegerResource.html)</span>,
    <span
    class="wikiexternallink">[TimeResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/TimeResource.html)</span>
    and <span
    class="wikiexternallink">[BooleanResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/BooleanResource.html)</span>
    that contain the actual values, and complex resources that only
    define the structure of a resource (here you can see the resource
    'testRoom' of type Room and 'OGEMA\_GATEWAY', which has the type
    OGEMA\_GATEWAY.
-   All data elements (subresources) within a resource interface are
    optional. In the resource view you only see the elements that
    actually have been created whereas in the interface definition for a
    model you see all potential data elements (it is also possible to
    add data elements that are not in the interface as "decorators", but
    we will come to this later).
-   A Resource can reference another Resource, in which case it inherits
    all of the relevant properties from the reference target, such as
    its value and its subresources.
-   You can find additional examples of resource structures with an
    explaination what they do in the <span class="wikilink">[OGEMA Model
    reference
    cases](/xwiki/bin/view/Main/OGEMA%20Model%20Reference%20Cases/)</span>.
    Grabbing a screen shot from the Resouce View with the resources
    expanded for a documentation case is a very quick way to let others
    know what the relevant resource structures of your application or
    project are.

Note: A detailed explanation of the Resource concepts, i.e. the OGEMA
database, and the Resource Patterns, can be found in OGEMA Wiki:

-   <span class="wikiexternallink">[Working with OGEMA
    Resources](https://www.ogema-source.net/wiki/display/OGEMA/Working+with+OGEMA+Resources)</span>
-   <span class="wikiexternallink">[Working with Resource
    Patterns](https://www.ogema-source.net/wiki/pages/viewpage.action?pageId=7242167)</span>

For Time Series special classes (RecordedData, TimeSeries) and resource
types (Schedule) are provided. Details are explained on the page <span
class="wikiexternallink">[Time
Series](https://www.ogema-source.net/wiki/display/OGEMA/Time+series?src=search)</span>.
Configuration of log data is described in <span class="wikilink">[Data
Logging and
Analysis](/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/)</span>,
an example for using schedules is provided in the CSV sample driver.

To check all elements that are specified for a certain resource type, go
to the Javadoc of the OGEMA model. Let's take the example of our
"testRoom", whose type is "org.ogema.model.locations.Room". The quickest
way to see the Javadoc for the model is to open the OGEMA search in
Eclipse via Ctrl+H, choose tab "OGEMA Search", enter "Room" and click on
"Search".

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/OGEMASearch.png" style="width:60.0%" alt="OGEMASearch.png" />

Google will show you the publicly available results in the OGEMA
Javadoc:

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/GoogleSearch.png" style="width:50.0%" alt="GoogleSearch.png" />

Note that you get the latest released documentation here although Google
may tell you an older version. In this case the first hit is the model
documentation we are looking for, which looks like this:

<img src="/xwiki/bin/download/Main/Getting%20started%20with%20the%20OGEMA%20SDK/WebHome/Javadoc.png" style="width:60.0%" alt="Javadoc.png" />

Regarding the usage of extended models still under review within the
OGEMA Alliance see <span class="wikilink">[OGEMA Alliance
Extensions.](/xwiki/bin/view/Tutorial%20Collection/OGEMA%20Alliance%20Extensions/)</span>

Next
====

------------------------------------------------------------------------

-   Getting Started with your first App: now <span
    class="wikilink">[learn how to set up a simple
    application](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/)</span>
-   back to the <span class="wikilink">[SDK Tutorial
    Overview](/xwiki/bin/view/Main/SDK%20Tutorial%20Overview/)</span>.
