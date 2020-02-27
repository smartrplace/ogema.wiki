# OGEMA MQTT Server

This app implements an MQTT Broker which connects an OGEMA gateway to any MQTT client. A MQTT client using OGEMA MQTT Server as broker can adress an OGEMA resources as an MQTT topic. It can subscribe to a topic that maps with an OGEMA value resource. If the value of the resource changes the MQTT client gets a MQTT publish event from the server. This change can be initiated by any OGEMA application or an other MQTT client. On the other hand when an OGEMA application registers a value change listener and the same resource is changed by a MQTT publish request the application gets an value chaged event.

Compared to a standard MQTT Broker the OGEMA MQTT Server considers the user access rights for each request. Each MQTT request is performed in relation to an OGEMA user account. A MQTT request that results in an access to an OGEMA resource succeeds only if the accessing user has the appropriate access rights in OGEMA framework. The access rights of a clinet trough an standard MQTT broker is not limited to specific topics. But on the contrary each client that can be authneticated by the broker has access to all topics that are reachable. The security implementation in OGEMA that provide finely detailed permission definition on the resource tree make it possible that the broker can distinguish private topics from Client A and Client B.

![](attachments/10453099/10584130.png)

The MQTT clients Client A and Client B can exchange data via MQTT requests targeting OGEMA resources in a section shared by the user accounts related to the MQTT clients.

The MQTT server provides some configuration parameters.They are listed in the following table.

<table>
<colgroup>
<col width="33%" />
<col width="33%" />
<col width="33%" />
</colgroup>
<thead>
<tr class="header">
<th>Property</th>
<th>Description</th>
<th>Default Value</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>de.iis.app.mqttserver.ssl</td>
<td>Set this to true to enable SSL connection between MQTT client and broker.</td>
<td>true</td>
</tr>
<tr class="even">
<td>de.iis.app.mqttserver.clientauth</td>
<td><p>Set this to true to enable client authorization via specific certificates. Otherwise an anonymous secure connection is created.</p>
<p>If the value of de.iis.app.mqttserver.ssl set to false this property is ignored.</p></td>
<td>true</td>
</tr>
<tr class="odd">
<td>de.iis.app.mqttserver.timeout</td>
<td>The amount of milliseconds as timeout during read operations on the server socket.</td>
<td>1000</td>
</tr>
<tr class="even">
<td>de.iis.app.mqttserver.port</td>
<td>The port number that the mqtt server listens on.</td>
<td>1883</td>
</tr>
<tr class="odd">
<td>de.iis.app.mqttserver.crl.host</td>
<td>The name or ip addres of the host serving the revocation list.</td>
<td>-</td>
</tr>
<tr class="even">
<td>de.iis.app.mqttserver.crl.user</td>
<td>User name to login on the revoction list host.</td>
<td>-</td>
</tr>
<tr class="odd">
<td>de.iis.app.mqttserver.crl.password</td>
<td>Password to use for the authorization on the revocation list host.</td>
<td>-</td>
</tr>
<tr class="even">
<td>de.iis.app.mqttserver.crl.path</td>
<td>Path of the revocation list file on the host.</td>
<td>-</td>
</tr>
<tr class="odd">
<td>de.iis.app.mqttserver.cert.path</td>
<td>File system path relative to working directory that contain the generated certificates for client authorization.</td>
<td>localRoot/</td>
</tr>
<tr class="even">
<td>de.iis.app.mqttserver.cert.url</td>
<td>The uri used for generation of keys and client certificates.</td>
<td>http://<a href="http://localhost:1880">localhost:1880</a></td>
</tr>
<tr class="odd">
<td>de.iis.app.mqttserver.cert.email</td>
<td>Email adresss used for generation of keys and client certificates.</td>
<td>-</td>
</tr>
</tbody>
</table>

Each parameter a java property is to be defined e.g. in  the launcher configuration file. When you use a rundir with the Apache Felix Launcher you should add the property definitions at the end of config.properties file like:

```
de.iis.app.mqttserver.ssl=true
de.iis.app.mqttserver.clientauth=true
de.iis.app.mqttserver.timeout=1000
de.iis.app.mqttserver.port=1883

de.iis.app.mqttserver.crl.host=ftp.iis.fraunhofer.de
de.iis.app.mqttserver.crl.user=ftpint
de.iis.app.mqttserver.crl.password=yaoN=aev7.oYeido
de.iis.app.mqttserver.crl.path=outgoing/rootCA_v17.crl

de.iis.app.mqttserver.cert.path=localRoot/
de.iis.app.mqttserver.cert.url=HTTP://localhost:1880
de.iis.app.mqttserver.cert.email=e@mail.com
```

By setting of the property de.iis.app.mqttserver.ssl to false only unsecure connection is established between the client and server. Otherwise the server client communication is encrypted. In case of encrypted connection with the property de.iis.app.mqttserver.clientauth the client authorization can be controlled.

The OGEMA MQTT Server generates key and certificate files on behalf of the data specified with the properties listed above. These files should be used by the client to configure the connection security. In the relative path localRoot/ the following files are generated:

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<thead>
<tr class="header">
<th>File name</th>
<th>Description</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>node-red-vm_OGEMAsidePriv.key</td>
<td>Private key file for the case that the MQTT client is running on the same host as OGEMA.</td>
</tr>
<tr class="even">
<td>node-red-vm_OGEMAside.pem</td>
<td>Public key certificte for the case that the MQTT client is running on the same host as OGEMA.</td>
</tr>
<tr class="odd">
<td>node-red-vm_BrowsersidePriv.key</td>
<td>Private key file for the case that the MQTT client is running on a different host as OGEMA.</td>
</tr>
<tr class="even">
<td>node-red-vm_Browserside.pem</td>
<td><p>Public key certificte for the case that the MQTT client is running on a different host as OGEMA.</p></td>
</tr>
</tbody>
</table>

# Topic Format

 

# Subscribe

# Publish

# List

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [mqtt-broker-app.png](attachments/10453099/10584130.png) (image/png)

