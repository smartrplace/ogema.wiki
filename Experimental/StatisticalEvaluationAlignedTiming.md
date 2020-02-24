Aligned Timing
==============

To calculate the beginning of the current day you can use the
AbsoluteTimeHelper:

<span style="color: #B00040; ">long</span> beginningOfDay <span
style="color: #666666; ">=</span> AbsoluteTimeHelper<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getIntervalStart</span><span
style="color: #666666; ">(</span>appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getFrameworkTime</span><span
style="color: #666666; ">(),</span> AbsoluteTiming<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">DAY</span><span
style="color: #666666; ">);</span>

To find the beginning of the day that is ten days ahead you would get:

<span style="color: #B00040; ">long</span> tenDaysAheadStart <span
style="color: #666666; ">=</span> AbsoluteTimeHelper<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">addIntervalsFromAlignedTime</span><span
style="color: #666666; ">(</span>beginningOfDay<span
style="color: #666666; ">,</span> <span
style="color: #666666; ">10</span><span
style="color: #666666; ">,</span> AbsoluteTiming<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">DAY</span><span
style="color: #666666; ">);</span>

To create a timer that generates a call per aligned interval start, use
AbsolutePersistentTimer. Typically for statistical evaluation you want a
value for each hour, for each day, for each week etc.  
So we have to make sure we perform an evaluation aligned to these time
spans according to the local time of the OGEMA Gateway. Such a timer
requires persistent information as we have to know which interval was
evaluated last before e.g. the power was lost. We also usually have to
store persistently some evaluation 'counters' (like a sum-up of a value
to calculate the average at the end of an inetrval). That is the reason
we use the AbsolutePersistentTimer a lot with statistical evaluation.

 AbsolutePersistentTimer absoluteTimer<span
style="color: #666666; ">;</span>  
<span style="color: #B00040; ">boolean</span> doStop <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">addHourListener</span><span
style="color: #666666; ">(</span>TimeResource absoluteTimerResource<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  AbsoluteTimerListener hourListener <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
AbsoluteTimerListener<span style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">timerElapsed</span><span
style="color: #666666; ">(</span>CountDownAbsoluteTimer myTimer<span
style="color: #666666; ">,</span> <span
style="color: #B00040; ">long</span> absoluteTime<span
style="color: #666666; ">,</span> <span
style="color: #B00040; ">long</span> timeStep<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Hour
started: "</span><span
style="color: #666666; ">+</span>StringFormatHelper<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getTimeOfDayInLocalTimeZone</span><span
style="color: #666666; ">(</span>absoluteTime<span
style="color: #666666; ">)+</span>  
     <span style="color: #BA2121; ">"Last hour duration:"</span><span
style="color: #666666; ">+</span>timeStep<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>doStop<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     absoluteTimer<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">stop</span><span
style="color: #666666; ">();</span>  
   <span style="color: #666666; ">}</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
  absoluteTimer <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
AbsolutePersistentTimer<span
style="color: #666666; ">(</span>absoluteTimerResource<span
style="color: #666666; ">,</span>  
    AbsoluteTiming<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">HOUR</span><span
style="color: #666666; ">,</span> hourListener<span
style="color: #666666; ">,</span> appMan<span
style="color: #666666; ">);</span>  
<span style="color: #666666; ">}</span>  

The TimeResource AbsoluteTimerListener typically is defined in the
custom resource type of the application.

Single-input Evaluation
=======================

-   Even a single output of an evaluation can be stored for different
    evaluation results. It could be quite interesting, for example, to
    store average values for minutes (or even ten-second intervals) from
    a meter, but also daily average power values to easily calculate
    daily power cosumption. For this reason the output of a statistical
    aggregation is always of type StatisticalAggregation containing
    schedules for each interval type(length) of interest. The required
    resources of type StatisticalAggregation again typically are defined
    in the custom resource type of the application. For example to
    calculate the energy consumption over a two-way meter for
    fiftteen-minute intervals and for days you could do (note that
    consumption is represented as positive power values in OGEMA and we
    thus to only aggregate positive values here):

 StatisticalAggregationProvider consumptionEval<span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">addConsumptionEvaluation</span><span
style="color: #666666; ">(</span>StatisticalAggregation statAgg<span
style="color: #666666; ">,</span> FloatResource currentPower<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  StatisticsHelper<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">initStatisticalAggregation</span><span
style="color: #666666; ">(</span>statAgg<span
style="color: #666666; ">,</span>  
   <span style="font-weight: bold; color: #008000; ">new</span> <span
style="color: #B00040; ">int</span><span
style="color: #666666; ">\[\]{</span>AbsoluteTiming<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">FIFTEEN\_MINUTE</span><span
style="color: #666666; ">,</span> AbsoluteTiming<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">DAY</span><span
style="color: #666666; ">});</span>  
  consumptionEval <span style="color: #666666; ">=</span>  
   <span style="font-weight: bold; color: #008000; ">new</span>
StatisticalAggregationProvider<span
style="color: #666666; ">(</span>currentPower<span
style="color: #666666; ">,</span> statAgg<span
style="color: #666666; ">,</span> appMan<span
style="color: #666666; ">,</span>  
     <span style="font-weight: bold; color: #008000; ">new</span>
StatisticalAggregationCallbackTemplate<span
style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
      
    <span style="color: #AA22FF; ">@Override</span>  
    <span style="font-weight: bold; color: #008000; ">public</span>
<span style="color: #B00040; ">float</span> <span
style="color: #0000FF; ">valueChanged</span><span
style="color: #666666; ">(</span>FloatResource value<span
style="color: #666666; ">,</span> FloatResource primaryAggregation<span
style="color: #666666; ">,</span> <span
style="color: #B00040; ">long</span> valueEndInstant<span
style="color: #666666; ">,</span>  
      <span style="color: #B00040; ">long</span> timeStep<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>value<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">0</span><span style="color: #666666; ">)</span>
<span style="font-weight: bold; color: #008000; ">return</span>
value<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">();</span>  
     <span style="font-weight: bold; color: #008000; ">return</span>
<span style="color: #666666; ">0</span><span
style="color: #666666; ">;</span>  
    <span style="color: #666666; ">}</span>  
      
    <span style="color: #AA22FF; ">@Override</span>  
    <span style="font-weight: bold; color: #008000; ">public</span>
<span style="color: #B00040; ">float</span> <span
style="color: #0000FF; ">primaryIntervalEnd</span><span
style="color: #666666; ">(</span>FloatResource primaryAggregation<span
style="color: #666666; ">,</span> <span
style="color: #B00040; ">long</span> absoluteTime<span
style="color: #666666; ">,</span>  
      <span style="color: #B00040; ">long</span> timeStep<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     <span style="font-weight: bold; color: #008000; ">return</span>
primaryAggregation<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">\*</span> <span
style="color: #666666; ">0.001f</span><span
style="color: #666666; ">;</span>  
    <span style="color: #666666; ">}</span>  
   <span style="color: #666666; ">});</span>  
<span style="color: #666666; ">}</span>

You can specify several interval types, but the shortest interval is
always the primary interval. At the end of each primary interval the
method primaryIntervalEnd of the StatisticalAggregationCallback is
called. The standard template implementation provides the average of the
input value for the interval. In this implementation we perform an
integration. As the OGEMA time values are given in milliseconds but we
want to calculate Joule from Watt, which requires a factor of one second
we have to mulitply by 10^-3 .The higher intervals are calculated based
on the values of the primary interval. If you want to be notfied when a
higher interval is finished you need to overwrite
intervalUpdateFinished. This is necessary e.g. if you want to calculate
further evaluations based on these results.

The result of the aggregation is stored in schedules containing one
value per interval evaluated. The time stamp of each value is the
beginning of the aligned inteval for which it is calculated:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">getValues</span><span
style="color: #666666; ">(</span>StatisticalAggregation statAgg<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Number
of 15-minute energy values calculated:"</span><span
style="color: #666666; ">+</span>  
    statAgg<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">fifteenMinuteValue</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">historicalData</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getValues</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">size</span><span
style="color: #666666; ">());</span>  
  System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Number
of day energy values calculated:"</span><span
style="color: #666666; ">+</span>  
    statAgg<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">dayValue</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">historicalData</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getValues</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">0</span><span
style="color: #666666; ">).</span><span
style="color: #7D9029; ">size</span><span
style="color: #666666; ">());</span>  
<span style="color: #666666; ">}</span>  

You can use the <span
class="wikilink">[ScheduleViewer](/xwiki/bin/view/Tutorial%20Collection/Data%20logging%20and%20analysis/)</span>,
to see the results, of course.

Aggregation Modes
=================

There are fundamental modes like integral/average, min, max, median. As
a fundamental difference integral and average require a sump-up of all
values, whereas min/max require the choice of a single value.Use
StatisticalMinMaxProvider for single-input evaluations in this case.
Calculation of a median, in contrast, in general requires storage of all
values for sorting. A basic statistical provider has not been
implemented for this yet.

If the input source provides meter count values and you need an
evaluation based on the power / energy per interval differences of input
values need to be calculated. Use StatisticalProviderMeterCount as a
single-input evaluation for this.

The abstract class SimpleAggregation can be used to find the resulting
value from a list of input values for different aggregation modes.

Multi-input Evaluation
======================

When setting up a multi-input / multi-output evaluation usually several
evaluation steps have to be done. It is recommended to use the standard
evaluation providers and combine them in a way that leads to the desired
output calculation.

Statistical evaluation is a very wide field. Some general
characteristics of an evaluation are:

-   Number of input values: If you have more than one input value
    synchronization mechanisms are required as the values may not come
    in with the same data rate from all sources and not all sources may
    be available at the same time via ResourcePatterns etc.
-   For Multi-input systems there is another important characteristics
    (see ComplexStatisticalAggregationProvider for details): Can the
    result for a single interval be calculated from:  
    - Evaluation of single inputs each alone for the respective interval
    =&gt; ComplexStatisticalAggregationProvider  
    - Aggregation of results for very short-term evaluation of the
    multi-input? =&gt; IntegratingStatProvider  
    - If not one of these two apply the evaluation should be split up
    into evaluation steps following these two approaches!

TODO: Provide examples for ComplexStatisticalAggregationProvider and
IntegratingStatProvider

Incidents
=========

In the context of OGEMA an Incident is an event that is unexpected
and/or (typically) unintended. An incident typically requires further
processing and clearance either by an automated system or by a
support/administration person. If the incident is a bug or otherwise
requires development effort it should be converted into a Task/Bug of a
task tracking system. For plannedevents such as sensor events or regular
events detected by an algorithm you should use a different modeling
approach (e.g. see sensors/actions as examples).  
Note for the following: Currently we do not support types, but just
repeating events, which alse should have an id. We have to see whether
separate types are really required.  
A resource of type Incident may represent an actual event instance or an
instance type. Actual events need not to implement a type. Every
instance without a time stamp/interval may act as an instance type.
Instance types usually describe known error or other unintended system
behavior. A special situation is a repeating incident. A repeating
incident may not be used as type but counts the number of events for
certain intervals and the last occurence of the incident. Typically all
event providers should support this to avoid the generation of multiple
incident instances when an event occurs repeatedly.  
Typically an incident is cleared either by time or by a clearance
process. Incidents with a priority of high or above are not cleared by
time. The clearance process typically is done with manual  interaction,
but could also be done by some software automatically, which is in the
responsibility of all software interacting with incidents.

To work with Incidents see IncidentHelper (static classes and
IncidentProviderBase (provides a common resource of type
IncidentManagement inside RemoteSuperVisionList so that incidents
reported can be transferred to a remote supervervision master, see
below).  
TODO: Provide similar solution that can be used without Remote
Supervision.

Organization of complex evaluations
===================================

-   An ContinuousEvalCreator can be used to build and create evaluations
    based on the statistical providers explained before. In the
    methods* initStatProvidersResources* and *initStatProviders* several
    simple StatisticalAggregators and also
    ComplexStatisticalAggregationProviders / IntegratingStatProviders
    can be configured and started together. In the simple case the
    constructor ContinuousEvalCreator(T evalConfig, String
    controllingApplication, ...) should be used. The resource extending
    EvaluationConfiguration typically is defined as part of the
    application configuration resource.  
    Compared to just using the StatisticalAggregation providers it
    creates and activates the necessary resouces if not yet existing and
    manages starting and closing of the evaluation, but for simple
    evaluations it does not make a greate difference to directly use
    StatisticalAggregation etc. as shown above.
-   The abstract class ContinuousEvalCreator is a very good template for
    more specific evaluation utils such as ContinuousAvMMSEvalCreator
    that still can be used by various applications but provide more
    specific evaluation functionality.
-   If you are using a lot of evaluations and incidents you should give
    each element an id. In this way an evaluation/incident can be
    identified and it can be avoided that several applications initiate
    their own StatisticalProviders to calculate the same values or
    report the same events. In such cases you will also use a
    ResourceList to store all the resulting values. In this case use the
    constructor public ContinuousEvalCreator(String identifier,
    ResourceList&lt;T&gt; evalList,... ) to manage your evaluations. The
    same applies to data log configurations  
    TODO: Provide a tool like the IncidentProviderBase for Data Log
    configurations (as an extension to LogHelper) and update Schedule
    Viewer not to show too many values on first load.
-   Typically IDs are defined as the location of the resource that is
    processed, but this is not always feasible / practical  
    TODO: Define / describe this in more detail
-   TODO: Continious evaluation versus Retro-evaluation of data

Aggregation of several similar input variables and Remote Supervision
=====================================================================

-   The EvalSumUpCreator can be used to aggregate over evaluations of
    several resources, e.g. aggregate over averages, mins and maxs
    values from all temperature measurement values on the system. The
    result of such an aggregation-over-resources can be input to another
    statistical evaluation, of course.
-   Smartrplace offers a Remote Supervision tool to monitor several
    OGEMA instances on a single screen and see details of data
    transferred from the single systems. For such a system aggregation
    of similar input resources is escpecially important.
-   TODO: Organize Gateway-master in a way so that the application can
    also be used on the local gateway to see the KPIs and operation
    status data
    <img src="/xwiki/resources/icons/silk/help.png" class="wikimodel-freestanding" alt="help" />

Definition of Key Performance Indicators (KPIs)
===============================================

-   The typical goal of statistical evaluation is the calculation of Key
    Perfomance Indicators (KPIs)
-   To give the user of an automation app the possibilty to evaluation
    the app operation and performance a few KPIs should be defined that
    demonstrate energy/money savings, system stability, gain in comfort
    etc. These KPIs should be provided as StasticalAggregation results
    for further evaluation with standard tools such as the
    ScheduleViewer and Remote Supervision, but should also be visualized
    insed the app
-   This topic is still in the pure conceptual state
