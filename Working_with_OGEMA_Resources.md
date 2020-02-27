# Working with OGEMA Resources

Content

-   [Introduction to Resources](#WorkingwithOGEMAResources-IntroductiontoResources)
-   [Preparation](#WorkingwithOGEMAResources-Preparation)
    -   [Maven dependencies](#WorkingwithOGEMAResources-Mavendependencies)
    -   [OGEMA services for Resource access](#WorkingwithOGEMAResources-OGEMAservicesforResourceaccess)
    -   [Import statements](#WorkingwithOGEMAResources-Importstatements)
    -   [Permissions](#WorkingwithOGEMAResources-Permissions)
-   [Create and delete Resources](#WorkingwithOGEMAResources-CreateanddeleteResources)
-   [Activate and deactivate Resources](#WorkingwithOGEMAResources-ActivateanddeactivateResources)
-   [Access Resources](#WorkingwithOGEMAResources-AccessResources)
    -   [Direct Access](#WorkingwithOGEMAResources-DirectAccess)
    -   [Resource Demand Listeners](#WorkingwithOGEMAResources-ResourceDemandListeners)
    -   [Pattern Listeners](#WorkingwithOGEMAResources-PatternListeners)
    -   [Reading and Writing Resource values](#WorkingwithOGEMAResources-ReadingandWritingResourcevalues)
        -   [SingleValueResources](#WorkingwithOGEMAResources-SingleValueResources)
        -   [ArrayResources](#WorkingwithOGEMAResources-ArrayResources)
        -   [Schedules](#WorkingwithOGEMAResources-Schedules)
-   [Transactions](#WorkingwithOGEMAResources-Transactions)
-   [Related Pages](#WorkingwithOGEMAResources-RelatedPages)

 

 

![](attachments/7242038/7405635.png){width="300"}

 

# Introduction to Resources

------------------------------------------------------------------------

OGEMA stores all data in terms of so-called Resources, and the set of all Resources forms the nodes of a graph-like structure called the Resource tree. For a thorough introduction to the concept of OGEMA Resources, see Section 1.3 of the [Introduction document.](http://www.ogema.org/wp-content/uploads/2014/12/OGEMA_2.0_introduction_v2.0.2.pdf) From the programmer's perspective, Resources are Java objects, which in addition are stored persistently to the OGEMA database. Each Resource has a Resource Type, which corresponds to its Java class (more precisely, the type is specified as an interface), and a name. Between resources, a parent-child relationship exists, and a resource can reference another resource of a compatible type. Resources that do not posses a parent are called Toplevel Resources. Every resource has a unique location, which is determined by its chain of parents (which is unique, if we ignore references). Besides, resources can be associated a path, which is similar to the location but may include references. If the path of a Resource does not include any references, then it is equal to its location.

The following categories of Resources exist. The types printed in bold below are marker interfaces and cannot be instantiated. Only objects of their inheriting types can be created.The supertype of all Resources is called **[Resource](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html "interface in org.ogema.core.model")**, which cannot be instantiated either(tbc).

-   Complex Resource (does not exist as an interface; just an informal category comprising all container types). This is the generic case. Complex Resources do not directly contain any values, but rather serve as containers for subresources. All complex Resources inherit from one of the following prototypes:
    -   **[PhysicalElement](https://www.ogema-source.net/apidocs/org/ogema/model/prototypes/PhysicalElement.html "interface in org.ogema.model.prototypes")**. Representing a device, e.g. [Thermostat](https://www.ogema-source.net/apidocs/org/ogema/model/devices/buildingtechnology/Thermostat.html "interface in org.ogema.model.devices.buildingtechnology"), or [CombinedHeatAndPowerGenerator](https://www.ogema-source.net/apidocs/org/ogema/model/devices/generators/CombinedHeatAndPowerGenerator.html "interface in org.ogema.model.devices.generators"). Special cases of PhysicalElements are **[Sensors](https://www.ogema-source.net/apidocs/org/ogema/model/sensors/Sensor.html "interface in org.ogema.model.sensors")** and **[Actors](https://www.ogema-source.net/apidocs/org/ogema/model/actors/Actor.html "interface in org.ogema.model.actors")**, which are prototypes themselves.
    -   **[Connection](https://www.ogema-source.net/apidocs/org/ogema/model/prototypes/Connection.html "interface in org.ogema.model.prototypes")**. Representing a connection, e.g. [ElectricityConnection](https://www.ogema-source.net/apidocs/org/ogema/model/connections/ElectricityConnection.html "interface in org.ogema.model.connections"), or [ThermalConnection](https://www.ogema-source.net/apidocs/org/ogema/model/connections/ThermalConnection.html "interface in org.ogema.model.connections").
    -   **Data.** Represents a data container (with actual values residing within some subresource(s) of type ValueResource, see below), e.g. CalendarEntry or DeviceAddress.****
    -   **Configuration.** Represents configuration settings. There are no predefined Configuration types, rather this is a marker type for custom configuration resources, which should inherit from Configuration.****
-   **[ValueResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/ValueResource.html "interface in org.ogema.core.model")**; Resources containing actual values. Note that ValueResources may still possess subresources, hence they could be considered as complex Resources at the same time. There are two subcategories of ValueResources, defined by two marker interfaces:
    -   **[SingleValueResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/SingleValueResource.html "interface in org.ogema.core.model.simple")**. These Resources correspond largely, but not exactly, to the primitive Java variable types. There are [BooleanResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/BooleanResource.html), [FloatResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/FloatResource.html), [IntegerResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/IntegerResource.html "interface in org.ogema.core.model.simple"), [StringResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/StringResource.html "interface in org.ogema.core.model.simple"), [TimeResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/TimeResource.html "interface in org.ogema.core.model.simple"), (containing values of type *long*). In addition, a few [PhysicalUnitResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/PhysicalUnitResource.html "interface in org.ogema.core.model.units") exist, such as [PowerResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/PowerResource.html "interface in org.ogema.core.model.units") or[TemperatureResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/TemperatureResource.html "interface in org.ogema.core.model.units"), which extend the generic FloatResource type. The value of a SingleValueResource can be accessed by the getValue() and setValue() methods, which each of the specific types possesses.
    -   **[ArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/ArrayResource.html "interface in org.ogema.core.model.array")**. There are the following subtypes: [BooleanArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/BooleanArrayResource.html "interface in org.ogema.core.model.array"), [ByteArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/ByteArrayResource.html "interface in org.ogema.core.model.array"), [FloatArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/FloatArrayResource.html "interface in org.ogema.core.model.array"), [IntegerArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/IntegerArrayResource.html "interface in org.ogema.core.model.array"), [StringArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/OpaqueResource.html "interface in org.ogema.core.model.simple"), [TimeArrayResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/TimeArrayResource.html "interface in org.ogema.core.model.array"). The actual values can be accessed through getValues() and setValues() methods.
-   **[Schedule](https://www.ogema-source.net/apidocs/org/ogema/core/model/schedule/Schedule.html "interface in org.ogema.core.model.schedule")**. Schedules are Resources representing time series. There are two types of schedules, which differ only in the interpretation: timestamps in an [AbsoluteSchedule](https://www.ogema-source.net/apidocs/org/ogema/core/model/schedule/AbsoluteSchedule.html) represent absolute time (milliseconds since 1st Jan 1970), timestamps of a [RelativeSchedule](https://www.ogema-source.net/apidocs/org/ogema/core/model/schedule/RelativeSchedule.html) represents time differences. See also the page [Time series](Time_series).
-   **[ResourceList](https://www.ogema-source.net/apidocs/org/ogema/core/model/ResourceList.html)**. A list of resources. It takes a generic parameter that specifies the resource type of its elements. Note that a ResourceList is itself a resource, and the elements of the list are simply subresources, hence it is possible to access them via the generic Resource methods. Alternatively, access is possible via ResourceList\#getAllElements(), and entries can be added via ResourceList\#add().

You can find the available Resource types in the [Javadoc](https://www.ogema-source.net/apidocs/), packages org.ogema.core.model.\*, and org.ogema.model.\*. In addition to the predefined types, custom types can be defined for use by individual applications. Similarly to the predefined types, they must inherit from Resource or any of its subtypes. Only the interface specification has to be provided (tbc). An example for a custom resource type could be:

**Example: custom resource type**  Expand source

```
package org.ogema.model.custom

import org.ogema.core.model.simple.IntegerResource;
import org.ogema.model.actors.MultiSwitch;
import org.ogema.model.prototypes.Configuration

/**
* This is a custom configuration type for my control app
*/
public interface MySpecialConfiguration extends Configuration {
        
    /**
    * Determines some setting...
    */
     MultiSwitch setting();

    /**
    * Keys:<br>
    * 0: autonomous operation<br>
    * 1: using control algorithm 1<br> 
    * 2: using control algorithm 2
    */
    IntegerResource operatingMode();
}
```

 

# Preparation

------------------------------------------------------------------------

## Maven dependencies

We assume that you have created an empty OGEMA application. In order to be able to use OGEMA Resources, you need to reference the api- and models-dependencies in the pom.xml file of your application. They are already included in the OGEMA archetypes, so that usually there is nothing to be done. If you want to use custom Resource types defined in some other bundle, you have to add the dependency here as well.

****  Expand source

```
<dependency>
    <groupId>org.ogema.core</groupId>
    <artifactId>api</artifactId>
    <version>2.0.2</version>
</dependency>
<dependency>
    <groupId>org.ogema.core</groupId>
    <artifactId>models</artifactId>
    <version>2.0.2</version>
</dependency>
```

## OGEMA services for Resource access

Access to resources is governed by the [ResourceManagement](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceManagement.html "interface in org.ogema.core.resourcemanager") (create resources), the [ResourceAccess](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceAccess.html "interface in org.ogema.core.resourcemanager") (read and write existing resources), and the [ResourcePatternAccess](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/ResourcePatternAccess.html "interface in org.ogema.core.resourcemanager.pattern") (optional, advanced way to create and read/write resources, which simplifies the handling of resources considerably in more complex settings). Each of these OGEMA services can be obtained from the [ApplicationManager](https://www.ogema-source.net/apidocs/org/ogema/core/application/ApplicationManager.html "interface in org.ogema.core.application"), which is the single point of entry for applications to the OGEMA framework. The following expandable code block shows an example of how an OGEMA application may keep track of these objects upon start up:

****  Expand source

```
package org.ogema.example.app-skeleton

import org.apache.felix.scr.annotations.Component;
import org.apache.felix.scr.annotations.Service; 
import org.ogema.core.application.Application;
import org.ogema.core.application.ApplicationManager;
import org.ogema.core.logging.OgemaLogger;
import org.ogema.core.resourcemanager.ResourceAccess;
import org.ogema.core.resourcemanager.ResourceManagement;
import org.ogema.core.resourcemanager.pattern.ResourcePatternAccess;

@Component(specVersion = "1.2", immediate=true)
@Service(Application.class)
public class MyApplication implements Application {
    private ApplicationManager am;
    private OgemaLogger logger;
    private ResourceManagement rm;
    private ResourceAccess ra;
    private ResourcePatternAccess rpa;

    @Override
    public void start(ApplicationManager am) {
        this.am = am;
        this.logger = am.getLogger();
        this.rm = am.getResourceManagement();
        this.ra = am.getResourceAccess();
        this.rpa = am.getResourcePatternAccess();
        ...
    }

    ...
}
```

## Import statements

You will need to add the relevant import statements at the beginning of your class file for the resource types you would like to use. If you are using an IDE like Eclipse or Netbeans, the import statements are usually deduced by the IDE (cf. screenshot), and the user only has to confirm the inclusion.

```
import org.ogema.model.sensors.TemperatureSensor;
import org.ogema.core.model.units.TemperatureResource;
```

![](attachments/7242038/7405633.png)

Figure: Eclipse proposes the correct import for new Resource types when the cursor is placed on the as yet unknown type declaration.

## Permissions

In order to create, delete, read, write, or de-/activate resources, an application needs special permissions.These are explained in the [Security Technical Notes](Security_Technical_Notes), and will not be explicitly mentioned in the instructions below. Instead, we assume that all required permissions are available. For development purposes, one can start the framework with security disabled, or grant all permissions to the own application.

# Create and delete Resources

------------------------------------------------------------------------

Top-level resources are created through the method [ResourceManagement.createResource](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceManagement.html#createResource(java.lang.String,%20java.lang.Class)):

```
TemperatureSensor tempSens = rm.createResource("myTestResource",TemperatureSensor.class);
```

The first argument is a String, which specifies the resource name, which is also equal to the resource path for top-level resources. It must be unique and a valid Java variable name. The second argument is a class specifying the Resource type. If a Resource with the same name and type already exists, the method simply returns the existing Resource. If the existing Resource has an incompatible type, an Exception is thrown.

Subresources of existing Resources are not created by the ResourceManagement. If a subresource is specified in the type definition (interface) of the parent resource, it can be accessed via a Java method, and then created:

```
TemperatureResource value = tempSens.reading().create();
```

Before the [create()](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html#create()) method is called on a subresource, it is only available as a so-called Virtual Resource, and cannot be used to store any values. An alternative way to create subresources, which is not restricted to subresources specified in the type definition of the parent, is via [getSubResource()](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html#getSubResource(java.lang.String)), plus create():

```
TemperatureResource value2 = tempSens.getSubResource("reading2",TemperatureResource.class).create();
```

In order to delete a resource and all of its (non-reference) subresources, simply call its [delete()](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html#delete())method. If you think you might need to recreate the resource later on, consider deactivating it instead of deletion.

```
tempSens.delete();
```

# Activate and deactivate Resources

------------------------------------------------------------------------

OGEMA Resources can be either active or inactive; for most purposes, inactive Resources should be treated as if they were not present. Newly created OGEMA Resource are always inactive, and they should not be activated before they contain a sensible value (in case of [ValueResources](https://www.ogema-source.net/apidocs/org/ogema/core/model/ValueResource.html)), or before all relevant subresources are created (in case of complex Resources). An important convention is

 

Icon
`Active Resources must always be in a sensible state. Hence,`

-   `when you created a new ValueResource, set its value first, then activate it.`
-   `when you created a new complex Resource, create the required subresources first, then activate it.`
-   `if your application manages a ValueResource and cannot determine its correct value at a given time, for instance because of a communication failure, it should deactivate the Resource`

There are a few exceptions to this rule:

-   A resource that is only used to triggers some action may be activated before it is written for the first time, and may remain active after the action has been executed. As an example, consider the subresource *stateControl* of an [OnOffSwitch](https://ogema-source.net/apidocs/org/ogema/model/actors/OnOffSwitch.html); writing a new boolean value to this resource usually tells the hardware driver in charge to toggle the switch. When the driver creates the resource, it may activate it already, so that potential users know there is a controllable switch in the system. The actual state of the switch is kept in another subresource of the OnOffSwitch, *stateFeedback*, to which the above rule applies: when the driver cannot determine the current switch state, it should deactivate the resource
-   Schedules are another exception to this rule; if you cannot determine the appropriate value for a schedule at a given time, you can give it a Quality.BAD value (see [Schedules](Working_with_OGEMA_Resources)). No need to deactivate the full schedule.

[ResourceDemandListeners](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceDemandListener.html)(see below) will only get a resourceAvailable callback when the requested Resource is active, and its deactivation triggers a resourceUnavailable callback. A boolean parameter in the[activate()](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html#activate(boolean))and [deactivate()](https://www.ogema-source.net/apidocs/org/ogema/core/model/Resource.html#deactivate(boolean)) methods determines whether the action should be applied recursively, i.e. applied to all subresources as well.

Hence, the creation of a temperature sensor and some of its subresources could be done as follows:

```
ResourceManagement rm = ... ;  // see Preparation#OGEMA services for Resource access, above
TemperatureSensor tempSens = rm.createResource("myTestResource",TemperatureSensor.class);
TemperatureResource value = tempSens.reading().create();
value.setCelsius(21.3f); 
tempSens.activate(true);    // this will trigger resourceAvailable callbacks to any ResourceDemandListeners registered on TemperatureSensors
```

Inactive resources can be accessed just like active ones, but they do not trigger callbacks (see below). Furthermore, while it is possible to enable value logging for inactive resources, no actual log data will be registered before the resource is activated.

# Access Resources

------------------------------------------------------------------------

## Direct Access

The ResourceAccess can be used to access Resources by path:

```
TemperatureSensor ts = ra.getResource("testTempSens");
TemperatureResource value = ra.getResource("testTempSens/reading");
```

or by type:

```
List<TemperatureSensor> sensors = ra.getResources(TemperatureSensor.class);
```

Use [getToplevelResources()](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceAccess.html#getToplevelResources(java.lang.Class)) instead, to acces only toplevel Resources. Subresources can be accessed directly from the parent:

```
TemperatureResource value = ts.reading();  // OR
TemperatureResource value = ts.getSubResource("reading");  // OR
TemperatureResource value = ts.getSubResource("reading",TemperatureResource.class);
```

The first option is the canonical one for subresources available in the type definition of the parent, and it is the most convenient one, because it is supported by tab completion of the tpyical IDEs. The last option also works for resources that are not declared in the type definition of the parent (so-called "Decorators"). Direct access returns all matching resources, irrespectively of whether they are active or inactive.

## Resource Demand Listeners

If you need to get informed about new Resources of a specific type, and about disappearing ones, you should register a [ResourceDemandListener](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceDemandListener.html), using the [ResourceAccess.addResourceDemand()](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceAccess.html#addResourceDemand(java.lang.Class,%20org.ogema.core.resourcemanager.ResourceDemandListener))method. In this case, the two methods resourceAvailable() and resourceUnavailable() of the listener have to be implemented. A basic example is presented in the code box below. Resource demands only inform you about new active resources, inactive ones are ignored until they get activated.

**ResourceDemandListener: basic example**  Expand source

```
package org.ogema.example.demand-listener

import java.util.LinkedList;
import java.util.List;
import org.apache.felix.scr.annotations.Component;
import org.apache.felix.scr.annotations.Service;
import org.ogema.core.application.Application;
import org.ogema.core.application.ApplicationManager;
import org.ogema.core.logging.OgemaLogger;
import org.ogema.core.resourcemanager.ResourceAccess;
import org.ogema.core.resourcemanager.ResourceDemandListener;
import org.ogema.core.resourcemanager.ResourceManagement;
import org.ogema.model.sensors.TemperatureSensor;
 
@Component(specVersion = "1.2", immediate=true)
@Service(Application.class)
public class MyApplication implements Application {
    private ApplicationManager am;
    private ResourceAccess ra;
    private OgemaLogger logger;
    private List<TemperatureSensor> sensors;
 
    private ResourceDemandListener<TemperatureSensor> listener = new ResourceDemandListener<TemperatureSensor>() {
        @Override
        public void resourceAvailable(TemperatureSensor sensor) {
            logger.info("New temperature sensor available: " + sensor.getLocation());
            sensors.add(sensor);       
        }
        @Override
        public void resourceUnavailable(TemperatureSensor sensor) {
            logger.info("Temperature sensor unavailable: " + sensor.getLocation());
            sensors.remove(sensor);       
        } 
    };
 
    @Override
    public void start(ApplicationManager am) {
        this.am = am;
        this.logger = am.getLogger();
        this.ra = am.getResourceAccess();
        this.sensors = new LinkedList<TemperatureSensor>();
        ra.addResourceDemand(TemperatureSensor.class, listener);
    }
 
    @Override
    public void stop(AppStopReason reason) {
        ra.removeResourceDemand(TemperatureSensor.class, listener);
    }
}
```

For most realistic applications, it is not sufficient to get informed about appearance and disappearance of individual resources. For instance, if you are developing a light control application, you will be interested not only in resources of type ElectricLight, but also whether the lights you get are actually controllable. This information is indicated in a subresource ElectricLight.onOffSwitch().controllable(). The pedestrian way to handle this information would be to register a [ResourceStructureListener](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceStructureListener.html) for the controllable() resource whenever a light becomes available, so that you will be informed if the required subresource becomes available, and a [ResourceValueListener](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/ResourceValueListener.html) listener whenever the controllable() subresource becomes available, so that you will be notified of its value changes. As the example below shows, things quickly get very complex.

**Bad practice: listener escalation**  Expand source

```
    private List<ElectricLight> lights = new LinkedList<ElectricLight>();

    private ResourceDemandListener<ElectricLight> listener = new ResourceDemandListener<ElectricLight>() {
        @Override
        public void resourceAvailable(ElectricLight light) {
            logger.info("New light available: " + light.getLocation());
            light.onOffSwitch().controllable().addStructureListener(structureListener);  // register structure listener
            
        }
        @Override
        public void resourceUnavailable(ElectricLight light) {
            logger.info("Light unavailable: " + light.getLocation());
            lights.remove(light);
            light.onOffSwitch().controllable().removeStructureListener(structureListener);    
        }
        
    };
    
    private ResourceStructureListener structureListener = new ResourceStructureListener() {
        @Override
        public void resourceStructureChanged(ResourceStructureEvent event) {
            if (!(event.getSource() instanceof BooleanResource)) return;
            BooleanResource controllable = (BooleanResource) event.getSource();
            EventType type = event.getType();
            if (type == EventType.RESOURCE_DELETED || type == EventType.RESOURCE_DEACTIVATED) {
                ElectricLight light = resource.getParent().getParent();
                lights.remove(light);
                controllable.removeValueListener(valueListener);
                return;
            }
            if (type != EventType.RESOURCE_ACTIVATED) return;
            logger.info("New structure event for resource " + event.getSource().getLocation() + ": " + event.getType().toString());
            controllable.addValueListener(valueListener);  // register value listener
            valueListener.resourceChanged(controllable);  // initialize
        }
        
    };
    
    private ResourceValueListener<BooleanResource> valueListener = new ResourceValueListener<BooleanResource>() {
        @Override
        public void resourceChanged(BooleanResource resource) {
            ElectricLight light = resource.getParent().getParent(); // resource must be the controllable() subresource of a light
            boolean controllable = resource.getValue();
            logger.info("Controllable status of light " + light.getLocation() + " changed to " + controllable);
            if (controllable && !lights.contains(light)) lights.add(light);
            else if (!controllable) lights.remove(light);            
        }
        
    };
```

In order to reduce this complexity, the concept of PatternListeners has been introduced.

## Pattern Listeners

A [PatternListener](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/PatternListener.html) comprises the concepts of ResourceDemandListeners, ResourceStructureListeners and ResourceValueListeners, and thus makes them redundant for most applications:

Icon
Most OGEMA applications can avoid the use of ResourceDemandListeners, ResourceStructureListeners and ResourceValueListeners by using PatternListeners instead.

PatternListeners are registered on[ResourcePattern](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/ResourcePattern.html)s, which specify a main Resource type to listen for (like ResourceDemandListeners), plus a couple of filters based on subresources of the main type. They are explained in detail in [Advanced Resource Access (Resource Patterns)](Advanced_Resource_Access_Resource_Patterns_).

## Reading and Writing Resource values

TODO: explain AccessModes.

**Access Priorities**  Expand source

```
package org.ogema.core.resourcemanager;
/** Priority of write access */
public enum AccessPriority {
    /**
     * highest priority (reserved for communication systems providing data from device and framework)
     */
    PRIO_HIGHEST(0),
    /**
     * highest application priority: restricted to safety-related applications preventing damage to life
     */
    PRIO_LIFERELATED(1),
    /**
     * restricted to safety-related applications preventing damage to devices
     */
    PRIO_PHYSICALRELATED(2),
    /**
     * restricted to applications requesting access to devices to stabilize a larger system, the electric grid etc
     */
    PRIO_GRIDSTABILISATION(3),
    /**
     * restricted to device type and manufacturer specific application<br>
     */
    PRIO_DEVICESPECIFIC(4),
    /**
     * applications performing specific management for a group of devices<br>
     */
    PRIO_DEVICEGROUPMAN(6),
    /**
     * applications performing a generic management that shall be applied when no device-specific management is
     * available
     */
    PRIO_GENERICMANAGEMENT(8),
    /**
     * lowest priority (should be used when write access should only be given if no other applications wants to write)
     */
    PRIO_LOWEST(10);
    ...
}
```

### [SingleValueResources](https://www.ogema-source.net/apidocs/org/ogema/core/model/simple/SingleValueResource.html)

They possess a getValue() and a setValue() method. Some special types (subtypes of [PhysicalUnitResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/PhysicalUnitResource.html "interface in org.ogema.core.model.units")) have additional get and set methods for particular units. For instance, the [TemperatureResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/TemperatureResource.html "interface in org.ogema.core.model.units") type has methods `getCelsius()`, `getKelvin()``, setCelsius()`,` setKelvin`(). The ordinary getValue and setValue() methods are specified to provide and assume values in units of Kelvin in this case, so coincide with getKelvin() and setKelvin().

### [ArrayResources](https://www.ogema-source.net/apidocs/org/ogema/core/model/array/ArrayResource.html)

ArrayResources possess a getValues() and a setValues() method.

### [Schedules](https://www.ogema-source.net/apidocs/org/ogema/core/model/schedule/Schedule.html)

We have[getValues()](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getValues(long,%20long)) with parameters either start and end time, or only start time, and [getValue(long timeStamp)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getValue(long)). Time stamps are in milliseconds since January 1st, 1970.The values returned are of type [SampledValue](https://www.ogema-source.net/apidocs/org/ogema/core/channelmanager/measurements/SampledValue.html), and we need to infer which type of values to expect from the type of the parent resource, to extract the actual values. If, for instance, the parent resource is a FloatResource, then we could obtain the schedule values in a certain time interval as follows:

**Read Schedule values**

```
List<SampledValue> sampledValues = mySchedule.getValues(1429796200000L, 1429796300000L);
Map<Long,Float> values = new LinkedHashMap<Long,Float>();  // key: timestamp, value: value
for (SampledValue sv : sampledValues) {
    if (sv.getQuality() != Quality.GOOD) continue;
    values.put(sv.getTimestamp(), sv.getValue().getFloatValue());
}
```

In line 4 we filter out values of bad quality. In order to write Schedule values, we need to create a SampledValue object for each value. Here is an example:

**Write Schedule values**

```
long tInit = am.getFrameworkTime();
List<SampledValue> sampledValues = new LinkedList<SampledValue>();
for (int k=0;k<1000;k++) {
    float val = (float) Math.random();
    FloatValue fv = new FloatValue(val);
    long timestamp = tInit + k*1000L;
    SampledValue sv = new SampledValue(fv, timestamp, Quality.GOOD);
    sampledValues.add(sv);
}
mySchedule.addValues(sampledValues);
```

In the fist line, *am* is the ApplicationManager. The method [getFrameworkTime](https://www.ogema-source.net/apidocs/org/ogema/core/application/ApplicationManager.html#getFrameworkTime()) wraps the System.currentTimeMillis() method; it allows to simulate a faster elapsing of time, and hence should be used by all OGEMA applications instead of the System methods.

# Transactions

Multiple Resource operations (read and/or write) can be executed in a single atomic action, by using a so-called ResourceTransaction. This way, it is guaranteed that no other app performs any operations on the resource tree in parallel, which could lead to ill-defined states, and worse. See the page [Resource Transactions](Resource_Transactions).

# Related Pages

------------------------------------------------------------------------

-   [Advanced Resource Access (Resource Patterns)](Advanced_Resource_Access_Resource_Patterns_): access recurring Resource patterns via the pattern access
-   [Resource Transactions:](Resource_Transactions) perform multiple Resource operations in one step
-   [Using the OGEMA REST Interface](Using_the_OGEMA_REST_Interface): access the Resource tree from a remote device
-   Back to [Support Section](Support_Section)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [ImportCompletion.png](attachments/7242038/7405633.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [ResourceGraph.png](attachments/7242038/7405635.png) (image/png)

