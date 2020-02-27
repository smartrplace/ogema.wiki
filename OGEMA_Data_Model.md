# OGEMA Data Model

The description of the OGEMA data model is contained in the OGEMA Apidoc. The most basic data models defining data points (simple resources, schedules, ...) are defined in the OGEMA api. More complex models, such as the representation of a thermostat device, are contained in the OGEMA data model.

# Model Hierarchy

The OGEMA data model relies on a inheritance mechanism. On the bottom of the hierarchy are the prototype models. Each data model ultimately derives from one of these prototypes. For example, each sensor and each actor is a physical element, resulting in both having a location that can be given to them - and that the way the location is assigned to them is identical in both cases. Approximately, the model hierarchy is organized as follows:

-   **PhysicalElement**: Anything that is a physical object or property but not a connection.
    -   Sensors: Every measurement value is modelled as a sensor (even if it is not related to a device in reality). Sensors are very specialized, with explicit sensor types existing for many different measurements (power sensors, temperature sensors, ...)
    -   Actors: All switches and setters are actors.
    -   Rooms and Buildings
    -   Complex devices:
-   **Connection**: Information about the relations between objects as well as representations of the actual physical connections' properties. All electric devices, for example, have an electricity connection in which important energy management information are stored - the current power flow, for example.
-   **Data**: Everything that is not a physical object, such as a commodity price or a calendar entry.

 

# Physical Elements

## Sensors

## Actors

## Devices

 

# Connections

![Example of a Heating System](attachments/6521330/6946835.png?effects=border-simple,blur-border,tape "Example of a Heating System"){.image-right width="340"}

Connections between physical elements can be used in two ways. In the simplest case they merely contain information about a device, but do not provide information about the relations between objects. For example, the data model provides an electricity connection for each device that typically runs on electricity. This device's sub-resource contains information about the current power flow, the rated powers and possibly some setpoints and constraints set by the energy management framework. For many cases, it is perfectly fine to leave it at this and not to provide information where the connection actually connects to.

Advanced management applications will, however, also want to make use of the relational informations between devices. In this case, the input, output and device fields of a connection should be considered to establish the relation structure - and the circuit model may come into play. The image on the right hand side shows a simplified example of how a relation structure modelled by connections could look like in case of a heating system. A thermal connection between the heating circuit and the outside exists that is operated on by a heat pump. The heating circuit is connected to radiators, and the thermal connection between the heating circuit and the radiators is controlled by thermostats. Further relevant connections that could be conceived, like the thermal connection from the radiators to the rooms they are in and thermal connections between the rooms, are omitted in the picture for the sake of simplicity.

When using connections to provide relation structures, some conventions should be considered:

-   Devices influencing the properties of a connections are the device.
-   The direction of input-&gt;output should be chosen as sensibly as possible
    -   Electric devices containing an electricity connection in their data model should be the output of the connection. This ensures that the signs of powers are those that an energy management application would expect.
    -   Thermal connections should reflect the typical power flow, where possible (in case of a thermal bridge between rooms that is not possible, but usually irrelevant for energy management applications, anyhow). Hence, the image on the right connects outside-&gt;circuit-&gt;radiator (and would connect room-&gt;outside). This is merely a weak sign convention, of course. The heat pump may well be capable of cooling mode, in which case a cooling heat pump would provide negative powers on the thermal connection shown here.

 

 

 

# Related Pages

------------------------------------------------------------------------

-   [OGEMA Apidocs](https://www.ogema-source.net/wiki/www.ogema-source.net/apidocs): Online documentation of the OGEMA API and the OGEMA data model.

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [Circuits.png](attachments/6521330/6946835.png) (image/png)

