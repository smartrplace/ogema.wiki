OGEMA comes with several applications that support system
administration, testing, debugging, analysis etc. This page provides an
overview on these applications. If the application is introduced in the
tuorial, a link is provided on the respective tutorial page.

Working with Resources
======================

-   <span class="wikiexternallink">[Resource
    View](https://ogema-source.net/wiki/display/OGEMA/framework-administration)</span>
    as part of the OGEMA framework administration: display the complete
    Resource graph in a tree structure (inefficient for large productive
    systems, but useful for development)
-   <span class="wikilink">[Resource Backup and
    Cleaner](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/#HManagingyourdevelopmentenvironment)</span>:
    Backup OGEMA Resources into XML files; used to re-build the OGEMA
    resource tree for clean starting during app development, and for
    backups in productive systems
-   <span class="wikilink">[Resource Tree
    Manipulator](/xwiki/bin/view/Tutorial%20Collection/System%20and%20Support%20Apps/Resource%20Tree%20Manipulator/)</span>:
    Change the value of resources, create new resources,
    activate/deactivate resources, delete resources
-   <span class="wikiexternallink">[OGEMA ref-impl :: REST / OGEMA REST
    tool](https://ogema-source.net/wiki/display/OGEMA/Using+the+OGEMA+REST+Interface)</span>:
    Use the REST interface to view, create and manipulate resources,
    perform all supported HTTP actions of the REST interface; useful for
    testing and developing machine to machine communication, e.g.
    between smartphones and OGEMA gateways.
-   <span
    class="wikiexternallink">[PatternDebugger](https://ogema-source.net/wiki/display/OGEMA/Pattern+debugger)</span>:
    View status of pattern requests and potential resources matching

Data Logging and Simulation
===========================

-   <span
    class="wikilink">[ScheduleViewer](/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/)</span>:
    Show content of schedules and data logs; Schedule Viewer basic is
    provided as a fork with the same functionality  
    Specialized schedule viewers can also be provided, e.g. Room log
    data viewer
-   <span class="wikiexternallink">[Grafana Log data
    visualization](https://ogema-source.net/wiki/display/OGEMA/Grafana+logging)</span>:
    An alternative log data visualisation tool. Supports online update
    with incoming new data, CSV export etc. On start-up shows all data
    logs, so configuration to see what you want may be a bit more
    difficult than with ScheduleViewer
-   <span class="wikilink">[Logging App / logging
    configuration](/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/)</span>
    (see also <span class="wikiexternallink">[the page in the OGEMA
    Wiki](https://ogema-source.net/wiki/display/OGEMA/logging-app)</span>):
    Basic configuration of log data
-   <span class="wikilink">[Simulation
    GUI](/xwiki/bin/view/Tutorial%20Collection/Using%20OGEMA%20Simulation/)</span>:
    View and configure simulated devices

Device, Room, User management etc.
==================================

-   <span class="wikilink">[Room Link
    App](/xwiki/bin/view/Tutorial%20Collection/System%20and%20Support%20Apps/Room%20link%20app/)</span>:
    Move devices in their room, create and edit rooms, start pairing
    mode for radio-based drivers
-   <span class="wikilink">[Device configuration
    app](/xwiki/bin/view/Tutorial%20Collection/System%20and%20Support%20Apps/Device%20Configuration%20App/)</span>:
    Set name of a device
-   Sensor-Actor-Overview: Shows all sensors and actors of types
    implemented in the application that are available on the OGEMA
    system with their fundamental data (overview table). Note:
    Application needs review

App installation, Permission management and System Health
=========================================================

-   <span class="wikiexternallink">[Security
    GUI](https://ogema-source.net/wiki/display/OGEMA/Security+Technical+Notes#SecurityTechnicalNotes-security-gui)</span>:
    Install applications, view permissions, ... (for background on
    permissions in general see also<span class="wikiexternallink">[ the
    page on
    security](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Setting%20Permissions%20and%20Configure%20OGEMA%20for%20Secure%20Operation/)</span>,
    and for app installation<span class="wikilink">[ Developing for the
    Smartrplace Box](/xwiki/bin/view/OGEMA%20Alliance%20Pages/)</span>)
-   Memory Check: Provides information on status of system resources
    consumed by OGEMA

Communication
=============

-   <span class="wikilink">[Message forwarding / Message
    settings](/xwiki/bin/view/Tutorial%20Collection/Optimize%20your%20OGEMA%20Development%20Experience/)</span>
