# M-Bus (wired)

M-Bus is communication protocol to read out meters.

 

Table 9. Configuration Synopsis
**Configuration Synopsis**

ID

mbus

Interface Address

&lt;serialport&gt;

Device Address

&lt;mbusaddress&gt;

Parameters

\[&lt;baudrate&gt;/&lt;databits&gt;&lt;parity&gt;&lt;stopbits&gt;\]

Channel Address

&lt;dib&gt;:&lt;vib&gt;

 

**Interface Address**

Here the name of the serial port should be given that connects to the M-Bus converter. (e.g. /dev/ttyS0, /dev/ttyUSB0 on Linux)

**Device Address**

Shall be the primary or secondary M-Bus address of the meter (e.g. p1 for primary address 1, s… for a secondary address)

**Settings**

The settings consist only of the serial port settings of the syntax &lt;baudrate&gt;/&lt;databits&gt;&lt;parity&gt;&lt;stopbits&gt;. If left empty the default is used: "2400/8E1"

**Channel Address**

Shall be of the format &lt;dib&gt;:&lt;vib&gt; in a hexadecimal string format (e.g. 04:03 or 02:fd48)
