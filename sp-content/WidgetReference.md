This page contains an overview of available widgets.

Widget categories
=================

The available widgets can be grouped roughly into categories. Most
categories contain a basic widget, from which all other widgets of the
category are derived. This is usually the widget mentioned first in the
lists below. Most use cases can be realized with the basic widget,
whereas the derived widgets simplify certain specific tasks. For
instance, basic widgets like Dropdown, DynamicTable and Accordion  have
counterparts ResourceDropdown, ResourceTable and ResourceAccordion,
which are used to display information based on OGEMA Resources of
specific types, and another set of Pattern Widgets, which display
information based on OGEMA ResourcePatterns. For the very start, it is
recommended to focus on the basic widgets, in order to get a grasp of
the concepts, before moving on to the variety of derived widgets. See
also the <span
class="wikilink">[Concepts](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/)</span>
page for some background on the different types of widgets.

-   **Buttons**
    -   <span
        class="wikiexternallink">[Button](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/button/Button.html)</span>:
        the base class for all buttons, suitable and sufficient for many
        use cases involving buttons.
    -   <span
        class="wikiexternallink">[RedirectButton](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/button/RedirectButton.html)</span>:
        a button that opens a new tab when clicked. The target URL can
        be configured in your app.
    -   <span
        class="wikiexternallink">[ButtonConfirm](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/buttonconfirm/ButtonConfirm.html)</span>:
        a button that opens a popup asking for confirmation before
        sending its POST request.
    -   <span
        class="wikiexternallink">[ConfigButtonRow](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/buttonrow/ConfigButtonRow.html)</span>:
        a special widget consisting of three buttons, labelled "Ok" (
        -&gt; save and close page), "Cancel", "Save", which often comes
        handy for configuration pages that allow the user to edit some
        settings related to your app. (Work in progress)
-   **Labels**
    -   <span
        class="wikiexternallink">[Label](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/label/Label.html)</span>:
        simply displays some text. The text can be dynamic, however,
        depending for instance on some user entry in another widget.
        Html markup can be used in the text.
    -   <span
        class="wikiexternallink">[Textarea](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/textarea/TextArea.html)</span>:
        display the text in a text box. See the &lt;textarea&gt;
        Html-tag.
    -   <span
        class="wikiexternallink">[Header](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/label/Header.html)</span>:
        like a label, but the text is displayed as a header, i.e. larger
        and bold. The size of the header can be configured.
    -   <span
        class="wikiexternallink">[TimeIntervalLabel](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/label/TimeIntervalLabel.html)</span>:
        a label that displays a time interval
    -   <span
        class="wikiexternallink">[ResourceLabel](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/label/ResourceLabel.html)</span>:
        a label that displays content related to a Resource, i.e. an
        entry of the OGEMA database.
    -   <span
        class="wikiexternallink">[ValueResourceLabel](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/label/ValueResourceLabel.html)</span>:
        a label that displays the content of a ValueResource (subtype of
        ResourceLabel)
    -   <span
        class="wikiexternallink">[TimeResourceLabel](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/label/TimeResourceLabel.html)</span>ResourceLabel:
        a label that displays the content of a TimeResource (subtype of
        ValueResourceLabel); note that absolute timestamps are always
        stored in ms since Jan 1st 1970 in OGEMA, and the
        ValueResourceLabel simply displays the milliseconds for a
        TimeResource. The TimeResourceLabel provides a more
        human-friendly representation of the timestamp.
-   **Text fields**
    -   <span
        class="wikiexternallink">[TextField](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/textfield/TextField.html)</span>:
        displays text and allows the user to edit it. The base class for
        all text fields, suitable and sufficient for many use cases
        involving text fields.
    -   <span
        class="wikiexternallink">[NumberInputField](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/textfield/NumberInputField.html)</span>:
        a text field that only accepts numerical input. See also Slider.
    -   <span
        class="wikiexternallink">[Slider](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/slider/Slider.html)</span>:
        an input widget for numerical values, in the form of a slider.
    -   <span
        class="wikiexternallink">[Autocomplete](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/autocomplete/Autocomplete.html)</span>:
        a text field with autocomplete functionality
    -   <span
        class="wikiexternallink">[ResourceTextField](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/textfield/ResourceTextField.html)</span>:
        a text field that displays editable data associated to a
        Resource.
    -   <span
        class="wikiexternallink">[ValueResourceTextField](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/textfield/ValueResourceTextField.html)</span>:
        a text field that displays the content of a ValueResource, and
        allows the user to edit it. See also TimeValueResourceTextField
        and BooleanResourceCheckbox.
    -   <span
        class="wikiexternallink">[TimeResourceTextField](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/textfield/TimeResourceTextField.html)</span>:
        a special ValueResourceTextField for TimeResources, see also
        TimeResourceLabel.
    -   <span
        class="wikiexternallink">[ResourcePathAutocomplete](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/autocomplete/ResourcePathAutocomplete.html)</span>:
        an Autocomplete widget that allows for the selection of a
        Resoure by its Resource path. Since the resource path is not
        really meant to be human readable, it is recommended to use this
        widget only for debugging or administration pages, not for user
        oriented GUIs. A ResourceDropdown is often the better choice.
-   **Dropdowns**
    -   <span
        class="wikiexternallink">[Dropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/dropdown/Dropdown.html)</span>:
        a dropdown that allows the user to select one option out of a
        predefined set of values. The base class for all dropdowns,
        suitable and sufficient for many use cases involving dropdowns.
    -   <span
        class="wikiexternallink">[TemplateDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/dropdown/TemplateDropdown.html)</span>:
        a dropdown whose entries correspond to instances (objects) of a
        class T, which can be specified as a generic parameter.
    -   <span
        class="wikiexternallink">[ResourceDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/dropdown/ResourceDropdown.html)</span>:
        a TemplateDropdown modeled on a Resource Type. The set of
        entries for the dropdown can either be set explicitly in the app
        (UpdateMode.MANUAL), or the widget can be configured to simply
        display all available resources of the specified type
        (UpdateMode.AUTO\_ON\_GET).
    -   <span
        class="wikiexternallink">[ResourceListDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/dropdown/ResourceListDropdown.html)</span>:
        a special ResourceDropdown that displays not all resources of a
        given type, but all resources contained in some ResourceList.
    -   <span
        class="wikiexternallink">[ReferenceDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/dropdown/ReferenceDropdown.html)</span>:
        a special dropdown that allows the user to select the reference
        target for a Resource.
    -   <span
        class="wikiexternallink">[ResourceTypeDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/dropdown/ResourceTypeDropdown.html)</span>:
        a special dropdown that allows the user to select a Resource
        Type.
    -   <span
        class="wikiexternallink">[PatternDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/dropdown/PatternDropdown.html)</span>:
        a special TemplateDropdown whose entries are modeled on
        ResourcePattern instances. The set of entries can be either set
        explicitly, or can be determined by the widget, similarly to
        ResourceDropdown.
    -   <span
        class="wikiexternallink">[ContextPatternDropdown](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/dropdown/ContextPatternDropdown.html)</span>:
        a special PatternDrodown for ContextSensitivePatterns. The
        context can be set per user session, and only pattern matches
        for the given context are displayed.
-   **Multiselect**
    -   <span
        class="wikiexternallink">[Multiselect](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/multiselect/Multiselect.html)</span>:
        similar to a Dropdown, but allows the selection of multiple
        items.
    -   <span
        class="wikiexternallink">[TemplateMultiselect](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/multiselect/TemplateMultiselect.html)</span>:
        similar to a TemplateDropdown, but allows the selection of
        multiple items.
    -   <span
        class="wikiexternallink">[ResourceMultiselect](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/multiselect/ResourceMultiselect.html)</span>:
        similar to a ResourceDropdown, but allows the selection of
        multiple items.
    -   <span
        class="wikiexternallink">[PatternMultiselect](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/multiselect/PatternMultiselect.html)</span>:
        similar to a PatternDropdown, but allows the selection of
        multiple items.
    -   <span
        class="wikiexternallink">[ContextPatternMultiselect](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/multiselect/ContextPatternMultiselect.html)</span>:
        similar to a ContextPatternDropdown, but allows the selection of
        multiple items.
-   **Checkboxes**
    -   <span
        class="wikiexternallink">[Checkbox](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/checkbox/Checkbox.html)</span>:
        allows the user to select or unselect a set of options.
    -   <span
        class="wikiexternallink">[SimpleCheckbox](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/form/checkbox/SimpleCheckbox.html)</span>:
        Checkbox that represents a single boolean value and allows to
        edit it
    -   <span
        class="wikiexternallink">[BooleanResourceCheckbox](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/textfield/BooleanResourceCheckbox.html)</span>:
        a special Checkbox that displays and sets the value of a
        BooleanResource.
-   **Alert**
    -   <span
        class="wikiexternallink">[Alert](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/alert/Alert.html)</span>:
        Displays a message to the user. Not a popup, but rather an
        element on the page that is dynamically shown and hidden, with
        configurable background color.
-   **PageSnippet**
    -   <span
        class="wikiexternallink">[PageSnippet](https://ogema-source.net/apidocsextended/de/iwes/widgets/api/extended/html/bricks/PageSnippet.html)</span>:
        a special widget that only serves as container for other
        widgets. Subwidgets can be appended like for a WidgetPage
        itself.
-   **Popups**
    -   <span
        class="wikiexternallink">[Popup](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/popup/Popup.html)</span>:
        a popup, i.e. an element that is normally hidden but can be
        faded in as a result of some user interaction. It is possible to
        add subwidgets to the popup, so that one can build fairly
        complex popup menus, by adding a PageSnippet as subwidget, with
        can be thought of as a page of its own.
-   **Tables**
    -   <span
        class="wikiexternallink">[StaticTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/api/widgets/html/StaticTable.html)</span>:
        not strictly a widget (it does not implement the OgemaWidget
        interface), but rather a static Html element that can be used to
        structure widgets on the page, if no dynamic behaviour like
        adding or removing of cells is required. Its cell entries can be
        either a widget, static text, or some other static Html element.
    -   <span
        class="wikiexternallink">[DataTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/datatable/DataTable.html)</span>:
        a table that displays String values in its cells. Does not
        provide much dynamic behaviour, but it is possible to trigger an
        action, like showing a popup, when the user clicks on a row.
        Paging available.
    -   <span
        class="wikiexternallink">[DynamicTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/complextable/DynamicTable.html)</span>:
        a table whose cells contain other widgets, and which allows the
        dynamic addition and removal of rows. Rows are modeled on some
        class T, which can be specified as a generic parameter, and a
        row template has to be provided that is used to create new rows.
    -   <span
        class="wikiexternallink">[ResourceTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/table/ResourceTable.html)</span>:
        a DynamicTable modeled on some Resource Type. The set of
        Resources (i.e. the rows) that are shown can be specified
        explicitly (UpdateMode.MANUAL), or can be determined by the
        widget (UpdateMode.AUTO\_ON\_GET). In the latter case, all
        Resources of the specified type are shown.  
        Note that with UpdateMode.MANUAL in many cases also the basic
        DynamicTable can be used parametrized with the respective
        resource type with almost no overhead compated to the
        ResourceTable.
    -   <span
        class="wikiexternallink">[ResourceListTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/table/ResourceListTable.html)</span>:
        a special ResourceTable that displays the content of a
        ResourceList.
    -   <span
        class="wikiexternallink">[PatternTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/table/PatternTable.html)</span>:
        a DynamicTable modeled on some ResourcePattern class. Like for
        ResourceTable, the entry set of the table can be set explicitly,
        or can be determined by the widget, in which case all pattern
        matches for the specified class are shown.
    -   <span
        class="wikiexternallink">[ContextPatternTable](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/table/ContextPatternTable.html)</span>:
        a PatternTable for ContextSensitivePatterns. See
        ContextPatternDropdwown.
-   **Accordions**
    -   <span
        class="wikiexternallink">[Accordion](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/accordion/Accordion.html)</span>:
        the base class; displays a set of tabs that can be opened and
        closed by the user.
    -   <span
        class="wikiexternallink">[TemplateAccordion](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/accordion/TemplateAccordion.html)</span>:
        an Accordion with tabs modeled on some class T.
    -   <span
        class="wikiexternallink">[PatternAccordion](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/accordion/PatternAccordion.html)</span>:
        a TemplateAccordion with tabs modeled on some ResourcePattern
        type.
-   **Drag & Drop widgets**
    -   <span
        class="wikiexternallink">[DragDropAssign](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/dragdropassign/DragDropAssign.html)</span>:
        allows to define a set of containers and a set of draggable
        object, which can be assigned to the containers.
    -   <span
        class="wikiexternallink">[PatternDragDropAssign](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/dragdropassign/PatternDragDropAssign.html)</span>:
        a DragDropAssign where the containers corresponds to
        ResourcePatterns of a specific type, and the draggable objects
        to ResourcePatterns of another type. Can be used, for instance,
        to set a reference from one resource of the draggable object
        pattern to a resource of the container pattern where it is
        dropped (example: containers correspond to rooms, draggables to
        devices, then the location of the device will be updated
        whenever it is dragged to a new room).
-   **Specialized Dialogs**
    -   <span
        class="wikiexternallink">[FileDownload](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/filedownload/FileDownload.html)</span>:
        Widget that allows to set a File object by the application and
        makes this file accessible for download by the user. Use setFile
        to define the file, overwrite onGet to generate and set the file
        "on the fly" directly before the download.  The widget itself
        provides no element visible to the user. Opening the dialog
        needs to be triggered a separate button.
    -   <span
        class="wikiexternallink">[FileUpload](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/fileupload/FileUpload.html)</span>:
        Opens dialog that allows the user to upload a file. When the
        upload is finished the onFinished method is called. The widget
        itself provides a button to choose a file to upload. Triggering
        the upload itself must be done by a separate button or other
        widget action like in FileDownload
-   **Miscellaneous Html**
    -   <span
        class="wikiexternallink">[ResourceColorpicker](https://ogema-source.net/apidocsextended/de/iwes/widgets/resource/widget/colorpicker/ResourceColorpicker.html)</span>:
        display and set the color stored in a ColorResource
    -   <span
        class="wikiexternallink">[Icon](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/icon/Icon.html)</span>:
        A set of free icons that can be used on your page. Currently,
        the selection is still rather limited.
    -   <span
        class="wikiexternallink">[Meter](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/html5/Meter.html)</span>:
        can be used for instance to display the state of charge of some
        device. See the Html5 &lt;meter&gt;-tag.
    -   <span
        class="wikiexternallink">[ProgressBar](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/html5/ProgressBar.html)</span>:
        displays the progress of some activity. See the Html5
        &lt;progress&gt;-tag.
    -   <span
        class="wikiexternallink">[Flexbox](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/html5/Flexbox.html)</span>:
        An Html flexbox. See for instance
        https://css-tricks.com/snippets/css/a-guide-to-flexbox/. It
        serves as a container for multiple subwidgets, and controls
        their positioning on the page.
-   **Special Time widgets**
    -   <span
        class="wikiexternallink">[Datepicker](https://ogema-source.net/apidocsextended/de/iwes/widgets/html/calendar/datepicker/Datepicker.html)</span>:
        a menu that lets the user select a date, and optionally also the
        time of the day
-   **Pattern manipulation widgets**
    -   <span
        class="wikiexternallink">[PatternEditor](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/patternedit/PatternEditor.html)</span>:
        allows the user to edit the content of a ResourcePattern. A set
        of additional annotations for the pattern fields allow to
        exclude certain fields, determine whether a field is set as
         reference or not, etc.
    -   <span
        class="wikiexternallink">[PatternCreator](https://ogema-source.net/apidocsextended/de/iwes/widgets/pattern/widget/patternedit/PatternCreator.html)</span>:
        allows the user to create new ResourcePattern instances.

Available Widgets
=================

Note: You can see the widgets in operation and access the respective
source code by adding the app <span
class="wikiexternallink">[widgets-overview](https://github.com/ogema/tutorial/tree/master/src/widgets-overview)</span>
to your rundir / to your workspace. The code for creation and
configuration of the widgets is available in the class <span
class="wikiexternallink"><https://github.com/ogema/tutorial/blob/master/src/widgets-overview/src/main/java/de/iwes/widgets/overview/StartPageBuilder.java></span>.

<table>
<colgroup>
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
<col style="width: 20%" />
</colgroup>
<thead>
<tr class="header">
<th>Widget Type</th>
<th> Example</th>
<th> Basic Html tag / Library</th>
<th>Explanation</th>
<th> API Link</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td> Accordion</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_accordion.png" alt="Accordion" /></td>
<td> Bootstrap Panel</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> Alert</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_alert.png" alt="Alert" /></td>
<td> Bootstrap Alert</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Button</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_button.png" alt="Button" /></td>
<td> &lt;button&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> Checkbox</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_checkbox.png" alt="Checkbox" /></td>
<td> &lt;input type="checkbox"&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Colorpicker (TextField of type COLOR)<br />
or<br />
ResourceColorpicker</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_colorpicker.png?width=447&amp;height=182" width="447" height="182" alt="Colorpicker" /></td>
<td> &lt;input type="color"&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td>  DragDropAssign</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_dragdrop.png?width=397&amp;height=161" width="397" height="161" alt="DragDropAssign" /></td>
<td> jQuery UI Library</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Dropdown</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_dropdown.png" alt="Dropdown" /></td>
<td> &lt;select&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> DynamicTable</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_table.png?width=475&amp;height=138" width="475" height="138" alt="DynamicTable" /></td>
<td> &lt;table&gt;, with Bootstrap styling</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Icon</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_icon1.png" alt="Icon" /><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_icon2.png" alt="Icon2" /><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_icon3.png" alt="Icon3" /><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_icon4.png" alt="Icon4" /></td>
<td>&lt;img&gt;, icons from Tango set: https://commons.wikimedia.org/wiki/Tango_icons</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td>  Label</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_label.png" alt="Label" /></td>
<td>  &lt;span&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Meter, ProgressBar</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_progress.png" alt="ProgressBar" /></td>
<td> &lt;meter&gt;, &lt;progress&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td>Multiselect</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_multiselect.png" alt="Multiselect" /></td>
<td> &lt;select&gt;, plus chosen jQuery plugin<br />
(https://harvesthq.github.io/chosen/)</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> PlotFlot (experimental)</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_plot.png?width=418&amp;height=109" width="418" height="109" alt="PlotFlot" /></td>
<td> Flotcharts library:<br />
http://www.flotcharts.org/</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> Popup</td>
<td><img src="http://88.198.127.166:8080/xwiki/wiki/public/download/Main/The+OGEMA+Widgets+framework/Widgets+reference/WebHome/widget_popup.png?width=372&amp;height=177" width="372" height="177" alt="Popup" /></td>
<td> Bootstrap Modal</td>
<td> </td>
<td> </td>
</tr>
<tr class="odd">
<td> Slider</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_slider.png" alt="Slider" /></td>
<td> &lt;input type="range"&gt;</td>
<td> </td>
<td> </td>
</tr>
<tr class="even">
<td> TextField</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_textfield.png" alt="TextField" /></td>
<td> &lt;input&gt;</td>
<td>Offers various types such as Password, Color, Email, Time, Month, Week Number, Range, Time, URL etc.</td>
<td> </td>
</tr>
<tr class="odd">
<td> TextArea</td>
<td><img src="/xwiki/bin/download/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/WebHome/widget_textarea.png" alt="TextArea" /></td>
<td> &lt;textarea&gt;</td>
<td> </td>
<td> </td>
</tr>
</tbody>
</table>
