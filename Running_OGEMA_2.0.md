# Running OGEMA 2.0

# Starting OGEMA2.0

The standard way to start an OGEMA framework is to use **run directories** that contain files with all of the framework configuration (bundles to use, OSGi option, ...) and a directory structure suitable for storing runtime information (database, log messages, ...). The bundles themselves do not need to be provided, as long as they are publically-provided Maven artifacts. In Maven spirit, default locations should be used for each part of a run directory. E.g. the file containing the list of OSGi bundles to use should be config/config.xml. Different locations/filenames are possible, but then require the changes to be explicitly stated. In case of OGEMA2.0, the default run directory is found in the Git repository under *rundirs/default*.

OGEMA itself is started using the **[Step 5 - Running the OGEMA framework](https://www.ogema-source.net/wiki/display/OI/Step+5+-+Running+the+OGEMA+framework)**, which reads in all the configurations, grabs the required OSGi bundles from the local Maven repository, the Internet, or a local jar-File, and starts the framework. To do so

-   go to the run directory *(rundirs/default)*
-   start the framework with one of the provided startup scripts (start.cmd or start.sh)

The first framework start may take some time to download all dependencies. Use the switch *--verbose* or *-v* to track progress. Once all dependencies are available locally, the framework start can be accelerated with the switch *--offline* (or *-o*).

See [OGEMA User Guide](OGEMA_User_Guide) for things to do when the framework is running.

Running OGEMA with enabled security requires an additional step: Run *'start.sh --build'* once to download and copy all bundles to the rundir. This will also build a distribution zip containing the full framework with all its dependencies (ogema.zip). Now you can launch OGEMA using start\_security.sh.

 

## Configurations / Properties

The bundles to be started with the framework are listed in an xml file. Its default location relative to the rundir is *./config/config.xml*, and it can be changed by starting the launcher with the option *-config PATH*, where *PATH* is the location of the config file.

Several parameters can be configured via properties, which are read and parsed by Java, OSGi, OGEMA, or the applications that read and understand them. OSGi framework properties can be passed via the properties entry in the config.xml file and system properties by passing an additional file containing the properties to the OGEMA Launcher with the "-p" or "–properties" parameter. The common name for the file containing the properties read by the OGEMA framework is "config/ogema.properties". Refer to the [List of OGEMA properties](List_of_OGEMA_properties) for a complete list of properties understood by the OGEMA framework. See also page[Rundirectories](Rundirectories)for further configurations.

A typical launcher start command including the specification of a config and properties files looks like this

```
java -jar ../ogema-launcher/ogema-launcher-1.2.0.jar --config config/config.xml -p config/ogema.properties
```

For further information on the ogema-launcher parameters use the "–help" or the "-?" flag.

Note that the demokit launch configuration also modifies the Java classpath to export extra packages that are not available from OSGi bundles.

     

### Speeding up the Time

In case a pure simulation is run, that is if no real devices are present in the system, the framework clock can be sped up using the command

    clock -f <factor>

on the OSGi shell.

# Related Pages

------------------------------------------------------------------------

-   [Running OGEMA 1.x](https://www.ogema-source.net/wiki/display/OI/Step+5+-+Running+the+OGEMA+framework): The support page of the older OGEMA versions may contain valuable extra informations
-   [Rundirectories](Rundirectories): Explanations about the idea, organization and use of rundirectories
-   Examples: Example setups for OGEMA systems

 

## Next

------------------------------------------------------------------------

-   [OGEMA on the Raspberry-Pi](OGEMA_on_the_Raspberry-Pi) 
-   [Back to installation index](Installation_Instructions)

 
