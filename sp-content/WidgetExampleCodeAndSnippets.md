Dropdown with dependent widgets
===============================

It is a common task when developing user pages that a dropdown shall be
presented and the content of some widgets depends on the selection of
the Dropdown. The dropdown e.g. might offer several room options and the
dependent widgets show some information on the room selected. In the
following such an example is provided that could be included into the
window-heat-control app. Instead of providing the information for all
rooms controlled by the application the page could also provide a
dropdown that allows to select a single room and information for just
this single room. We just include the two elementsin the code example on
the <span class="wikilink">[tutorial
page](/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20GUI%20to%20the%20Window-Heat-Battery%20application/)</span>
as dependent widgets here. Again we first declare the widgets to be
used:

-   Dropdown for selection of the room
-   A label for showing the name of the room
-   An edit field to display and change the temperature setpoint

The declarations look like this:

<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span>
TemplateDropdown<span style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;</span> roomDrop<span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span>
ResourceLabel<span style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;</span> name<span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">final</span>
ValueInputField<span style="color: #666666; ">&lt;</span>Float<span
style="color: #666666; ">&gt;</span> setpoint<span
style="color: #666666; ">;</span>  

Next we instantiate the dropdown. TemplateDropdown like tables havsa
template that determines the ID and the label to be shown for each
option. ResourceDropdown uses a DefaultResourceTemplate that presents
ResourceUtils.getHumanReadableName as label. In our example we modify
this template to also include information on the type of the room (e.g.
living room, bath room, ...):

  DisplayTemplate<span style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;</span> dropDownTemplate <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
DefaultResourceTemplate<span
style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> String
<span style="color: #0000FF; ">getLabel</span><span
style="color: #666666; ">(</span>Room room<span
style="color: #666666; ">,</span> OgemaLocale locale<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">type</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">isActive</span><span
style="color: #666666; ">())</span>  
    <span style="font-weight: bold; color: #008000; ">return</span>
ResourceUtils<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getHumanReadableName</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">)+</span><span style="color: #BA2121; ">"
Type:"</span><span
style="color: #666666; ">+</span>IntegerEnumHelper<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getRoomTypeString</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">type</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">getValue</span><span
style="color: #666666; ">());</span>  
   <span style="font-weight: bold; color: #008000; ">else</span> <span
style="font-weight: bold; color: #008000; ">return</span> <span
style="font-weight: bold; color: #008000; ">super</span><span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLabel</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">,</span> locale<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  

Like for the table we have to make sure that all rooms controlled are
offered by the dropdown, which is done in the onGET method. We also have
to make sure that the dependent widgets showing the name of the room and
the temperature setpoint edit field really show use the resource/value
for the room selected and change their value when the user selects
another room. Generally there are two ways to realize this: Either the
resource of the dependent widget is set in the updateDependentWidgets of
the dropdown or the dependent widgets get itself the selected room in
its onGET method. We show both options below. The updateDependentWidgets
method is called when the initial GET is performed for the page (so the
page is entirely loaded by the browser) and when a POST request is
received by the widget on the server. In these cases the dependent
widgets need to be updated.

  roomDrop <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
TemplateDropdown<span style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"roomDrop"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    
  <span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
    
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: italic; color: #408080; ">//find all
managed rooms  
</span>    update<span
style="color: #666666; ">(</span>appController<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getActiveRooms</span><span
style="color: #666666; ">(),</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">updateDependentWidgets</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    Room room <span style="color: #666666; ">=</span>
getSelectedItem<span style="color: #666666; ">(</span>req<span
style="color: #666666; ">);</span>  
    name<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">selectItem</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
  roomDrop<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setTemplate</span><span
style="color: #666666; ">(</span>dropDownTemplate<span
style="color: #666666; ">);</span>  

The ResourceLabel widget just shows the content of
ResourceUtils.getHumanReadableName. So using this widget we do not have
to override any methid anymore, we just set the room selected in the
updateDependentWidgets method and declare the ResourceLabel:

  name <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
ResourceLabel<span style="color: #666666; ">&lt;</span>Room<span
style="color: #666666; ">&gt;(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"name"</span><span
style="color: #666666; ">);</span>  

In the onGET and onPOST methods of the ValueInputField we have to get
the selected item of the dropdown:

  setpoint <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
ValueInputField<span style="color: #666666; ">&lt;</span>Float<span
style="color: #666666; ">&gt;(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"setpoint"</span><span
style="color: #666666; ">,</span> Float<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">TYPE</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  
  <span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPOSTComplete</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    Room room <span style="color: #666666; ">=</span> roomDrop<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSelectedItem</span><span
style="color: #666666; ">(</span>req<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">final</span>
RoomLogic controller <span style="color: #666666; ">=</span>
appController<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getController</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">);</span>  
    Float value <span style="color: #666666; ">=</span>
getNumericalValue<span style="color: #666666; ">(</span>req<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">if</span> <span
style="color: #666666; ">(</span>value <span
style="color: #666666; ">==</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     alert<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">showAlert</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Please
enter a valid temperature"</span><span style="color: #666666; ">,</span>
<span style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
    <span style="font-weight: bold; color: #008000; ">return</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
   <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
     controller<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setCurrentTemperatureSetpoint</span><span
style="color: #666666; ">(</span>value<span
style="color: #666666; ">);</span>  
     alert<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">showAlert</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"New
temperature setpoint for room "</span> <span
style="color: #666666; ">+</span> ResourceUtils<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getHumanReadableName</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">+</span> <span style="color: #BA2121; ">":
"</span> <span style="color: #666666; ">+</span> value <span
style="color: #666666; ">+</span> <span
style="color: #BA2121; ">"Â°C"</span><span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">catch</span> <span
style="color: #666666; ">(</span>IllegalArgumentException e<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     alert<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">showAlert</span><span
style="color: #666666; ">(</span>e<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getMessage</span><span
style="color: #666666; ">(),</span> <span
style="font-weight: bold; color: #008000; ">false</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span>  
  <span style="color: #666666; ">}</span>  
    
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onGET</span><span
style="color: #666666; ">(</span>OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    Room room <span style="color: #666666; ">=</span> roomDrop<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSelectedItem</span><span
style="color: #666666; ">(</span>req<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">final</span>
RoomLogic controller <span style="color: #666666; ">=</span>
appController<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getController</span><span
style="color: #666666; ">(</span>room<span
style="color: #666666; ">);</span>  
   <span style="color: #B00040; ">float</span> temp <span
style="color: #666666; ">=</span> controller<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getCurrentTemperatureSetpoint</span><span
style="color: #666666; ">();</span>  
    setNumericalValue<span style="color: #666666; ">(</span>temp<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
    
 <span style="color: #666666; ">};</span>  
  setpoint<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDefaultUnit</span><span
style="color: #666666; ">(</span><span
style="color: #BA2121; ">"Â°C"</span><span
style="color: #666666; ">);</span>  
  setpoint<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDefaultPollingInterval</span><span
style="color: #666666; ">(</span>UPDATE\_RATE<span
style="color: #666666; ">);</span>  

FileUpload
==========

This class provides everything to realize a file upload via an OGEMA
GUI:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">FileUploader</span> <span
style="color: #666666; ">{</span>  
<span style="font-weight: bold; color: #008000; ">protected</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">fileUploadFinished</span><span
style="color: #666666; ">(</span>FileItem fileItem<span
style="color: #666666; ">,</span> Float context<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span>  
   <span style="font-weight: bold; color: #008000; ">throws</span>
IOException<span style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> FileUpload
upload<span style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span>
FileUploadListener<span style="color: #666666; ">&lt;</span>Float<span
style="color: #666666; ">&gt;</span> listener<span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">final</span> Button
buttonUpload<span style="color: #666666; ">;</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\* Do not forget
to add upload and buttonUpload to the page, this is not done by the
constructor.  
  \*  
  \* @param page  
  \* @param appMan  
  \* @param alert if null no alert notification on started uploaded is
implemented  
  \*/</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">FileUploader</span><span
style="color: #666666; ">(</span>WidgetPage<span
style="color: #666666; ">&lt;?&gt;</span> page<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">final</span>
ApplicationManager appMan<span style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">final</span> Alert
alert<span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  upload <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> FileUpload<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"upload"</span><span
style="color: #666666; ">,</span>  
    appMan<span style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
  listener <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
FileUploadListener<span style="color: #666666; ">&lt;</span>Float<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">fileUploaded</span><span
style="color: #666666; ">(</span>FileItem fileItem<span
style="color: #666666; ">,</span> Float context<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
     fileUploadFinished<span
style="color: #666666; ">(</span>fileItem<span
style="color: #666666; ">,</span> context<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
   <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">catch</span> <span
style="color: #666666; ">(</span>IOException e<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
     appMan<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getLogger</span><span
style="color: #666666; ">().</span><span
style="color: #7D9029; ">error</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Error
copying file"</span><span style="color: #666666; ">,</span>e<span
style="color: #666666; ">);</span>  
    <span style="font-weight: bold; color: #008000; ">return</span><span
style="color: #666666; ">;</span>  
   <span style="color: #666666; ">}</span>  
  <span style="color: #666666; ">}</span>  
    
 <span style="color: #666666; ">};</span>  
  buttonUpload <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"buttonUploadReplay"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Upload&Update Replay-on-clean"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
 <span style="font-weight: italic; color: #408080; ">//final Button
buttonUploadReplay = new Button(page, "buttonUploadReplay",
"Upload&Reboot") {  
</span>   <span
style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPOSTComplete</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    upload<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">registerListener</span><span
style="color: #666666; ">(</span>listener<span
style="color: #666666; ">,</span> <span
style="color: #666666; ">1.5f</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
   <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>alert <span
style="color: #666666; ">!=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> alert<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">showAlert</span><span
style="color: #666666; ">(</span><span style="color: #BA2121; ">"Started
Upload!"</span><span style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
     buttonUpload<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>upload<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">if</span><span
style="color: #666666; ">(</span>alert <span
style="color: #666666; ">!=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span> buttonUpload<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>alert<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">);</span>  
<span style="color: #666666; ">}</span>  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> String
destinationFile <span style="color: #666666; ">=</span> <span
style="color: #BA2121; ">"uploadDest/destinationFile"</span><span
style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">fileUploadFinishedTemplate</span><span
style="color: #666666; ">(</span>FileItem fileItem<span
style="color: #666666; ">,</span> Float context<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span>  
  <span style="font-weight: bold; color: #008000; ">throws</span>
IOException <span style="color: #666666; ">{</span>  
  File destFile <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> File<span
style="color: #666666; ">(</span>destinationFile<span
style="color: #666666; ">,</span> fileItem<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getName</span><span
style="color: #666666; ">());</span>  
  writeFile<span style="color: #666666; ">(</span>fileItem<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">getInputStream</span><span
style="color: #666666; ">(),</span> destFile<span
style="color: #666666; ">);</span>        
<span style="color: #666666; ">}</span>  
  
  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">writeFile</span><span
style="color: #666666; ">(</span>InputStream is<span
style="color: #666666; ">,</span> File fileOut<span
style="color: #666666; ">)</span> <span
style="font-weight: bold; color: #008000; ">throws</span> IOException
<span style="color: #666666; ">{</span>  
  FileOutputStream outputStream <span style="color: #666666; ">=</span>
<span style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">;</span>  
 <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
   outputStream <span style="color: #666666; ">=</span>  <span
style="font-weight: bold; color: #008000; ">new</span>
FileOutputStream<span style="color: #666666; ">(</span>fileOut<span
style="color: #666666; ">);</span>  
  <span style="color: #B00040; ">int</span> read <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">0</span><span
style="color: #666666; ">;</span>  
  <span style="color: #B00040; ">byte</span><span
style="color: #666666; ">\[\]</span> bytes <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> <span
style="color: #B00040; ">byte</span><span
style="color: #666666; ">\[</span><span
style="color: #666666; ">1024</span><span
style="color: #666666; ">\];</span>  
  
  <span style="font-weight: bold; color: #008000; ">while</span> <span
style="color: #666666; ">((</span>read <span
style="color: #666666; ">=</span> is<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">read</span><span
style="color: #666666; ">(</span>bytes<span
style="color: #666666; ">))</span> <span
style="color: #666666; ">!=</span> <span
style="color: #666666; ">-</span><span
style="color: #666666; ">1</span><span style="color: #666666; ">)</span>
<span style="color: #666666; ">{</span>  
    outputStream<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">write</span><span
style="color: #666666; ">(</span>bytes<span
style="color: #666666; ">,</span> <span
style="color: #666666; ">0</span><span style="color: #666666; ">,</span>
read<span style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">finally</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">try</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: bold; color: #008000; ">if</span> <span
style="color: #666666; ">(</span>outputStream <span
style="color: #666666; ">!=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span>  
     outputStream<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">close</span><span
style="color: #666666; ">();</span>  
   <span style="font-weight: bold; color: #008000; ">if</span> <span
style="color: #666666; ">(</span>is <span
style="color: #666666; ">!=</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">)</span>  
     is<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">close</span><span
style="color: #666666; ">();</span>  
  <span style="color: #666666; ">}</span> <span
style="font-weight: bold; color: #008000; ">catch</span> <span
style="color: #666666; ">(</span>Exception e<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{}</span>  
 <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>  

File Download
=============

And here a similar class to realize a file download via an OGEMA GUI:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> <span
style="font-weight: bold; color: #008000; ">class</span> <span
style="font-weight: bold; color: #0000FF; ">FileDownloader</span> <span
style="color: #666666; ">{</span>  
<span style="font-weight: bold; color: #008000; ">final</span>
FileDownload download<span style="color: #666666; ">;</span>  
<span style="font-weight: bold; color: #008000; ">final</span> Button
buttonDownload<span style="color: #666666; ">;</span>  
<span style="font-weight: italic; color: #408080; ">/\*\* Provide file
name to be used as default file name for saving on remote
disk\*/</span>  
<span style="font-weight: bold; color: #008000; ">protected</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> String <span
style="color: #0000FF; ">getCustomFileName</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">);</span>  
<span style="font-weight: italic; color: #408080; ">/\*\* Provide source
file to be downloaded from OGEMA system\*/</span>  
<span style="font-weight: bold; color: #008000; ">protected</span> <span
style="font-weight: bold; color: #008000; ">abstract</span> File <span
style="color: #0000FF; ">getFileToDownload</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">);</span>  
  
<span style="font-weight: italic; color: #408080; ">/\*\* Do not forget
to add buttonDownload to the page, this is not done by the
constructor.  
  \*  
  \* @param deleteSourcefileAfterDownload  
  \* @param page  
  \* @param appMan  
  \*/</span>  
<span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #0000FF; ">FileDownloader</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">boolean</span>
deleteSourcefileAfterDownload<span style="color: #666666; ">,</span>
WidgetPage<span style="color: #666666; ">&lt;?&gt;</span> page<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">final</span>
ApplicationManager appMan<span style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  download <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> FileDownload<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"download"</span><span
style="color: #666666; ">,</span>  
    appMan<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getWebAccessManager</span><span
style="color: #666666; ">(),</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
  download<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>download<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">,</span> FileDownloadData<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">STARTDOWNLOAD</span><span
style="color: #666666; ">);</span>  
  page<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>download<span
style="color: #666666; ">);</span>  
  buttonDownload <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"buttonDownloadProgram"</span><span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Download Backup"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPrePOST</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    download<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setDeleteFileAfterDownload</span><span
style="color: #666666; ">(</span>deleteSourcefileAfterDownload<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
    download<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setFile</span><span
style="color: #666666; ">(</span>getFileToDownload<span
style="color: #666666; ">(</span>data<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">),</span> getCustomFileName<span
style="color: #666666; ">(</span>data<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">),</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
  buttonDownload<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>download<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">);</span>  <span
style="font-weight: italic; color: #408080; ">// GET then triggers
download start  
</span> <span style="color: #666666; ">}</span>  
<span style="color: #666666; ">}</span>  

Popup window on a GUI page
==========================

See an example how to realize a popup that opens when clicking a button,
shows a dropdown with dynamic content and can be closed with a button
inside the popup:

<span style="font-weight: bold; color: #008000; ">public</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="color: #666666; ">&lt;</span>T <span
style="font-weight: bold; color: #008000; ">extends</span> Resource<span
style="color: #666666; ">&gt;</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">addDropdownPopup</span><span
style="color: #666666; ">(</span>WidgetPage<span
style="color: #666666; ">&lt;?&gt;</span> page<span
style="color: #666666; ">,</span> String popId<span
style="color: #666666; ">,</span> String title<span
style="color: #666666; ">,</span> String openButtonTitle<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
 <span style="font-weight: bold; color: #008000; ">final</span> Popup
configurePU <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Popup<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"configurePU"</span><span
style="color: #666666; ">+</span>popId<span
style="color: #666666; ">,</span> title<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">final</span>
PageSnippet popupSnippet <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> PageSnippet<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"popupSnippet"</span><span
style="color: #666666; ">+</span>popId<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">true</span><span
style="color: #666666; ">);</span>  
 <span style="font-weight: bold; color: #008000; ">final</span>
TemplateDropdown<span style="color: #666666; ">&lt;</span>T<span
style="color: #666666; ">&gt;</span> popUpDrop <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span>
TemplateDropdown<span style="color: #666666; ">&lt;</span>T<span
style="color: #666666; ">&gt;(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"popUpDrop"</span><span
style="color: #666666; ">+</span>popId<span
style="color: #666666; ">);</span>  
  popUpDrop<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setTemplate</span><span
style="color: #666666; ">(</span><span
style="font-weight: bold; color: #008000; ">new</span>
DefaultResourceTemplate<span style="color: #666666; ">&lt;</span>T<span
style="color: #666666; ">&gt;()</span> <span
style="color: #666666; ">{</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> String
<span style="color: #0000FF; ">getLabel</span><span
style="color: #666666; ">(</span>T object<span
style="color: #666666; ">,</span> OgemaLocale locale<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
   <span style="font-weight: bold; color: #008000; ">return</span>
ResourceUtils<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getHumanReadableName</span><span
style="color: #666666; ">(</span>object<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">});</span>  
 <span style="font-weight: bold; color: #008000; ">final</span> Button
popubSubmitButton <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"popubSubmitButton"</span><span
style="color: #666666; ">+</span>popId<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"Add"</span><span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">1L</span><span
style="color: #666666; ">;</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPOSTComplete</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    T selectedItem <span style="color: #666666; ">=</span>
popUpDrop<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">getSelectedItem</span><span
style="color: #666666; ">(</span>req<span
style="color: #666666; ">);</span>  
   <span style="font-weight: italic; color: #408080; ">//TODO: perform
action on Button-click in Popup  
</span>   <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
  popupSnippet<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>popUpDrop<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>  
  popupSnippet<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>popubSubmitButton<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>  
  configurePU<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">setBody</span><span
style="color: #666666; ">(</span>popupSnippet<span
style="color: #666666; ">,</span> <span
style="font-weight: bold; color: #008000; ">null</span><span
style="color: #666666; ">);</span>  
   
 <span style="font-weight: bold; color: #008000; ">final</span> Button
popupOpenButton <span style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> Button<span
style="color: #666666; ">(</span>page<span
style="color: #666666; ">,</span> <span
style="color: #BA2121; ">"popupOpenButton"</span><span
style="color: #666666; ">+</span>popId<span
style="color: #666666; ">,</span> openButtonTitle<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
  <span style="font-weight: bold; color: #008000; ">private</span> <span
style="font-weight: bold; color: #008000; ">static</span> <span
style="font-weight: bold; color: #008000; ">final</span> <span
style="color: #B00040; ">long</span> serialVersionUID <span
style="color: #666666; ">=</span> <span
style="color: #666666; ">-</span><span
style="color: #666666; ">7057726144760359411L</span><span
style="color: #666666; ">;</span>  
  <span style="color: #AA22FF; ">@Override</span>  
  <span style="font-weight: bold; color: #008000; ">public</span> <span
style="color: #B00040; ">void</span> <span
style="color: #0000FF; ">onPrePOST</span><span
style="color: #666666; ">(</span>String data<span
style="color: #666666; ">,</span> OgemaHttpRequest req<span
style="color: #666666; ">)</span> <span
style="color: #666666; ">{</span>  
    List<span style="color: #666666; ">&lt;</span>T<span
style="color: #666666; ">&gt;</span> popupoptions <span
style="color: #666666; ">=</span> <span
style="font-weight: bold; color: #008000; ">new</span> ArrayList<span
style="color: #666666; ">&lt;&gt;();</span>  
   <span style="font-weight: italic; color: #408080; ">//TODO: Provide
dynamic information required to show popup (if relevant)  
</span>    popUpDrop<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">update</span><span
style="color: #666666; ">(</span>popupoptions<span
style="color: #666666; ">,</span> req<span
style="color: #666666; ">);</span>  
  <span style="color: #666666; ">}</span>  
 <span style="color: #666666; ">};</span>  
 <span
style="font-weight: italic; color: #408080; ">//popupOpenButton.registerDependentWidget(dropUser);  
</span>  popupOpenButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>popUpDrop<span
style="color: #666666; ">,</span>  TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">GET\_REQUEST</span><span
style="color: #666666; ">);</span>  
  popupOpenButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>configurePU<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">SHOW\_WIDGET</span><span
style="color: #666666; ">);</span>  
  popubSubmitButton<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">triggerAction</span><span
style="color: #666666; ">(</span>configurePU<span
style="color: #666666; ">,</span> TriggeringAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">POST\_REQUEST</span><span
style="color: #666666; ">,</span> TriggeredAction<span
style="color: #666666; ">.</span><span
style="color: #7D9029; ">HIDE\_WIDGET</span><span
style="color: #666666; ">);</span>  
  page<span style="color: #666666; ">.</span><span
style="color: #7D9029; ">append</span><span
style="color: #666666; ">(</span>configurePU<span
style="color: #666666; ">);</span>  
<span style="color: #666666; ">}</span>
