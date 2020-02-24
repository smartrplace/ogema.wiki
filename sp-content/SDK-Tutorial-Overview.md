Tutorials
=========

### How to write an OGEMA application

Make sure you have <span class="wikilink">[downloaded the
SDK](/xwiki/bin/view/Main/Download/)</span> before starting the
tutorial. Then follow these steps to get acquainted with OGEMA, and
learn how to program applications. It guides you through the creation of
your first OGEMA applications, and introduces you to a couple of useful
system apps and best practices along the way.

-   <span class="wikilink">[Setup your development environment incl.
    Introduction to Resource Tree and SDK Search
    Functionality](/xwiki/bin/view/Main/Getting%20started%20with%20the%20OGEMA%20SDK/)</span>
-   <span class="wikilink">[Sample App 1: Hello
    OGEMA. ](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/)</span>Introduces
    the basic app structure and a timer.
-   <span class="wikilink">[Sample App 2: Sensor
    App.](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Sensor%20App/)</span>
    Introduces listeners (event-based database interaction) and Resource
    patterns (template-based database interactions).
-   <span class="wikilink">[Sample App 3: Window heat
    control.](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/)</span>
    An almost realistic app that listens to different device types
    (window sensors, thermostats, batteries), groups them according to
    the room they are located in, and implements some energy saving
    management functionality.
    -   <span class="wikilink">[Extended Event-based Database
        Interaction](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/)</span>
    -   <span class="wikilink">[Using OGEMA
        Simulation](/xwiki/bin/view/Tutorial%20Collection/Using%20OGEMA%20Simulation/)</span>
    -   <span class="wikilink">[Adding a GUI to the Window-Heat-Battery
        application](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20GUI%20to%20the%20Window-Heat-Battery%20application/)</span>
    -   <span class="wikilink">[Adding a configuration resource to the
        Window-Heat-Battery
        application](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20configuration%20resource/)</span>
    -   <span class="wikilink">[Window Heat Control: How to go
        on](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Window%20Heat%20Control%3A%20How%20to%20go%20on/)</span>

### How to write a hardware driver for OGEMA

OGEMA drivers connect the OGEMA database with outside data sources and
sinks. A typical driver e.g. reads a value from a sensor and writes it
into an OGEMA resource or reads from an OGEMA resource and sends a
setpoint to an actor/device. But also external data from cloud servers,
from the file system or from other local computers (PC, mobile device,
...) can be integrated into OGEMA via a driver.

Although the structure of a typical driver differs a bit from an app
drivers are also OGEMA apps from a technical point of view. So we
recommend to go through the initial tutorial first before starting into
the drivers examples.

More details on the drivers available and the development of new drivers
is provided on <span class="wikilink">[How to write a hardware driver
for
OGEMA](/xwiki/bin/view/Tutorial%20Collection/How%20to%20write%20a%20hardware%20driver%20for%20OGEMA/)</span>

HowTo pages
===========

-   <span class="wikiexternallink">[Create a new
    project: ](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>explains
    how to use the OGEMA plugin to create a new app, how to build and
    run it, and how to access its user interface
-   <span class="wikiexternallink">[Data logging and
    analysis](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/)</span>
-   <span class="wikiexternallink">[Set permissions and test your
    application with security
    enabled](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Setting%20Permissions%20and%20Configure%20OGEMA%20for%20Secure%20Operation/)</span>
-   <span class="wikiexternallink">[Load the app onto your OGEMA
    gateway](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Developing%20for%20the%20Smartrplace%20Box/)</span>:
    Steps to install and run an application developed in a productive
    OGEMA system
-   <span class="wikilink">[Optimize your Eclipse and OGEMA Development
    Experience](/xwiki/bin/view/Tutorial%20Collection/Optimize%20your%20Eclipse%20and%20OGEMA%20Development%20Experience/)</span>:
    Tipps and Tricks for using Eclipse with OGEMA
-   <span class="wikilink">[OGEMA Alliance
    Extensions](/xwiki/bin/view/Tutorial%20Collection/OGEMA%20Alliance%20Extensions/)</span>:
    Learn how to use contributions from other that are not in the
    standard OGEMA API (yet) and how to contribute yourself

Reference pages
===============

-   The full API reference can be found here: <span
    class="wikiexternallink"><https://www.ogema-source.net/apidocsextended/></span>
-   You can also browse the OGEMA Data models in the <span
    class="wikiexternallink">[source code on
    Github](https://github.com/ogema/ogema/tree/public/src/core/models/src/main/java/org/ogema/model)</span>
-   <span class="wikilink">[OGEMA Utilily Classes and Concepts
    Reference](/xwiki/bin/view/Tutorial%20Collection/Optimize%20your%20OGEMA%20Development%20Experience/)</span>:
    Utility Classes, Messaging
-   <span class="wikilink">[System and Support
    Apps: ](/xwiki/bin/view/Tutorial%20Collection/System%20and%20Support%20Apps/)</span>A
    set of tools for the developer which are shipped with the SDK.
-   <span class="wikiexternallink">[Full Widget Framework
    Documentation](https://community.ogema-source.net/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/)</span>
    and <span class="wikilink">[Widget
    reference](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/)</span>:
    the complete reference to the graphical elements available in the
    OGEMA widgets framework. They allow you to generate user pages
    easily, which can be displayed in the browser, but are written
    purely in Java.
-   <span class="wikilink">[OGEMA Model Reference
    Cases](/xwiki/bin/view/Main/OGEMA%20Model%20Reference%20Cases/)</span>

The OGEMA Wiki (<span
class="wikiexternallink"><https://ogema-source.net/wiki/display/OGEMA/OGEMA+Home></span>)
contains many more pages dedicated to specific concepts, such as:

-   <span class="wikiexternallink">[Introduction to the Resource
    database](https://ogema-source.net/wiki/display/OGEMA/Working+with+OGEMA+Resources)</span>
-   <span class="wikiexternallink">[Introduction to Resource
    Patterns](https://ogema-source.net/wiki/pages/viewpage.action?pageId=7242167)</span>
-   <span class="wikiexternallink">[Introduction to Time
    Series](https://www.ogema-source.net/wiki/display/OGEMA/Time+series)</span>
-   <span class="wikiexternallink">[Using the REST
    interface](https://ogema-source.net/wiki/display/OGEMA/Using+the+OGEMA+REST+Interface)</span>
-   <span class="wikiexternallink">[Security technical
    notes](https://ogema-source.net/wiki/display/OGEMA/Security+Technical+Notes)</span>:
    more information on permissions and OGEMA security
-   <span class="wikiexternallink">[A list of available drivers and
    apps ](https://ogema-source.net/wiki/display/OGEMA/Public+Applications+and+Drivers)</span>(note:
    the SDK contains a few additional apps which are not yet part of the
    public OGEMA release; they are explained in the tutorials above)
-   <span
    class="wikiexternallink">[HardwareManager:](https://ogema-source.net/wiki/display/OGEMA/HardwareManager)</span>
    a useful tool for hardware drivers, to identify connected
    communication devices

Example Apps and Drivers
========================

A set of example apps is available via Github: <span
class="wikiexternallink">[https://github.com/ogema/tutorial. ](https://github.com/ogema/tutorial)</span>In
decending order of complexity:

-   <span
    class="wikilink">[hello-ogema](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/)</span>:
    illustrates the basic setup of an OGEMA application, using a timer.
-   <span
    class="wikilink">[sensor-app](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Sensor%20App/)</span>:
    illustrates the use of listeners, and access to the OGEMA database
    by means of pattern declarations.
-   <span
    class="wikilink">[window-heat-control](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/)</span>:
    a sample app that interacts with different types of devices,
    including window sensors, thermostats and a battery. Whenever a
    window is opened in a room, it reduces the thermostat temperature
    setpoints for this room. Furthermore, it provides a simple user
    interface for configuring the target temperature, individually for
    the managed rooms. This example comes closer to a production-ready
    app, already. 

Besides the apps, there are two examples of drivers available in the
tutorial repository:

-   <span
    class="wikiexternallink">[schedule-csv-driver](https://github.com/ogema/tutorial/tree/master/src/schedule-csv-driver)</span>:
    reads timeseries from csv files and stores them in a schedule, the
    OGEMA format for persistent timeseries
-   <span
    class="wikilink">[sample-androiddriver](/xwiki/bin/view/Tutorial%20Collection/Exame/)</span>:
    illustrates the interaction between an Android app and the OGEMA
    gateway, via the OGEMA REST interface.

### Get tutorial apps from Github

In Eclipse go to Window-&gt;Show Perspective-&gt;Other-&gt;Git. Then
click on the second icon above the left column names "Git" ("Clone a Git
Repository..."). Then enter the following access data:

<img src="/xwiki/bin/download/Main/SDK%20Tutorial%20Overview/WebHome/Github_cloneDialog.png?height=450" height="450" alt="Github_cloneDialog.png" />

![Github\_cloneDialog.png](http://88.198.127.166:8080/xwiki/wiki/public/download/Main/Getting+started+with+the+OGEMA+SDK/WebHome/Github_cloneDialog.png)

Now you can checkout tutorial projects:

In Eclipse go to "Window" -&gt; Perspective -&gt; Open Perspective -&gt;
Other, then choose "Git"

![OpenPerspective.png](https://community.ogema-source.net/xwiki/bin/download/OGEMA%20Alliance%20Pages/OGEMA%20Alliance%20Cooperative%20Development/WebHome/OpenPerspective.png)

Afterwards you can always get back directly to this perspective using
the button at the top right. Open ogema-Github repository, open "Working
Tree"-&gt;src. You can now import OGEMA Apps as Maven projects: Select
the projects to import, right-click and select "Import Maven
Projects...", then click Finish. You should then see the project in your
Eclipse Package Explorer of the Java perspective.
