Actions and other Extension points
==================================

TODO: Update / document from <span class="wikilink">[App
Interaction](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/App%20Interaction/)</span>

Use OGEMA Util Classes and Methods
==================================

TODO: Update text from <span class="wikiexternallink">[Util organization
and documentation
strategy](http://88.198.127.166:8080/xwiki/bin/view/Documentation+Administration/Util+organization+and+documentation+strategy/)</span>

TODO: Explain hot wo search/find for widgets / util classes and in
Javadoc

Categories and current structure
--------------------------------

#### Resource naming and Internationalization

-   Get name for resource for GUI / logging based on name resource or
    resource name: ResourceUtils.getHumanReadableName(Resource r)
-   TODO: Describe NameService here
-   TODO: Add example to tutorial (e.g. in initial introduction or on
    GUI page ?
-   TODO: Add GUI Internationalization example/documentation also on GUI
    page

#### Aligned Timing, Absolute Timers

-   Get beginning of current day, hour, month etc.(also of next such
    interface etc.): <span
    class="wikiexternallink">[AbsoluteTimeHelper](http://88.198.127.166/sef342jnEfRF3jbROrm4r32r3fk/docs/widgets/apidocs/)</span>
-   An overview on AlignedTiming is giving on <span
    class="wikilink">[Aligned
    Timing](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Statistical%20Evaluation%20and%20Aligned%20Timing/)</span>
-   Get time stamp as human readable string, very helpful for logging
    sometimes: StringFormatHelper
-   Timers that evaluate at a certain absolute time stamp once (
    CountDownAbsoluteTimer ) or regularly at the beginning of a minute,
    hour, day or other interval type ( AbsolutePersistentTimer ) or that
    just evaluates once after a defined interval (
    CountDownDelayedExecutionTimer )  
    A more flexible timer functionality is provided by the OSGI enRoute
    timer, which requires a non-standard bundle, though: <span
    class="wikilink">[Schedulung OGEMA Applications with the OSGi
    enroute
    scheduler](/xwiki/bin/view/Tutorial%20Collection/Scheduling%20OGEMA%20application%20tasks%20with%20the%20enroute%20scheduler/)</span>

#### Access to Rooms and other Linking Resources

-   Linking resource types are resource types that are used to
    interconnect other resources. In building automation the most common
    linking resources are rooms as all devices inside a room and
    information linked to this room is processed together in many cases.
    Other typical linking resources are users, but could also be
    different resource types. Implementations that are currently
    available for rooms could be required for other linking resources
    also in the future.
-   Get room for a device (see <span class="wikilink">[Managing
    Rooms](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/)</span>):
    ResourceUtils.getDeviceRoom(Resource device) or
    getDeviceLocationRoom
-   Collect all resources of a type inside a room:
    LinkingRoomManagement  
    Collect all resources of a type referencing to a certain other
    resource type: LinkingResourceManagement
-   RoomHelper: Find special room or building information inside the
    database
-   IntegerEnumHelper: Enums for Rooms

#### Schedules, ReadOnlyTimeSeries and ArrayResources

-   <span class="wikiexternallink">[Introduction to MemoryTimeSeries and
    the derivates / similar
    classes](https://www.ogema-source.net/wiki/display/OGEMA/Time+series)</span>
-   ValueResourceHelper: Allows set perform a get/set on a
    SingleValueResource
-   ProgramEnforcerSimple: Automatically picks the current value from
    the Schedule program and writes it into the respective
    FloatResource. This is a simple-to-use version of ProgramEnforcer.
    No additional information is stored by ProgramEnforcerSimple
    persistently, so you have to call the same constructor on each
    start-up of the respective application.
-   ValueResourceUtils: Collection of useful methods for schedules like
    downsampling, calculation of averages, application of transformation
    algorithms to entire schedules, ...  
    ArrayResources in contrast to ResourceLists can only be written in
    whole not allowing to add or remove certain values. The method
    appendValue allows to add a single value to some ArrayResources.
-   ScheduleHelper: Some additional methods that are not in
    ValueResourceUtils yet
-   FloatTimeSereis / FloatTreeTimeSeries: Time Series with float values
    that supports certain operations directly by the time series such as
    multipication of entire time series by a factory or by another time
    series
-   TimeSeriesMerger: Calculator that takes two time series to be merged
    and, based on the support timestamps and the time series'
    interpolation modes, determines the relevant support timestamps and
    interpolation mode for the resulting merge. Bad qualities are
    assumed to be defining definition gaps. An interval being a
    definition gap in either input time series results in a definition
    gap in the result.  
    Intended use is as support functionality within TimeSeries
    implementations.TODO: several sensible cases are still missing.
    Shall be implemented as the need arises.\#
-   Implementations of ResourceManipulator: Perform certain operations
    on schedules when configures. Support not really continued for the
    concept.
-   MultiTimeSeriesUtils: Provides methods that take a collection of
    time series as arguments (whose value types\* must be convertible to
    float), such as calculating the schedule of average values, the sum,
    etc.
-   MultiTimeSeriesIterator: Wraps a set of iterators over elements of
    SampledValue. Typically the iterators are obtained from a set of
    ReadOnlyTimeSeries. The MultiIterator loops through the time series
    in a chronological manner, i.e. it checks which time serie has the
    next timestamp. The time series from which a point has been
    retrieved can be queried via {@link DataPoint\#getElements()} (the
    map keys are the indices of the time series in the collection that
    defines the MultiIterator).

#### Generic Resource Utils

-   ResourceUtils: very limited util methods (see above; also
    getValidResourceName(String)
-   ResourceHelper: Collection of methods allowing to find certain
    resources in the resource database above or below a resource, e.g.
    try to step up a certain number of levels etc. This is very helpful
    in order to avoid checking for null returns of methods that do not
    return virtual resources. Note that most of the methods use the
    input resource location instead of the path if not specified
    otherwise.
-   ValueResourceHelper: Provides helper methods to create and
    initialize sub resources that are inserted into an app later on. The
    different flavors of setIfNew can be used to create and initialize
    elements in a configuration resource that may not have been created
    by a previous version of the app.  
    <span class="box"><span class="code"> <span
    style="font-weight: bold; color: #008000; ">protected</span> <span
    style="color: #B00040; ">void</span> <span
    style="color: #0000FF; ">initSimulation</span><span
    style="color: #666666; ">(</span>MeterElConBoxPattern
    targetPattern<span style="color: #666666; ">,</span>
    MeterElConBoxSimConfigPattern configPattern<span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">{</span>  
      <span style="font-weight: bold; color: #008000; ">if</span><span
    style="color: #666666; ">(</span>ValueResourceHelper<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">setIfNew</span><span
    style="color: #666666; ">(</span>targetPattern<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">consumptionPower</span><span
    style="color: #666666; ">,</span> <span
    style="color: #666666; ">0.0f</span><span
    style="color: #666666; ">)</span> <span
    style="color: #666666; ">|</span>  
        ValueResourceHelper<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">setIfNew</span><span
    style="color: #666666; ">(</span>targetPattern<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">consumptionMeter</span><span
    style="color: #666666; ">,</span> <span
    style="color: #666666; ">0.0f</span><span
    style="color: #666666; ">)|</span>  
        ValueResourceHelper<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">setIfNew</span><span
    style="color: #666666; ">(</span>targetPattern<span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">generationMeter</span><span
    style="color: #666666; ">,</span> <span
    style="color: #666666; ">0.0f</span><span
    style="color: #666666; ">))</span> <span
    style="color: #666666; ">{</span>  
       targetPattern<span style="color: #666666; ">.</span><span
    style="color: #7D9029; ">model</span><span
    style="color: #666666; ">.</span><span
    style="color: #7D9029; ">activate</span><span
    style="color: #666666; ">(</span><span
    style="font-weight: bold; color: #008000; ">true</span><span
    style="color: #666666; ">);</span>  
     <span style="color: #666666; ">}</span>  
    <span style="color: #666666; ">}</span></span></span>  
      
    The method setCreate typically is used to make sure elements are
    created when they may be written for the first time and may not have
    been created by the app initializen.
-   OGEMAResourceCopyHelper: Copy resources from one location to another
    in the resource database
-   ResourceProxy: Allows to traverse through a resource tree and visit
    the resources in the tree
-   ResourceCompatibilityHelper: See &lt;link compatibility tutorial
    page&gt;

#### Extension Point Concepts

-   see <span class="wikilink">[App
    Interaction](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/App%20Interaction/)</span>

#### Statistics and Evaluation

-   If you are using automated evaluation you should definitively use
    the <span class="wikilink">[stastical evaluation and aligned
    timing](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Statistical%20Evaluation%20and%20Aligned%20Timing/)</span>
    helpers

#### Other specific Utils

-   SensorResourceListHelper: Many sensor devices contain several
    sensors in a resource list. This helper supports finding certain
    sensor types in such a ResourceList.
-   IPNetworkHelper.getLocalIPAddress
-   More Utils are under preparation from Smartrplace e.g. for file
    operations like Zipping, for SCP data transfer, for extended simple
    GUI creation in addtion to the PatternCreator / PatternEditor, for
    messaging, ...  
    For most purposes Java clases File and FilenameFilter as well as
    <span
    class="wikiinternallink">[org](eclipse-javadoc:%E2%98%82=smartrplace-util/C:%5C/Users%5C/dnestle%5C/.m2%5C/repository%5C/commons-io%5C/commons-io%5C/2.5%5C/commons-io-2.5.jar%3Corg)</span>.<span
    class="wikiinternallink">[apache](eclipse-javadoc:%E2%98%82=smartrplace-util/C:%5C/Users%5C/dnestle%5C/.m2%5C/repository%5C/commons-io%5C/commons-io%5C/2.5%5C/commons-io-2.5.jar%3Corg.apache)</span>.<span
    class="wikiinternallink">[commons](eclipse-javadoc:%E2%98%82=smartrplace-util/C:%5C/Users%5C/dnestle%5C/.m2%5C/repository%5C/commons-io%5C/commons-io%5C/2.5%5C/commons-io-2.5.jar%3Corg.apache.commons)</span>.<span
    class="wikiinternallink">[io](eclipse-javadoc:%E2%98%82=smartrplace-util/C:%5C/Users%5C/dnestle%5C/.m2%5C/repository%5C/commons-io%5C/commons-io%5C/2.5%5C/commons-io-2.5.jar%3Corg.apache.commons.io)</span>.FileUtils
    provide everything you need for finding files, creating directories,
    deleting files/directories etc.  
    Some basic examples are collected in the <span
    class="wikiexternallink">[Tutorial Snippets on
    Github](https://github.com/ogema/tutorial/tree/master/src/ogema-snippets/src/main/java/com/example/snippet/ogema/io)</span>,
    but you find many more examples on Stackoverflow / Google.

#### Important external libraries available in OGEMA

-   <span class="wikiexternallink">[Apache Commons
    IO](https://commons.apache.org/proper/commons-io/javadocs/api-2.5/overview-summary.html)</span>:
    e.g. FileUtils
-   <span
    class="wikiexternallink">[JodaTime](http://www.joda.org/joda-time/)</span>:
    TODO - do we also migrate to **<span
    class="monospace">java.time</span>** offered in Java 8 as
    recommended by Joda Time ?
-   TODO: JAXB
-   TODO: Json

Configure your application and OGEMA system to send messages via Email, SMS and XMPP
====================================================================================

To configure messaging open the app "Message forwarding". It contains
links to a further app required for configuration: "Message Settings"
with two sub-pages: "Edit senders" and "Edit receivers". the
documentaiton in the app can be switched to English.

![MessageForwarding.png](/xwiki/bin/download/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Optimize%20your%20OGEMA%20Development%20Experience%20%28Experimental%20Version%29/WebHome/MessageForwarding.png)

And here is a simple example how to configure your application to send
an email messages to the configured receiver:

<span style="color: #AA22FF; ">@Component</span><span
style="color: #666666; ">(</span>specVersion <span
style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"1.2"</span><span
style="color: #666666; ">,</span> immediate <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">)</span>  
<span style="color: #AA22FF; ">@Service</span><span
style="color: #666666; ">(</span>Application<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">)</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">SimpleMessagingApp</span>
<span style="font-weight: bold; color: #008000; ">implements</span>
Application <span style="color: #666666; ">{</span>  
 ApplicationManager appMan<span style="color: #666666; ">;</span>  
  
<span style="color: #AA22FF; ">@Reference</span>  
<span style="font-weight: bold; color: #008000; ">private</span>
OgemaGuiService guiService<span style="color: #666666; ">;</span>  
  
<span style="color: #AA22FF; ">@Override</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">start</span><span
style="color: #666666; ">(</span>ApplicationManager appManager<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
 <span style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">appMan</span> <span
style="color: #666666; ">=</span> appManager<span
style="color: #666666; ">;</span>  
<span style="color: #666666; ">}</span>  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">sendEmail</span><span
style="color: #666666; ">(</span>String subject<span
style="color: #666666; ">,</span> String body<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  MessagePriority pr <span style="color: #666666; ">=</span>
MessagePriority<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">LOW</span><span
style="color: #666666; ">;</span>  
  Message msg <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> MessageImpl<span
style="color: #666666; ">(</span>subj<span
style="color: #666666; ">,</span> bod<span
style="color: #666666; ">,</span> pr<span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
   guiService<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMessagingService</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">sendMessage</span><span
style="color: #666666; ">(</span>appMan<span
style="color: #666666; ">,</span> msg<span
style="color: #666666; ">);</span>  
 <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">catch</span> <span
style="color: #666666; ">(</span>RejectedExecutionException e<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   appMan<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogger</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">warn</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Email
message could not be sent: "</span><span
style="color: #666666; ">+</span> e<span
style="color: #666666; ">);</span>  
 <span style="color: #666666; ">}</span>    
<span style="color: #666666; ">}</span>  
<span style="color: #666666; ">...</span>  
<span style="color: #666666; ">}</span>

Extensions for experts (come back later to read on)
===================================================

Providing support and maintenance to your OGEMA-App

-   <span class="wikilink">[Model
    Compatibiltiy](/xwiki/bin/view/Tutorial%20Collection/Model%20Compatibility/)</span>
-   Version Management
