# ZigBee

This is the page describing the ZigBee driver for OGEMA 2.0 and newer.

-   [Low Level Driver (LLD)](#ZigBee-LowLevelDriver%28LLD%29)
    -   [Prepare the coordinator hardware](#ZigBee-Preparethecoordinatorhardware)
-   [High Level Drivers (HLD)](#ZigBee-HighLevelDrivers%28HLD%29)
-   [Supported Devices](#ZigBee-SupportedDevices)
-   [Related Pages](#ZigBee-RelatedPages)

The ZigBee driver for OGEMA consists of two parts.  The Low Level Driver (LLD) manages the network layer and provides device and channel information by implementation of the ChannelDriver interface. The High Level Driver (HLD) manages the device level handling of the communication.

# Low Level Driver (LLD)

The LLD is tested only with XStick2 ZB (XU-Z11) as network coordinator device. It doesn't work with XStick1 802.15.4 (XU-A11). The interface the coordinator is connected on could be specified as the value of the system property org.ogema.driver.xbee.portname like -Dorg.ogema.driver.xbee.portname=COM9. Alternatively on platforms the [HardwareManger](HardwareManager) support is available for, the driver would receive hardware added events and can detect if the coordinator is connected. In both cases a connection is established to the coordinator stick and the driver starts to setup the network environment.

Currently the LLD supports the standard ZigBee Home Automation Profile (0x0104) and the manufacturer specific profile of Digi International (0xC105). Devices from other profiles are currently ignored by the LLD.

The LLD implements the LLDriverInterface of the device-configurator service. The LLD provides information via this interface that supports the visualization of the current state of the ZigBee network. For more details are available under  [Device Configurator](Device_Configurator).

## Prepare the coordinator hardware

In order to get the XSTICK2 ZB working with the driver some preparations are to be performed. The following steps could be performed via the configuration tool [XCTU](http://www.digi.com/support/productdetail?pid=3352&type=utilities) provided by Digi International.

If you run OGEMA with the ZigBee driver on Windows you have to install a [driver](http://ftp1.digi.com/support/driver/cdm20600.zip) that support a virtual serial interface to XSTICK.

-   Install and Start XCTU tool and scan the COM ports  ![](attachments/6520854/6946934.png)
    Select the port the XSTICK connected on. If you are not sure which port to select you can select all available ports. Use default parameters.
    When the scan is done select the recognized device and click "Add selected devices"

![](attachments/6520854/6946935.png){width="200"}

-   Be sure that the XSTICK Firmware supports the function set "ZigBee Coordinator API" in version 21A7. If thats not the case select the device and install the newest "ZigBee Coordinator API" firmware ![](attachments/6520854/6946936.png)

<!-- -->

-   Force the module to maintain its current configuration by selection of the device in the list of added devices on the left frame.
-   Now the following settings are to be made. Note that each changed entry should be written before the next change should be done.

1.  **ZS** ZigBee Stack Profile  **2**
2.  **NI** Node Identifier **Any Name (Coordinator, Raspberry Pi, MyXSTICK,…)**
3.  **EE** Encryption Enable **Enabled \[1\]**
4.  **EO** Encryption Options **2**
5.  **KY** Encryption Key **5a6967426565416c6c69616e63653039** (It’s the default HA trust center link key. Home Automation Specification Page 43.)
6.  **AP** API Enable **1**
7.  **AO** API Output Mode **3**
8.  **SP** to **AF0**

The performed changes should lead to a profile like [profile\_21A7.xml](attachments/6520854/6946937.xml) You can save the current profile of your XSTICK by selecting the menu Profile-&gt;Save Profile and check it for correct settings.

# High Level Drivers (HLD)

The HLD is organized in two parts, generic-zb and generic-xbee-zb, where generic-zb handles the devices from standard Home Automation profile and generic-xbee-zb is responsible for the Xbee based devices with the Digi profile. Both HLD's contain a device driver class each supported device. Every time a new supported device is detected trough the device scan process, a new instance of the device driver class is created. As default a subset of the attributes and/or commands of the devices are mapped to channels defined as mandatory for this device and they are connected with specific resources.

# Supported Devices

The driver supports the following devices:

[Multisensor ZBS-122](http://www.didactum-security.com/zigbee-funk-sensoren/zigbee-umwelt-sensoren/multisensor-zbs-122.html): Temperature and humidity measurement

The mandatory channels are connected with a top level resource of type org.ogema.model.devices.sensoractordevices.SensorDevice where its sensors() sub resource populated with a
org.ogema.model.sensors.TemperatureSensor and a org.ogema.model.sensors.HumiditySensor. The toplevel resource is named uniquely "ZBS122\_&lt;device mac address as hex string&gt;\_&lt;end point id as hex string&gt;".

 

[Smart Plugs ZBS-110](http://www.didactum-security.com/zigbee-funk-sensoren/zigbee-spannungsueberwachung/smart-energy-meter-zbs-110-v2.html): Remote controllable plugs and wireless power measurement

The mandatory channels are connected with a top level resource of type org.ogema.model.devices.sensoractordevices.SingleSwitchBox and the generated name "ZBS110V2\_&lt;device mac address as hex string&gt;\_&lt;end point id as hex string&gt;".

 

[Light Controller](http://www.dresden-elektronik.de/funktechnik/solutions/wireless-light-control/starterkit/?L=0&eID=dam_frontend_push&docID=1895): Remote control of lighting

The mandatory channels are connected with a top level resource of type org.ogema.model.actors.ElectricDimmer and the generated name "Light\_&lt;device mac address as hex string&gt;\_&lt;end point id as hex string&gt;".

[Develco Smart Plug](http://www.develcoshop.com/product/smartplug-with-schuko-connector-1900/): Remote controllable plugs and wireless power measurement

The mandatory channels are connected with a top level resource of type org.ogema.model.devices.sensoractordevices.SingleSwitchBox and the generated name "Unknown\_&lt;device mac address as hex string&gt;\_&lt;device mac address as hex string&gt;\_&lt;end point id as hex string&gt;". This device doesn't provide an UserDescriptor as it specified as mandatory for ZigBeeDevices. Thats why the name string couldn't be generated more meaningful.

 

Devices that are planned to be supported:

-   [Develco Multisensor](http://www.develcoshop.com/product/multisensor-pirtemplight-1890/) (Occupancy, Light, Temperature)
-   [Develco Metering Add-On](http://www.develcoshop.com/product/extern-meter-interface-ir-led-probe-1871/): Reading out different meters and making the data available wireless

 

Possible ZigBee hardware to connect to a Raspberry Pi are:

-   XBee ZB with<http://www.exp-tech.de/Shields/Raspberry-Pi-to-Arduino-Shields-Connection-Bridge.html> (the driver is not yet tested with this coordinator hardware)
-   XStick ZB: <http://de.rs-online.com/web/p/zigbee-module/7043616/>

 

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [scan.png](attachments/6520854/6946934.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [select.png](attachments/6520854/6946935.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [flash.png](attachments/6520854/6946936.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [profile\_21A7.xml](attachments/6520854/6946937.xml) (text/xml)

