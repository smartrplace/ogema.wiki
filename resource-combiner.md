# resource-combiner

# Summary

The resource-combiner application is a tool for setting up the resource tree in a given OGEMA system. Via an input XML file, a list of target references between the resources in the system can be configured. During runtime the application then looks out for the configured pairs and, if a suitable pair of resources is available, creates a reference between source and target resource.

The application had been created to speed-up development in research projects. Often, a system administrator will have to include devices one-by-one and set the references manually. In the development phase this can be annoying when systems have to be started very often from scratch. Using this application the linking is performed automatically - provided the relevant resource paths are known at start-up time (which is usually true during development). Since the application is very generic and has a small footprint in terms of code lines we decided to put it into the Open Source Release as an example application for programmers.

 

##### Example Usage

In the [Pinta project](http://www.pinta-it2green.de/) ([Pinta internal pages](https://www.ogema-source.net/wiki/display/TEAM2/Pinta)) , the room temperature sensor is added as a top-level resource by the KNX driver. The sensor and the room resource have fixed names that have been agreed upon in the project. The resource-combiner application is configured to reference the temperature sensor created by the KNX driver as the room's temperature sensor, thereby automatically making it available to the room heating applications once the KNX driver creates it.

|                     |                   |
|---------------------|-------------------|
| type                | Demo App          |
| group-Id            | org.ogema.apps    |
| artifact-Id         | resource-combiner |
| license             | LGPL              |
| latest release      |                   |
| development version | 2.0-SNAPSHOT      |

Used in: [Pinta](https://www.ogema-source.net/wiki/display/TEAM2/Pinta)

 

| Resource Input                             |     |
|--------------------------------------------|-----|
| &lt;none required&gt;; read in an XML file |     |
| Resource Output                            |     |
| various references depending on setup      |     |


