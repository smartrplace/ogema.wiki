# graph-generator

A tool package that creates a textual representation of a set of resources for 3rd party graph software. Currently, the graph-generator is implemented as an OGEMA-Application that supports writing out the whole resource graph or only the connections in the resource graph (meaning everything inheriting from the data models Connection and Circuit) as a file that can be processed by graphvis ([www.graphvis.org).](http://www.graphvis.org).)

Currently, the application is intended as a tool for OGEMA developers in the stage of modelling or documenting an OGEMA system. It returns graphical overviews over the complete state of the resource graph in a way that is suitable for understanding how the system looks like and for creating images for documentation. Many of the resource representations provided by the OGEMA team have been created with this tool. A later extension to live-feedback via implementing JavaScript graph languages is currently being considered.

 

Note: There is a known bug in the 2.0.1 release which causes some graphs not to be written out properly. Use the latest tag or the latest development version by configuring your config.xml in your run-directory accordingly (versions &gt;2.0.1 are compatible with the 2.0.1 framework, so you only need to adjust the version number of the graph-generator).

 

# Usage

------------------------------------------------------------------------

1.  Start the framework including the graph-generator (or install via the [framework-administration](framework-administration) at runtime).
2.  The graph-generator now shows up as an application on the application overview, the [framework-gui](framework-gui). Click on it to get to its page.
3.  On the application's page, you will be offered two buttons, "ALL" and "Connections". Clicking on either writes out a file graph.gvis into the current directory of the machine OGEMA runs on.
4.  Generate an image of the graph.
    1.  Linux: With the graph.gvis file in your local directory, type "dot -Tpdf -ogrpah.pdf graph.gvis". This creates a PDF file with the graph.
    2.  Windows: We have not used this on Windows. But the general idea would be to process the graph.gvis file with graphvis.

 

|                     |                           |
|---------------------|---------------------------|
| group-Id            | org.ogema.apps            |
| artifact-Id         | graph-generator ****      |
| latest release      | &lt;same as framework&gt; |
| development version | &lt;same as framework&gt; |

Used in: Demo application in the main OGEMA repository

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers)

