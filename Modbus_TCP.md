# Modbus TCP

## Modbus (TCP)

Modbus Homepage: <http://www.modbus.org>
Modbus Protocol Specifications: <http://www.modbus.org/specs.php>
Modbus Master Simulator modpoll: <http://www.modbusdriver.com/modpoll.html>

 

Table 2. Configuration Synopsis
**Configuration Synopsis**

ID

modbus-tcp

Interface Address

N.A.

Device Address

&lt;ip&gt;\[:&lt;port&gt;\]

Settings

&lt;type&gt;

Channel Address

&lt;UnitId&gt;:&lt;PrimaryTable&gt;:&lt;Address&gt;:&lt;Datatyp&gt;

 

**DeviceAddress**

**For TCP:**
The DeviceAddress is specified by an IP address and an optional port. If no port is specified, the driver uses the modbus default port 502.

 

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<thead>
<tr class="header">
<th><strong>Parameter</strong></th>
<th><strong>Description</strong></th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td><p>UnitId</p></td>
<td><p>In homogenous architecture (when just MODBUS TCP/IP is used)<br />
On TCP/IP, the MODBUS server is addressed by its IP address; therefore, the MODBUS Unit Identifier is useless. The value 255 (0xFF) has to be used.</p>
<p>In heterogeneous architecture (when using MODBUS TCP/IP and MODBUS serial or MODBUS+)<br />
This field is used for routing purpose when addressing a device on a MODBUS+ or MODBUS serial line sub-network. In that case, the â€œUnit Identifierâ€? carries the MODBUS slave address of the remote device. The MODBUS slave device addresses on serial line are assigned from 1 to 247 (decimal). Address 0 is used as broadcast address.</p>
<p>Note: Some MODBUS devices act like a bridge or a gateway and require the UnitId even if they are accessed through TCP/IP. One of those devices is the Janitza UMG. To access data from the Janitza the UnitId has to be 1.</p></td>
</tr>
<tr class="even">
<td><p>PrimaryTable</p></td>
<td><p>PrimaryTable defines the which part of the device memory should be accessed. Valid values: COILS, DISCRETE_INPUTS, INPUT_REGISTERS, HOLDING_REGISTERS</p></td>
</tr>
<tr class="odd">
<td><p>Address</p></td>
<td><p>Address of the channel/register. Decimal integer value - not hex!</p></td>
</tr>
<tr class="even">
<td><p>Datatyp</p></td>
<td><p>Valid values: BOOLEAN, SHORT, INT, FLOAT, DOUBLE, LONG, BYTEARRAY[n] (n = number of REGISTERS not BYTES, 1 Register = 2 Bytes!)</p></td>
</tr>
</tbody>
</table>

**
**

**Valid Address Parameter Combinations**

Since COILS and DISCRETE\_INPUTS are used for bit access, only the datatyp BOOLEAN makes sense in combinations with of one of these. INPUT\_REGISTERS and HOLDING\_REGISTERS are used for register access. There is also a difference between reading and writing. Only COILS and HOLDING\_REGISTERS are readable and writeable. DISCRETE\_INPUTS and INPUT\_REGISTERS are read only. The following table gives an overview of valid parameter combinations of PrimaryTable and Datatyp.

 

Table 6. Valid Address Parameters for reading a channel
|                    |             |           |         |           |            |          |                    |
|--------------------|-------------|-----------|---------|-----------|------------|----------|--------------------|
| **Primary Table**  | **BOOLEAN** | **SHORT** | **INT** | **FLOAT** | **DOUBLE** | **LONG** | **BYTEARRAY\[n\]** |
| COILS              | ok          | x         | x       | x         | x          | x        | x                  |
| DISCRETE\_INPUTS   | ok          | x         | x       | x         | x          | x        | x                  |
| INPUT\_REGISTERS   | x           | ok        | ok      | ok        | ok         | ok       | ok                 |
| HOLDING\_REGISTERS | x           | ok        | ok      | ok        | ok         | ok       | ok                 |

 

 

Table 7. Valid Address Parameters for writing a channel
|                    |             |           |         |           |            |          |                    |
|--------------------|-------------|-----------|---------|-----------|------------|----------|--------------------|
| **Primary Table**  | **BOOLEAN** | **SHORT** | **INT** | **FLOAT** | **DOUBLE** | **LONG** | **BYTEARRAY\[n\]** |
| COILS              | ok          | x         | x       | x         | x          | x        | x                  |
| DISCRETE\_INPUTS   | x           | x         | x       | x         | x          | x        | x                  |
| INPUT\_REGISTERS   | x           | x         | x       | x         | x          | x        | x                  |
| HOLDING\_REGISTERS | x           | ok        | ok      | ok        | ok         | ok       | ok                 |

 

**Examples for valid addresses:**

>     <channelAddress>255:INPUT_REGISTERS:100:SHORT</channelAddress> + <channelAddress>255:COILS:412:BOOLEAN</channelAddress>

**
**

**Examples for invalid addresses:**

>     <channelAddress>255:INPUT_REGISTERS:100:BOOLEAN</channelAddress> (BOOLEAN doesn't go with INPUT_REGISTERS) + 
>     <channelAddress>255:COILS:412:LONG</channelAddress> (LONG doesn't go with COILS)

**
**

**Function Codes** (more detailed information about how the driver works)

The driver is based on the Java Modbus Library ([jamod](http://jamod.sourceforge.net)) which provides read and write access via modbus. Following table shows which modbus function code is used to access the data of the channel.

 

Table 8. Relation between function code and channel address
|                               |                                |                   |            |                                                |
|-------------------------------|--------------------------------|-------------------|------------|------------------------------------------------|
| **jamod Method**              | **Modbus Function Code**       | **Primary Table** | **Access** | **Java Data Type**                             |
| ReadCoilsRequest              | FC 1 Read Coils                | Coils             | RW         | boolean                                        |
| ReadInputDiscretesRequest     | FC 2 Read Discrete Inputs      | Discrete Inputs   | R          | boolean                                        |
| ReadMultipleRegistersRequest  | FC 3 Read Holding Registers    | Holding Registers | RW         | short, int, double, long, float, bytearray\[\] |
| ReadInputRegistersRequest     | FC 4 Read Input Registers      | Input Registers   | R          | short, int, double, long, float, bytearray\[\] |
| WriteCoilRequest              | FC 5 Write Single Coil         | Coils             | RW         | boolean                                        |
| WriteMultipleCoilsRequest     | FC 15 Write Multiple Coils     | Coils             | RW         | boolean                                        |
| WriteMultipleRegistersRequest | FC 6 Write Single Registers    | Holding Registers | RW         | short, int, double, long, float, bytearray\[\] |
| WriteMultipleRegistersRequest | FC 16 Write Multiple Registers | Holding Registers | RW         | short, int, double, long, float, bytearray\[\] |

 

**Example**

>     <channelAddress>255:INPUT_REGISTERS:100:SHORT</channelAddress> will be accessed via function code 4.

### Building the integrated ModBus driver

The integrated ModBus driver covering high and low level and incorporates the jamod library as embedded jar in the lib directory of the Modbus driver jar. To update the jamod library you have to first built CLEAN the JAMOD driver, then just build the modbus driver.

### Modbus TCP and Wago

 

|                                                                    |                                                                                                                |
|--------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------|
| ![Note](http://www.openmuc.org/etc/asciidoc/images/icons/note.png) | Till now the driver has been tested with some modules of the Wago 750 Series with the Fieldbus-Coupler 750-342 |

 

If you want to use the Modbus TCP driver for accessing a Wago device you first need to know how the process image is build. From the process image you can derive the register addresses of your Wago modules (AO, AI, DO, DI). You find detailed information about the process image in [WAGO 750-342 Manual](http://www.wago.com/wagoweb/documentation/750/eng_manu/coupler_controller/m07500342_00000000_0en.pdf) on page 46 and 47.

 

**Example 1: Read AI 2 from first (left) 472-module (Register Address 0x0001)**

>     <channelAddress>255:INPUT_REGISTERS:1:SHORT</channelAddress>

**Example 2: Read DI 3 from first (left) 472-module (Register Address 0x0003)**

>     <channelAddress>255:DISCRETE_INPUTS:3:BOOLEAN</channelAddress>

**Example 3: Write AO 1 from first (left) 550-module (Register Address 0x0000/0x0200)**
For writing only the +0x0200 addresses should be used! Since the driver accepts only a decimal channelAddress 0x0200 must be converted to decimal. The resulting address would be:

>     <channelAddress>255:HOLDING_REGISTERS:512:SHORT</channelAddress>

**Example 4: Write DO 2 from 501-module (Register Address 0x0000/0x0201)**
For writing only the +0x0200 addresses should be used! Since the driver accepts only a decimal channelAddress 0x0201 must be converted to decimal. The resulting address would be:

>     <channelAddress>255:COILS:513:BOOLEAN</channelAddress>

**Example 5: Read back DO 2 from 501-module (Register Address 0x0201)**

>     <channelAddress>255:COILS:513:BOOLEAN</channelAddress> or <channelAddress>255:DISCRETE_INPUTS:513:BOOLEAN</channelAddress>

|                     |                             |
|---------------------|-----------------------------|
| type                | low-level driver            |
| group-Id            | org.ogema.driver.modbus-tcp |
| artifact-Id         | modbus-driver-tcp           |
| latest release      | &lt;same as framework&gt;   |
| development version | &lt;same as framework&gt;   |

Contained in the OGEMA open source repository.
