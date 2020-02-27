# Device Configurator

This service defines interfaces that can be implemented by low level drivers or high level drivers to provide information supporting device and network management. This is currently used by the [Homematic driver](homematic), [ZWave driver](Z-Wave)and[Zigbee driver](ZigBee). At least the ZWave driver at the moment requires some interaction via the console in addition, for adding of devices.

The device configurator service provides a web interface that lists all detected drivers and an additional entry for the resource tree. The main view looks like in the following picture.

![](attachments/6522717/6946974.jpg)

By selecting of a driver entry all available commands are listed. The picture below shows the selection of xbee-driver.

![](attachments/6522717/6946975.jpg)

Each command causes a HTTP-GET-Request to the device-configurator service. The driver id is added to the request as parameter. The device-configurator serves each  command by calling of a particular interface method that is implemented by the selected driver. The called method returns a JSON structure where the fields are freely interpreted by the driver depending on the communication system and the device specification.

The currently used request and response formats are discussed in following for the example of  xbee-driver.

## Commands

### Devices

Request: showN?llDriverId=xbee-driver

Interface method: org.ogema.driverconfig.LLDriverInterface.showNetwork(String)

Response:

    {

        "busses": [

            {

                "interfaceName": "COM9",

                "devices": [

                    {

                        "Endpoints": [

                            {

                                "Profile": "0000",

                                "Endpoint": "E8",

                                "Cluster": [

                                    "0011"

                                ]

                            }

                        ],

                        "manufacturerId": "101E",

                        "deviceName": "ZBS-122",

                        "deviceType": "XBee",

                        "ChannelAddress": "0011:XBee:ZBS-122",

                        "networkAddress": "183a",

                        "initialized": true,

                        "physicalAddress": "13a200408b16e0"

                    }

                ]

            }

        ],

        "driverId": "xbee-driver"

    }

### Channels

Request: showACC?llDriverId=xbee-driver

Interface method: org.ogema.driverconfig.LLDriverInterface.showAllCreatedChannels()

Response:

    [
        {
            "channel": "xbee-driver:COM9:0013a200408b16e0:e8:0011:XBEE:ZBS-122"
        }
    ]

### Device Scan

Request: scan?llDriverId=xbee-driver

Interface method: org.ogema.driverconfig.LLDriverInterface.scanForDevices()

Response:

    {

        "status": "Please start network joining procedure of the device."

    }

### Caching Devices

Request: cache?llDriverId=xbee-driver

Interface method: org.ogema.driverconfig.LLDriverInterface.cacheDevices()

Response:

    {

        "status": "Devices cached successfully."

    }

## Resources

The resources view is a hierarchical view of the whole OGEMA resources currently defined in system. To each entry in the resource more details can be shown by selection the entry.

Note that the resource view is not filtered after any security settings. All existing resources are provided regardless of the access rights. That's why the device-configurator service should be accessible for administrators only.

 

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<tbody>
<tr class="odd">
<td>group-Id</td>
<td>org.ogema.apps</td>
</tr>
<tr class="even">
<td>artifact-Id</td>
<td><p><strong> </strong>device-configurator</p>
<p>requires:<br />
common-services <img src="images/icons/emoticons/help_16.png" alt="(question)" class="emoticon emoticon-question" /></p></td>
</tr>
<tr class="odd">
<td>latest release</td>
<td>&lt;same as framework&gt;</td>
</tr>
<tr class="even">
<td>development version</td>
<td><p>&lt;same as framework&gt;</p></td>
</tr>
</tbody>
</table>

 

 

![](attachments/6522717/7930865.png)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [deviceConfigurator1.jpg](attachments/6522717/6946974.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [deviceConfigurator2.jpg](attachments/6522717/6946975.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [device\_configurator\_icon.png](attachments/6522717/7930865.png) (image/png)

