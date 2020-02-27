# Modbus combined

# Creating a Modbus channel

This driver offers Modbus RTU/TCP master transfers. The MODBUS-combined (RTU + TCP) driver is registered with the driver id "modbus-combined". In order to communicate to a modbus device via MODBUS combined driver a channel locator must be created, and passed to the channel manager.

```
ChannelLocator locator = new ChannelLocator(channelAddress,
new DeviceLocator(driverId, interfaceId, deviceAddress, deviceParameters));
```

     

The channel locator is uniquely specified trough the channel address and an device locator.

###### Channel Address

The ChannelAddress takes the form

```
<deviceId>:<register_type>:<register_nr>:<count>
```

where

-   deviceId:
    -   Modbus-TCP: 1-255 (ignored if the device is not a modbus-gateway)
    -   Modbus-RTU: 1-255
-   register\_type: possible values
    -   "INPUT\_REGISTERS"
    -   "HOLDING\_REGISTERS"
    -   "DISCRETE\_INPUTS"
    -   "COILS"

For instance:

```
1:HOLDING_REGISTERS:0:5  (RTU, TCP)
```

 

In this channel descriptor reading of 5 holding register beginning from register 0 is encoded. For a concrete modbus device it can map to register address range of 400001 – 400005.

###### Device Locator

The constructor of the device locator takes parameters *driverId, interfaceId, deviceAddress* and *deviceParameters*.

-   driverId: "modbus-combined"
-   interfaceId:
    -   Modbus-TCP: "" (empty string)
    -   Modbus-RTU: port name or device files name of the used serial interface. This could be set constantly to the appropriate name like "COM1" or "/dev/ttyUSB0". For more flexibility this name could be obtained from the hardware manager via the hardware id. For more information see Hardware Manager.
-   deviceAddress:
    -   Modbus-TCP: &lt;HOST&gt;:&lt;PORT&gt;
    -   Modbus-RTU: 10-based integer representation of the slave address, 1-255
-   deviceParameters:

    -   Modbus-TCP: null object
    -   Modbus-RTU:  A parameter string in the form

        ```
        baudRate:databits:parity:stopbits:flowcontrol_in:flowcontrol_out:echo
        ```

where

baudrate: baudrate numerical value

databits: number of data bits (usually 7 or 8)

parity: 'even', 'odd', 'none'

stopbits: number of stop bits (1, 1.5 or 2)

flowcontrol\_in: ‘none’, ‘xon/xoff in’ or ‚rts/cts in’

flowcontrol\_out: ‘none’, ‘xon/xoff out’ or ‚rts/cts out’

echo: 0 or 1

For instance: „11520:8:even:1.5:none:none:0“

 
The modbus driver delivers on reading of each channel an instance of org.ogema.core.channelmanager.measurements.ObjectValue that wraps an int\[\]. The int\[\] contains as much valid elements as they are encoded in the COUNT field of the address string. Each element is the value of a modbus register. Boolean values (COILS or DISCRETE\_INPUTS) are converted to 0 if the value is false or to 1 if it is true.

 
For the write channels the data to write should be put in an int\[\] and wrapped in an ObjectValue instance which is then given as parameter to the method org.ogema.core.channelmanager.ChannelAccess.setChannelValue(ChannelLocator, Value). For COILS and DISCRETE\_INPUTS the zero values in the int\[\] are interpreted as false and non-zero values as true.

Whenever the first channel to a new device is requested a new modbus connection is created by the driver to the device. The modbus connection is torn down when the last channel to the device is removed.

|                     |                           |
|---------------------|---------------------------|
| type                | low-level driver          |
| group-Id            | org.ogema.drivers         |
| artifact-Id         | modbus-combined           |
| latest release      | &lt;same as framework&gt; |
| development version | &lt;same as framework&gt; |

Contained in the OGEMA open source repository.

 

 
