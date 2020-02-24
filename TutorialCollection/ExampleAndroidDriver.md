Generally there are two types of interactions between OGEMA systems and
mobile systems like devices powered by Android or iOS:

-   User interaction - using the mobile device to display a GUI and
    allow the user to interact with an OGEMA app. This can be done via a
    native mobile app or via a web browser installed on the mobile
    device that displays the usual OGEMA web interface
-   Using the mobile device as a sensor / actor device or other
    source/recipient of data. This means e.g. using the mobile device to
    regognize a user entering the local WLAN, using the device's speaker
    as an alarm actor or accessing the database of the device. Such
    interaction requires a specific mobile app on the device, but also a
    driver on the OGEMA side that puts the data into an appropriate
    OGEMA data model.

In this tutorial we will deal with the second case. The interaction via
the OGEMA REST interface can also be used for pure
user-interaction-oriented mobile apps, though.

Setting up your Android development environment
===============================================

This is a very brief introduction how install Android Studio and how to
start a mobile app there. A tutorial on Android development is provided
on the Android Developer page.

First we assume that you have installed Android Studio as described on
the <span class="wikiexternallink">[Android Developer
Page](https://developer.android.com/studio/index.html)</span>. You will
probably need a Java 64-bit SDK to run it.  
Installation of Studio, SDK and starting Android Studio up for the first
time took aprox. 1,5 hours on my PC, so be patient. Getting additional
modules and updates during first start up took quite some time.

Check that your Android studio has installed all updates as described on
the <span class="wikiexternallink">[Android Update
page](https://developer.android.com/studio/intro/update.html)</span>.
Install additional components via the SDK manager as described here. You
should get the platform packages for the minimum API level supported (in
our example API level 15, see below) and for the most important
platforms you want to support. The following packages we also recommend
to get:

"
width="900"&gt;![AndroidStudioConfig1.png](/xwiki/bin/download/Tutorial%20Collection/Exame/WebHome/AndroidStudioConfig1.png)

and

<img src="/xwiki/bin/download/Tutorial%20Collection/Exame/WebHome/AndroidStudioConfig2.png?width=900" width="900" alt="AndroidStudioConfig2.png" />

Open the <span class="wikiexternallink">[Android sample application
provided at
Github](https://github.com/ogema/tutorial/tree/master/src/android/OGEMASampleConnector)</span>
with Android Studio. Try to build and run it with 'F10' or the button
with the green play icon. You might have to set
Tools-&gt;Android-&gt;Enable ADB Integration before it works correctly.
We tested the application mainly with a simulated Nexus 5, API 23
(Android 6.0, Marshmellow). Instead of a virtual device you can also
connect a real android device to your development PC and run the app
there. Just choose the connected device instead of a virtual device in
the Build&Run process. To enable an Android device for running/debugging
an application from Android Studio read <span
class="wikiexternallink">[this](https://developer.android.com/studio/run/device.html)</span>.
Very important: To access the developer settings, open the *Developer
options* in the system Settings. On Android 4.2 and higher, the
**Developer options** screen is hidden by default. To make it visible,
go to **Settings &gt; About phone** and tap **Build number** seven
times. Return to the previous screen to find **Developer options** at
the bottom. Especially for windows users it may be difficult to get the
specific ADB driver for the Android device connected, so we recommend to
use one of the manufacturers listed on the <span
class="wikiexternallink">[windows ADB installation
page](https://developer.android.com/studio/run/oem-usb.html)</span>.

Functionality Overview
======================

The mobile device checks whether it is connected to a WLAN. If so it
scans the local IP addresses (last byte of the IPv4 address) and checks
whether it can connect to an OGEMA REST interface on port 8443. Username
and passwort can be provided by the user in a simple App GUI. It tries
to write to a certain resource on the OGEMA framework to register.This
information allows the OGEMA Android driver to detect that the mobile
device is present in the local WLAN (presence detection).

The OGEMA driver shall generate an entry in a ResourceList of element
type PersonalDevicePresenceInfo from where the mobile app can read
messages and react on them, e.g. start the ring tone of the device or
send back some information.

Developing combined OGEMA / Android solutions
=============================================

When you want to test and develop solutions where you change OGEMA apps
as well as an Android app you will most likely want to run both systems
from your development PC. This is well possible:

-   Setup Android Studio first as described before. If your PC is not
    very strong you might want to close it as long as you setup your
    Eclipse-based OGEMA SDK environment.
-   Start the OGEMA SDK (Eclipse) and get the Rundirectory operating
    with the apps you need.
-   Connect an Android device to your PC. You could also use a virtual
    Android device on the PC, but these devices usually consume a lot of
    computing resources and cannot emulate Wifi/Network connection, so
    you should really use a separate hardware device  
    Make sure the Android device is connected to the same Wifi network
    as your development PC
-   Start Android studio and Build/Run the App on the Android hardware
    device.  
    Check if all communication and interaction works as intended.

OGEMA Driver
============

Create an OGEMA driver with the following settings:

![AndroidSampleDriverCreate1.png](/xwiki/bin/download/Tutorial%20Collection/Exame/WebHome/AndroidSampleDriverCreate1.png)

and

![AndroidSampleDriverCreate2.png](/xwiki/bin/download/Tutorial%20Collection/Exame/WebHome/AndroidSampleDriverCreate2.png)

This driver does not connect to the remote device actively, but waits
for the mobile device to connect. Still it could be possible to provide
configuration information for certain mobile devices (based on the
mobileId used here) even if they have not yet connected. Still the
driver does not have to look for existing configurations that would
trigger communication operations, so we can delete the pattern and the
listener here (packages ending on pattern and patternlistener). This
also means we have to remove some references to the listener from the
class SampleAndroiddriverApp.

As next step we add a StringResource to which the mobile app can write
and a list of known devices. The resource type <span
class="wikiexternallink">[PersonalDevicePresenceInfo](https://www.ogema-source.net/apidocs/experimental/org/ogema/model/user/PersonalDevicePresenceInfo.html)</span>
is intended to represent a mobile device that is used for personal
presence detection, but also further interaction with OGEMA. The code
for the class SampleAndroiddriverConfig should then look like this:

<span style="font-weight: bold; color: #008000; ">package</span> <span
style="font-weight: bold; color: #0000FF; ">com.example.androiddriver.drivermodel</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.ResourceList</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.model.simple.StringResource</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.model.prototypes.Configuration</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.model.user.PersonalDevicePresenceInfo</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\*  
 \* The global configuration resource type for this app.  
 \*/</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">interface</span> <span
style="font-weight: bold; color: #0000FF; ">SampleAndroiddriverConfig</span>
<span style="font-weight: bold; color: #008000; ">extends</span>
Configuration <span style="color: #666666; ">{</span>  
<span style="font-weight: italic; color: #408080; ">/\*\* Connection
information kept separate from mobile devices for compatibility with
standard driver model\*/</span>  
 ResourceList<span
style="color: #666666; ">&lt;</span>SampleAndroiddriverModel<span
style="color: #666666; ">&gt;</span> <span
style="color: #0000FF; ">connections</span><span
style="color: #666666; ">();</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\* Device
information. The mobile device will also read/write with this resource
via the REST interface\*/</span>  
 ResourceList<span
style="color: #666666; ">&lt;</span>PersonalDevicePresenceInfo<span
style="color: #666666; ">&gt;</span> <span
style="color: #0000FF; ">mobileDeviceConfig</span><span
style="color: #666666; ">();</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\*Receive initial
information from mobile device here\*/</span>  
 StringResource <span style="color: #0000FF; ">dataInflow</span><span
style="color: #666666; ">();</span>  
<span style="color: #666666; ">}</span>

The controller needs to listen to new data in dataInflow. This may be
realized at the end of the constructor of
SampleAndroiddriverConectionManager like this:

   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">SampleAndroiddriverConectionManager</span><span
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
   
        initConfigurationResource<span
style="color: #666666; ">();</span>  
         
  ResourceValueListener<span
style="color: #666666; ">&lt;</span>StringResource<span
style="color: #666666; ">&gt;</span> listener <span
style="color: #666666; ">=</span>  
   <span style="font-weight: bold; color: #008000; ">new</span>
ResourceValueListener<span
style="color: #666666; ">&lt;</span>StringResource<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">resourceChanged</span><span
style="color: #666666; ">(</span>StringResource resource<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"dataflowIn changed:"</span><span
style="color: #666666; ">+</span>resource<span
style="color: #666666; ">);</span>  
    String val <span style="color: #666666; ">=</span> resource<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">();</span>  
   <span style="color: #B00040; ">int</span> i <span
style="color: #666666; ">=</span> val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">indexOf</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"mobilid="</span><span
style="color: #666666; ">);</span>  
   <span style="color: #B00040; ">int</span> j <span
style="color: #666666; ">=</span> val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">indexOf</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"&ssid="</span><span
style="color: #666666; ">);</span>  
    String mobilId<span style="color: #666666; ">,</span> ssId<span
style="color: #666666; ">;</span>  
   <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>j<span
style="color: #666666; ">&lt;</span><span
style="color: #666666; ">0</span><span style="color: #666666; ">)</span>
<span style="color: #666666; ">{</span>  
    <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">length</span><span
style="color: #666666; ">()</span> <span
style="color: #666666; ">&gt;</span> <span
style="color: #666666; ">(</span>i<span
style="color: #666666; ">+</span><span
style="color: #666666; ">8</span><span
style="color: #666666; ">))</span> mobilId <span
style="color: #666666; ">=</span> val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">substring</span><span
style="color: #666666; ">(</span>i<span
style="color: #666666; ">+</span><span
style="color: #666666; ">8</span><span
style="color: #666666; ">);</span>  
    <span style="font-weight: bold; color: #008000; ">else</span>
mobilId <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
     ssId <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">else</span> <span
style="color: #666666; ">{</span>  
     mobilId <span style="color: #666666; ">=</span> val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">substring</span><span
style="color: #666666; ">(</span>i<span
style="color: #666666; ">+</span><span
style="color: #666666; ">8</span><span style="color: #666666; ">,</span>
j<span style="color: #666666; ">);</span>  
     ssId <span style="color: #666666; ">=</span> val<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">substring</span><span
style="color: #666666; ">(</span>j<span
style="color: #666666; ">+</span><span
style="color: #666666; ">6</span><span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
    processInflow<span style="color: #666666; ">(</span>mobilId<span
style="color: #666666; ">,</span> ssId<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
  appConfigData<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">dataInflow</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">addValueListener</span><span
style="color: #666666; ">(</span>listener<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
   
 <span style="color: #666666; ">}</span>  
     
<span style="font-weight: bold; color: #008000; ">private</span>
PersonalDevicePresenceInfo <span
style="color: #0000FF; ">processInflow</span><span
style="color: #666666; ">(</span>String mobilId<span
style="color: #666666; ">,</span> String ssId<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
 <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>mobilId <span
style="color: #666666; ">==</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">return</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
 <span style="color: #666666; ">}</span>  
  PersonalDevicePresenceInfo mcToUse <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
 <span style="font-weight: bold; color: #008000; ">for</span><span
style="color: #666666; ">(</span>SampleAndroiddriverModel
deviceData<span style="color: #666666; ">:</span> appConfigData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">connections</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getAllElements</span><span
style="color: #666666; ">())</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>deviceData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">target</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">mobilSerialId</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">equals</span><span
style="color: #666666; ">(</span>mobilId<span
style="color: #666666; ">))</span> <span
style="color: #666666; ">{</span>  
    mcToUse <span style="color: #666666; ">=</span> deviceData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">target</span><span
style="color: #666666; ">();</span>  
   <span style="font-weight: bold; color: #008000; ">break</span><span
style="color: #666666; ">;</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">}</span>  
 <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>mcToUse <span
style="color: #666666; ">==</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: italic; color: #408080; ">//create new  
</span>   String mobilIdName <span style="color: #666666; ">=</span>
ResourceUtils<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValidResourceName</span><span
style="color: #666666; ">(</span>mobilId<span
style="color: #666666; ">);</span>  
  <span style="font-weight: italic; color: #408080; ">//mcToUse =
appConfigData.connections().addDecorator(mobilIdName,
SampleAndroiddriverModel.class).target();  
</span>   mcToUse <span style="color: #666666; ">=</span>
appConfigData<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">mobileDeviceConfig</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">addDecorator</span><span
style="color: #666666; ">(</span>mobilIdName<span
style="color: #666666; ">,</span> PersonalDevicePresenceInfo<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">mobilSerialId</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">mobilSerialId</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>mobilId<span
style="color: #666666; ">);</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">trackPresence</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">trackPresence</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">messageToDevice</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">messageToDevice</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">""</span><span
style="color: #666666; ">);</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">lastMessageIdReceivedByDevice</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">lastMessageIdReceivedByDevice</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">""</span><span
style="color: #666666; ">);</span>  
  <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>ssId <span
style="color: #666666; ">!=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">ssId</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
    mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">ssId</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>ssId<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">lastMessageReceived</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">presenceDetected</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">create</span><span
style="color: #666666; ">();</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">presenceDetected</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>  
   mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">activate</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
    
  <span style="font-weight: italic; color: #408080; ">//create driver
configuration resource  
</span>   SampleAndroiddriverModel comRes <span
style="color: #666666; ">=</span> appConfigData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">connections</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">addDecorator</span><span
style="color: #666666; ">(</span>mobilIdName<span
style="color: #666666; ">,</span> SampleAndroiddriverModel<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>  
   comRes<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">target</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setAsReference</span><span
style="color: #666666; ">(</span>mcToUse<span
style="color: #666666; ">);</span>  
   comRes<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">activate</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
  
 <span style="color: #666666; ">}</span>  
  mcToUse<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">lastMessageReceived</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span>appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getFrameworkTime</span><span
style="color: #666666; ">());</span>  
 <span
style="font-weight: italic; color: #408080; ">//mcToUse.presenceDetected().setValue(true);  
</span>  <span style="font-weight: bold; color: #008000; ">return</span>
mcToUse<span style="color: #666666; ">;</span>  
<span style="color: #666666; ">}</span>  

Android App
===========

For the development of further OGEMA-related apps the Util classes of
the Android App are most important:

-   <span
    class="wikiexternallink">[com.example.ogema.connector.util\_rest.RESTClient](https://github.com/ogema/tutorial/blob/master/src/android/OGEMASampleConnector/app/src/main/java/com/example/ogema/connector/util_rest/RESTClient.java)</span>
    : Helper for connecting to an OGEMA system via the OGEMA REST
    interface
-   <span
    class="wikiexternallink">[com.example.ogema.connector.util\_file.FileUtil](https://github.com/ogema/tutorial/blob/master/src/android/OGEMASampleConnector/app/src/main/java/com/example/ogema/connector/util_file/FileUtil.java)</span>
    : Collection of util methods for file reading and writing
-   <span
    class="wikiexternallink">[com.example.ogema.connector.util\_other.AudioHelper](https://github.com/ogema/tutorial/blob/master/src/android/OGEMASampleConnector/app/src/main/java/com/example/ogema/connector/util_other/AudioHelper.java)</span>
    : Util methods for controlling acoustic alarm

The class <span
class="wikiexternallink">[WLANOGEMAService](https://github.com/ogema/tutorial/blob/master/src/android/OGEMASampleConnector/app/src/main/java/com/example/ogema/connector/util_wlan/WLANOGEMAService.java)</span>
implements a service (that continues to run once the app has been opened
once even if the app is not visible on the screen). The service scans
the local Wifi network for OGEMA instances and performs write and read
operations. The <span
class="wikiexternallink">[ServletWLANActivity](https://github.com/ogema/tutorial/blob/master/src/android/OGEMASampleConnector/app/src/main/java/com/example/ogema/connector/ServletWLANActivity.java)</span>,
which generates the screen shown initially, starts this service. When
the app is started in the emulator it should look like this:

<img src="/xwiki/bin/download/Tutorial%20Collection/Exame/WebHome/AndroidSampleApp.png?height=500" height="500" alt="AndroidSampleApp.png" />

### Additional information and recommendations

As recommended by <span
class="wikiexternallink">[F-Droid](https://f-droid.org/wiki/page/Android_App_Porting_Guide)</span>
you should set the minimum Android API level to 4 (Android 1.6) or
higher for your applications. In our driver we use a minimum API level
of 15 (Android 4.03) and a target API level of 22 (Android 5.1).

Notes on Getting Started with Android Studio
--------------------------------------------

-   After installation the XML-viewer did not work, said I should update
    Android Studio. There was an update of Android Studio available that
    was not part of the initial download (though 2 days old). Then I
    still had to start a rebuild via a link provided with the error and
    re-open the file
-   The x86 hardware acceleration was not activated on my machine =&gt;
    I could only run virtual devices with an ARM emulator  
    To run also x86 emulators changes in BIOS were required. During
    change in BIOS Windows Bitlocker had to be deactivated
-   Tested Debugging: Works fine, but at some point could not connect
    anymore, probably have to restart machine  
    Generally debugging and logging are sometimes quite confusing.Log
    Messages sent with the Android Log class can be viewed in Android
    Studio:"6:Android", "logcat" (in Debug and normal Run mode)  
    Debug mode does not really work for server/client communication
    debugging  
    To be sure that messages are really sent to the console, log them
    with Log.e
    <img src="/xwiki/resources/icons/silk/help.png" class="wikimodel-freestanding" alt="help" />
-   When opening the Android Device Monitor be very patient! It may ask
    for certain Google permission in a separate windows that may be
    hidden. So if it does not open at all minize other windows to find
    the Google window.
-   To store the logcat file from the device: Go to logcat window -&gt;
    Strg+A -&gt; Strg+C -&gt; Paste into some text file (see also <span
    class="wikiexternallink">[Zendesk](https://spryfox.zendesk.com/entries/62276510-How-do-I-get-a-Log-File-using-Android-Studio-)</span>)
