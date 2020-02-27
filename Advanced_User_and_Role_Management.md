# Advanced User and Role Management

 This App extends the access management of OGEMA-Framework toward a role based multi-user management. It's aim is to advance the usability of OGEMA Security. the functionality of this app consists of the following actions:

1.  Add/Remove/Change of user and manage them in a hierarchic way. The parent/child relation between the users is decisive in the way, how the possible actions are performed.
     
2.  Definition of roles, that are bundles of permissions, and assign such roles to an entity which can be an users or an apps. The permissions of an entity is than the sum of all permissions derived from the roles that the entity has in mind.
3.  Assignment of roles to an entity as a copy or a handig over.
4.  Parsing of a well formed static file as initial status of the user and role management.
5.  An user is notified about changes that are related to him. These could be:
    1.  Creation of the user account
    2.  Add/Remove of roles
    3.  Remove of child users
    4.  Add/Remove/Change of user credentials and properties
6.  Change/Delete a role definition.
     
7.  All possible actions are reachable over a GUI of the application.
8.  Changes on the OGEMA resource tree.
9.  Exchange of mesages between the users via the notification sub system of the app.

# User Manager - Start Page

The start page appears when the portlet of this app is selected on the ogema-gui or the framework-administrator-gui. On this page you get an overview of the multi user management. The navigation bar allows you to change to other action domains of the application. Generally the notification bar on the right side of the page is hidden. It appears when new notifications arrive.

![](attachments/10453078/10584107.png)

# User Manager - User Details

This page shows the user which is logged in and the list of its sub users. The detail information on the right side is related to the selected user in the list.

![](attachments/10453078/10584108.png)

# User Manager - Sub User Details

Detailed information to a sub user is shown when the corresponding entry is selected in the list.

![](attachments/10453078/10584110.png)

# User Manager - Create User

 

![](attachments/10453078/10584112.png)

# Role Manager - Start Page

This page list all available roles. By selecting an entry in the list of the roles the details on selected role is shown.

![](attachments/10453078/10584113.png)

# Role Manager - RessourcePermission Details

![](attachments/10453078/10584114.png)

# Role Manager - WebAccessPermission Details

![](attachments/10453078/10584115.png)

# Role Manager - OgemaFilePermission Details

![](attachments/10453078/10584116.png)

# Role Manager - ChannelPermission Details

![](attachments/10453078/10584117.png)

# Role Manager - Create Role

![](attachments/10453078/10584118.png)

# Role Manager - Create Role 2

![](attachments/10453078/10584122.png)

# Notifications

Two unread notifications are listed.

![](attachments/10453078/10584120.png)

# Send Notification

![](attachments/10453078/10584119.png)

# Notifications 2

Two read and one unread notification are listed.

![](attachments/10453078/10584121.png)

# User Manager - Assign Role 1

The role "Garagenzugriff" can be assigned to the sub user "mieter\_4".

![](attachments/10453078/10584124.png)

# User Manager - Assign Role 2

The user "mieter\_4" owns the role "Garagenzugriff".

![](attachments/10453078/10584125.png)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [startbildschirm.png](attachments/10453078/10584109.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [usermanager\_fadmin\_benutzer\_details.png](attachments/10453078/10584108.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [startbildschirm.png](attachments/10453078/10584107.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [usermanager\_anne\_unterbenutzer\_details.png](attachments/10453078/10584110.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [usermanager\_mieter\_unterbenutzer\_details.png](attachments/10453078/10584111.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [usermanager\_erstelle\_benutzer.png](attachments/10453078/10584112.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_rollendetails.png](attachments/10453078/10584113.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_rollendetails\_2.png](attachments/10453078/10584114.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_rollendetails\_3.png](attachments/10453078/10584115.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_rollendetails\_4.png](attachments/10453078/10584116.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_rollendetails\_5.png](attachments/10453078/10584117.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_erstelle\_rolle.png](attachments/10453078/10584118.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [usermanager\_benachrichtigung\_versenden.png](attachments/10453078/10584119.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [benachrichtigungen.png](attachments/10453078/10584120.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [benachrichtigungen\_2.png](attachments/10453078/10584121.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenmanager\_erstelle\_garagenzugriff\_rolle.png](attachments/10453078/10584122.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollendetails\_fuer\_mieter\_4.png](attachments/10453078/10584123.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenzuweisung\_garagenzugriff\_fuer\_mieter\_4.png](attachments/10453078/10584124.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [rollenzuweisung\_garagenzugriff\_fuer\_mieter\_4\_zugewiesen.png](attachments/10453078/10584125.png) (image/png)

