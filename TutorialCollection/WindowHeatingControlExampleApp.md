In this tutorial app we want to present how an application with some
real application logic is realized. We want to create an application
that turns down the setpoint of the heating thermostat in a room when
the window is opened. Opening the window shall be detected by a window
sensor. This could also be done by sensing a temperature drop at the
thermostat, but for this first simple app we will not evaluate this. On
the other hand, the app will take into account the possibility to have
multiple thermostats and/or window sensors in one room right from the
beginning. In a second step we add an option that assumes a battery is
installed in the building. When the app also finds a battery system and
the battery is fully loaded the heating is not turned down even when the
window is opened as we assume that energy (e.g. from PV) is available
abundently. This is a very much simplied assumption, of course, but we
want to demonstrate here how such interaction can be coded in OGEMA. It
is up to you to further develop this app to be really useful if you can
test it in a real environment.

The source code of the sample app is available on <span
class="wikiexternallink">[Github](https://github.com/ogema/tutorial/tree/master/src/Window-Heat-Control/src/main/java/com/example/app/windowheatcontrol)</span>.

Contents
========

-   Setup (see below)  
-   <span class="wikiexternallink">[Take actions when new devices
    appear:Pattern listeners, Management Logic and Running the
    App](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Take%20actions%20when%20new%20devices%20appear%3A%20Pattern%20listeners%2C%20Management%20Logic%20and%20Running%20the%20App/)</span>
-   <span class="wikiexternallink">[Adding battery
    access](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Take%20actions%20when%20new%20devices%20appear%3A%20Pattern%20listeners%2C%20Management%20Logic%20and%20Running%20the%20App/)</span>
-   <span class="wikiexternallink">[Resource locations and
    paths](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Resource%20locations%20and%20paths/)</span>
-   <span class="wikiexternallink">[Room Access in Patterns and Using
    the Pattern
    Debugger](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Room%20Access%20in%20Patterns%20and%20Using%20the%20Pattern%20Debugger/)</span>
-   <span class="wikiexternallink">[Simulation
    tutorial](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Using%20OGEMA%20Simulation/)</span>
-   <span class="wikilink">[Adding a
    GUI](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20GUI%20to%20the%20Window-Heat-Battery%20application/)</span>
-   <span class="wikilink">[Adding a configuration
    resource](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20configuration%20resource/)</span>

Setup
=====

Create a new app: *File -&gt; New -&gt; Project... -&gt; Ogema -&gt;
App*, and name it *window-heat-control.* Select the type* App without
GUI. Click *Finish *-&gt; the new project is created. Wait for the build
process to finish, so that the errors disappear, if they don't, update
the Maven dependencies with Alt+F5.*

First of all we have to identify devices we want to access. In the first
step we are interested in thermostats and window sensors. To find the
respective data models, you may

-   Use the OGEMA search (open with Ctrl+H in Eclipse)
-   Browse the<span
    class="wikiexternallink">[ documentation](https://www.ogema-source.net/apidocs/)</span>,
    in particular the org.ogema.model... packages
-   Create the resources with a suitable hardware driver based on real
    devices (not really practical for now), or
-   Create simulated objects and take a look into the Resource View to
    find out the models and their structure (this will be explained in
    the next step of the tutorial)

You will soon find out that we are looking for the model <span
class="wikiexternallink">[Thermostat ](https://ogema-source.net/apidocsextended/org/ogema/model/devices/buildingtechnology/Thermostat.html)</span>and
for the model <span
class="wikiexternallink">[DoorWindowSensor.](https://ogema-source.net/apidocsextended/org/ogema/model/sensors/DoorWindowSensor.html)</span>
To add the pattern use the same steps as shown for the <span
class="wikilink">[sensor-app](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Sensor%20App/)</span>,
i.e. right-click the project, choose *OGEMA -&gt; Add OGEMA pattern.*..,
and create a pattern for each of the two device types as shown below
(change the pattern class names to *WindowSensorPattern* and
*ThermostatPattern*):

![WindowSensorPatternCreateDialog.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/WebHome/WindowSensorPatternCreateDialog.png)

For the Thermostat you can use a standard pattern, containing all
standard values of the model offered by different drivers:

![ThermostatPatternCreateDialog.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/WebHome/ThermostatPatternCreateDialog.png)

In the next step we declare the elements to be accessed in the pattern.
The most important decision is whether an element is required (default,
if no annotation is present) or optional. The *AccessMode* can declare
read-only, read-write-shared (default) or read-write-exclusive access.
Exclusive access should be registered when parallel write access by
another application shall be prevented, but we do not need this here.
The pattern members should look like this in the first step (both
patterns need to be modified, and the missing imports resolved):

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">WindowSensorPattern</span>
<span style="font-weight: bold; color: #008000; ">extends</span>
ResourcePattern<span
style="color: #666666; ">&lt;</span>DoorWindowSensor<span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> BooleanResource
open <span style="color: #666666; ">=</span> model<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">reading</span><span
style="color: #666666; ">();</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> Room room <span
style="color: #666666; ">=</span> model<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">location</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">room</span><span
style="color: #666666; ">();</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*  
     \* Constructor for the access pattern. This constructor is invoked
by the framework. Must be public.  
     \*/</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">WindowSensorPattern</span><span
style="color: #666666; ">(</span>Resource device<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span
style="font-weight: bold; color: #008000; ">super</span><span
style="color: #666666; ">(</span>device<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>  

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">ThermostatPattern</span>
<span style="font-weight: bold; color: #008000; ">extends</span>
ResourcePattern<span style="color: #666666; ">&lt;</span>Thermostat<span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*Providing
drivers: Homematic\*/</span>  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required <span
style="color: #666666; ">=</span> CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">MUST\_EXIST</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span>
TemperatureSensor tempSens <span style="color: #666666; ">=</span>
model<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">temperatureSensor</span><span
style="color: #666666; ">();</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*Providing
drivers: Homematic\*/</span>  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required <span
style="color: #666666; ">=</span> CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">MUST\_EXIST</span><span
style="color: #666666; ">)</span>  
   <span style="color: #AA22FF; ">@Access</span><span
style="color: #666666; ">(</span>mode <span
style="color: #666666; ">=</span> AccessMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">SHARED</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span>
TemperatureResource setpoint <span style="color: #666666; ">=</span>
tempSens<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">settings</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setpoint</span><span
style="color: #666666; ">();</span>  
  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required <span
style="color: #666666; ">=</span> CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">OPTIONAL</span><span
style="color: #666666; ">)</span>  
   <span style="color: #AA22FF; ">@Access</span><span
style="color: #666666; ">(</span>mode <span
style="color: #666666; ">=</span> AccessMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">READ\_ONLY</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span>
TemperatureResource setpointFeedback <span
style="color: #666666; ">=</span> tempSens<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">deviceFeedback</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setpoint</span><span
style="color: #666666; ">();</span>  
  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required <span
style="color: #666666; ">=</span> CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">OPTIONAL</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span>
TemperatureResource reading <span style="color: #666666; ">=</span>
tempSens<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">reading</span><span
style="color: #666666; ">();</span>  
  
   <span style="color: #AA22FF; ">@Existence</span><span
style="color: #666666; ">(</span>required <span
style="color: #666666; ">=</span> CreateMode<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">MUST\_EXIST</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> Room room <span
style="color: #666666; ">=</span> model<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">location</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">room</span><span
style="color: #666666; ">();</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*\*  
     \* Constructor for the access pattern. This constructor is invoked
by the framework.  
     \*/</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">ThermostatPattern</span><span
style="color: #666666; ">(</span>Resource device<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span
style="font-weight: bold; color: #008000; ">super</span><span
style="color: #666666; ">(</span>device<span
style="color: #666666; ">);</span>  
    <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>

Setup the rooms management
--------------------------

When a fitting resource is found (this may be a top-level resource or a
sub resource) the *patternAvailable* callback within the respective
ResourcePatternListener is called. You can remove the
*processInterdependies()* calls there, also in the *patternUnavailable*
callback.

The next task for our app is to interlink thermostats and window sensors
via the rooms in which they are installed. This is a very common task.
As this needs information from more than one listener class it has to be
organized in the controller. Add LinkingResourceManagement members to
the controller (class *WindowHeatControlController*), which sort the
resources found according to their rooms, for thermostats and window
sensors (note: the *appConfigData,
thermostatListener *and* windowSensorListener* fields should already
exist in the class):

<span style="font-weight: bold; color: #008000; ">public</span>
WindowHeatControl2Config appConfigData<span
style="color: #666666; ">;</span>  
<span style="font-weight: italic; color: #408080; ">// keeps track of
window sensor -&gt; room associations  
</span> <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span>
LinkingResourceManagement<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> WindowSensorPattern<span
style="color: #666666; ">&gt;</span> windowSensors<span
style="color: #666666; ">;</span>  
<span style="font-weight: italic; color: #408080; ">// keeps track of
thermostat -&gt; room associations  
</span> <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span>
LinkingResourceManagement<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> ThermostatPattern<span
style="color: #666666; ">&gt;</span> thermostats<span
style="color: #666666; ">;</span>  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">WindowHeatControl2Controller</span><span
style="color: #666666; ">(</span>ApplicationManager appMan<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">appMan</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">;</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">log</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogger</span><span
style="color: #666666; ">();</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">advAcc</span> <span
style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourcePatternAccess</span><span
style="color: #666666; ">();</span>  
   
        initConfigurationResource<span
style="color: #666666; ">();</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">windowSensors</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
LinkingResourceManagement<span
style="color: #666666; ">&lt;&gt;();</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">thermostats</span> <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
LinkingResourceManagement<span
style="color: #666666; ">&lt;&gt;();</span>  
        initDemands<span style="color: #666666; ">();</span>  
<span style="color: #666666; ">}</span>

Next we introduce a RoomLogic class (in the main package: right-click
the package *com.example.app.windowheatcontrol* -&gt; New -&gt; Class
-&gt; enter class name *RoomLogic*) - we will create one instance per
room in the system, which will manage the devices in the room:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">RoomLogic</span> <span
style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">private</span>
<span style="font-weight: bold; color: #008000; ">final</span> Room
room<span style="color: #666666; ">;</span>  
   <span style="font-weight: italic; color: #408080; ">// provides
access to the thermostats in this room, which may change dynamically  
</span>    <span
style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span>
LinkingManagementAccess<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> ThermostatPattern<span
style="color: #666666; ">&gt;</span> thermostats<span
style="color: #666666; ">;</span>  
   <span style="font-weight: italic; color: #408080; ">// provides
access to the window sensors in this room, which may change
dynamically  
</span>    <span
style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span>
LinkingManagementAccess<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> WindowSensorPattern<span
style="color: #666666; ">&gt;</span> windowSensors<span
style="color: #666666; ">;</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">RoomLogic</span><span
style="color: #666666; ">(</span>Room room<span
style="color: #666666; ">,</span>  
                          LinkingManagementAccess<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> ThermostatPattern<span
style="color: #666666; ">&gt;</span> thermostats<span
style="color: #666666; ">,</span>  
                          LinkingManagementAccess<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> WindowSensorPattern<span
style="color: #666666; ">&gt;</span> windowSensors<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">room</span> <span
style="color: #666666; ">=</span> room<span
style="color: #666666; ">;</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">thermostats</span> <span
style="color: #666666; ">=</span> thermostats<span
style="color: #666666; ">;</span>  
       <span
style="font-weight: bold; color: #008000; ">this</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">windowSensors</span> <span
style="color: #666666; ">=</span> windowSensors<span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  
   <span style="font-weight: italic; color: #408080; ">// new thermostat
has been added, or old one removed  
</span>    <span
style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">settingsChanged</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: italic; color: #408080; ">// TODO  
</span>    <span style="color: #666666; ">}</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">addWindowSensor</span><span
style="color: #666666; ">(</span>WindowSensorPattern pattern<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: italic; color: #408080; ">// TODO  
</span>    <span style="color: #666666; ">}</span>  
  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">removeWindowSensor</span><span
style="color: #666666; ">(</span>WindowSensorPattern sensor<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
       <span style="font-weight: italic; color: #408080; ">// TODO  
</span>    <span style="color: #666666; ">}</span>  
  
<span style="color: #666666; ">}</span>

We do not pass the *LinkingResourceManagement* itself to the room
controller, but the *LinkingManagementAccess*, so that the room
controller for a given room only gets access to the devices in its own
room. Later on, we will see how this works. We do not create any
instances of the room controller yet; they will be created as soon as a
matching device for a room is available. Add the following line to the
variable declarations in WindowHeatControlController:

<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span> Map<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">,</span> RoomLogic<span
style="color: #666666; ">&gt;</span> roomControllers <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> HashMap<span
style="color: #666666; ">&lt;&gt;();</span>

and a new method 

<span style="font-weight: bold; color: #008000; ">public</span>
RoomLogic <span style="color: #0000FF; ">getController</span><span
style="color: #666666; ">(</span>Room room<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    room <span style="color: #666666; ">=</span> room<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLocationResource</span><span
style="color: #666666; ">();</span>  
    RoomLogic controller <span style="color: #666666; ">=</span>
roomControllers<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">get</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">if</span> <span
style="color: #666666; ">(</span>controller <span
style="color: #666666; ">==</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        controller <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> RoomLogic<span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">,</span>  
                                        thermostats<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSingleResourceManagement</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">),</span>  
                                        windowSensors<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSingleResourceManagement</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">));</span>  
        roomControllers<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">put</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">,</span> controller<span
style="color: #666666; ">);</span>  
    <span style="color: #666666; ">}</span>  
    <span style="font-weight: bold; color: #008000; ">return</span>
controller<span style="color: #666666; ">;</span>  
<span style="color: #666666; ">}</span>

Take actions when new devices appear: Pattern listeners and Management Logic
----------------------------------------------------------------------------

See <span class="wikilink">[Take actions when new devices appear:Pattern
listeners, Management Logic and Running the
App](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Take%20actions%20when%20new%20devices%20appear%3A%20Pattern%20listeners%2C%20Management%20Logic%20and%20Running%20the%20App/)</span>

Adding battery access
---------------------

See <span class="wikilink">[Adding battery
access](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20Battery%20Access/)</span>

Excursion: Resource locations and paths
---------------------------------------

See <span class="wikilink">[Resource locations and
paths](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Resource%20locations%20and%20paths/)</span>

Excursion: Room access in patterns
----------------------------------

See <span class="wikilink">[Room Access in Patterns and Using the
Pattern
Debugger](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Room%20Access%20in%20Patterns%20and%20Using%20the%20Pattern%20Debugger/)</span>

Next: Testing the Application
=============================

In order to properly test the application, we need a setting where at
least one room with thermostats and window sensors is available, and
optionally a battery.  
Usually such devices are provided by drivers. As we do not have real
drivers available in our SDK sample development space, and it would be
cumbersome if we could only test with real deviecs, we use simulations
instead. For our Window-Heat control we need a simulated thermostat and
a door-window sensor. Create these elements as described in the <span
class="wikilink">[simulation
tutorial](/xwiki/bin/view/Tutorial%20Collection/Using%20OGEMA%20Simulation/)</span>
(we will need the Battery mentioned there later on also, so you can
create this device already now if you want).
