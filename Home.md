# OGEMA Home

Welcome to the Ogema Wiki, a wiki dedicated to [OGEMA](http://www.ogema.org). This place is intended to be a place for developers and people with a technical interest in OGEMA. It contains an overview over what OGEMA contains, installation and running instructions, and information how to develop applications and drivers.
 
![](attachments/327684/1540150.jpg "Example Energy Management System: The OGEMA Messedemo"){.image-center width="600"}

# Contents

-   [OGEMA Demokit](OGEMA_Demokit): How to run OGEMA ([download link](https://www.ogema-source.net/demokit.zip); alternatively, [download the Felix rundir demokit](https://www.ogema-source.net/ogema-demokit-felix-launcher-2.1.0-b00.zip), whose format is described [here](http://felix.apache.org/documentation/subprojects/apache-felix-framework/apache-felix-framework-usage-documentation.html#starting-the-framework))
-   [Creating a new Application](Creating_a_new_Application)
-   [Support Section](Support_Section) contains tutorials and check-lists for common tasks and problems
-   [Public Applications and Drivers](Public_Applications_and_Drivers): publicly available applications and drivers for OGEMA.
-   [API](https://www.ogema-source.net/apidocs/): OGEMA specification/Javadoc
-   Downloads, Documents
    -   [Introduction to OGEMA](http://www.ogema.org/wp-content/uploads/2014/12/OGEMA_2.0_introduction_v2.0.2.pdf) (pdf)
    -   API and data model specification: <https://www.ogema-source.net/apidocs>
    -   Source Code on Github: <http://github.com/ogema>
-   [FAQs](FAQs): frequently asked questions
-   [Release notes](https://github.com/ogema/ogema/wiki/Release_notes)
-   [Pages provided by Smartrplace based on the previous wiki community.ogema-source.net](/sp-content/Content)
 

OGEMA
Latest Release
2.2.1
Latest Tag
2.2.1
Development Version
2.2.2-SNAPSHOT
Demokit
[https://www.ogema-source.net/demokit.zip
](https://www.ogema-source.net/demokit.zip)<https://www.ogema-source.net/demokit_widgets.zip>
Sources
<https://github.com/ogema>
Documentation
<https://www.ogema-source.net/apidocs>


# News

November 2018: OGEMA 2.2.0 has been released. The license has been changed from GPL v3 to the more permissive Apache License v2.0. Artifacts are available from Maven central, and the demokits from the usual locations ([OGEMA core](https://www.ogema-source.net/demokit.zip), [OGEMA plus widgets](https://www.ogema-source.net/demokit_widgets.zip)). The changelog is available as [issues list on Github](https://github.com/ogema/ogema/milestone/3?closed=1). Major changes:

-   Resource permissions in a servlet request are now evaluated both per app (as before) and per user. The effective set of permissions is the intersection of app permissions and user permissions. See <https://github.com/ogema/ogema/issues/38> 
-   The REST interface now supports basic authentication. Furthermore, custom authenticators can be registered. See <https://github.com/ogema/ogema/issues/40>, <https://github.com/ogema/ogema/issues/41>
-   The OGEMA logger can be replaced by generic slf4j-Logger implementations
-   Support for Java 11 has been added: <https://github.com/ogema/ogema/issues/46>

April, 9th, 2018: OGEMA 2.1.3 has been released, containing among others fixes for resource manager bugs in edge cases, and a fix for a database leak in case of very large resource graphs. The detailed issues list is available on Github: <https://github.com/ogema/ogema/milestone/2?closed=1>.
The OGEMA core bundles are now available via Maven central: <https://mvnrepository.com/search?q=ogema>, and the OGEMA widgets web framework has been released as Open Source as well: <https://github.com/ogema/ogema-widgets>. 

Demokits:

-   [OGEMA core demokit](https://ogema-source.net/archive/demokits/v2.1.3/demokit.zip)
-   [Widgets demokit](https://ogema-source.net/archive/demokits/v2.1.3/demokit_widgets.zip)

December, 11th, 2017: OGEMA 2.1.2 has been released, containing several improvements regarding web security, and a few bug fixes in the resource management. [Get the demokit!](https://ogema-source.net/archive/demokits/v2.1.2/demokit.zip)

The detailed issues list is available on Github: <https://github.com/ogema/ogema/milestone/1?closed=1>

November, 8th, 2016: OGEMA 2.1.0 has been released ([download the updated demokit](https://ogema-source.net/archive/demokits/v2.1.1/demokit.zip)). Notable changes:

-   New driver:[Homematic XML-RPC](Homematic_XML-RPC_high_level_driver) (old Homematic driver is obsolete due to config stick not being available any more)
-   [Remote-REST connector](Remote_REST_connector): a driver to exchange data between different OGEMA gateways, via the REST interface.
-   [Openweathermap connector](OpenWeatherMap_connector): allows the import of weather forecast data from OpenWeatherMap.org.
-   Channel manager (low-level driver interface) API adapted
-   ResourcePattern access extended with methods to track individual pattern matches, and value and structure changes.

For a detailed list of changes see the [Release notes](Release_notes).

September, 12th, 2016: Pre-release OGEMA 2.1.0-alpha-20160912 available. Due to some API-modifications (changes in ChannelManager and InstallationManagement; new interface CredentialsStore, plus a new ResourceTransaction, making the old Transaction obsolete), we will tag the next release as a major one, and increase the version to 2.1.0. New tools: a driver that connects to other OGEMA gateways via their REST interface (remote-rest-connector), an OpenWeatherMap connector.

July, 6th, 2016: Pre-release OGEMA 2.0.5-alpha-20160701 available. New features of 2.0.5 that have been implemented already include the extended administration interface, which allows the registration of app listeners and provides debugging possibilities for the pattern access. A new tool app, called pattern-debugger, provides a graphical user interface for the latter.

November, 27th, 2015: OGEMA 2.0.4 has been released, including among others two new drivers (ZWave and IEC 62056p21), a user interface for app de/installation and permission handling (app security-gui), a schedule visualization tool, and several bugfixes. See [Release notes](Release_notes) for details.

October, 22nd, 2015:  The next meeting of the OGEMA 2.0 Industrial Working Group will take place on November, 3rd, 2015 in Kassel.

May, 27th, 2015: OGEMA 2.0.3 released

April, 16th, 2015:  OGEMA 2.0.2 has been released. Download from <http://github.com/ogema>. Notable changes with respect to version 2.0.1:

-   Several bugfixes
-   New utility apps: Resource manipulators. The resource manipulators can be used to simplify frequent tasks, like adding two time series (Schedules)
-   Improved Log data visualization, based on the Grafana framework (grafana.org)

-   A basic switch app, which allows to manually switch all connected on-off devices, as well as multi-state devices

-   Minor changes in the data model

March, 27th, 2015: On the embedded world 2015 Fraunhofer IIS presented an energy management system based on OGEMA 2.0. We explained how easy it is to implement different components for the Smart Home in one system, in order to monitor each room and optimize your room climate, lights and electronic products.

![](attachments/327684/6947105.png){.image-right width="300"}

March, 13th, 2015: New development tag: Updated bundles on artifactory (2.0.2-alpha-20150313, several bugfixes)

December, 17th, 2014: New development tag: Updated bundles on artifactory (2.0.2-alpha20141217, bugfix in ResourceList)

December, 9th, 2014: OGEMA 2.0.1 has been released as the first Open Source releanse in the OGEMA-2 series. The code is available under GPL v3 from http//github.com/ogema

November, 11th, 2014: OGEMA 2.0.0 has been finished. The release shall be presented at the next meeting of the Industrial Working Group

November, 4th, 2014: The Industrial Working Group meeting in Kassel has been rescheduled to December, 9th, 2014.

October, 1st, 2014: The next meeting of the OGEMA 2.0 Industrial Working Group in Kassel is scheduled to take place at November, 11th, 2014.

September 12th, 2014: Participants of today's OGEMA training ("thermal energy management in a Smart Grid") can use the following deep link to directly arrive at the training page: [Training Scenario PV-Grid-Heating](https://www.ogema-source.net/wiki/display/O2/Training+Scenario+PV-Grid-Heating) (in restricted area)

September 3rd, 2014: The recently-finished European research project BEAMS created an OGEMA-based energy managment framework for large facilities ([press release (German)](http://www.energiesystemtechnik.iwes.fraunhofer.de/de/presse-infothek/Presse-Medien/Pressemitteilungen/2014/beams.html)).

July 28th, 2014: Since beginning of July, an OGEMA 1.1 based energy management system is being field tested at the Hessian Agricultural Center Eichhof. The system controls several electric loads at the premises and proposes optimal load switch-on times to the employees. Up-to-date load measurements can be viewed [here](http://www.energiesystemtechnik.iwes.fraunhofer.de/de/projekte/suche/laufende/emse2/Energiemanagementsystem_Eichhof/lastgaenge.html) (only in German, though).

July, 8th, 2014: New tag 2.0-alpha-20140708. Most important updates are a refactoring of the core package names and Maven coordinates, a tool-package for using Schedules and an experimental support for Security. Next release will contain virtual resources. Projects not wanting to adapt to virtual resources should use this tag.
 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [OgemaFramework.jpg](attachments/327684/557057.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [MesseImage.jpg](attachments/327684/1540150.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [hmi2014.png](attachments/327684/4751967.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [OGEMA-Exponat\_3.png](attachments/327684/6947104.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [OGEMA-Exponat\_3\_small.png](attachments/327684/6947105.png) (image/png)

