# channel-mapper

 

# Introduction and description

The ChannelMapper bundle is a generic variant of a high-level driver. Since it is, however, part of the core-framework, it is going to be provided with more security rights than a high-level driver. Namely, high-level drivers are going to get the same rights as an application, because both are extraneous software.

The aim of the ChannelMapper bundle is to obviate the need for high-level drivers, or at least to replace most of them.

![](attachments/4558694/4752017.jpg){width="800"}

# ChannelMapper tasks

-   The ChannelMapper bundle should be configured by dint of an XML-file. This file contains information concerning the channels, resources and applied drivers.

-   It maps channels to resources without the need of a high-level driver.

-   Applications can access resources via the ResourceManager. This way, they can also read and write information and commands, which are relayed to the ChannelManager via the ChannelMapper afterwards.

# ChannelMapper classes

-   ChannelDescription
-   MappedElement
-   MappedResource
-   MappingConfiguration
-   PersistentConfiguration
-   [ChannelMapperImpl](http://www.openmuc.org/wiki/en/OGEMA_2.0#ChannelMapperImp)

[ChannelMapperImpl](http://www.openmuc.org/wiki/en/OGEMA_2.0#ChannelMapperImp) is the main class including the start()-method of the bundle. Therefore, the other classes used by the[ChannelMapperImpl](http://www.openmuc.org/wiki/en/OGEMA_2.0#ChannelMapperImp) class are described first.

## ChannelDescription

The ChannelDescription class contains all the information about a channel.

-   channelAddress (String)
-   deviceAddress (String)
-   driverId (String)
-   parameters (String)
-   interfaceId (String)
-   samplingPeriod (String)
-   direction (ENUM{DIRECTION\_INPUT, DIRECTION\_OUTPUT, DIRECTION\_INOUT})

## MappedElement

MappedElement holds all the data about a mapped subresource.

-   attributePath (String) (Name of the subresource)
-   channelDescription (ChannelDescription)
-   defaultValue (String)

## MappedResource

MappedResource contains all the information about a resource.

-   mappedElements (list of all mapped elements of a resource)

-   resourceType (resource type e.g. HeatRod)  IMPORTANT: IN ORDER TO USE THE DEFINED DATA MODELS, THEY HAVE TO BE IMPORTED IN THE CHANNELMAPPER POM.XML FILE!

-   resourceName (String)

Methods:

-   addMappedChannel (new MappedElement is added)

## MappingConfiguration

MappingConfiguration contains all configurations concerning all resources. However, new mapped resources can also be added to the list.

-   mappedResources (list of all mapped resources)

Method:

-   addMappedResource (new mapped resource is added to the configuration)

## PersistentConfiguration

PersistentConfiguration maintains the configuration.

-   fileName (String) (file name of the XML file)
-   mappingConfiguration

Method:

-   write (writes the current mapping configuration into the XML file)

-   read (reads the current mapping configuration in the XML file)

# ChannelMapperImpl

In this class, resources and channels that have been read from the XML file are mapped and provided to the Ogema framework. However, the configuration XML file can be modified via this class. Resources and channel events are captured and appropriately processed.

## Class attributes

These hashmaps are needed for the assignment of resources to the according channels and vice versa.

-   private static Map&lt;ChannelLocator, Resource&gt; resourceMapping
-   private static Map&lt;Resource, ChannelLocator&gt; channelMapping

ChannelAccess is needed for the communication with the ChannelManager.

-   private ChannelAccess channelAccess;

ResourceAccess and ResourceManagement are needed for the communication with the ResourceManager.

-   private ResourceAccess resourceAccess;
-   private ResourceManagement resourceManagement;

The PersistentConfiguration is needed in order to read the XML file.

-   private PersistentConfiguration configuration = null;

The MappingConfiguration provides all resources and channels read from the XML file.

-   private MappingConfiguration mappingConfiguration;

 

## Start() method

When the bundle is started, it is important that all needed drivers have been started. Otherwise, mapping resources to channels will not be possible.

### Flow chart

![](attachments/4558694/4752018.png)

 

### Code description

First, the access to the ChannelManager and ResourceManager is established.

>     channelAccess = appManager.getChannelAccess();
>     resourceAccess = appManager.getResourceAccessManager();
>     resourceManagement = appManager.getResourceManagement();

Subsequently, the configuration is read from the XML file and loaded into mappingConfiguration.

>     configuration = new PersistentConfiguration();
>     configuration.read();
>     mappingConfiguration = configuration.getMappingConfiguration();

Now, the mapped resources are read. The ChannelLocator list is needed for the registration with the ChannelListener.

>     List<MappedResource> mappedResources = mappingConfiguration.getMappedResources();
>     List<ChannelLocator> channels = new LinkedList<ChannelLocator>();
>     for (MappedResource mappedResource : mappedResources) {

Afterwards, it is checked if the resource already exists in the ResourceManager. If it does not exist, it is set up in the ResourceManager.

>     Resource resource = resourceAccess.getResource(mappedResource.getResourceName());
>     if (resource == null) {
>            try {
>                 Class<? extends Resource> resourceType;
>                 resourceType = (Class<? extends Resource>) Class.forName(mappedResource.getResourceType());
>                 resourceManagement.addResourceType(resourceType);
>                 resource = resourceManagement.createResource(mappedResource.getResourceName(), resourceType);

#### addMappedElements() method

Next, the addMappedElements() method is called. This method loads the mapped elements belonging to the resource and creates channels from the ChannelDescription object.

>     List<MappedElement> mappedElements = mappedResource.getMappedElements();
>     ChannelDescription channelDescription = null;
>     for (MappedElement mappedElemente : mappedElements) {
>          channelDescription = mappedElemente.getChannelDescription();
>          DeviceLocator deviceLocator = channelAccess.getDeviceLocator(channelDescription.getDriverId(),
>                                        channelDescription.getInterfaceId(), channelDescription.getDeviceAddress(),
>                                        channelDescription.getParameters());
>          ChannelLocator channelLocator = channelAccess.getChannelLocator(channelDescription.getChannelAddress(), deviceLocator);
>          ChannelConfiguration channelConfiguration = channelAccess.getChannelConfiguration(channelLocator);
>        
>          if (channelDescription.getSamplingPeriod().length() == 0) {
>              channelConfiguration.setSamplingPeriod(1000);
>          }else {
>              channelConfiguration.setSamplingPeriod(Long.parseLong(channelDescription.getSamplingPeriod()));
>          }

In the next step, all channels are delivered to the ChannelManager bundle and reading channels are written to the list for the ChannelListener. If the channel cannot be added, an exception is thrown. This exception activates the method timer.schedule() of the intern class Task. This method is going to map the channel again after 30 seconds. If this is failing again, the procedure is repeated every five minutes.

>      channelAccess.addChannel(channelConfiguration);
>      if (channelDescription.getDirection() == Direction.DIRECTION_INOUT || channelDescription.getDirection() == Direction.DIRECTION_INPUT) {
>            channels.add(channelLocator);
>       }

Subsequently, subresources are added to the resource. In the process, subresources divided by ".“ are read from the attributePath. Following this, writing subresources are registered with the ResourceListener.

1.  The amount of subresources of the resource is detected. Additionnally, the position of the separator is recorded.

2.  The first subresource is added. If no further subresource follows, the ResourceListener is informed in the case of a writing resource.

3.  Completion subresources are added. In the case of a writing resource, the ResourceListener is informed.

4.  Intermediary resources are added.

>     if (resource != null) {
>       int count = 0;
>       int pos[] = new int[20];
>       String atributePath = mappedElemente.getAttributePath();
>       Resource subResource = resource;
>     for (int i = 0; i < atributePath.length(); i++) {
>       if (atributePath.charAt(i) == '.') {
>       pos[count] = i;
>       count++;
>     }
>     }
>     for (int i = 0; i <= count; i++) {
>     if (i == 0) {
>      if (count == 0) {
>        subResource.addOptionalElement(atributePath.substring(0, atributePath.length()));
>        subResource = subResource.getSubResource(atributePath.substring(0,atributePath.length()));
>      if (channelDescription.getDirection() == Direction.DIRECTION_OUTPUT || channelDescription.getDirection() == Direction.DIRECTION_INOUT) {
>        subResource.addResourceListener(this, false);
>     }
>     }
>     else {
>        subResource.addOptionalElement(atributePath.substring(0, pos[0]));
>        subResource = subResource.getSubResource(atributePath.substring(0, pos[0]));
>     }
>     }
>     else if (i + 1 >= count) {
>        subResource.addOptionalElement(atributePath.substring(pos[count - 1] + 1,atributePath.length()));
>        subResource = subResource.getSubResource(atributePath.substring(pos[count - 1] + 1,atributePath.length()));
>     if (channelDescription.getDirection() == Direction.DIRECTION_OUTPUT || channelDescription.getDirection() == Direction.DIRECTION_INOUT) {
>        subResource.addResourceListener(this, false);
>     }
>     }
>     else {
>       subResource.addOptionalElement(atributePath.substring(pos[i] + 1, pos[i + 1]));
>       subResource = subResource.getSubResource(atributePath.substring(pos[i] + 1, pos[i + 1]));
>     }

Channel and subresource are recorded in the hashmaps.

>     if (channelLocator != null && subResource != null) {
>        resourceMapping.put(channelLocator, subResource);
>        channelMapping.put(subResource, channelLocator);
>     }

All reading channels are registered with the ChannelListener.

>     channelAccess.registerUpdateListener(channels, this);

 

## ChannelEvent

The ChannelListener sends the channel events to the ChannelMapper in the chosen samping period, e.g.

>     channelConfiguration.setSamplingPeriod(6000);

By default, it is 1000ms for the ChannelMapper.

The EventType and a list with SampleValueContainer objects is passed to the ChannelEvent method. A SampleValueContainer object contains both the value and the ChannelLocator of the Channel. Subsequently, the according resource for the channel is detected by means of the hashmap. At the end, the ResourceType is detected and the value is written to the resource.

## ResourceEvent

The ResourceEvent is sent by the ResourceListener, if the resource value is changed. In this case, the method resourceChange() in ChannelMapper is called and provides the resource as method parameter. Inside of the method, this resource is associated with the ResourceType and the according channel is detected via a second hashmap. Afterwards, the resource value is written to the channel.

>     try {
>          channelAccess.setChannelValue(channel, value);
>     } catch (ChannelAccessException e) {
>          e.printStackTrace();
>     }

 

# Configuration XML

By means of the XML file, the start configuration of the ChannelMapper is read. The configuration XML file is normally located in the folder of the start script, with the name "channelmapper.config“. Example:

>     <?xml version="1.0" encoding="UTF-8" standalone="yes"?>
>     <ns2:MappingConfiguration xmlns:ns2="http://ogema.org/core/channelmapper/v1">
>     <resource>
>             <mappedElement>
>                 <attributePath>power</attributePath>
>                 <channelDescription>
>                     <channelAddress>02:2b</channelAddress>
>                     <deviceAddress>p5</deviceAddress>
>                     <direction>DIRECTION_INPUT</direction>
>                     <driverId>mbus</driverId>
>                     <interfaceId>/dev/ttyUSB1</interfaceId>
>                     <parameters>2400</parameters>
>                     <samplingPeriod>1000</samplingPeriod>
>                     <scalingFactor>1.0</scalingFactor>
>                     <valueOffset>0.0</valueOffset>
>                 </channelDescription>
>             </mappedElement>
>             <resourceName>DLZ</resourceName>
>             <resourceType>org.ogema.model.hvac.SmartMeter</resourceType>
>         </resource>  
>       <resource>
>             <mappedElement>
>                 <attributePath>temp.mmxTemp</attributePath>
>                 <channelDescription>
>                     <channelAddress>INPUT_REGISTERS:120:float</channelAddress>
>                     <deviceAddress>192.168.2.129</deviceAddress>
>                     <direction>DIRECTION_INPUT</direction>
>                     <driverId>modbus-tcp</driverId>
>                     <interfaceId></interfaceId>
>                     <parameters></parameters>
>                     <samplingPeriod>1000</samplingPeriod>
>                     <scalingFactor>1.0</scalingFactor>
>                     <valueOffset>0.0</valueOffset>
>                 </channelDescription>
>             </mappedElement>
>             <mappedElement>
>                 <attributePath>swtch.stateControl</attributePath>
>                 <channelDescription>
>                     <channelAddress>COILS:512:boolean</channelAddress>
>                     <deviceAddress>192.168.2.129</deviceAddress>
>                     <direction>DIRECTION_OUTPUT</direction>
>                     <driverId>modbus-tcp</driverId>
>                     <interfaceId></interfaceId>
>                     <parameters></parameters>
>                     <samplingPeriod>1000</samplingPeriod>
>                     <scalingFactor>1.0</scalingFactor>
>                     <valueOffset>0.0</valueOffset>
>                 </channelDescription>
>             </mappedElement>
>             <resourceName>Wago</resourceName>
>             <resourceType>org.ogema.model.hvac.HeatRod</resourceType>
>         </resource>
>         <resource>
>             <mappedElement>
>                 <attributePath>power</attributePath>
>                 <channelDescription>
>                     <channelAddress>3:1.1.31.25.0.255:2</channelAddress>
>                     <deviceAddress>hdlc:/dev/ttyUSB0:16:1</deviceAddress>
>                     <direction>DIRECTION_INPUT</direction>
>                     <driverId>dlms</driverId>
>                     <interfaceId></interfaceId>
>                     <parameters>baudrate=9600;referencing=LN;usehandshake=false</parameters>
>                     <samplingPeriod>2000</samplingPeriod>
>                     <scalingFactor>-1.0</scalingFactor>
>                     <valueOffset>-99.0</valueOffset>
>                 </channelDescription>
>             </mappedElement>
>             <mappedElement>
>                 <attributePath>voltage</attributePath>
>                 <channelDescription>
>                     <channelAddress>3:1.1.32.25.0.255:2</channelAddress>
>                     <deviceAddress>hdlc:/dev/ttyUSB0:16:1</deviceAddress>
>                     <direction>DIRECTION_INPUT</direction>
>                     <driverId>dlms</driverId>
>                     <interfaceId></interfaceId>
>                     <parameters>baudrate=9600;referencing=LN;usehandshake=false</parameters>
>                     <samplingPeriod>3000</samplingPeriod>
>                     <scalingFactor>1.0</scalingFactor>
>                     <valueOffset>0.0</valueOffset>
>                 </channelDescription>
>             </mappedElement>
>             <resourceName>Kampstrup</resourceName>
>             <resourceType>org.ogema.model.hvac.SmartMeter</resourceType>
>         </resource>
>     </ns2:MappingConfiguration>

# ChannelMapper interface

## Available methods:

-   addMappedResource
-   deleteMappedResource
-   mapChannelToResource
-   unmapChannel
    -   unmapChannel(ChannelLocator channel, String resourceElementPath)
    -   unmapChannel(ChannelLocator channel)

## Control of the API in an application

### Create the ChannelMapper

First, the application has to be registered as a service with the ApplicationManager.

>     @Component(specVersion = "1.1")
>     @Service({ Application.class })
>     public class MyApp implements Application {

In order to get access to the ChannelMapper, it has to be loaded as a reference:

>     @Reference
>     ChannelMapper channelMapper;

In the POM.xml file of the bundle, following plugin has to be loaded:

>     <plugin>
>         <groupId>org.apache.felix</groupId>
>         <artifactId>maven-scr-plugin</artifactId>
>      </plugin> 

### Start() method of the application

Applications that are started at the same time as the system have to wait for the available flag of the ChannelMapper. This is done to prevent the application from using resources that have not been mapped by the ChannelMapper yet.

Example:

>     public void start(ApplicationManager appManager) {
>        logger = appManager.getLogger();
>        while (!channelMapper.getAvalibleFlag()) {
>            try {
>                 Thread.sleep(200);
>                 logger.info("Wait on ChannelMapper");
>            } catch (InterruptedException e) {
>                 // TODO Auto-generated catch block
>                 e.printStackTrace();
>            }
>        }
>
### Resource mapping

>     try {
>        channelMapper.addMappedResource(SmartMeter.class, "Kampstrup");
>     } catch (ResourceMappingException e1) {
>       // TODO Auto-generated catch block
>       e1.printStackTrace();
>     }

### Mapping a new channel

In order to map a new channel, all the information for the DeviceLocator and ChannelLocator is needed. Furthermore, the resource has to be mapped.

>     try {
>        DeviceLocator deviceLocator = channelAccess.getDeviceLocator("dlms", "", "hdlc:/dev/ttyUSB0:16:1", "");
>        ChannelLocator channel = channelAccess.getChannelLocator("3:1.1.31.25.0.255:2", deviceLocator);
>        ChannelConfiguration channelConfiguration = channelAccess.getChannelConfiguration(channel);
>        channelMapper.mapChannelToResource(channel, "Kampstrup.power", Direction.DIRECTION_INPUT);
>     } catch (ResourceMappingException e1) {
>       // TODO Auto-generated catch block
>       e1.printStackTrace();
>     }

### Unmapping a channel

>     channelMapper.unmapChannel(channelAccess.getChannelLocator("3:1.1.31.25.0.255:2", deviceLocator));

 

### Deleting a resource

>     channelMapper.deleteMappedResource("Kampstrup"); 

 

 

|                     |                |
|---------------------|----------------|
| group-Id            | org.ogema.apps |
| artifact-Id         | channel-mapper |
| latest release      | 2.0.1          |
| development version | 2.0.2-SNAPSHOT |

Part of OGEMA 2.0 Reference Implementation

 

 

 

 

 

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers): List of public applications and drivers, containing a list of low-level drivers that can be used with this generic high-level driver.

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [KomunikationsDiagramm.jpg](attachments/4558694/4752017.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [StartFunktion.png](attachments/4558694/4752018.png) (image/png)

