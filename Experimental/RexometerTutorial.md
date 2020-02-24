The Rexometer driver is preinstalled on the semaBoxes. The boxes also
contain the app rexometer-viewer that can be used to configure the
driver. See Section at the end regarding this application.

Some basic information on the Rexometer driver can be found in the <span
class="wikiexternallink">[Confluence
Wiki](https://www.ogema-source.net/wiki/display/OI/Rexometer+connector)</span>.
The page contains two ogx files for resources (BuildingPropertyUnit and
RexometerConnection) that have to be set up in order to use the
Rexometer driver.

Resource Structures
===================

The RexometerSerial resource contains a list of configurations. Each
configuration needs to declare several elements in order to read data
from a Rexometer device:

-   nodeId of the Rexometer device. Usually the nodeId is printed to the
    back of your Rexometer device. Make sure you do not connect two
    devices with the same nodeId to the same Rexometer radio network.
-   vaueIndex: The index of the respective value within the data frames
    from the Rexometer. This usually has to be obtained from the
    manufacturer specification
-   dataFormat: optional) String describing the data format of the
    reading as a sequenc of DataCodes members. Without a data format,
    the RExometer values will be interpreted as a list of signed short
    values using 2 bytes each (similar to format string of arbitrary
    length containing only "h"-DataCodes.  
    The format string for the elster gas meter readings would be "hhHHI"
-   valueTransformation: (optional) Javascript expression to transform
    the value (script parameter 'value') read from the RExometer into
    the OGEMA conforming value, e.g.temperature readings in 1/10 Â°C
    into K:  
    "(value / 10) + 273.1".

The last value obtained from each channel configured in this way is
written into the value resource of each configuration. Usually this
should be a reference to the place where the value is expected. The
field rssi returns the signal strength of the respective radio
transmission.

![RexometerSerial.png](/xwiki/bin/download/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Rexometer%20Driver%20Tutorial/WebHome/RexometerSerial.png)

Rexometer Viewer App
====================

<img src="/xwiki/bin/download/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Rexometer%20Driver%20Tutorial/WebHome/RexometerViwerTile.png?width=180" width="180" alt="RexometerViwerTile.png" />

The Rexometer viewer App allows to configure the connection to Rexometer
electricity metering devices. Other devices are not yet supported and
need to be configured directly on resource level. It also creates a the
metering resources in the BuildingPropertyUnit resource and the
subresurces for electricity metering:

![Building\_Rexometer.png](/xwiki/bin/download/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Rexometer%20Driver%20Tutorial/WebHome/Building_Rexometer.png)
