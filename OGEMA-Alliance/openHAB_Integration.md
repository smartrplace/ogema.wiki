You can integrate <span
class="wikiexternallink">[openHAB](http://www.openhab.org/)</span> into
OGEMA, which allows to use openHAB bindings as OGEMA drivers (usually a
small adapter for each binding required in the openHAB driver).

Getting Started
===============

-   Get the OGEMA OpenHAB driver from git:fhg-alliance-internal
    src/apps/openhab-driver and build it.
-   Get the sample run directory from rundirs/rundir-openhab-wrapper
-   Build
    git/fhg-alliance-internal/src/apps/openhab-driver/smarthome-dependencies
    once to get missing MAVEN dependencies
-   If you want to use Philips Hue you also need the <span
    class="wikiexternallink">[jupnp
    project](https://github.com/jupnp/jupnp)</span> for OSGi. You need
    to check this out from Github and build it yourself.
-   Open the experimental GUI of the driver:<span
    class="wikiexternallink"><https://localhost:8443/org/smartrplace/drivers/openhab/index.html></span>  
    You can create a new weather data point for Berlin via (Open
    Bindings -&gt; Yahoo Wetter Binding -&gt; Create new Thing -&gt;
    Eingabe Configuration: "location=12596885", Label beliebig)  
    or check for Philips HUE devices (Power Hue Bridge in the same local
    network as OGEMA instance -&gt; Start device discovery -&gt; nach
    entsprechender Ausgabe in der Konsole muss man noch einmal den
    runden Knopf in der Mitte der Bridge drÃ¼cken)  
    The devices will appear in the resource tree below
    openHabDriver/devices.
-   The Rundir also contains a Homematic und Zwave driver in
    Snaphsot-Version including dependies - we recommend to ignore this
    for now.

Further notes
=============

-   The internal data base of openHAB in json format is placed in a
    userdata/jsondb directory within the rundir. This directory needs to
    be included into a backup (if one is made). The directory is created
    automatically when the driver is started.
-   The Maven repository for the openHAB bundles is in  
    <span
    class="wikiexternallink"><https://mvnrepository.com/artifact/org.eclipse.smarthome.config/org.eclipse.smarthome.config.xml/0.9.0.b4></span>
