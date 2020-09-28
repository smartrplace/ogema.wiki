In the tutorial you have learnt how to develop an OGEMA application and
<span class="wikilink">[how to test it with
simulation](/OGEMA-Simulation/)</span>.
When you have an OGEMA gateway in operation you can also setup a
simulation that contains all the resources of your real OGEMA gateway
and most of the applications.

Basic Steps
===========

You should receive a Rundir Extension Package from the provider of your
gateway containing the required files to extend the stdRundir of the
OGEMA development kit to the required simulated environment. Then you
should get a backup of the resources on you real OGEMA gateway:

-   Build the development Rundir with the extension package:
    -   Copy the stdRundir from your Eclipse into the file system of
        your PC. Rename the directory to rundir\_sema\_dev. Delete the
        config folder and all .launch files from the top-level folder.
    -   Extract the extension package and copy the content into the
        directory rundir\_sema\_dev. Accept to integrate folders and to
        overwrite files
    -   Import the new rundir into Eclipse:
        File-&gt;Import-&gt;General-&gt;Existing Projects into
        Workspace-&gt;Next. Keep "Select root directory" selected and
        browse the folder rundir\_sema\_dev in your file system, import
        this.
-   Log into your OGEMA gateway and open the application <span
    class="wikiexternallink">[Resource Backup and
    Cleaner](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/#HManagingyourdevelopmentenvironment)</span>:
    Download the full backup by using the button "Backup &
    Download".Extract the resulting zip file and put the files into the
    replay-on-clean directory of your development rundir (do not include
    any subdirectories that may occur in the zip file). Remove/overwrite
    any files that were in the replay-on-clean directory before.
-   Note: In the config/ogema.properties file of the Rundir Extension Package the following properties should be set to automatically start a simulation of the devices for which the DeviceHandlerProvider defines a simulation, set
    ```
	org.ogema.devicefinder.api.simulateRemoteGateway=true    
    ```
    If you use this do NOT set org.ogema.sim.simulateRemoteGateway = true anymore! If the old configuration was set before you should delete the resource *OGEMASimulationConfiguration* once and restart to delete the configurations created via the old configuration.
    <br><br>
    Old version: To start a simulation of your Homematic thermostats, TH-sensors and window sensors set:  
    ```
    org.ogema.sim.simulateRemoteGateway = true  
    #set delay for supporting apps to let simulation start up (in ms), zero or negative means "wait for replay-on-clean"  
    org.ogema.sim.simulationdelay = -2000  
	```
    If you want to start without the clean option later on you may want to remove the simulateRemoteGateway property. We recommend to wait until the console does not present more start-up messages for some seconds before you go on as setting up all the simulated resources is only done after the delay. If you set up the delay too short the creation procedure may not find everything required.
-   You can now add your own application to the config.xml file and
    start the rundir as described in the tutorial for the stdRundir.
-   When your app works as desired in yout development environment,
    upload it to your OGEMA gateway as described <span
    class="wikilink">[here](/xwiki/bin/view/Tutorial%20Collection/Developing%20for%20the%20Smartrplace%20Box/)</span>
    and test it on the real OGEMA gateway.

Further relevant properties
===========================

-   org.ogema.defaultclock.timestamp: Start the framework time at a
    certain time stamp, e.g.  
    *org.ogema.defaultclock.timestamp = 1475013600000*  
    lets the framework start at Wednesday, 28.09.2016 00:00:00 CET
    including DST
-   *org.smartrplace.remotesupervision.blocktransmission=true* prevents
    your local development rundir from sending test data to the central
    data server
-   *org.ogema.sim.setRemoteSupervisionId=true* can set the gatewayId to
    a testing id. This usually does not work if you have an existing
    RemoteSupervisionList in your backup.
-   If you want to use logged data from a Linux-based gateway on a
    windows machine by copying the slotsdb directory you should set  
    *org.ogema.recordeddata.slotsdb.use252F=true  
    *Do not forget to remove* data/slotsdb *from the deleteList in your
    config/config.xml when you read in slotsdb data with a clean start.
-   *\#Number of replays to be performed to make sure that resource
    references can be resolved. Default value is 1.*  
    *org.ogema.resadmin.replaynum = 1  
    *Note that setting this to 2 may be required if you have resources
    references in your replay-on-clean ogx/ogj data that requires
    setting up the top-level resources first, then setting references.

Setting up applications to start-up properly with replay-on-clean and security
==============================================================================

-   If you start your rundir with the resources in ogx / ogj files you
    should make sure that applications that use the resources generated
    from these files only start when creation of the resources has
    finished. The process has been documented in <span
    class="wikilink">[Managing your development
    environment](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>.
    Start-up process with security may be quite lengthy even on the
    development system. Reading a set of approx. 7000 resources via
    replay-on-clean took about 40 seconds on a i7 system. So consider
    not to read in ogx/ogj files that create a lot of resources
    (creating large schedules usually is not a big problem)
-   Usually waiting a fixed amount of time in the start-up of
    applications to start only when replay-on-clean is finished usually
    is not a good idea here as this process may take a lot of time. For
    this reason the ResAdmin app uses a BundleActivator which means that
    its start-level setting is evaluated in its config/config.xml file.
    The standard config.xml-signature for the ResAdmin app is:  
    *&lt;bundle dir="bin/tools" groupId="de.iwes.widgets"
    artifactId="datalog-resadmin-v2" version="&widgets-version;"
    startLevel="15" /&gt;*  
    This means all bundles with a startLevel lower than 15 are started
    before the app, all bundles with a startLevel higher than 15 are
    started after finishing of its start method. Start of bundles
    without startLevel declaration and bundles with the same start Level
    is not controlled or predicatable via this mechanism. We recommend
    that a typical appstore App should declare a start level of 30 and
    add the startLevel information to standard config.xml-signatures,
    e.g. in the Appstore.
-   Note that startLevel declarations arte relevant only relative to
    bundles using a BundleActivator. So App A, e.g. declares a
    startLevel of 20 and App B declares a startLevel of 30 and both do
    not use a BundleActivator you cannot say which one of the two will
    be started first, but declared dependencies is taken care of. For
    this reason you usually should NOT use BundleActivators in other
    bundles as this may interfere with dependency declarations.
-   A method than can be used if startLevel declarations are not
    available or cannot be used for some reaons is described below. It
    should not be used otherwise as it requires adaption of the relevant
    app source code and this is deprecated now. The mehtod uses the
    standard setting recommended in the Section above for
    org.ogema.sim.simulationdelay.  
    To make sure your application waits with registering web pages and
    starting the controller add a statement like this in the start
    method:  
    <span class="box"><span class="code">   <span
    style="font-weight: bold; color: #008000; ">new</span>
    SimulationDelayInit<span
    style="color: #666666; ">(</span>appMan<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
       <span style="color: #AA22FF; ">@Override</span>  
       <span style="font-weight: bold; color: #008000; ">public</span>
    <span style="color: #B00040; ">void</span> <span
    style="color: #0000FF; ">init</span><span
    style="color: #666666; ">()</span> <span
    style="color: #666666; ">{</span>  
         finishInit<span style="color: #666666; ">();</span>  
       <span style="color: #666666; ">}</span>  
      <span style="color: #666666; ">};</span></span></span>  
    and perform further operations in the finishInit method.  
    You also have to add the following resource permissions to your
    permissions.perm file:  
    (*org.ogema.accesscontrol.ResourcePermission
    "path=/initStatus,type=org.ogema.model.gateway.init.InitStatus"
    "read,addsub,create,activity")*  
    *(org.ogema.accesscontrol.ResourcePermission "path=/initStatus/\*"
    "read")*
