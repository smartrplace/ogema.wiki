This app illustrates the use of listeners and Resource patterns to
interact with the database. The app finds out all sensor values on the
systems and prints out the number of available sensors every time a new
one is available or disappears. In the GUI presented below the app
allows to choose a sensor and to view the current sensor reading value.

Create the app
==============

Proceed as described for the <span class="wikilink">[Hello World
app](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/)</span>:
create a new app named "sensor-app", without a GUI, but keep the file
ending on Controller. You may delete the package ending on "config" and
the references to it in the Controller, though (delete the entire method
initConfigurationResource and the other references). 

Declare a Resource pattern
==========================

Now create a new pattern in the app: right-click in the Package Explorer
on the project -&gt; OGEMA -&gt; Add OGEMA Pattern:.

<img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/OGEMA_SubMenu.png?width=900" width="900" alt="OGEMA_SubMenu.png" />

Provide the following information:

![SensorPatternCreate.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/SensorPatternCreate.png)

Go into the newly created SensorPattern class (in the package ending on
pattern) and replace the standard entry for model.name() by a reference
to the sensor reading value: model.reading. The SensorPattern class will
have to look as follows:

<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.Resource</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.ValueResource</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.resourcemanager.pattern.ResourcePattern</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.model.sensors.Sensor</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">SensorPattern</span> <span
style="font-weight: bold; color: #008000; ">extends</span>
ResourcePattern<span style="color: #666666; ">&lt;</span>Sensor<span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*  
     \* Only those sensors match the pattern declaration, whose
"reading"-subresource  
     \* exists and is active.  
     \*/</span>  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required<span
style="color: #666666; ">=</span>CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">MUST\_EXIST</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> ValueResource
reading <span style="color: #666666; ">=</span> model<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">reading</span><span
style="color: #666666; ">();</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*  
     \* Constructor for the access pattern. This constructor is invoked
by the framework. Must be public.  
     \*/</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">SensorPattern</span><span
style="color: #666666; ">(</span>Resource device<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
      <span
style="font-weight: bold; color: #008000; ">super</span><span
style="color: #666666; ">(</span>device<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
  
<span style="color: #666666; ">}</span>

The generic argument *Sensor *of the *ResourcePattern* superclass is the
OGEMA Resource type we are interested in. The* reading* field in this
class is a subresource of a Sensor, containing the actual measurement
data. Since all declared subresources in OGEMA are optional, it is
possible in principle to create a Sensor resource that has no reading,
i.e. no actual value. It could also happen that the current sensor value
is not available due to communication problems, and the driver might
have deactivated the reading subresource. Therefore, we cannot assume
that every Sensor actually has a valid reading. In the SensorPattern
class, however, we declare that we only want to be informed about
Sensors whose reading subresource exists and is active.

In the next step, we adapt the listener class SensorListener in the
package ending on patternlistener that also has been created when the
pattern was added. The listener takes the following form:

<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.Resource</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.simple.IntegerResource</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.resourcemanager.pattern.PatternListener</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.model.sensors.Sensor</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\*  
 \* Keeps track of all {@link Sensor}s in the system.  
 \*/</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">SensorListener</span> <span
style="font-weight: bold; color: #008000; ">implements</span>
PatternListener<span
style="color: #666666; ">&lt;</span>SensorPattern<span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span>
IntegerResource numberSensors<span style="color: #666666; ">;</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">SensorListener</span><span
style="color: #666666; ">(</span>SensorAppController
templateProcess<span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     <span style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">numberSensors</span> <span
style="color: #666666; ">=</span> templateProcess<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">nrSensors</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">patternAvailable</span><span
style="color: #666666; ">(</span>SensorPattern pattern<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: italic; color: #408080; ">// we know
that the pattern model is of type Sensor, but it could be a derived  
</span>        <span style="font-weight: italic; color: #408080; ">//
type, such as TemperatureSensor, PowerSensor, etc.  
</span>        Class<span style="color: #666666; ">&lt;?</span> <span
style="font-weight: bold; color: #008000; ">extends</span> Resource<span
style="color: #666666; ">&gt;</span> sensorType <span
style="color: #666666; ">=</span> pattern<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">model</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourceType</span><span
style="color: #666666; ">();</span>  
       <span style="font-weight: italic; color: #408080; ">// the OGEMA
resource path (database id) of the sensor  
</span>        String path <span style="color: #666666; ">=</span>
pattern<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">model</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getPath</span><span
style="color: #666666; ">();</span>  
       <span style="color: #B00040; ">int</span> nrSensors <span
style="color: #666666; ">=</span> numberSensors<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">+</span> <span
style="color: #666666; ">1</span><span
style="color: #666666; ">;</span>  
        System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"New
sensor available. Type: "</span> <span style="color: #666666; ">+</span>
sensorType<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSimpleName</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">+</span> <span style="color: #BA2121; ">",
path: "</span> <span style="color: #666666; ">+</span> path  
           <span style="color: #666666; ">+</span> <span
style="color: #BA2121; ">". Total number of sensors: "</span> <span
style="color: #666666; ">+</span> nrSensors<span
style="color: #666666; ">);</span>  
        numberSensors<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>nrSensors<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">patternUnavailable</span><span
style="color: #666666; ">(</span>SensorPattern pattern<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        Class<span style="color: #666666; ">&lt;?</span> <span
style="font-weight: bold; color: #008000; ">extends</span> Resource<span
style="color: #666666; ">&gt;</span> sensorType <span
style="color: #666666; ">=</span> pattern<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">model</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourceType</span><span
style="color: #666666; ">();</span>  
        String path <span style="color: #666666; ">=</span> pattern<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">model</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getPath</span><span
style="color: #666666; ">();</span>  
       <span style="color: #B00040; ">int</span> nrSensors <span
style="color: #666666; ">=</span> numberSensors<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">-</span><span
style="color: #666666; ">1</span><span
style="color: #666666; ">;</span>  
        System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Sensor
gone. Type: "</span> <span style="color: #666666; ">+</span>
sensorType<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSimpleName</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">+</span> <span style="color: #BA2121; ">",
path: "</span> <span style="color: #666666; ">+</span> path  
             <span style="color: #666666; ">+</span> <span
style="color: #BA2121; ">". Total number of sensors: "</span> <span
style="color: #666666; ">+</span> nrSensors<span
style="color: #666666; ">);</span>  
        numberSensors<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>nrSensors<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
  
<span style="color: #666666; ">}</span>

It stores the number of sensors in an IntegerResource (one could replace
this by an int in this example, the Java primitive integer type, since
persistence is not relevant here), which must be passed to the
constructor. Every time a new sensor matching our pattern declaration is
available, the patternAvailable method will be called, and the listener
prints the current number of sensors to the console, and similarly when
a sensor disappears.

Finally we have to make sure we create the integer resource in the
controller before the listener is created and registered by the
controller. The code to create and register the listener is added
automatically when a pattern is added. The constructor of the controller
may look like this (in the tutorial app on Github some more lines have
been added for demonstration, which are not really necessary for the
functionality):

<span style="font-weight: bold; color: #008000; ">public</span>
SensorListener sensorListener<span style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span>
IntegerResource nrSensors<span style="color: #666666; ">;</span>  
  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">SensorAppController</span><span
style="color: #666666; ">(</span>ApplicationManager appMan<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">appMan</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">;</span>  
   <span style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">log</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogger</span><span
style="color: #666666; ">();</span>  
   <span style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">advAcc</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourcePatternAccess</span><span
style="color: #666666; ">();</span>  
  
    nrSensors <span style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourceManagement</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">createResource</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"sensorCount"</span><span
style="color: #666666; ">,</span> IntegerResource<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>  
    nrSensors<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">activate</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
  
    initDemands<span style="color: #666666; ">();</span>  
<span style="color: #666666; ">}</span>

(add the missing imports, as in the Hello OGEMA app). Done. Now we can
build the app (*Run as -&gt; Maven install*), add it to the run
configuration (*stdRundir -&gt; config -&gt; config.xml*), and start the
framework. See<span class="wikilink">[ Create a new
app ](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>or
<span class="wikilink">[Hello
OGEMA ](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/)</span>for
details.

<table>
<colgroup>
<col style="width: 50%" />
<col style="width: 50%" />
</colgroup>
<tbody>
<tr class="odd">
<td><div>
<p>Once the framework is running, we need to create a sensor or two to test the functionality. For this purpose, login to OGEMA in the browser (<span class="wikiexternallink"><a href="https://localhost:8443/ogema/index.html">https://localhost:8443/ogema/index.html</a></span>), and click on the Simulation GUI icon:</p>
<p><img src="https://community.ogema-source.net/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/simgui.png?width=175&amp;height=237" width="175" height="237" alt="simgui.png" /></p>
<p>In the simulation GUI you can select between different simulation providers. Choose one of the basic simulations, such as Basic motion detector simulation, Basic sensor devices simulation or Basic door or window sensor simulation. They create new sensor resources with corresponding reading subresources containing completely random values. Every time we create a new simulated device, a log message should appear in the console, informing us about the new sensor count. Note that the Basic sensor devices simulation creates a sensor device that contains multiple sensors (including temperature, humidity, and others), so it increases the count by more than one. </p>
<p><img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/simgui2.png?width=918&amp;height=355" width="918" height="355" alt="simgui2.png" /></p>
<p><em>Using the simulation GUI to create a new sensor device.</em></p>
</div></td>
<td><br />
</td>
</tr>
</tbody>
</table>

Add a GUI using the PatternPageUtil
===================================

The core functionality of the app is now available. The example in the
tutorial repository contains two more functions, though. First, we can
add a simple GUI to our app, that displays the available patterns. It
will also cause our app to appear in its own tile on the OGEMA start
screen. Simply add the following delcarations to the class SensorAppApp:

<span style="color: #AA22FF; ">@Reference</span>  
OgemaGuiService widgetService<span style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">private</span>
WidgetApp widgetApp<span style="color: #666666; ">;</span>

and the following lines to the start method:

WidgetApp widgetApp <span style="color: #666666; ">=</span>
widgetService<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">createWidgetApp</span><span
style="color: #666666; ">(</span>urlPath<span
style="color: #666666; ">,</span> appManager<span
style="color: #666666; ">);</span>  
PatternPageUtil ppu <span style="color: #666666; ">=</span>
PatternPageUtil<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getInstance</span><span
style="color: #666666; ">(</span>appManager<span
style="color: #666666; ">,</span> widgetApp<span
style="color: #666666; ">);</span>  
ppu<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">newPatternDisplayPage</span><span
style="color: #666666; ">(</span>SensorPattern<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"index.html"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>

(add missing imports). Here we use a special tool that generates user
pages from ResourcePattern declarations. It is possible to create more
general user pages using the OGEMA widgets framework, but this is beyond
the scope of this app (it will be introduced in the window-heat-control
app tutorial, coming next). Rebuild the app, stop the framework and
start it again (alternatively, update the app in the running framework
as described here: <span class="wikilink">[Create new
project\#LifecycleManagementUsingTheOSGiShell](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/#HLifecyclemanagementusingtheOSGishell)</span>).
Open the OGEMA start page again, and look for the SensorApp. 

![sensorAppGui.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/sensorAppGui.png)

*Sensor App GUI*

Instantaneous pattern access
============================

So far, we have registered a listener for the SensorPattern, and used
the pattern declaration to create a simple GUI. It is also possible to
query the OGEMA database for all current pattern matches, without
registering a listener. This is illustrated by the following code, which
can be added to the start method:

List<span style="color: #666666; ">&lt;</span>SensorPattern<span
style="color: #666666; ">&gt;</span> sensors <span
style="color: #666666; ">=</span> appManager<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourcePatternAccess</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getPatterns</span><span
style="color: #666666; ">(</span>SensorPattern<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">,</span> AccessPriority<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">PRIO\_LOWEST</span><span
style="color: #666666; ">);</span>  
System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Initial
sensor count is "</span> <span style="color: #666666; ">+</span>
sensors<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">size</span><span
style="color: #666666; ">());</span>

This prints the number of pattern matches available at the start of the
application. To check its functionality, let's build the app again, stop
the running framework, and restart it, this time using the
*default\_unclean.launch* start configuration (which will not delete the
resource database, contrary to the *default\_clean* configuration). If
we did create a couple of sensors before, we should now get a message
that the initial sensor count is nonzero, as in the example output
below:

![sensorAppInitialCount.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/sensorAppInitialCount.png)

Get the Source Code
===================

The source code of the sensor app is available from the Github
repository, <span
class="wikiexternallink"><https://github.com/ogema/tutorial></span>,
folder src/sensor-app, or <span class="wikiattachmentlink">[as a zip
file](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Sensor%20App/WebHome/sensor-app.zip)</span>.

Next
====

------------------------------------------------------------------------

-   <span style="font-weight: normal;">Now that we are familiar with the
    ResourcePatternAccess, the declaration of Resource demands by means
    of template classes, we can turn to a more realistic example app,
    which comes quite close to a production-ready app already. The
    window-heat-control app listens to multiple types of devices, and
    organizes them according to the room the devices are located in.
    Furthermore, we introduce you to more general user pages than the
    simplistic pattern-based one encountered here: <span
    class="wikilink">[WindowHeatControl
    App](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/)</span></span>
