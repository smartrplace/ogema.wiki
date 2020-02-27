# MODBUS-RTU

The MODBUS-RTU driver is registered with the driver id "modbus-rtu". In order to communicate to a modbus device via MODBUS-RTU driver a channel locator is obtained from the channel manager.

    ChannelLocator locator = channelAccess.getChannelLocator(channelAddress,
    channelAccess.getDeviceLocator(driverId, interfaceId, deviceAddress, deviceParameters));

The channel locator is uniquely specified trough the channel address and an device locator.

###### Channel Address

 

The channel address can specify a   single 16bit register access with the string "reg:&lt;hex address&gt;", e.g.: "reg:0" addresses a single register access to the register 0.

Additionally accesses to multiple 16bit registers can be specified too. This is done when the channel address string has the format "multi:&lt;no of 16bit register&gt;:&lt;first register address in hex&gt;". For example with "[multi:12:0](http://multi:12:0)" 12 16bit registers beginning at the register address 0 are specified on this channel.

###### Device Locator

The device locator is obtained by calling to getDeviceLocator with the parameter driverId, interfaceId, deviceAddress and deviceParamters.

The driverId gets the value "modbus-rtu", where the interface id is the port name or the device file name of the used serial interface. This could be set constantly to the appropriate name like "COM1" or "/dev/ttyUSB0". For more flexibility this name could be obtained from the hardware manager by via the hardware id. For more information see Hardware Manager.

The device address is simply the modbus slave address of the device. The device parameter is a string consisting of values separated by ':'.  The general format of this string is "&lt;baud rate in bps&gt;:&lt;number of data bits&gt;:&lt;parity&gt;:&lt;number of stop bits&gt;:&lt;flow control in&gt;:&lt;flow control out&gt;:&lt;echo value&gt;:&lt;receive timeout in ms&gt;". For example with the parameters "115200:8:[even:1:none:none:0:500](http://even:1:none:none:0:500)" the modbus device is configured for a serial connection with 115200 baud and 8N1, no flow control at all no echo and 500 ms receive timeout.

|                     |                           |
|---------------------|---------------------------|
| type                | low-level driver          |
| group-Id            | org.ogema.drivers         |
| artifact-Id         | modbus-driver             |
| latest release      | &lt;same as framework&gt; |
| development version | &lt;same as framework&gt; |

Contained in the OGEMA open source repository.

 

 
