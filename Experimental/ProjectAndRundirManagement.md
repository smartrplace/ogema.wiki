Overview
========

This page provides information how to use and extend existing OGEMA
projects and how to create/manage standard OGEMA projects that are most
suitable for collaboration with other developers and re-use of existing
apps, drivers and other components.

All the relevant settings for an OGEMA system are provided in so-called
**run directories** (Rundir). The entire framework including the OGEMA
core frameworks and all apps, drivers is from a run directory, using the
OGEMA launcher. When starting from scratch using the OGEMA SDK tutorial
you will use and extend the basic SDK rundir. Of you are starting to
collaborate with an existing project you will get access to an existing
rundir of the project.

Setting up a devlopment environment
===================================

This concept assumes that OGEMA development is done based on the OGEMA
development kit (or at least using Eclipse). To get started you should
install the OGEMA SDK: <span
class="wikiexternallink"><https://community.ogema-source.net/xwiki/bin/view/Main/></span>,
you do not have to go through the entire tutorial if you just want to
use existing OGEMA projects or plan to make minor changes.

### Start using a project

If you are using an existing project with a Rundir different from the
standard SDK Rundir you should check the page of the project which
repositories you need to build, which properties you have to set etc.

Usually each project describes the Git repositories required. A basic
tutorial how to access the projects in Eclipse can be found here: <span
class="wikiexternallink"><https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Basic%20development%20collaboration%20with%20Git%20and%20Eclipse/></span>  
If you are not familiar with using Git follow the tutorial for using Git
with Eclipse for organizing your daily Commit/Push/Pull of code.

For building the projects checked out and starting a Rundir from Eclipse
follow instructions <span class="wikiexternallink">[Create a project and
run
it](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>.
Start from the description how to build an app or a project in "Build
the app".

Some more general recommendations:

-   If you are working with Python install Spyder and set it up as
    described in the <span
    class="wikiexternallink">[tutorial](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Analysis%20of%20%28Multi-%29EvaluationProvider%20Results%20with%20Python/)</span>  
    If relevant also read the <span
    class="wikiexternallink">[introduction to OGEMA Evaluation in the
    tutorial](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Development%20and%20Usage%20of%20EvaluationProvider%20Modules%20for%20Data%20Analysis/)</span>.
-   If you are going to develop a GUI-based OGEMA app you should learn
    more on the OGEMA widget framework. A <span
    class="wikiexternallink">[draft tour guide is provided in the
    tutorial](https://community.ogema-source.net/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/OGEMA%20Widgets%20Tutorial/)</span>
    (note that is is still under development).
-   If you develop a web-based GUI with OGEMA widgets take care of the
    General Recommendations in the widget tutorial: <span
    class="wikiexternallink"><https://community.ogema-source.net/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/></span>
-   More information on the OGEMA launcher and <span
    class="wikiexternallink">[OGEMA launcher
    options](https://www.ogema-source.net/wiki/display/OGEMA/Rundirectories#Rundirectories-Startoptions)</span>
    can be found on the <span class="wikiexternallink">[Rundirectories
    page](https://www.ogema-source.net/wiki/display/OGEMA/Rundirectories)</span>.

Basic Components of each Project Rundir
=======================================

-   Each Project should have a Wiki page or similar document providing
    the information listed here
-   Each productive Rundir should have a development copy in a Git
    repository that is used for development purposes. In some cases two
    or more variants may exist in order to provide versions of the
    Rundir with hardware simulation and a version that has exactly the
    same bundles as the productive rundir (other reasons for different
    Rundir versions exist). Usually just different versions of
    configuration files are provided in the same Rundir, though. The
    path to the development Rundir(s) should always be given.
-   Information how to access the productive system (Linux shell, web
    interface if applicable, any other if relevant)  
    For gateways in the field that are situated behind a firewall this
    typically includes a documentation how a Reverse Proxy/VPN
    ("WAN-Gateway") connection is configured and can be accessed.
-   If a project uses a specific gateway and OGEMA server instances for
    each instance a separate development Rundir and documentation should
    be provided. Each documentation should have a link to the respective
    project "partner" documentation, though.  
    Also the communication interaction between gateway and server
    instances shall be documented here.
-   How to perform software updates. Currently 3 standard ways for
    updates exist:
    -   (1) Direct update: This is the default if no other documentation
        is given. See Section "Update OGEMA productive system from local
        development PC" below for a documentation. This is usually used
        for OGEMA server instances and gateway projects that have not
        more than one or two instances in the field. The effort for
        setup is low, but the effort to distribute updates to various
        instances is relatively high.  
        In this case the productive systems use the same method to
        configure the bundles used as the development Rundirs
        (config/config.xml).
    -   (2) Update distribution via Git: This works very similar to (1),
        but the transfer of the bundles is done via Git repositories and
        the local update procedure is supported via simple bash scripts,
        may also be automated using Cronjobs.
    -   (3) Perform updates via the OGEMA Appstore: Setting up an
        appstore and preparation of gateways for the appstore is
        relatively complex, but updates can be provided by different
        developers very easily then and are distributed fully automated.
        The configuration of bundles used is determined via the Appstore
        here and not via the config/config.xml file anymore.
-   Additional configuration information as required shall be provided.

Update OGEMA produtive system from local development PC
=======================================================

Note: The following Step-by-Step guide assumes you are developing with
Eclipse on Windows. The same procedure can be done with minor
adjustments in other environements also.

-   Finalize development on PC and test the rundir on the PC. Make sure
    you have the latest source code built of all projects that are used
    on the productive system, especially if you fully replace the bin
    directory (see below).
-   Run launch configuration that performs build (Program Arguments
    *-build -offline*)  
    Now you have to update the bin directory of the productive system
    rundir. If you know which bundles have been updated you can replace
    them manually, otherwise you rename the bin directory on the
    productive system (/ogema/bin ) to binbak and copy the entire bin
    directory from the development rundir on your PC. If there is
    already a binbak directory you may delete it, but make sure the
    latest version of binbak is a working correctly.  
    From Microsoft windows you can typically perform this taks using
    WinSCP.
-   Maybe you have to update the config.xml file. If it's neccessary
    rename the file /config/config.xml to config.xml.bak and copy the
    /config/config.xml file from your local rundir to the /config folder
    of the productive system rundir.
-   Log into the productive system using Putty (using the same data as
    above):  
    Open the ogema screen with  
    *screen -r ogema*  
    Stop the running OGEMA instance with  
    *stop 0*  
    wait until it fully stopped, then restart with  
    *./start.sh -uro -ub*  
    or (if the productive systemr shall be started with security
    activated)  
    *./start\_security.sh -uro -ub*
-   Check if all bundles can be resolved. If you see a message that a
    bundle could not be resolved check config.xml or the main server
    bundle manager.
-   Observe the console whether everything looks fine during startup  
    After startup finished test the web interface of the productive
    system if it looks fine

User Management
===============

To add a new natural user to an OGEMA system you should open the OGEMA
Administration, go to User Administration and add the user. If the user
shall have access to all apps and resources the user can be an
administration user. Otherwise you have to give the app permissions
according to the app web pages the user shall be able to open. The
preselected apps are required for all users in order to enable the log
in process, the widget framework and the home screen. The user also
needs to get resource permissions - if the access shall only be limited
by the app web pages you should give all permissions via the OGEMA
console:

addresourcepermission -u &lt;userName&gt; -p "\*"  

Note: A typical setting for a user is that the user gets access to an
app giving access to monitoring data and control. Typically you also
need to give access to the app
org.ogema.app.timeseries.viewer.expert.ScheduleViewerBasicApp .

Additional Information
======================

-   On your development PC you can setup the resources statically by
    reading ogj- and ogx-files from the replay-on-clean directory. You
    have to perform a Perform a backup of the OGEMA database on the
    productive system and restore it on the development PC: See <span
    class="wikiexternallink">[Create a project and run
    it](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>
    -&gt; Managing your development environment  
    This can represent information provided by hardware drivers on the
    productive system.  
    If you just want to add or update a single resource to a productive
    instance you can process the respective ogj/ogx file via the
    Resource Backup and Cleaner web interface uploading the file via
    "Upload backup file". You also put the file into the replay-on-clean
    directory so that the updated versio would be loaded in case of a
    later clean start.
-   If you need a more dynamic representation of the hardware and
    hardware driver(s) you want to setup a variant of the Rundir
    containing simulation components. This is described int the <span
    class="wikiexternallink">[Setup a simulated development environment
    for your OGEMA
    Gateway](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Setup%20a%20simulated%20development%20environment%20for%20your%20OGEMA%20Gateway/)</span>
    tutorial.
