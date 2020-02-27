# resource-manipulators

A collection of tools to support common otherwise tedious tasks an application may want to perform on the resource graph. Each application wanting to use these tools must instance and start the ResourceManipulator base class. This then automatically processes all configured rules (rules are stored persistently). New rules can be configured by creating, configuring and submitting a suitable configuration object, which can be requested from the base class.

The currently-implemented rules are:

-   **program enforcer**: Configures a single value containing resource such that it always keeps the value that is dictated by its program schedule (each single value containing resource has the sub-resource /program). If no suitable value can be found, the resource is set inactive.
-   **schedule sum**: Keeps a target schedule equal to the sum of a set of addend schedules.
-   **threshold**: Sets the value of a BooleanResource according to whether a FloatResource exceeds a certain value or not.

Applications can only see and modify the rules they set up themselves.

 

|                     |                           |
|---------------------|---------------------------|
| group-Id            | org.ogema.tools           |
| artifact-Id         | resource-manipulators     |
| latest release      | &lt;same as framework&gt; |
| development version | &lt;same as framework&gt; |

# Related Pages

------------------------------------------------------------------------

[Public Applications and Drivers](Public_Applications_and_Drivers)
