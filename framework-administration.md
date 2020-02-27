# framework-administration

The framework administration pages are accessible to the framework administrator (not to regular users of the framework) at the relative URL /ogema/frameworkadminindex/index.html (e.g. [https://localhost:8443/ogema/frameworkadminindex/index.html](index) with username/pw master/master in a default setup of an OGEMA running locally). Alternatively, the adminstrator will see it as a normal application via the [framework-gui](framework-gui). The application allows administrative actions to be performed. In particularly, the application allows to

1.  View installed apps/bundles, including some metadata
2.  Visualise the Resource graph
3.  Create new users, change user access rights, change user passwords.
4.  Re-configure the loggers at runtime: Setting the log levels and the maximum size for files and the logger cache.

# Resource graph visualisation

------------------------------------------------------------------------

Select the "Resource View" tab, to see the content of the OGEMA database in a tree-like structure. Click on a resource to see its properties and content.

![](attachments/5407276/8618124.png){.image-center width="500" height="335"}

|                     |                          |
|---------------------|--------------------------|
| group-Id            | org.ogema.ref-impl       |
| artifact-Id         | framework-administration |
| latest release      |  2.1.0                   |
| development version | 2.1.1-SNAPSHOT           |

Part of OGEMA 2.0 Reference Implementation

 

![](attachments/5407276/8618125.png){width="200" height="268"}

Icon of the framework-administration view on the OGEMA startscreen.

# Logger Configuration

------------------------------------------------------------------------

On the top of the logger configuration tab you will find information about the current file path where the logger files are located, the maximum size of the file logger and the maximum size of the cache logger.

![](attachments/5407276/6946831.png){.image-center width="500"}

The file path for the file logger is located inside your ogema rundir directory. For example: your rundir is **ogema/rundirs/default/** then you will find **data/logs** inside the default directory (see image).

![](attachments/5407276/6946832.png){.image-center width="500"}

You are not able to change the file path in the logger configuration but you are able to change the maximum file size or maximum cache size by clicking on the corresponding size (see example marked spot in first image). You will then be able to enter a new maximum size in **bytes**. After you made your decision press **&lt;Enter&gt;** to accept your input or click anywhere outside the input field to discard your changes. After the framework processed your input there will be a small notification text next to the file size. Your input will either be accepted with the notification *"ok"* or denied because the given input is outside the specified framework constraints. 

Further down you will find more configuration options.

![](attachments/5407276/6946834.png){.image-center width="500"}
While you can see the content of the file logger in the data/logs directory txt file, there is no such way to see the content of the cache logger. That's what the "Show Cache" button was implemented for. Pressing this button will open up a new window with a textarea that holds the content of the cache logger. The fastest way to copy the content inside the textarea is by pressing **CTRL + A** followed by **CTRL + C** if necessary.

Further down is a list that contains all active OGEMA 2.0 loggers. If you have a lot of applications active it it possible that the logger list has a lot of entries. In the top left of the last screenshot you are able to filter the loggers by name. Futhermore you are able to change the loglevels for **File**, **Cache** and **Console** individually or do a bulk change for all loggers. This change affects either all OGEMA 2.0 loggers or is narrowed down to the filtered loggers if a filter is present. To accept the bulk change you have to press the check mark on the right. This is not necessary for individually changing a loglevel.

# Application Management

------------------------------------------------------------------------

This Tab contains basic functions to manage the OGEMA 2.0 applications. The page lists all applications installed in the OGEMA system. On the bottom of each application's entry, three buttons are shown, which are

-   The info button providing information about the application and allowing to modify its settings
-   The refresh button, which restarts an application
-   The delete button which can be used to remove an application from the system

In some cases an application has its own website that was registered in the OGEMA system. Clicking on the icon should either bring you to this site or do nothing if no such site was registered.

# User Administration

------------------------------------------------------------------------

This tab contains basic functions to manage the OGEMA 2.0 users.

![](attachments/5407276/6946855.png){.image-right width="500"}

On the left side of this tab, you can see a list of all existing users in the system. There are 3 types of different users:

-   natural - this is the standard user type. The standard user has a set of default rights in the OGEMA system and possible access to different webresources. (*user icon*)
-   machine - this user type is mostly used for applications. The machine user has a set of default rights in the OGEMA system and possible acces to different resource permissions. (*cog icon*)
-   admin - an admin is an extended form of the natural user. He has access to all webresources and has all permissions. (*user icon yellow*)

There are also 3 pre-configured users in the OGEMA system:

-   guest - standard natural user with default OGEMA rights and no access to webresources.
-   rest - machine user for REST access.
-   master - default administrator. You are not able to revoke his admin rights.

Each user has 2 buttons on the right of his listing. The first one opens the panel to edit the user settings whereas the trashbin button deletes the user from the system. You are also able to open the edit user panel by clicking on the username. 

The right side of this tab holds 3 subtabs to create a user, copy a user and change the password of a user. The create user tab is straight forward. You type in the username in the "Username" field and the password in the "Password" field (*make sure to type in the correct password because there is no second password confirmation)*. Next to the password field you are able to choose the user type (*screenshot: natural user is selected)*. Clicking on the "Add new User" button creates the new user and the list on the left should containt one more entry.

![](attachments/5407276/6946856.png){.image-center width="594" height="269"} 

![](attachments/5407276/6946857.png){.image-center width="593" height="270"} 

The copy user function takes an existing user and copies its settings to a new user that will be created. If the source user is a natural user, only the webresource configurations will be copied. On the other side if the user is a machine user, only the resource permissions will be copied. Copying an admin user will grant admin rights to the newly created user. The change password tab is also straight forward. You just have to select one of the existing users and type in the new password in the "new Password" field. There is no need to know the old password of this user. Make sure to type in the correct password because there is no second confirmation for the password field.

![](attachments/5407276/6946858.png){.image-center width="500"}

![](attachments/5407276/6946859.png){.image-center width="500"}

Editing a user is dependent on whenever the user is a natural user, machine user or administrator. The left picture shows the editing dialog for a natural user. Standard userinformation like name or role is shown on the top of this panel. Further down is a checkbox that indicates if the user has administrator rights or not. (De)Activating this checkbox will either grand or revoke the admin rights. This does not work for machine users or the master user. On the bottom of the panel is a list of either webresources or resource permissions. Natural users see a list of applications with registered webresources (*websites of the application*) that can be checked or unchecked by clicking on the entry in the list. There is no need to confirm your changes in this panel. Machine users see a list of resource permissions. Resource permissions (*org.ogema.accesscontrol.ResourcePermission*) have a type and/or path and have the actions *read* (**r**), *write* (**w**), *addsub* (**aS**), *create* (**c**), *delete* (**d**) and *activate* (**a**). You are able to activate a resource permission, deactivate a permission or remove it. Furthermore you are able to add a new policy in the field below and configure it for your needs. The new policy gets added to the list as soon as you press the **+** Button. To send the new policies / permissions to the OGEMA framework you have to press **SET** (or RESET if you want to discard your changed) and press **OK**.

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers)
-   [framework-gui](framework-gui): Main user interface in the OGEMA reference implementation
-   [URL Dokumentation](https://www.ogema-source.net/wiki/display/O2/URL+Dokumentation), [Code Dokumentation](https://www.ogema-source.net/wiki/display/O2/Code+Dokumentation): Documentation of the internal URL and code structure, respectively (german, restricted area, only for framework developers, probably outdated)

 

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [FrameworkAdminApp WhiteboardSkizze](attachments/5407276/5537872) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [logger top.PNG](attachments/5407276/6946833.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [logger file path.PNG](attachments/5407276/6946832.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [logger top.PNG](attachments/5407276/6946831.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [logger bottom.PNG](attachments/5407276/6946834.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [create user.PNG](attachments/5407276/6946855.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [copyuser.PNG](attachments/5407276/6946856.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [changepassword.PNG](attachments/5407276/6946857.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [userinformation.PNG](attachments/5407276/6946858.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [userinformationmachine.PNG](attachments/5407276/6946859.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [app config.PNG](attachments/5407276/6946860.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [installapp.PNG](attachments/5407276/6946861.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [installapppermissions.PNG](attachments/5407276/6946862.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [resview.png](attachments/5407276/8618124.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [ResoureViewIcon.png](attachments/5407276/8618125.png) (image/png)

