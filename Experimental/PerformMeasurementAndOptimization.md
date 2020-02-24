Widget Page Performance
=======================

-   Try to buffer searches for resource types via
    ResourceAccess.getResources and ResourcePatterns
-   Use Network Analysis in Browser to check how long loading time takes

General Execution Time Measurement
==================================

-   The class ExecuctionTimeLogger measures execution time and writes
    out log messages with the measurement results.
-   Example:  
    <span class="box"><span class="code">ExecutionTimeLogger etl <span
    style="color: #666666; ">=</span> <span
    style="font-weight: bold; color: #008000; ">new</span>
    ExecutionTimeLogger<span style="color: #666666; ">(</span><span
    style="color: #BA2121; ">"MY\_LABEL"</span><span
    style="color: #666666; ">,</span> appMan<span
    style="color: #666666; ">);</span>  
    <span style="color: #666666; ">...</span>  
    <span style="font-weight: bold; color: #008000; ">for</span> <span
    style="color: #666666; ">(</span><span
    style="font-weight: bold; color: #008000; ">final</span> File
    fileEntry <span style="color: #666666; ">:</span> files<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
      <span style="color: #666666; ">...</span>  
       etl<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">intermediateStep</span><span
    style="color: #666666; ">(</span>fileEntry<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">getName</span><span
    style="color: #666666; ">());</span>  
    <span style="color: #666666; ">}</span>  
    <span style="color: #666666; ">...</span>  
    etl<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">finish</span><span
    style="color: #666666; ">();</span></span></span>

Reduce writing of log messages
==============================

The following settings in the file config/loglevels.properties are
recommended for optimize performance with security enabled:

de.iwes.\*=info,info,info  
org.ogema.\*=info,info,info  
org.apache.\*=info,info,info  
org.eclipse.\*=error,info,info  
org.smartrplace=info,info,info  
persistence=info,info,info

Reports on Performance Problems
===============================

OGEMA Web GUI pages opening very slowly:

#### Smartrplace-Heatcontrol (Developer GUI)

-   OGEMA-Path: org/smartrplace/apps/smartrplaceheatcontrolv2/index.html
-   Test am 17.11. via WAN-Gateway ( https://semabox13.sema.com.de )
-   Takes about 3..4 seconds to open
-   Most critical in Analysis: <span
    class="wikiexternallink"><https://localhost:8443/ogema/widget/servlet?initialWidgetInformation=https://localhost:8443/org/smartrplace/apps/smartrplaceheatcontrolv2/index.html&user=%5B60%5D_class></span>
    <span
    class="wikiinternallink"><org.smartrplace.apps.heatcontrol.SmartrplaceHeatcontrolApp@130&pw=f6bfe8288e227341></span>
    (apprpx. 1000 ms)  
    Wird jedes mal ausgeliefert u.a.:
    https://semabox13.sema.com.de/ogema/jslib/bootstrap/3.3.7/css/bootstrap.min.css.map
    (approx 3300 ms)
-   Widget-Updates dauern GrÃ¶ÃŸenordnung 100 bis 200 ms, laufen aber
    offenbar stark parallel, scheinen
-   Bei frÃ¼herem Test gefÃ¼hlt deutlich lÃ¤nger

#### Appstore-Gateway-page

-   OGEMA-Path: org/smartrplace/apps/smartrplace/appstore/gateway.html
-   Test am 17.11. via WAN-Gateway ( https://semabox13.sema.com.de )
-   Takes about 4..5 seconds to open
-   Bei vorherigem Test am gleichen Tag gefÃ¼hlt deutlich lÃ¤nger
-   Most critical:
    https://semabox13.sema.com.de/ogema/widget/servlet?initialWidgetInformation=https://semabox13.sema.com.de/smartrplace/appstore/gateway.html&user=\[49\]\_class
    org.smartrplace.store.guidev.AppstoreGuiDevApp@92&pw=f4dd1e68966fc22c
    (approx. 3800 ms, another test took &gt;11000 ms here)  
    https://semabox13.sema.com.de/ogema/jslib/bootstrap/3.3.7/css/bootstrap.min.css.map
    (approx 2500 ms)
