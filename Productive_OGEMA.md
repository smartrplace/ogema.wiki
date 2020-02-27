# Productive OGEMA

This page explains how to configure OGEMA for productive use. It focuses in particular on security aspects. More details on the security configuration are available at the [Security Technical Notes](Security_Technical_Notes).

Steps

1.  **Make sure OGEMA is started with security enabled**. The [demokit](https://ogema-source.net/demokit.zip)comes with start scripts for Linux and Windows systems, which can be used for this purpose (*start\_security.sh*, respectively *start\_security.cmd*). Alternatively, start OGEMA with the following command:

    ```
    java -jar ogema-launcher.jar -Dorg.osgi.framework.security=osgi -Djava.security.policy=config/all.policy -Dorg.ogema.security=on --use-rundir-only
    ```

    Note: the rundir needs to be built before executing it for the time with security enabled. For this purpose, run the framework once with the "-b" Option (e.g. .*/start.sh -b)*. Furthermore, if the framework has been started in unsecure mode before, the first secure start needs to be clean (e.g. *./start\_security.sh -clean*). In the default configuration, the clean start deletes the resource database and all log data. This behaviour can be configured in the config/config.xml-File, tag &lt;deleteList&gt;. Remove the entry *&lt;file&gt;data/resources&lt;/file&gt;* to retain the resource database, and *&lt;file&gt;data/slotsdb&lt;/file&gt;* to retain log data.

2.  **Configure users.** In the default configuration the demokit comes with an admin user ("master") and a machine user for m2m communication ("rest"), with default passwords equal to the respective user names. Make sure to change the default passwords, either via the configuration file *config/ogema.roles*, before the first (clean) start, or dynamically at runtime via the user admin interface at
    https://&lt;OGEMA\_HOST&gt;:&lt;OGEMA\_PORT&gt;/ogema/frameworkadminindex/index.html\#/users
    There is also a programmatic admin interface, see 
    <https://ogema-source.net/apidocs/org/ogema/core/administration/AdministrationManager.html>
    For the format of the ogema.roles config file see section User Management of the [Security Technical Notes](Security_Technical_Notes).

3.  **Configure App permissions. **OGEMA builds on Java security and OSGi security to restrict the set of actions that a bundle/an app can perform. The permissions granted to a bundle can be configured either statically via the configuration file *config/ogema.policy*, or dynamically at runtime via the Security GUI interface at
    https://&lt;OGEMA\_HOST&gt;:&lt;OGEMA\_PORT&gt;/security-gui/index.html
    Every bundle installed in the system requests a set of permissions, and the actual permissions available to it are the intersection of requested and granted permissions. If a system runs only fully trusted code, it is ok to grant all permissions to all bundles, which can be accomplished by means of a single entry in ogema.policy:

    allow { (java.security.AllPermission) } "all"
    For an example with a more restricted set of permissions see the policy file of the demokit. Explanations on the different types of permissions can be found in the [Security Technical Notes](Security_Technical_Notes).

4.  **Configure web security. **Since OGEMA apps can register web pages for user interaction, some measures are taken to protect the user from malicious pages and web attacks. Some of these measures can be switched off for development purposes; for instance, the integrated Jetty web server only accepts encrypted Https connections, but unencrypted Http can be enabled via the entry  
    *org.ogema.non-secure.http.enable=true*
    in *config/ogema.properties*. So make sure this entry is NOT present in the productive configuration. On the other hand, the measures for preventing Cross-Site-Request-Forgery (CSRF) attacks must be enabled explicitly via the entry
    *org.ogema.xservletacces.enable=true*
    in *ogema.properties*. The default setting will change in a future release, so that the property will be enabled by default, but this is not yet the case. (Note to app developers: when the CSRF property is activated, a CSRF token is injected into every HTML page delivered via the OGEMA web server, and the token must be included in every servlet request from the page, otherwise it will be rejected. See section Access Control on REST interface of the [Security Technical Notes](Security_Technical_Notes)).
    The demokit also comes with a default TLS key, whose password is visible in the file config/config.xml. Make sure to change the default key, provide individual keys for individual systems, and change the default password. 

