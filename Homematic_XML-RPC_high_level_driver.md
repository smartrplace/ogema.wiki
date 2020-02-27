# Homematic XML-RPC high level driver

# Overview

This is the page describing the Homematic XML-RPC driver for OGEMA 2.0 and newer. It has been developed specifically for the Raspberry Pi Homematic module, which in turn requires additional software to be installed on the gateway, see [Homematic XMLRPC installation instructions](Homematic_XMLRPC_installation_instructions). OGEMA Homematic driver consists of two parts. On the one hand there is the [low level driver (LL)](HomeMaticXmlRpc) that partially implements the  protocol, and communicates with the XML-RPC stack. On the other hand the high level driver provides support for a number of Homematic devices. Note that there is a separate [driver for the Homematic USB stick](homematic).

# Configuration

A configuration Resource of the type org.ogema.drivers.homematic.xmlrpc.hl.types.HmLogicInterface must be created for starting the driver. The most basic way to accomplish this would be to send a POST request to the OGEMA REST interface, or to use the REST importer app to import the following XML file:

**HomeMaticXmlRpc.xml**  Expand source

```
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<og:resource xmlns:og="http://www.ogema-source.net/REST" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
    <name>HomeMatic</name>
    <type>org.ogema.drivers.homematic.xmlrpc.hl.types.HmLogicInterface</type>
    <active>true</active>
    <resource xsi:type="og:StringResource">
        <name>clientUrl</name>
        <type>org.ogema.core.model.simple.StringResource</type>
        <active>true</active>
        <!-- URL of the remote HomeMatic service -->
        <value>http://localhost:2001</value>
    </resource>
    <resource xsi:type="og:IntegerResource">
        <name>port</name>
        <type>org.ogema.core.model.simple.IntegerResource</type>
        <active>true</active>
        <!-- Port of the driver's XML-RPC service, i.e. the OSGi HttpService port -->
        <value>8080</value>
    </resource>
    <resource xsi:type="og:StringResource">
        <name>networkInterface</name>
        <type>org.ogema.core.model.simple.StringResource</type>
        <active>true</active>
        <!-- Network interface of the driver's XML-RPC service -->
        <value>lo</value>
    </resource>
    <resource xsi:type="og:StringResource">
        <name>alias</name>
        <type>org.ogema.core.model.simple.StringResource</type>
        <active>true</active>
        <!-- Servlet alias of the driver's XML-RPC service -->
        <value>/homematic</value>
    </resource>
</og:resource>
```

adapting the values where necessary. Once started, the driver creates a few additional subresources of the new config resource, which can be used to interact with it:

-   Enable pairing mode to register new devices: set the value of the BooleanResource /HomeMatic/installationMode/stateControl  to *true* (if you are using the demokit, then currently the only graphical tool that allows to manipulate the resource tree is the [device-configurator](Device_Configurator). The idea is that dedicated apps will offer the possibility to start the pairing mode via a button, or the like.) The pairing mode will be active for 10 minutes. Follow the instructions for specific devices to pair them to the gateway. Typically, this involves pushing and holding a button on the device for several seconds. The device will then be added to the driver's device list, and a corresponding resource will be created in the *devices* list subresource.

# Debugging

See page [Homematic XML-RPC debugging](Homematic_XML-RPC_debugging)

# Supported Devices

Currently the following devices are supported and tested with the homematic driver and will be shown with their Resource- and Subresource trees.

-   [HM-ES-PMw1-Pl - Smart Plug](Homematic_XML-RPC_high_level_driver)
-   [HM-CC-RT-DN - Radiator Valve](Homematic_XML-RPC_high_level_driver)
-   [HM-CC-SCD - CO2 Detector](Homematic_XML-RPC_high_level_driver)
-   [HM-RC-4-2 - Remote Control](Homematic_XML-RPC_high_level_driver)
-   H[M-WDS-10-TH-O - Temperature and Humidity Sensor](Homematic_XML-RPC_high_level_driver)
-   [HM-WDS30-T-O - Temperature Sensor](Homematic_XML-RPC_high_level_driver)
-   [HM-SEC-WDS-2 - Water Detection Sensor](Homematic_XML-RPC_high_level_driver)
-   [HM-SEN-MDIR-SM - Motion Detector ](Homematic_XML-RPC_high_level_driver)
-   [HM-Sec-SC - Door-Window Sensor](Homematic_XML-RPC_high_level_driver)

Other Homematic devices may also work, but have not been tested yet and are not listed.

##### HM-ES-PMw1-Pl - Smart Plug

<http://www.elv.de/homematic-funk-schaltaktor-1fach-mit-leistungsmessung-zwischenstecker.html>

![](attachments/7963807/7930924.png)

 

##### HM-CC-RT-DN - Radiator Valve

<http://www.elv.de/homematic-heizkoerperthermostat-1.html>

![](attachments/7963807/7930923.png)

##### HM-CC-SCD - CO2 Sensor

<http://www.elv.de/homematic-funk-luftguete-co2-sensor.html>

![](attachments/7963807/7930922.png)

 

##### HM-RC-4-2 - Remote Control

<http://www.elv.de/homematic-funk-handsender-4-tasten.html>

![](attachments/7963807/7930921.png)

 

##### HM-WDS30-T-O and HM-WDS10-TH-O - Temperature-Humidity-Sensors

<http://www.elv.de/homematic-hm-wds30-t-o-funk-temperatursensor-aussen.html>
<http://www.elv.de/homematic-hm-wds10-th-o-funk-temperatur-luftfeuchtesensor-oth.html>

![](attachments/7963807/7930920.png)

 

##### HM-Sec-WDS-2 - Water Detector

<http://www.elv.de/homematic-funk-wassermelder.html>

![](attachments/7963807/7930919.png)

 

##### HM-Sen-MDIR-SM - Motion Sensor

<http://www.elv.de/homematic-hm-sen-mdir-aussen-bewegungsmelder-komplettbausatz.html>

![](attachments/7963807/7930918.png)

##### HM-Sec-SC & HM-Sec-SCo - Door-Window-Sensor

Resource type [DoorWindowSensor](https://ogema-source.net/apidocs/org/ogema/model/sensors/DoorWindowSensor.html) with subresource reading.

[https://www.elv.de/homematic-ir-tuer-fensterkontakt.html
](https://www.elv.de/homematic-ir-tuer-fensterkontakt.html)<https://www.elv.de/homematic-hm-sec-sc-funk-tuer-fensterkontakt-1.html>

<table>
<tbody>
<tr class="odd">
<td>group-Id</td>
<td>org.ogema.drivers</td>
</tr>
<tr class="even">
<td>artifact-Id</td>
<td>homematic-xmlrpc-hl<br />
<br />
</td>
</tr>
<tr class="odd">
<td>latest release</td>
<td>2.1.0</td>
</tr>
<tr class="even">
<td>development version</td>
<td>2.1.1-SNAPSHOT</td>
</tr>
<tr class="odd">
<td>dependencies</td>
<td>homematic-xmlrpc-ll</td>
</tr>
</tbody>
</table>

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [Motion.PNG](attachments/7963807/7930918.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [Water.PNG](attachments/7963807/7930919.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [THSensor.PNG](attachments/7963807/7930920.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [Remote.PNG](attachments/7963807/7930921.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [co2.PNG](attachments/7963807/7930922.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [Radiator.PNG](attachments/7963807/7930923.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [Power.PNG](attachments/7963807/7930924.png) (image/png)

