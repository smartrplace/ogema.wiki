Introduction
============

### Why do you need to evaluate logfiles?

Data Logging is a good way to trace footprints of operating systems.
Recording the process in a log file on the operating system, logging
files give you opportunity to make a better development and let you have
a review, what has occurred in last days on gateways and server. While
the evaluations by Evaluation-Offline-Control and monitoring provide the
information about existence of errors and data quality, logging-files
can offer the exact sort of errors in the case of unexpected operating.
More information about Data Logging and analysis: <span
class="wikiexternallink"><https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/></span>

For this purpose we will use EventLog with the recorded log-files. The
Texts below explain, which events should be found in log-files and how
to develop EventLog.

Event Log
=========

These events should be found in evaluation.

-   ***Homematic Errors***: The Homematic errors are one of the often
    occured errors. They could be fixed by developers. They occur
    reporting the logging text â€œdiscarding write toâ€?. 

-   ***No Homematic Data***: The Homematic errors should be found, but
    another problem is just when there is no homematic data to evalute.
    It is also an error and itâ€™s logging text is â€œPING failedâ€?.
-   ***Framework Restart and Databank*** ***Closing***: The framework in
    gateways could be restarted and also should be checked while
    evaluation. Its logging text is "Flushing Data every: ".  In this
    case, it is important to decide and to know why it is restarted.It
    could be restarted by the user removing and plugging in again their
    connector or device itself could restart. If the user restarted the
    device, the framework would restart without shutting down and it
    means there is no any other text in logging file before framework
    restart. Also device itself could be restarted without shutting down
    the framework. For these two cases, the eventLog should give a
    message that it is restarted and the reason for this is possibly by
    user or device itself without shutdown. The other case is, device
    could be restarted by developer for their developing or testing
    something, then developer would shut down the framework first and
    start it again. Device itself could also restart with proper
    shutting down the framework. Shutting down means closing the
    databank. So the logging text should be reported in logging file
    "Closing FendoDB data/slotsdb".
-   ***Update Server no Connection***: Being checked when the update is
    not successful because of connectionâ€™s failure is also important.
-   ***Inactive Bundle***: Some bundles are inactive in gateways and
    they couldnâ€™t be found before you check each gatewayâ€™s bundle
    state. The gateway with them would have problem somewhere in their
    functionality while you donâ€™t notice it. Using Inactive Bundle
    EventLog you can also find inactive bundles. At founding an inactive
    bundle the gateway system will report in log file â€œInactive bundle
    foundâ€?. This event log will not be often found at evaluation.

How to develop the EventLog?
============================

Get the eventlogdataprovider in your local pc: <span
class="wikiexternallink"><https://github.com/ogema/ogema-widgets-extended/tree/master/src/timeseries-multieval-eventlogdataprovider></span>

Configuration of the types of incidents to be searched takes place in
<span
class="wikiexternallink">[org.ogema.timeseries.eval.eventlog.incident.EventLogIncidents.addDefaultTypes().](https://github.com/ogema/ogema-widgets-extended/blob/d32063d59a609914038ea3f3877f270f393fb084/src/timeseries-multieval-eventlogdataprovider/src/main/java/org/ogema/timeseries/eval/eventlog/incident/EventLogIncidents.java#L136)</span>

Tutorial: Detecting Framework restarts
--------------------------------------

For this guide, we'll be looking at the steps needed to implement
detection of framework restarts. To differentiate between forceful and
proper (i. e. \`stop 0\`) restarts, we'll need to make extensive use of
incident filters.

After the OGEMA Framework restarts, it logs <span
class="monospace">Flushing Data every: </span>to its log file.

Thus, we add the following default type to the types List inside of
addDefaultTypes():

types<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">add</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">new</span>
EventLogIncidentType<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">"FW\_RESTART"</span><span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"The
framework (was) restarted"</span><span style="color: #666666; ">,</span>
<span style="color: #BA2121; ">"Flushing Data every: "</span><span
style="color: #666666; ">);</span>

Now, the Eventlog Evaluation will look for and count restarts.

There are, as explained above, two types of FW restarts. In order to
determine *how *exactly the FW was restarted, we need to look for
shutdowns of the Fendo Database:

EventLogIncidentType shutdownDB <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span>
EventLogIncidentType<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">"SHUTDOWN\_DB"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"FendoDB shutdown"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Closing FendoDB data/slotsdb"</span><span
style="color: #666666; ">);</span>  
types<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">add</span><span
style="color: #666666; ">(</span>shutdownDB<span
style="color: #666666; ">);</span>

This is only a "helper incident" and by itself irrelevant for evaluating
Gateway performance. Thus, we don't want it to show up on the KPI Page:

shutdownDB<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">display</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">;</span>

We also don't want it to count towards the total incident count - more
about that later.

In order to let a <span class="monospace">FW\_RESTART </span>filter
determine whether or not a <span
class="monospace">SHUTDOWN\_DB </span>has occurred, <span
class="monospace">SHUTDOWN\_DB </span>needs to set a *flag *after having
been detected. The flag is set in the HashMap EventLogIncidents.flags.
To set a flag indicating the SHUTDOWN\_DB's occurrence, we need to use
an OccurrenceFlagFilter like this:

shutdownDB<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">filter</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
IncidentFilter<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">OccurrenceFlagFilter</span><span
style="color: #666666; ">(</span>flags<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>

The second option lets the filter reject the incident and it will not be
counted towards the total.

Now, after a <span class="monospace">SHUTDOWN\_DB </span>has occurred, a
flag labeled <span
class="monospace">has\_occurred\_SHUTDOWN\_DB </span>will be set to
<span class="monospace">true</span> by the <span
class="monospace">OccurrenceFlagFilter</span>.

Next, the incident type <span class="monospace">FW\_RESTART </span>is
split up and a <span class="monospace">CheckOccurrenceFlagFilter</span>
is added:

EventLogIncidentType fwResP <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span>
EventLogIncidentType<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">"FW\_RES\_PROPER"</span><span
style="color: #666666; ">,</span> <span style="color: #BA2121; ">"proper
restart"</span><span style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Flushing Data every: "</span><span
style="color: #666666; ">);</span>  
fwResP<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">filter</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
IncidentFilter<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">CheckOccurrenceFlagFilter</span><span
style="color: #666666; ">(</span>flags<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"SHUTDOWN\_DB"</span><span
style="color: #666666; ">);</span>  
types<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">add</span><span
style="color: #666666; ">(</span>fwResP<span
style="color: #666666; ">);</span>  
  
EventLogIncidentType fwResF <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">new</span>
EventLogIncidentType<span style="color: #666666; ">(</span><span
style="color: #BA2121; ">"FW\_RES\_FORCE"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"forceful restart"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Flushing Data every: "</span><span
style="color: #666666; ">);</span>  
fwResF<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">filter</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
IncidentFilter<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">CheckOccurrenceFlagFilter</span><span
style="color: #666666; ">(</span>flags<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"SHUTDOWN\_DB"</span><span
style="color: #666666; ">);</span>  
fwResF<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">reverseFilter</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">;</span>  
types<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">add</span><span
style="color: #666666; ">(</span>fwResF<span
style="color: #666666; ">);</span>

This filter checks whether or not the <span
class="monospace">has\_occurred\_SHUTDOWN\_DB </span>flag is true and
lets the <span class="monospace">FW\_RES\_PROPER </span>count only if
the database was shut down beforehand. Note that by setting <span
class="monospace">EventLogIncidentType.reverseFilter</span> for <span
class="monospace">FW\_RES\_FORCE</span>, it will only be counted if a
database shutdown has **not **occurred.

...

CSV Output
==========

The EventlogDataprovider outputs CSV files in <span
class="monospace">&lt;Rundir&gt;/EventLogEvaluationResults</span>. To
further process these with spreadsheet software like Calc or Excel, they
need to be manually cleaned which can be done with a terminal command
like this (substitute the file names accordingly):

sort -ur EventLog\_2019-03-20.csv &gt; EventLog\_2019-03-20.clean.csv

(On Windows, this requires Git/Git Bash: Right click the <span
class="monospace">EventLogEvaluationResults </span>directory in Explorer
and click <span class="monospace">Git Bash here</span>)
