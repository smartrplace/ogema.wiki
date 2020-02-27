# IEC 62056 Driver (Part 21)

IEC 62056-21 is a protocol to read out smart meters with an optical sensor via serial interface.

 

**Configuration Synopsis**

ID

iec62056p21

Interface Address

 

Device Address

&lt;serial port&gt;

Parameters

\[-e &lt;true/false&gt; -d &lt;time in ms&gt;\]

Channel Address

&lt;dataset id&gt;

**Device Address**

Serial port the device is connected to e.g. /dev/ttyUSB0, /dev/ttyS0 (Linux)

**Parameters**

The following optional parameters can be set:

-   BaudrateChangeDelay: -d &lt;time in milliseconds&gt; (often 250 is a good value)
-   Echo handling: -e &lt;true/false&gt;

**Channel Address**

Dataset

 

**Example channelmapper.config**

```
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<ns2:MappingConfiguration xmlns:ns2="http://ogema.org/core/channelmapper/v1">
   <resource>
      <mappedElement>
         <attributePath>price</attributePath>
         <channelDescription>
            <channelAddress>1.8.0</channelAddress>
            <deviceAddress>/dev/ttyUSB0</deviceAddress>
            <direction>DIRECTION_INPUT</direction>
            <driverId>iec62056p21</driverId>
            <interfaceId></interfaceId>
            <parameters>-d 250</parameters>
            <samplingPeriod>5000</samplingPeriod>
         </channelDescription>
      </mappedElement>
   <resourceName>iec62065p21SimResource</resourceName>
   <resourceType>org.ogema.model.smartgriddata.Price</resourceType>
   </resource>
</ns2:MappingConfiguration>
```

**Sample output of the driver**

```
o.o.d.i.Iec62056p21Connection/App 'org.ogema.channelmapper.impl.ChannelMapperImpl' (1) DEBUG: - create new Iec62056p21Connection deviceAddress: /dev/ttyUSB0 Settings: -d 250
RXTX Warning:  Removing stale lock file. /var/lock/LCK..ttyUSB0
o.o.d.iec62056p21.Iec62056p21Driver/Thread-68 TRACE: - dataSet id: 1.8.0     value 000053.859     unit kWh
o.o.d.iec62056p21.Iec62056p21Driver/Thread-68 TRACE: - dataSet id: 1.8.0     value 000053.859     unit kWh
o.o.d.iec62056p21.Iec62056p21Driver/Thread-68 TRACE: - dataSet id: 1.8.0     value 000053.859     unit kWh
o.o.d.iec62056p21.Iec62056p21Driver/Thread-68 TRACE: - dataSet id: 1.8.0     value 000053.859     unit kWh
```

 

 

 
