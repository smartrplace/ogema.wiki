# drs485de-console

This app helps to configure a connected smart meter [DRS485DE](http://www.amazon.de/digitaler-Wechselstromz%C3%A4hler-Stromz%C3%A4hler-BEGLAUBIGT-Hutschiene/dp/B00F9C3QIC/ref=sr_1_2?ie=UTF8&qid=1414587106&sr=8-2&keywords=drs485) using the [drs485de-driver](drs485de-driver). It provides a set of shell commands that can be used to add or edit configuration of such devices. The available commands could be listed on the shell console via "help" command. This application provides the following commands:

-   drs485:list -&gt; List configurations. This command can be called without argument that means all currently known configurations are listed. With the number as argument only the specified copnfiguration is shown.
-   drs485:add -&gt; Add a new configuration.
-   drs485:set -&gt; Change the value of a configuration paramter. The accessible parameters are described below.
-   drs485:remove -&gt; Remove a configuration.
-   drs485:print -&gt; Print the last read meter status.

The configuration consists of a set of entries. These are:

-   name: This name string is used as name of the ogema resource which is connected with the data channels of the device as soon as the configuration is activated by setting of the parameter 'active' to 1. As default DRS485DE\_X is used where X is the number of the configuration.
-   device: This is the modbus slave id of the device. Default value is 1. Possible Values are 1-247.
-   interval: Sampling interval in milliseconds. The default value is 1000.
-   echo
-   active: Activate the sampling with this configuration. The default value is 0, possible values are 0, 1.
-   parity: Parity of the serial connection. Default value is 'N', possible Values are N=none, E=even, O=odd, M=mark, S=space.
-   interface: Name of the interface where the bus trunk is connected on. (e.g. COM6, /dev/ttyUSB2,..)
-   stopbits: Number of stop bits. Default value is 1.
-   baud: Baud rate of the serial communication. The default value is 9600.
-   databits: Number of data bits. The default value is 8.
-   timeout: Number of milliseconds which is set in modbus protocoll as timeout. The default value 500.
-   flowcontrol: Flow control of the serial communication. The dafault value is "none", possible values are "xon/xoff out", "xon/xoff in", "rts/cts in", "rts/cts out".

 

Related Pages

------------------------------------------------------------------------

-   [drs485de-driver](drs485de-driver): The device driver controlled/configured by this application.

