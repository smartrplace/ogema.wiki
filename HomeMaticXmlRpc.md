# HomeMaticXmlRpc

# Bundles

The driver consists of 2 separate bundles:

1.  **homematic-xmlrpc-ll** which is independent from OGEMA and offers event handling and basic function calls for the HomeMatic XML-RPC interface.
2.  **homematic--xmlrpc-hl** which provides OGEMA integration and is based on the generic homematic-xmlrpc-ll driver.

The released bundles are available from [Maven Central](http://central.maven.org/maven2/org/ogema/drivers/), the source code is on Github: <https://github.com/ogema/ogema/tree/public/src/drivers>.
The only additional requirement for homematic-xmlrpc is Apache Commons HTTPClient version 3 (available as org.apache.servicemix.bundles:org.apache.servicemix.bundles.commons-httpclient:3.1\_7). 

The driver supports both Homematic IP and Homematic BidCos radio. Homematic wired may work but has not been tested. 

# Prerequisites

The driver can be used in conjunction with a Homematic CCU 2 or 3, or an emulated CCU based on a Homematic Raspberry Pi radio module such as this one: <http://www.elv.de/homematic-funkmodul-fuer-raspberry-pi-bausatz.html> or this one: <https://www.elv.de/homematic-funk-modulplatine-fuer-raspberry-pi-3-rpi-rf-mod-komplettbausatz.html>. Alternatively, a USB controller is available, too (<https://www.telekom.de/zuhause/smarthome/geraete/funkstick-homematic-ip> or <https://www.elv.de/elv-homematic-ip-rf-usb-stick-hmip-rfusb-fuer-alternative-steuerungsplattformen-arr-bausatz.html>), but it only supports Homematic IP. In order to use the driver on a Raspberry Pi with the radio module or USB controller, additional software is required. Each of the following should do the job:

-   piVCCU (BidCos radio and IP radio tested): <https://github.com/alexreinert/piVCCU>
-   occu (BidCos radio tested): <https://github.com/eq-3/occu>
-   debmatic (experimental): <https://github.com/alexreinert/debmatic>
-   RaspberryMatic (a dedicated Linux distribution): <https://github.com/jens-maus/RaspberryMatic>
-   YAHM: <https://github.com/leonsio/YAHM>

We recommend piVCCU, since it is comparatively easy to install on an up-to-date Raspbian. Instructions (probably outdated) for occu are available[here](https://ogema-source.net/wiki/display/OGEMA/Homematic+XMLRPC+installation+instructions) (BidCos radio only).

Note that with the current software versions the security setting of the CCU has to be set to `relaxed `or` restricitive`.

# OGEMA Configuration

To activate the OGEMA integration add a resource of type \`[HmLogicInterface](https://github.com/ogema/ogema/blob/public/src/drivers/homematic-xmlrpc-hl/src/main/java/org/ogema/drivers/homematic/xmlrpc/hl/types/HmLogicInterface.java)\`. A separate resource (with different names) is required for HmRF and HmIP. The following two URLs need to be configured:

1.  Ther driver's servlet url: the OGEMA driver itself acts as an XMLRPC server for the HomeMatic XMLRPC service. As such it has to send a URL to the HomeMatic service that can be used to reach the OGEMA driver. There are three options:
    1.  (available with version 2.2.1) No configuration. In this case the driver will first try to detect the CCU (see below) and then try to identify the correct IP address and port for communication with the CCU. 
    2.  set the `port` and `networkInterface` resources. The driver will try to get an IPv4 address from that interface and use it to build the full URL. 
    3.  set the `baseUrl` resource to a URL containing the host and port, e.g. <http://192.168.12.1:8080>. Obivously, this will stop working when the IP address of the gateway changes.
2.  The URL of the Homematic XMLRPC service provided by the (emulated) CCU. There are two options:
    1.  (available with version 2.2.1) Configure the CCU port to use in the `clientPort` subresource (typically for use with http: 2001 for HmRF, 2010 for HmIP and 2000 for HmWired; for use with https: 42001 for HmRF, 42010 for HmIP and 42000 for HmWired) and use the CCU discovery service (UDP). If there is only one CCU in the same network then no further configuration is required. Otherwise it is possible to specify the CCU serial number in the `serialNumber` subresource. With piVCCU this can be found for instance in the file `/var/board_sgtin:`

        ```
        sudo pivccu-attach
        cat /var/board_sgtin
        exit
        ```

    2.  Specify the full URL in the subresource `clientUrl, `for instance `http://localhost:2001.`

So in the default case (CCU autodiscovery 2a. and driver network interface discovery 1a.) the following configuration is sufficient:

**HomeMatic configuration resource**

```
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<og:resource xmlns:og="http://www.ogema-source.net/REST" xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
    <name>HomeMatic</name>
    <type>org.ogema.drivers.homematic.xmlrpc.hl.types.HmLogicInterface</type>
    <active>true</active>
    <resource xsi:type="og:IntegerResource">
        <name>clientPort</name>
        <type>org.ogema.core.model.simple.IntegerResource</type>
        <active>true</active>
        <!-- Port of the XMLRPC service; tpyically 2001 or 42001 for HmRF, 2010 or 42010 for HmIP and 2000 or 42000 for HmWired -->
        <value>2001</value>
    </resource>
    <!-- optional: specify the serial number of the CCU -->
    <!--
    <resource xsi:type="og:StringResource">
        <name>serialNumber</name>
        <type>org.ogema.core.model.simple.StringResource</type>
        <active>true</active>
        <value>3014F711A061A7D5699DAD62</value>
    </resource>
    -->
</og:resource>
```

In case there is a conflict or the XMLRPC services do not use their standard ports, it is also possible to specifiy the driver's servlet alias in the` alias` subresource. The default values for the alias are

-   "/homematicip" for XMLRPC port 2010 or 42010
-   "/homematicwired" for XMLRPC port 2000 or 42000
-   "/homematic" for port 2001 or 42001
-   "/homematic" + port else

It is possible to enforce authentication on the CCU for XMLRPC requests (enabled by default). In this case, the subresources `ccuUser` and `ccuPw` have to be set.

All HomeMatic devices which are known to the remote HomeMatic service will be added to the configuration's `devices` resource list. The device resources contain sub resources of the appropriate OGEMA resource types. For the power plug for example, an \`ElecricityConnection\` with the supported sensors and an \`OnOffSwitch\` will be created.

## ~~Removing known devices (outdated)~~

~~The driver will import known devices from the Homematic rfd service on each start. Hence, in order to remove a device permanently, it is not sufficient to delete only the corresponding OGEMA resource, but the rfd device must be dealt with, too. The devices are stored in the folder /opt/hm/etc/config/rfd. To remove all devices, stop the service (sudo service rfd stop) delete (or rename) the folder, and recreate it empty. Start OGEMA, delete the resources, stop OGEMA, start rfd (sudo service rfd start) and restart OGEMA. TODO this removes the devices from OGEMA, but it seems that the driver still receives messages from the devices...~~

# Usage

## OSGi Command Line Interface

Note: The intial class space was 'hm', which is now changed to 'HomeMatic'. In some cases still the old class space may apply, to find out you can use 'help' on on the console.
The following commands are available on the OSGi console:

-   HomeMatic:tim - toggle installation mode on/off
-   HomeMatic:list - list all known HomeMatic devices
-   HomeMatic:params &lt;device&gt; - list all parameters for &lt;device&gt;
-   HomeMatic:read &lt;device&gt; - read all available parameters from &lt;device&gt;
-   HomeMatic:set &lt;device&gt; &lt;valueId&gt; &lt;value&gt; - set parameter &lt;valueId&gt; of &lt;device&gt; to &lt;value&gt;

additional, less frequently uses:

-   HomeMatic:deleteDevice
-   HomeMatic:abortDeleteDevice
-   HomeMatic:addLink
-   HomeMatic:removeLink
-   HomeMatic:getLinkInfo
-   HomeMatic:client
-   HomeMatic:getServiceMessages
-   HomeMatic:readValue
-   HomeMatic:valueUsage

These commands work independently of OGEMA and can be used for installation and getting an overview of the known devices.

See also [Homematic XML-RPC debugging](Homematic_XML-RPC_debugging).

# Next

------------------------------------------------------------------------

-   Back to [Public Applications and Drivers](Public_Applications_and_Drivers)
-   [Homematic XMLRPC installation instructions](Homematic_XMLRPC_installation_instructions)

