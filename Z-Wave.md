# Z-Wave

This is the page describing the Z-Wave driver for OGEMA 2.0 and newer.

-   [Low Level Driver (LLD)](#Z-Wave-LowLevelDriver%28LLD%29)
-   [Device inclusion](#Z-Wave-Deviceinclusion)
-   [High Level Drivers (HLD)](#Z-Wave-HighLevelDrivers%28HLD%29)
-   [Supported Devices](#Z-Wave-SupportedDevices)
-   [Known issues](#Z-Wave-Knownissues)
-   [Related Pages](#Z-Wave-RelatedPages)

The Z-Wave driver for OGEMA consists of two parts.  The Low Level Driver (LLD) manages the network layer and provides device and channel information by implementation of the ChannelDriver interface. The High Level Driver (HLD) manages the device level handling of the communication.

# Low Level Driver (LLD)

The LLD is tested with an Z-Wave Static Controller from SIGMA DESIGNS (VID/PID 0658:0200) as network coordinator device, as well as with an Aeon stick (VID:PID: 10c4:ea60). COM Port drivers for the Z-Wave Controller from SIGMA DESIGNS can be obtained on <http://www.z-wave.me/index.php?id=14>. The interface the coordinator is connected on could be specified as the value of the system property org.ogema.driver.zwave.portname like -Dorg.ogema.driver.zwave.portname=COM9 (Windows; on Linux a typical value is /dev/ttyUSB0). Alternatively on platforms the [HardwareManger](HardwareManager) support is available for (i.e. Raspberry Pi), the driver would receive hardware added events and can detect if the coordinator is connected. In both cases a connection is established to the coordinator stick and the driver starts to setup the network environment. The device descriptor for the hardware manager can be set via the property

```
org.ogema.driver.zwave.hardware-descriptor=.:0658:0200:
```

with VendorId:ProductId (not working with Aeon stick, use portname instead).

The LLD implements the LLDriverInterface of the device-configurator service. For more details are available under  [Device Configurator](Device_Configurator).

# Device inclusion

On the console, type

```
zwave:enableInclusion /dev/ttyACM0 doorSensor
```

to enable the pairing process. Then push the device pariring button three times in a row. Adapt the interface id (here: /dev/ttyACM0) and the freely chosen device name (here: doorSensor) to your setting. Similarly, use

```
zwave:enableExclusion /dev/ttyACM0
```

to start the exclusion process. Press device button quickly three times to remove device from network.

# High Level Drivers (HLD)

The HLD is zwave-hl. Every time a new supported device is detected trough the device scan process, a new instance of the device driver class is created. As default a subset of the attributes and/or commands of the devices are mapped to channels defined as mandatory for this device and they are connected with specific resources.

# Supported Devices

The driver supports the following devices:

-   Fibaro Door/window sensor: <http://www.fibaro.com/uk/the-fibaro-system/door-window-sensor>
    It is somewhat tricky to include the sensor in a network.... TODO
    Manual, including instructions on how to reset device:<http://www.fibaro.com/files/instrukcje/eng/DoorWindowSensor%20FGK-101-107%20ENG_v21-v23.pdf>
-   (in 2.0.5) Fibaro Motion/temperature/light sensor: <http://www.fibaro.com/en/the-fibaro-system/motion-sensor>

Tested USB sticks:

-   SIGMA DESIGNS (VID/PID 0658:0200); typcial interface: /dev/ttyACM0 (Linux), not working on Windows ![(question)](images/icons/emoticons/help_16.png){.emoticon .emoticon-question}
-   Aeon (VID:PID: 10c4:ea60); typical interface: /dev/ttyUSB0 (Linux), COM14 (Windows, number varies)

# Known issues

-   only with Aeon stick: device communication fails on unclean start
-   sometimes no channels are created in the inclusion process -&gt; need to exclude device and include it again
-   ~~hardware descriptor approch does not work at all for some settings -&gt; need to use port based approach.~~ The Hardware-Manager works on Raspberry Pi only. The implementation bundle must be started before the hardware manager (use start levels).
-   Resources are not removed when a device is excluded

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [profile\_21A7.xml](attachments/7244635/7406644.xml) (text/xml)
![](images/icons/bullet_blue.gif){width="8" height="8"} [flash.png](attachments/7244635/7406645.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [select.png](attachments/7244635/7406646.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [scan.png](attachments/7244635/7406647.png) (image/png)

