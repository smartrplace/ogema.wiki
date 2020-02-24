This is a draft for a new OGEMA widget tutorial. It proposes a way to go
through the existing documentation in order to get to know almost all
concepts and options of the OGEMA widget framework.

Getting Started
===============

Get started with the example app: <span
class="wikiexternallink">[Window-Heat Control GUI
tutorial](https://community.ogema-source.net/xwiki/bin/view/Tutorial%20Collection/Example%20projects/Event-based%20Database%20Interaction/Adding%20a%20GUI%20to%20the%20Window-Heat-Battery%20application/)</span>

Now you know how to generate a first page.

Going through the basic concepts
================================

Read the <span class="wikilink">[Concepts
page](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Concepts%20of%20the%20OGEMA%20Widget%20Framework/)</span>,
Sections up to "Widgets that are not visible from the beginning by
default". Also the Section on Localisation can be considered a basic
concept. Check the Section on Debugging if you need to go into further
details, but if you just use existing widgets this should not be
relevant for you in most cases.

Read <span class="wikilink">[Experimental Conecpts
page](/xwiki/bin/view/Tutorial%20Collection/SDK%20Tutorial%20Overview%20Experimental/Widget%20example%20code%20Experimental/)</span>,
Sections "Generate pages and tables for viewing and editing resources"
and "Facelifting of your widget page".

Finding the right widget for your requirements
==============================================

The first step is, of course, to determine the type of widget: A typical
general element like Label, TextField, Dropdown or Button? Or something
more special like a Datepicker? The <span class="wikilink">[Widget
Reference
page](/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/)</span>
is very helpful here. This step is usually done when you already have a
Mockup of your page.

The second step is to determine the exact widget class. Especially for
dropdowns and tables, but also for other widgets there are a lot of
options. Also check the <span class="wikiexternallink">[Widget Reference
page](https://community.ogema-source.net/xwiki/bin/view/Main/The%20OGEMA%20Widgets%20framework/Widgets%20reference/)</span>
to find out options like Resource-widgets, Pattern-widgets etc. for the
respective widget type. Try to use the most relevant widget type to
avoid re-implementing a lot of code that comes with the specific
widgets.
