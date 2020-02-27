# OGEMA User Guide

This page is intended as a guide for the user of OGEMA. There is no unique documentation that can be written, since OGEMA is an operating system for energy management systems, and systems implemented on top of it can have very different user interfaces. The following User Guide therefore focusses on the Fraunhofer Reference Implementation and the somewhat limited demo systems provided with it.

# Accessing the System

Assuming that the OGEMA-framework has been successfully started on the local computer, the default setup allows you to reach the following two webpages via your browser:

**
**

|                                                                          |                                                                                       |
|--------------------------------------------------------------------------|---------------------------------------------------------------------------------------|
| [https://localhost:8443/ogema/index.html](index)                         | User login to access the applications (start page of the framework)                   |
| **[https://localhost:8443/ogema/frameworkadminindex/index.html](index)** | Administrator login to the new admin pages (also works without the ogema-gui service) |

If OGEMA runs on a different computer from the one you are using to access the user interface, replace "localhost" by the IP address of the OGEMA gateway. If you log in as administrator for the first time, the username/password are master/master. Change these user credentials as soon as possible for a productive system. Note that there is also a default "machine user", for the REST interface, user: "rest", pw: "rest". It should be changed as well.

![User Login](attachments/4559861/4752098.png "User Login"){width="300"}

![Admin Login](attachments/4559861/4752099.png "Admin Login"){width="300"}

 

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers): See which apps and drivers are included in the demokit.

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [UserLogin.png](attachments/4559861/4752098.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [AdminLogin.png](attachments/4559861/4752099.png) (image/png)

