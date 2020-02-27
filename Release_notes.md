# Release notes

# Version 2.1.2

Release 2.1.2 fixes some web-security-related issues, as well as ResourceManager bugs.

Detailed release notes are available as a list of issues on github, see <https://github.com/ogema/ogema/milestone/1?closed=1>

# Version 2.1.1

Dependencies

-   Supported version ranges updated:
    -   Guava: \[19, 24)
    -   org.json: \[20160212, 20170518)
    -   Gogo shell: \[0, 2)

API

-   Time series API, ReadOnlyTimeSeries: new methods [\#isEmpty](https://ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#isEmpty--), [\#size](https://ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#size--), [\#iterator](https://ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#iterator--), [\#getPreviousValue](https://ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getPreviousValue-long-)
-   [Resource\#getSubResource(String,Class)](https://ogema-source.net/apidocs/org/ogema/core/model/Resource.html#getSubResource-java.lang.String-java.lang.Class-) allows to restrict the resource type of optional elements (e.g. from FloatResource to TemperatureResource)

 

Tools

-   OgemaSecurityManager: new framework-extension bundle; supports OgemaFilePermissions -&gt; allows for file permissions relative to the run directory
-   REST interface: checks user authorization even in non-secure mode
-   new ChannelMapper app (generic high-level driver; enables configurable mapping from driver channels to OGEMA resources): org.ogema.drivers.channel-mapper-v2
-   hardware-manager-rpi supports x64 Linux systems
-   resource-utils: new utility methods for dealing with time series (see [ValueResourceUtils](https://ogema-source.net/apidocs/org/ogema/tools/resource/util/ValueResourceUtils.html), [MultiTimeSeriesUtils](https://ogema-source.net/apidocs/org/ogema/tools/resource/util/MultiTimeSeriesUtils.html), [TimeSeriesUtils](https://ogema-source.net/apidocs/org/ogema/tools/resource/util/TimeSeriesUtils.html))

Implementation

-   Security-related bugfixes
    -   Listener callbacks for referencing resources are executed irrespectively of whether the causing app has access to these resources
    -   Static initializers of certain implementation bundles fixed: caused SecurityExceptions on bundle refresh
-   Resource database
    -   Synchronized the database writes with ResourceManager schedule operations (the missing sync could cause corrupt schedules)
    -   Fixed a bug that caused schedule references to fail when changing the reference target
-   Cleaned up references to timers created by an application, when it stops

# Version 2.1.0

Dependencies

-   The core framework now requires Google Guava (Maven coordinates: groupId=com.google.guava, artifactId=guava, version&gt;=19.0)
-   org.json dependency updated to version 20160212 (which is now available as an OSGi bundle)
-   Jackson dependencies updated (new Maven coordinates):
    -   groupId="com.fasterxml.jackson.core" artifactId="jackson-core" version>="2.7.1"

    -   groupId="com.fasterxml.jackson.core" artifactId="jackson-annotations" version>="2.7.1"

    -   groupId="com.fasterxml.jackson.core" artifactId="jackson-databind" version>="2.7.1"

    -   groupId="com.fasterxml.jackson.module" artifactId="jackson-module-jaxb-annotations" version>="2.7.1"

-   modified dependencies:
    -   Felix UserAdmin: groupId="org.ogema.external" artifactId="org.apache.felix.useradmin" version="1.0.3"

    -   Felix UserAdmin Filestore: groupId="org.ogema.external" artifactId="org.apache.felix.useradmin.filestore" version="1.0.2"

    -   rxtx (driver dependency): groupId="org.ogema.external" artifactId="rxtx" version="&ogema-version;"

For a working run configuration see the [demokit](https://ogema-source.net/demokit.zip).

API

-   channel-manager: replaced DeviceLocator by DeviceConfiguration in several methods (API breaking change).
-   resource-management: [ResourceTransaction](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/transaction/ResourceTransaction.html) replaces old Transaction API. See [Resource Transactions](Resource_Transactions).
-   administration: access to registered pattern listeners added, similar to other registered listeners (AdminApplication\#getPatternListeners())
-   pattern access:
    -   possibility to register a pattern listener for individual patterns only. This reduces the performance overhead for pattern tracking, when you are really only interested in specific pattern instances. See [ResourcePatternAccess\#addIndividualPatternDemand()](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/ResourcePatternAccess.html#addIndividualPatternDemand-java.lang.Class-P-org.ogema.core.resourcemanager.pattern.PatternListener-org.ogema.core.resourcemanager.AccessPriority-)
    -   register a listener for changes in pattern fields (value and structure changes). All changes to a pattern instance which are performed within one transaction are reported in a single callback. See [Resource Access Advanced](../OGEMA/Advanced_Resource_Access_Resource_Patterns_) and [ResourcePatternAccess\#addPatternChangeListener()](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/ResourcePatternAccess.html#addPatternChangeListener-P-org.ogema.core.resourcemanager.pattern.PatternChangeListener-java.lang.Class-).
    -   verify matching of individual pattern instances. See [ResourcePatternAccess\#isSatisfied()](https://www.ogema-source.net/apidocs/org/ogema/core/resourcemanager/pattern/ResourcePatternAccess.html#isSatisfied-P-java.lang.Class-).
-   unit models: [ColourResource](https://www.ogema-source.net/apidocs/org/ogema/core/model/units/ColourResource.html) type added
-   UserAccount extended with methods that are related to market place access
-   ResourceList: changing a reference from a list entry to another resource is now possible, even if the new resource type is not compatible with the old one, as long as the new type is compatible with the list's element type.

Apps & drivers

-   Both modbus drivers modbus-tcp and modbus-rtu are combined in one driver. The new function codes are supported.
-   [Homematic XML-RPC driver](Homematic_XML-RPC_high_level_driver). Since the USB stick supported by the [old Homematic driver](homematic) is no longer commercially available, a new driver has been developed, which is dedicated to the Rasperry Pi Homematic module.
-    [Remote REST connector](https://www.ogema-source.net/wiki/display/OV/Remote+REST+Connector): connects to another OGEMA gateway via its REST interface. 
-   [OpenWeatherMap connector](OpenWeatherMap_connector): import weather data

Tools

-   REST interface: possibility added for ResourcePattern-like queries, see [Using the OGEMA REST Interface](Using_the_OGEMA_REST_Interface).
-   new tool app: [pattern-debugger](Pattern_debugger). Displays patterns matches and incomplete patterns, corresponding to the listeners registered by various apps (branch mainIWES; not yet in master, at the time of writing)
-   graph-generator app: possibility to show only resources of a specific type
-   slotsdb-reader accepts more than one one file argument
-   Tools for using Apache Wicket / Pax Wicket with OGEMA

Implementation

-   Fix: mutual dependencies of AdministrationImpl and DefaultPermissionManager resolved; this could lead to problems in specific start configurations
-   Improvements in heap usage of the persistence implementation
-   OgemaFilePermission applies &lt;&lt;ALL FILES&gt;&gt; to &lt;&lt;APP-STORAGE&gt;&gt;
-   ApplicationRegistry extended with ApplicationListener mechanism that reports if an application is added or removed
-   Only weak references to virtual resources are held by the framework itself, so that they get garbage collected if no application is using them any longer. For the realization of this feature, [guava](https://github.com/google/guava)has been introduced as a new framework dependency.

# Version 2.0.4

API

-   Introduced a default file storage location per app (permission must be requested by the app as usual, see [Security Technical Notes](Security_Technical_Notes), but will be granted automatically): *ApplicationManager.getDataFile(String)*
-   WebAccessManager:
    -   Register a web resource below an app-specific Url-prefix, to avoid naming conflicts: *WebAccessManager.registerWebResourcePath(String,String/Servlet)
        *
    -   Register app start page: *WebAccessManager.registerStartUrl(String)*
-   Models:

    -   ElectricityChargingStation: changes to better accommodate multiple charging points at a single charging station; **not backward compatible**

-   *AdminApplication\#start(), \#stop(), \#remove()* removed; **not backward compatible** (but the methods weren't implemented yet; use OSGi mechanisms instead)
-   ChannelManager: DeviceListener implemented  for receiving device added/removed events asynchronously

Implementation

-   Logging: configuration saved persistently (fix)
-   New app installation GUI (security-gui)
-   New REST GUI (tool for REST debugging)
-   Custom data models whose defining type is no longer available are removed
-   Application can be limited to a maximum amount of storage memory in the file system
-   Known security holes fixed
-   Default set of prohibited actions is added to the policy of new installed user apps.
-   List of hard coded prohibited actions can be overriden by the file &lt;rundir&gt;/security/forbiddens.perm
-   New security features implemented
-   Improvements related to channel communication performance
-   Performance related improvements in homematic driver

Apps & drivers

-   Basic ZWave driver
-   IEC 62056p21 driver
-   New app: schedule viewer
-   Drivers: Performance improvements, dynamic configuration of homematic devices


