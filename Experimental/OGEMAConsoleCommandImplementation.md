Introduction
============

Besides GUI implementations via the OGEMA widget framework console
commands are another standard way for administration access to
applications. For systems with a weak communication / internet
connection or other restrictions regarding web GUI access console
commands are the core tool for administration.

Console Access Implementation
=============================

There are two usual ways to implement console commands. The first and
simpler options provides a class that declares to register the required
service via annotations. This requires a constructor without arguments -
references to the application accessed via console usually have to be
provided via static variables if not available as OSGi service itself.
The second and more flexible/recommended way is to register the service
explicitly. This needs some more support from the app providing the
console access.

Example for simple service definition:

<span style="color: #AA22FF; ">@Component</span><span
style="color: #666666; ">(</span>specVersion <span
style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"1.2"</span><span
style="color: #666666; ">)</span>  
<span style="color: #AA22FF; ">@Properties</span><span
style="color: #666666; ">(</span> <span
style="color: #666666; ">{</span>  
<span style="color: #AA22FF; ">@Property</span><span
style="color: #666666; ">(</span>name <span
style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"osgi.command.scope"</span><span
style="color: #666666; ">,</span> value <span
style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"logtransfer"</span><span
style="color: #666666; ">),</span>  
<span style="color: #AA22FF; ">@Property</span><span
style="color: #666666; ">(</span>name <span
style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"osgi.command.function"</span><span
style="color: #666666; ">,</span> value <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">{</span> <span
style="color: #BA2121; ">"sendlogs"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"setlastupdatetime"</span> <span
style="color: #666666; ">})</span>  
<span style="color: #666666; ">})</span>  
<span style="color: #AA22FF; ">@Service</span><span
style="color: #666666; ">(</span>ShellCommandsLTS<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">class</span><span
style="color: #666666; ">)</span>  
<span style="color: #AA22FF; ">@Descriptor</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Log
transfer commands"</span><span style="color: #666666; ">)</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">ShellCommandsLTS</span>
<span style="color: #666666; ">{</span>  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> SPLogTransfer
app<span style="color: #666666; ">;</span>  
  
   <span style="color: #AA22FF; ">@Descriptor</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"send
new log data now (for testing purposes, blocks while searching for
files)"</span><span style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">sendlogs</span><span
style="color: #666666; ">()</span> <span
style="font-weight: bold; color: #008000; ">throws</span> IOException
<span style="color: #666666; ">{</span>  
        app<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">logTransfer</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">transferNewLogs</span><span
style="color: #666666; ">();</span>  
    <span style="color: #666666; ">}</span>  
     
   <span style="color: #AA22FF; ">@Descriptor</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"set the
last update time for all series"</span><span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">setlastupdatetime</span><span
style="color: #666666; ">(</span><span
style="color: #AA22FF; ">@Descriptor</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"full
ISO8601 format"</span><span style="color: #666666; ">)</span> String
iso8601datetime<span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
        ZonedDateTime time <span style="color: #666666; ">=</span>
ZonedDateTime<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">parse</span><span
style="color: #666666; ">(</span>iso8601datetime<span
style="color: #666666; ">);</span>  
        app<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">logTransfer</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogs</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">forEach</span><span
style="color: #666666; ">(</span>s <span
style="color: #666666; ">-&gt;</span> s<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">setLastTransferTime</span><span
style="color: #666666; ">(</span>time<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">toInstant</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">toEpochMilli</span><span
style="color: #666666; ">()));</span>  
   <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>  

Example for recommended implementation:

See <span
class="wikiexternallink">[activate-logmodus/ShellCommandsLTS](https://github.com/ogema/ogema-widgets-extended/blob/master/src/activate-log-modus/src/main/java/org/ogema/tools/app/logtransfercontrol/ShellCommandsLTS.java)</span>
.
