This sample app illustrates some basic OGEMA concepts, such as the start
and stop methods, the resource database, and timers. The full source
code is available from Github, see link at the end of the page.

**Note that this app demonstrates a minmal executable OGEMA application.
This app is not compatble with extended SDK functions and should thus
not be used as template for any other development.**

Create the project
==================

First create a new app:

-   in the upper menu select *File -&gt; New -&gt; Project... -&gt;
    Ogema -&gt; App.*
-   the "New OGEMA App Project" dialog appears. Enter the data as in the
    screenshot, in particular make sure to select* Project type: App
    without GUI. *Click *Finished*.

![wizard2.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/wizard2.png)

-   The new project will be created in your workspace. It can be found
    as "hello-ogema" in the project explorer. After expanding the
    "src/main/java" folder, it will look something like this:  
    ![helloOgemaProjectBlownUp.png](https://community.ogema-source.net/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/helloOgemaProjectBlownUp.png)

<!-- -->

-   Delete the lower package
    ("org.smartrplace.external.helloogema.config"), and the
    "HelloOgemaController.java" file - we don't need them for this app.
    Note that the class ending on Controller is required for several SDK
    functionalities and should thus not be deleted for any app developed
    by you.
-   Open the remaining Java file "HelloOgemaApp" - it should show some
    error warnings, because it still references the deleted fie. Remove
    all lines that reference the controller and the urlPath, then the
    source code should looks as follows:

<span style="font-weight: bold; color: #008000; ">package</span> <span
style="font-weight: bold; color: #0000FF; ">org.smartrplace.external.helloogema</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.apache.felix.scr.annotations.Component</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.apache.felix.scr.annotations.Service</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.application.Application</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.application.ApplicationManager</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">import</span> <span
style="font-weight: bold; color: #0000FF; ">org.ogema.core.logging.OgemaLogger</span><span
style="color: #666666; ">;</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\*  
 \* Template OGEMA application class  
 \*/</span>  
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
style="font-weight: bold; color: #0000FF; ">HelloOgemaApp</span> <span
style="font-weight: bold; color: #008000; ">implements</span>
Application <span style="color: #666666; ">{</span>  
  
   <span style="font-weight: bold; color: #008000; ">private</span>
OgemaLogger log<span style="color: #666666; ">;</span>  
   <span style="font-weight: bold; color: #008000; ">private</span>
ApplicationManager appMan<span style="color: #666666; ">;</span>  
  
   <span style="font-weight: italic; color: #408080; ">/\*  
     \* This is the entry point to the application.  
     \*/</span>  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">start</span><span
style="color: #666666; ">(</span>ApplicationManager appManager<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
       <span style="font-weight: italic; color: #408080; ">// Remember
framework references for later.  
</span>        appMan <span style="color: #666666; ">=</span>
appManager<span style="color: #666666; ">;</span>  
        log <span style="color: #666666; ">=</span> appManager<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogger</span><span
style="color: #666666; ">();</span>  
    <span style="color: #666666; ">}</span>  
  
    <span style="font-weight: italic; color: #408080; ">/\*  
     \* Callback called when the application is going to be stopped.  
     \*/</span>  
   <span style="color: #AA22FF; ">@Override</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">stop</span><span
style="color: #666666; ">(</span>AppStopReason reason<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        log<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">info</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"{}
stopped"</span><span style="color: #666666; ">,</span> getClass<span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getName</span><span
style="color: #666666; ">());</span>  
        appMan <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
        log <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>

Possibly Eclipse still shows errors at this point. If a "Building
Workspace" or "Build" status is visible, wait until this is done, then
press Alt+F5 to refresh the project's Maven dependencies. This should
remove the warnings. For more details see <span class="wikilink">[Create
a new Project and Run
it](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/#HBuildtheapp)</span>

Create a Resource
=================

OGEMA comes equipped with a database, whose entries are stored
persistently, which means that they will be reloaded upon restart of the
system. In general, Resources are accessible to all applications,
although applications need to demand permissions in order to read,
write, create or delete Resources, and these permissions can be granted
or denied in a fine-granular way. For the time being we ignore the
permissions, since this is somewhat complex subject, and in our
development system we will simply disable security.  
We can access the database using the ApplicationManager that is passed
over in the *start* method. In order to create a new top level Resource,
we actually need the ResourceManager - it is obtained from the
ApplicationManager through the *\#getResourceManagement()* method. It
allows us to create a Resource by specifying its type and its name, as
follows (add this to the start method):

<span style="font-weight: bold; color: #008000; ">final</span>
StringResource helloResource <span style="color: #666666; ">=</span>
appManager<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getResourceManagement</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">createResource</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"helloOGEMA"</span><span
style="color: #666666; ">,</span> StringResource<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">);</span>

Here we create a StringResource, which is a value-bearing resource type,
in this case a value of type String. Let us set the value:

 helloResource<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setValue</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Hello
OGEMA!"</span><span style="color: #666666; ">);</span>

Then we should activate it, in order to signal other applications that
the Resource now contains a valid value:

helloResource<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">activate</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">);</span>

Create a Timer
==============

Now let's add a Timer, in order to periodically print the content of the
resource to the console.

  
Timer responseTimer <span style="color: #666666; ">=</span> appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">createTimer</span><span
style="color: #666666; ">(</span><span
style="color: #666666; ">10000</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">new</span>
TimerListener<span style="color: #666666; ">()</span> <span
style="color: #666666; ">{</span>  
    
<span style="color: #AA22FF; ">@Override</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">timerElapsed</span><span
style="color: #666666; ">(</span>Timer timer<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
 <span style="font-weight: italic; color: #408080; ">// print the
content of helloResource to the console  
</span>  System<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">out</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">println</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Timer
elapsed at "</span> <span style="color: #666666; ">+</span>
StringFormatHelper<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getFullTimeDateInLocalTimeZone</span><span
style="color: #666666; ">(</span>appMan<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getFrameworkTime</span><span
style="color: #666666; ">())</span>  
                       <span style="color: #666666; ">+</span> <span
style="color: #BA2121; ">"; message: "</span> <span
style="color: #666666; ">+</span> helloResource<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">());</span>  
<span style="color: #666666; ">}</span>  
  
<span style="color: #666666; ">});</span>

Add missing imports
===================

Eclipse should display a few error messages at this stage, because some
imports are missing. Hover the cursor over the marked types, then the
Eclipse wizard will display proposals for the imports. For the timer we
need to be careful to select the class
*org.ogema.core.application.Timer,* instead of *java.util.Timer,* or the
like. For* StringResource *and* StringResourceHelper *only one option
should be offered. Double-click the proposed classes to add the missing
imports. The error warnings should disappear. (Instead of the hovering
method, you can place the cursor at the end of the unknown class name,
and press Ctrl + Space, to open the Import wizard.)

![importWizard.png](/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/importWizard.png)

*Resolving the missing imports in Eclipse.*

Build the app
=============

Now we can build the app: right-click on the project and select *Run as*
-&gt; *Maven install*. The build process will start, and hopefully end
with a "Build successful" message. In case there are errors you may want
to compare your code to the one in the repository: <span
class="wikiexternallink"><https://github.com/ogema/tutorial/blob/master/src/hello-ogema/src/main/java/com/example/app/hello/ogema/HelloOgemaApp.java></span>.

Start the app
=============

That's it... our app is ready to go! So let's add it to the start
configuration of the OGEMA rundir. In the workspace you should have a
project called "stdRundir", with a subfolder "config", that in turn
contains a file "config.xml". Open the file in Eclipse (you may need to
select the "Show source" tab to see the actual file content), and add a
line to the bundle configurations:

<span style="color: #666666; ">&lt;</span>bundle dir<span
style="color: #666666; ">=</span><span
style="color: #BA2121; ">"bin/apps"</span> groupId<span
style="color: #666666; ">=</span><span
style="color: #BA2121; ">"com.example.app"</span> artifactId<span
style="color: #666666; ">=</span><span
style="color: #BA2121; ">"hello-ogema"</span> version<span
style="color: #666666; ">=</span><span
style="color: #BA2121; ">"1.0.0-SNAPSHOT"</span> startLevel<span
style="color: #666666; ">=</span><span
style="color: #BA2121; ">"30"</span> <span
style="color: #666666; ">/&gt;</span>

The parameters "groupId", "artifactId" and "version" must match the ones
in the pom.xml file of the application. Now start the rundir: In
stdRundir right-click the file *default\_clean.launch* -&gt; select *Run
as* -&gt; *default\_clean*. The Eclipse console should open, and display
the framework log messages. After a while, you should only see new
messages appearing from the hello-ogema app: 

<img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/helloMessages.png?width=921&amp;height=408" width="921" height="408" alt="helloMessages.png" />

In the OGEMA Resource view, the newly created Resource will be visible
as well. Login to OGEMA in the browser as explained<span
class="wikilink">[ here](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/#HAccesstheOGEMAuserinterface)</span>,
and open the Resource view at <span
class="wikiexternallink"><https://localhost:8443/ogema/frameworkadminindex/index.html#/resources></span>.
Our StringResource should appear as follows:

<img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/helloResourceView.png?width=900" width="900" alt="helloResourceView.png" />

To stop the Rundir execution, which is necessary before the Rundir can
be started again, click the red Stop Icon in the Eclipse main Menu Bar
or in the Console:

<img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/Eclipse_StopButton.png?width=220" width="220" alt="Eclipse_StopButton.png" />

For more information on Running / Managing the App with a Rundir see
<span class="wikilink">["Create a New Project and Run
it"](/xwiki/bin/view/Tutorial%20Collection/Create%20a%20new%20project/)</span>.

Modify the Resource
===================

Just for the sake of it, you can modify the content of the Resource via
the ResourceTreeManipulator App, available at <span
class="wikiexternallink"><https://localhost:8443/de/iwes/tools/resource/tree/manipulator/index.html></span>
(assuming the framework is running). The console messages should adapt
accordingly. In the manipulator app, first select the type
"org.ogema.core.model.Resource" (which matches all Resources), and enter
the resource path "helloOGEMA" in the second row. A text field should
appear, that lets you modify the Resource value.

<img src="/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/helloManipulator.png?width=874&amp;height=454" width="874" height="454" alt="helloManipulator.png" />

Get the source code
===================

The source code for this sample application can be obtained from Github:
<span
class="wikiexternallink"><https://github.com/ogema/tutorial></span>
(folder src/hello-ogema; see <span class="wikilink">[Get tutorial apps
from
Github](/xwiki/bin/view/Main/SDK%20Tutorial%20Overview/#HGettutorialappsfromGithub)</span>
for instructions), or <span class="wikiexternallink">[downloaded as a
zip
file](https://community.ogema-source.net/xwiki/bin/download/Tutorial%20Collection/Example%20projects/Hello%20OGEMA/WebHome/hello-ogema.zip)</span>.

Import the project into Eclipse: *File -&gt; Import -&gt; Maven -&gt;
Existing Maven projects -&gt; Root directory*: enter path to project
base folder -&gt;* Finish. *  
Note: this will fail if you have already created the app as described
above, because two projects cannot have the same name (*hello-ogema* in
this case)*.* A possible workaround is to modify the artifactId of the
downloaded app to *hello-ogema2* before importing it.* *For this
purpose, open the pom.xml file with an editor of your choice, and change
*hello-ogema* to* hello-ogema2*.

Next
====

------------------------------------------------------------------------

-   <span class="wikilink">[Proceed with the sensor
    app](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Sensor%20App/)</span>,
    that prints a message to the console whenever a new sensor device
    becomes available, and learn about the event-based database
    interaction.
-   <span class="wikilink">[Back to SDK tutorial
    overview.](/xwiki/bin/view/Main/SDK%20Tutorial%20Overview/)</span>
