# List of OGEMA properties

The following paragraphs summarize the properties that are understood by the OGEMA reference implementation provided by Fraunhofer. Properties are passed to the framework on startup, using either the ogema.properties file (for so-called system properties), or the properties section of the config.xml file (for OSGi environment properties). The configuration files are located in the rundir folder *config* (see also the page describing the [Rundirectories](Rundirectories)). Alternatively, OSGi/JVM properties can be passed to the java command as "-Dorg.example.property=xxx".

Note that OGEMA does not make much use of the OSGi ConfigurationAdmin; its usage is possible, but all persistent configurations are deleted in a system clean start ( = factory reset).

Available options for the OGEMA launcher, such as clean start, offline mode, etc., are listed on the page [Rundirectories\#Startoptions](Rundirectories_2130036.html#Rundirectories-Startoptions).

#### Generic framework properties - best passed as JVM property

<table>
<colgroup>
<col width="33%" />
<col width="33%" />
<col width="33%" />
</colgroup>
<thead>
<tr class="header">
<th>Name</th>
<th>Default</th>
<th>Explanation</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>org.ogema.security</td>
<td>off</td>
<td><p>A switch to enable/disable security checks. To disable OGEMA Securtiy set this property to 'off'. Note that the property 'org.osgi.framework.security' should be set to 'osgi' if org.ogema.security is on. Example:</p>
<div class="code panel pdl" style="border-width: 1px;">
<div class="codeContent panelContent pdl">
<pre style="font-size:12px;"><code>java -jar ogema-launcher.jar -Dorg.ogema.security=on -Dorg.osgi.framework.security=osgi 
-Djava.security.policy=config/all.policy --security config/ogema.policy </code></pre>
</div>
</div></td>
</tr>
</tbody>
</table>

#### Web server settings - config.xml

<table>
<colgroup>
<col width="33%" />
<col width="33%" />
<col width="33%" />
</colgroup>
<thead>
<tr class="header">
<th>Name</th>
<th>Default</th>
<th>Explanation</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>org.osgi.service.http.enabled</td>
<td>false</td>
<td>HTTP enabled (user interface)</td>
</tr>
<tr class="even">
<td>org.osgi.service.http.port</td>
<td>8080</td>
<td>set the HTTP port for the user interface (–&gt; 80) (by default, access to the user interface via HTTP is disabled, use the HTTPS variant instead)</td>
</tr>
<tr class="odd">
<td>org.osgi.service.http.secure.enabled</td>
<td>false (recommended: true)</td>
<td>use TSL (–&gt; true)</td>
</tr>
<tr class="even">
<td>org.osgi.service.http.port.secure</td>
<td>8443</td>
<td>set the HTTPS port for the user interface (–&gt; 443) (HTTPS is required by default)</td>
</tr>
<tr class="odd">
<td>org.apache.felix.https.keystore</td>
<td>config/keystore</td>
<td>Path to keystore for TLS/HTTPS</td>
</tr>
<tr class="even">
<td>org.apache.felix.https.keystore.password</td>
<td>ogemamns</td>
<td>Keystore Password (default value for the sample keystore in the demokit)</td>
</tr>
<tr class="odd">
<td>org.apache.felix.https.keystore.key.password</td>
<td>ogemamns</td>
<td>Key Password (default value for the sample keystore in the demokit)</td>
</tr>
<tr class="even">
<td>org.ogema.webresourcemanager.allowedOrigin</td>
<td>(not set)</td>
<td><p>Allow cross-origin requests. See for instance <a href="https://www.eclipse.org/jetty/documentation/9.4.x/cross-origin-filter.html" class="uri">https://www.eclipse.org/jetty/documentation/9.4.x/cross-origin-filter.html</a>.<br />
Typical value: &quot;*&quot;.</p>
<p>Only for development, disable in productive system.<br />
Can be set as either system property or OSGi property.</p></td>
</tr>
</tbody>
</table>

See also <http://felix.apache.org/documentation/subprojects/apache-felix-http-service.html>

#### Web server / TLS security

| Name                         | Useful value | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                |
|------------------------------|--------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `jdk.tls.ephemeralDHKeySize` | 2048         | (Java system property, default is 1024) Key size for Diffie-Hellman key exchange. See <http://njbartlett.name/2016/06/07/letsencrypt-osgi.html> for more information on Jetty TLS configuration. TLS cipher suites with AES key sizes &gt;128 bit also require installation of the [Java Cryptography Extension (JCE) Unlimited Strength Jurisdiction Policy Files 8](http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html). |

 

#### Properties for persistent Data Storage - ogema.properties

<table>
<colgroup>
<col width="33%" />
<col width="33%" />
<col width="33%" />
</colgroup>
<thead>
<tr class="header">
<th>Name</th>
<th>Default</th>
<th>Explanation</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>org.ogema.persistence.debug</td>
<td>false</td>
<td>Triggers verbose debug messages of the persistent data storage module</td>
</tr>
<tr class="even">
<td>org.ogema.persistence.dbpath</td>
<td>./database</td>
<td>Location of the database relative to the <a href="Rundirectories">rundirectory</a></td>
</tr>
<tr class="odd">
<td>org.ogema.persistence.resources</td>
<td>resData</td>
<td>Prefix for the database file</td>
</tr>
<tr class="even">
<td>org.ogema.persistence.dirmap</td>
<td>resMap</td>
<td>Prefix for the database mapping files</td>
</tr>
<tr class="odd">
<td>org.ogema.persistence</td>
<td>inactive</td>
<td>Activates or deactivates persistent data storage (possible entries: &quot;active&quot;, &quot;inactive&quot;)</td>
</tr>
<tr class="even">
<td>org.ogema.timedpersistence.period</td>
<td>10000</td>
<td>Synchronization frequency of database with resource state in ms</td>
</tr>
<tr class="odd">
<td>org.ogema.persistence.compaction.start.size.garbage</td>
<td>75</td>
<td>Percentage of &quot;trash data&quot; that will trigger a database cleanup</td>
</tr>
<tr class="even">
<td>org.ogema.persistence.compaction.start.size.file</td>
<td>1024</td>
<td><p>Minimum size of database file before cleanup is performed</p></td>
</tr>
<tr class="odd">
<td>org.ogema.userdata.path</td>
<td>temp</td>
<td><p>Temporary file location (log files, osgi-storage)</p></td>
</tr>
</tbody>
</table>

#### Properties for log data - ogema.properties

| Name                                       | Default           | Explanation                                                                                                                                                                                                                                                                         |
|--------------------------------------------|-------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| org.ogema.recordeddata.slotsdb.limit\_days | unlimited         | Number of days after which log data is deleted                                                                                                                                                                                                                                      |
| org.ogema.recordeddata.slotsdb.limit\_size | unlimited         | Maximum size of log data to keep, in MB                                                                                                                                                                                                                                             |
| org.ogema.recordeddata.slotsdb.flushperiod | flush immediately | Flush period for log data in s. Setting this to a positive value, such as 10, improves the framework performance in situations where a lot of log data is produced, but implies that data for up to X seconds (here: 10s) may be lost when an unexpected framework shutdown occurs. |

#### Properties for the system clock - ogema.properties

By default, the OGEMA framework time equals the system time. It is possible, however, to enable a simulation factor, which makes apps and system services run faster (provided they obtain their time stamps from ApplicationManager.getFrameworkTime() instead of System.currentTimeMillis(), and they use the OGEMA timer instead of the generic Java timer). Furthermore, one can start the system at an arbitrary timestamp. It it also possible to completely disable simulated time.

| Name                               | Default | Explanation                                                                                                                                                                                                                                                                                    |
|------------------------------------|---------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| org.ogema.defaultclock.timestamp   | n.a.    | Set the system time on clean start to a specific value (in Unix time, i.e. ms since 1 Jan 1970). This is a debugging property for the developer. When closing down the system with "stop 0", if this property is set, then the last timestamp will be saved and recovered in an unclean start. |
| org.ogema.defaultclock.speedfactor | 1       | Set the simulation speed factor. Allowed values: positive float values.                                                                                                                                                                                                                        |
| org.ogema.defaultclock.disable     | false   | Disable the simulation clock. In principle, this has the same effect as not setting the two properties above, except that when the simulation clock is disabled, it is not possible to change the simulation speed during runtime. It is recommended to set this to true for deployed systems. |

 

 

**Selected properties for specific apps and drivers - config.xml
**

<table>
<colgroup>
<col width="25%" />
<col width="25%" />
<col width="25%" />
<col width="25%" />
</colgroup>
<thead>
<tr class="header">
<th>App / Driver</th>
<th>Name</th>
<th>Default</th>
<th>Explanation</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>Wicket GUI</td>
<td>org.ops4j.pax.web.ssl.keystore</td>
<td><strong>${user.home}/.keystore</strong></td>
<td>to the path to the keystore to be used.</td>
</tr>
<tr class="even">
<td>Wicket GUI</td>
<td>org.ops4j.pax.web.ssl.password</td>
<td> </td>
<td>to the password used for keystore integrity check. The value can be in plain text or obfuscated</td>
</tr>
<tr class="odd">
<td>Wicket GUI</td>
<td>org.ops4j.pax.web.ssl.keypassword</td>
<td> </td>
<td>to the password used for keystore.</td>
</tr>
<tr class="even">
<td>Wicket GUI</td>
<td>org.ops4j.pax.web.ssl.clientauthwanted</td>
<td>false</td>
<td><p>use ssl (–&gt; true)</p></td>
</tr>
<tr class="odd">
<td>Wicket GUI</td>
<td>org.ops4j.pax.web.session.timeout</td>
<td>0</td>
<td>The number of minutes after which an inactive session will timeout…</td>
</tr>
</tbody>
</table>

**
**

**Selected properties for specific apps and drivers - ogema.properties**

<table>
<colgroup>
<col width="25%" />
<col width="25%" />
<col width="25%" />
<col width="25%" />
</colgroup>
<thead>
<tr class="header">
<th>App / Driver</th>
<th>Name</th>
<th>Default</th>
<th>Explanation</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>Wicket GUI</td>
<td>org.ogema.webresourcemanager.RuntimeConfigurationType</td>
<td>DEPLOYMENT</td>
<td>Show debug messages in case of failures? Values: DEVELOPMENT, DEPLOYMENT</td>
</tr>
<tr class="even">
<td>Xbee driver</td>
<td>org.ogema.driver.xbee.portname</td>
<td>-</td>
<td><p>Name of the interface the ZigBee coordinator hardware is connected on.</p></td>
</tr>
<tr class="odd">
<td>Basic Switch GUI &amp; others</td>
<td>org.ogema.apps.createtestresources</td>
<td>false</td>
<td>More or less a generic development mode flag. If true, apps may create test resources for testing purposes. For instance, the basic switch gui app, which is included in the demokit, will create a Room, SingleSwitchBox, ElectricLight, and a Thermostat resource, some of which will be displayed on the app's user interface. Must be disabled in production mode.<br />
Values: true/false</td>
</tr>
<tr class="even">
<td> </td>
<td> </td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> </td>
<td> </td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> </td>
<td> </td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> </td>
<td> </td>
<td> </td>
<td> </td>
</tr>
</tbody>
</table>

**
**

 
