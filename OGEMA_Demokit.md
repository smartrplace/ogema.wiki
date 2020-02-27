# OGEMA Demokit

First, download the [OGEMA demokit](http://ogema-source.net/demokit.zip) (~45MB) and extract the zip file. The demokit contains Linux (start\_security.sh) and Windows (start\_security.cmd) shell scripts for launching the OGEMA framework and the included applications. Java is required to run the demokit, see [System requirements](System_requirements) for installation instructions. Running one of the start scripts should then display the OGEMA OSGi console:

![The framework console (Felix Gogo, hardware not included)](attachments/6522416/6946928.png "The framework console (Felix Gogo, hardware not included)"){width="877" height="418"}

Once the framework is up and running, the web front end should be available on [https://localhost:8443/ogema/index.html](index):

![OGEMA web front end login](attachments/6522416/6946929.png "OGEMA web front end login")

Login with user name and password "master". Then the OGEMA start page should appear:

![](attachments/6522416/7406764.png){width="600"}

A clean shutdown of OGEMA is currently only possible via the OSGi console, type 'stop 0' and press enter to stop the framework.

------------------------------------------------------------------------

# Related Pages

------------------------------------------------------------------------

-   [Rundirectories](Rundirectories): how to configure your OGEMA system (cleanup required)
-   [Creating a new Application](Creating_a_new_Application)
-   [Public Applications and Drivers](Public_Applications_and_Drivers): these applications and drivers are (mostly) included in the demokit.
-   [Support Section](Support_Section): information for developers of OGEMA applications.
-   Back to [OGEMA Home](Home)

 

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [ogema-console.png](attachments/6522416/6946928.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [ogema-login.png](attachments/6522416/6946929.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [ogema\_startpage.png](attachments/6522416/7406765.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [ogema\_startpage.png](attachments/6522416/7406764.png) (image/png)

