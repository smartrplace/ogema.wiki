# Performance Analysis

# Introduction

The results of a performance analysis for OGEMA are reported on this page, comparing in particular the performance on different embedded platforms (Raspberry Pi 1 vs 2, to be extended by results on other platforms), and with different Java Virtual Machines (mainly Oracle vs OpenJDK).

Results obtained so far indicate in particular a significant advantage of Oracle Java over OpenJDK. On both versions of Raspberry Pi, the system starts somewhere between 3-8 times faster with Oracle Java, at least with security enabled. This is consistent with more atomic benchmarks obtained for individual Java operations (TODO link to final project report). No difference could be observed in OpenJDK 7 vs OpenJDK 8 performance. The Felix rundir performed somewhat better than the default rundir based on the OGEMA launcher, although a systematic comparison has not been performed; slightly less bundles were started in the Felix rundir, and different sets of parameters may have been used. In all of the test configurations, the drivers Homematic, ZigBee, ZWave and Modbus were present.

<table>
<colgroup>
<col width="100%" />
</colgroup>
<thead>
<tr class="header">
<th><h1 id="PerformanceAnalysis-Content">Content</h1>
<div class="toc-macro rbtoc1574761871090">
<ul>
<li><a href="#PerformanceAnalysis-Introduction">Introduction</a></li>
<li><a href="#PerformanceAnalysis-Startuptime">Startup time</a></li>
<li><a href="#PerformanceAnalysis-Resourcetreeoperations">Resource tree operations</a></li>
</ul>
</div></th>
</tr>
</thead>
<tbody>
</tbody>
</table>

 

 

# Startup time

The start time of the framework has been investigated on different embedded platforms. The system is deemed as 'started', when all bundles are active. On a normal PC the time it takes to start the same configurations is well below 1 minute. The following rundirs were used for the tests:

-   default rundir: using the OGEMA Launcher for the start process, 101 bundles (not including user bundles). Start command with/-out security:

    ```
    ./start_security.sh -clean -v
    ./start.sh --use-rundir-only -clean -v
    ```

-   Felix rundir: using the Felix OSGi start configuration, with 88 bundles. Start command with/-out security:

    ```
    ./start.sh -security -clean
    ./start.sh -clean
    ```

The OGEMA version tested is 2.0.5-SNAPSHOT-20160722

 

**Raspberry Pi 1, 512 MB RAM (OS: Raspbian Wheezy - 7)**

| Java          | OGEMA configuration          | Start time |
|---------------|------------------------------|------------|
| Oracle Java 8 | Default rundir with security | 4 min      |
|               | Default rundir w/o security  | 2 min      |
|               | Felix rundir with security   | 3 min      |
|               | Felix rundir w/o security    | 2 min      |
| OpenJDK 7/8   | Default rundir with security | 30 min     |
|               | Default rundir w/o security  | 6 min      |
|               | Felix rundir with security   | 10 min     |
|               | Felix rundir w/o security    | 3 min      |

**Raspberry Pi 2, 1 GB RAM (OS: Raspbian Jessie - 8)**

| Java          | OGEMA configuration          | Start time |
|---------------|------------------------------|------------|
| Oracle Java 8 | Default rundir with security | 1 min      |
|               | Default rundir w/o security  | &lt; 1 min |
|               | Felix rundir with security   | &lt; 1 min |
|               | Felix rundir w/o security    | &lt; 1 min |
| OpenJDK 7/8   | Default rundir with security | 6-8 min    |
|               | Default rundir w/o security  | 2 min      |
| OpenJDK 8     | Felix rundir with security   | 3 min      |
|               | Felix rundir w/o security    | 1 min      |

Notes:

-   For the RPi 2 platform and the default rundir, both Equinox and Felix framework bundles have been tested. They led to slight differences in performance with OpenJDK, but nothing significant, hence they are not reported in the table. Equinox seemed to perform slightly better than Felix when security is enabled (E: 6 min vs. F: 8 min). For other platforms, only the Felix framework bundle has been tested
-   both OpenJDK 7 and OpenJDK 8 have been tested on several systems, but no difference in performance has been observed

# Resource tree operations

**Raspberry Pi 1**

| Java          | OGEMA configuration          | Create 10 top level resources | Create a tree with 15 subresources |
|---------------|------------------------------|-------------------------------|------------------------------------|
| Oracle Java 8 | Default rundir with security | 3.2s                          | 3s                                 |
|               | Default rundir w/o security  | 0.6s                          | 1.2s                               |
|               | Felix rundir with security   | 2.3s                          | 3.3s                               |
|               | Felix rundir w/o security    | 0.4s                          | 3s                                 |
| OpenJDK 8     | Default rundir with security | 27s                           | 25s                                |
|               | Default rundir w/o security  | 1.7s                          | 8s                                 |
|               | Felix rundir with security   | 16s                           | 44s                                |
|               | Felix rundir w/o security    | 2.7s                          | 10s                                |

**Raspberry Pi 2**

| Java          | OGEMA configuration          | Create 10 top level resources | Create a tree with 15 subresources |
|---------------|------------------------------|-------------------------------|------------------------------------|
| Oracle Java 8 | Default rundir with security | 0.4s                          | 0.5s                               |
|               | Default rundir w/o security  | 0.04s                         | 0.18s                              |
|               | Felix rundir with security   | 0.3s                          | 0.6s                               |
|               | Felix rundir w/o security    | 0.05s                         | 0.6s                               |
| OpenJDK 8     | Default rundir with security | 2.5s                          | 3.7s                               |
|               | Default rundir w/o security  | 0.2s                          | 1.3s                               |
|               | Felix rundir with security   | 2s                            | 10s                                |
|               | Felix rundir w/o security    | 0.2s                          | 10s                                |


