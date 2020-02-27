# DLMS/COSEM

DLMS/COSEM is a international standardised protocol used mostly to communicate with smart meter devices. The DLMS/COSEM driver uses the client library developed by the jDLMS project. Currently, the DLMS/COSEM driver supports communication via HDLC and TCP/IP using Logical Name Referencing to retrieve values from the device.

**Dependencies:** rxtxcomm\_api-2.1.7.jar (optional)

 

**Configuration Synopsis**

ID

dlms

Interface Address

N.A.
Device Address

&lt;protocol&gt;:&lt;physical-connection&gt;:&lt;server-logical&gt;:&lt;client-logical&gt;

parameters

\[baudrate=&lt;baudrate&gt;\];\[UseHandshake=&lt;handshake&gt;\];\[…\]

Channel Address

&lt;class-id&gt;/&lt;reference-id&gt;/&lt;attribute-id&gt;

 

**Interface Address**

The interface address consists of all elements the driver needs to uniquely identify and address a physical smart meter and format depends on the used protocol. Refer to the following table for the format of the interface address.

 

| Protocol | Physical-Connection                                  | Example                                                                        |
|----------|------------------------------------------------------|--------------------------------------------------------------------------------|
| hdlc     | &lt;serial-port&gt;\[:&lt;server-physical-port&gt;\] | [hdlc:ttyUSB0](http://hdlcttyUSB0) or [hdlc:ttyUSB0:16](http://hdlcttyUSB0:16) |
| tcp      | &lt;server-ip&gt;\[:&lt;server-port&gt;\]            | tcp:16:192.168.200.25 or tcp:16:192.168.200.25:4059                            |

 

**Device Address**

The device address contains all data necessary to connect to a logical device of the smart meter. Both the server-logical and client-logical address are each a 16-Bit unsigned number. The server-logical address is needed to identify a logical device inside a smart meter. In most cases, there are 2 logical devices inside a smart meter with the first being a management device to get common information and data about other logical devices in this smart meter while the second logical device is the smart meter itself holding the tariff and measurement data. The management device has the address 1, the address of the second device is manufactor specific but can be read from the management device. If the phyiscal device acts as a hub for other smart meter, the number of logical devices increases accordingly. The client-logical address is often used in conjunction with a password to identify the access level of the client. For the lowest access level (Public client) the client-logical address 16 with no password is reserved by the IEC 62056-46 and IEC 62056-47 norm.

**Channel Address**

A channel address references a single attribute of a COSEM Interface Object. To uniquely identify an attribute, the class-id, reference-id and attribute-id are needed, each separated by the slash character. The class-id and attribute-id are each a 16 bit unsigned number, while the reference-id needs to be the 6 byte OBIS code as it is defined by the DLMS UA. The reference-id can be written as hexadecimal number (e.g. 0101010800FF) or as a series of six decimal numbers separated by periods (1.1.1.8.0.255).

For a list of all valid reference-ids and the corresponding COSEM Interface Class, consult the list of standardised OBIS codes administered by the DLMS UA [here](index)

**Settings**

Settings are separated by a semi-colon. The available settings are determined by the used protocol, defined as first parameter of the interface address. All possible settings with a short description and default values are listed in the following table.

| Options        | Protocol | Values       | Default | Description                                                                                                                                                                        |
|----------------|----------|--------------|---------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| PW             | all      | string       |         | Authorization password to access the smart meter device                                                                                                                            |
| SendDisconnect | all      | *true/false* | true    | Send a disconnect message at DLMS layer on disconnecting from device. Set this flag to false if the remote device is expecting the disconnect message at a lower layer (like HDLC) |
| UseHandshake   | HDLC     | *true/false* | true    | Use initial handshake to negotiate baud rate                                                                                                                                       |
| Baudrate       | HDLC     | *integer*    |         | Maximum supported baud rate (0 = no maximum). If UseHandshake = false, this value will be used to communicate with the device and *has* to be set                                  |
| ForceSingle    | all      | *true/false* | false   | Forces every attribute to be requested individually. This option has to be enabled to support Kamstrup 382 smart meter devices                                                     |

|                     |                       |
|---------------------|-----------------------|
| type                | low-level driver      |
| group-Id            | org.ogema.driver.dlms |
| artifact-Id         | dlms-driver           |
| license             | GPL                   |
| latest release      | 2.0.1                 |
| development version | 2.0.2-SNAPSHOT        |

 

 
