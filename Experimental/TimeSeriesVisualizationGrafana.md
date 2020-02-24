Introduction App FendoDb Grafana-Viz
====================================

The app <span
class="wikiexternallink">[fendodb-grafana](https://github.com/smartrplace/fendodb/tree/master/fendodb-grafana)</span>
can be used to show certain data rows with a defined period relative to
the current time cofigured via HTML links based on Grafana. The sensors
to be shown can be configured via URL parameters so that the links can
be used from any application.

Examples:

Temperatures in devices in Living Room: <span
class="wikiexternallink"><https://localhost:8443/org/smartrplace/logging/fendodb/grafana/viz/index.html?timerange=2d&properties=deviceTypeSpecific%3DTemperatureSensor&properties=roomName%3DLivingRoom#/dashboard/script/scripted_async.js></span>

Note that the tool can only show data stored in a slotsDB of type
FendoDB database. This means that resource schedules etc. cannot be
shown directly (would require to copy data to a slotsDB). In this case
the <span class="wikilink">[Timeseries Viewer
Expert](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Timeseries%20Viewer%20Expert/)</span>
should be considered as an alternative.

Setting up the link
===================

-   Links can be configured if the app is opened either with a
    configured link as given above or just by opening the base app page,
    e.g. <span
    class="wikiexternallink"><https://localhost:8443/org/smartrplace/logging/fendodb/grafana/viz/index.html></span>  
    To open the configuration select field "Configuration" (left side,
    upper page, below "Power data"). By clicking "apply" the link
    currently configured is opened by reloading the page.
-   On a server collecting data via <span
    class="wikilink">[RemoteSupervision](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Remote%20Supervision/)</span>
    the FendoDB to be used for visualization can be configured via an
    option *db* (to be tested, additional documentation/testing
    required)
-   A documentation of all parameters supported is provided on <span
    class="wikiexternallink">[Github](https://github.com/smartrplace/fendodb/blob/master/fendodb-rest/src/main/java/org/smartrplace/logging/fendodb/rest/Parameters.java)</span>.

More information / open
=======================

-   Is final element "\#/dashboard/script/scripted\_async.js" usualy is
    added automatically if not entered into the browser address field.
-   The app requires the FendoDB data to be tagged. On the gateway /
    system generating the data the tagged data can be updated via the
    OGEMA console with the command *taglogdata* . This updates tag
    information based on information from the resource tree and also
    uses name / room resouces attached to resources in the path above
    each sensor (including sensor itself) are used to build the sensor
    label.  
    If no such tag name information is found the sensor resource
    location is used as label in the FendoDb Grafana-Viz tool.  
    Information on FendoDB tagging is provided on <span
    class="wikiexternallink">[Github](https://github.com/smartrplace/fendodb/blob/master/fendodb-ogema-tagging/src/main/java/org/smartrplace/logging/fendodb/tagging/api/LogDataTaggingConstants.java)</span>.
