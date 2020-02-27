# Building OGEMA

## Building with Maven

Generally, to build a Maven project, go to the project's folder an type

`mvn install -DskipTests && mvn test`

When called in ogema/src this will build all OGEMA framework components, drivers and demo applications.

In case the branch you checked out has build and/or test failures only use

`mvn clean install -DskipTests`

This will install all bundles that can be built without compile time errors.

#### Building the full project

Note: Usually it is not necessary to download the full sources of OGEMA and build the entire framework from scratch. See &lt;TODO&gt; for compiling only your projects and starting the framework from within Eclipse with a pre-compiled framework.

If you still want to build the entire framework:
As a lemma to this: To build the full project at once, go to the src/ directory (or the project "ogema" in Eclipse) and build this. If some sub projects have build errors add the -fn ('fail never') switch to the maven command, i.e. build with `mvn -fn install`.

#### Building with Maven and Eclipse

> In Eclipse, right-click on the project an select "Run as -&gt; Maven install". By default, only the selected project and all of its subprojects will be built. Other projects, particularly depenencies, are not built/updated. For this reason it is recommended to setup a Run Configuration for building via "Run as -&gt; Maven build...". A typical run configuration can look like this (please update the goals with the argugments to "`clean install -DskipTests")`:

![](attachments/1343798/2916368.bmp){width="900"}

To build the entire project the base directory should be set as &lt;git-repository-path&gt;/src like in the example. You can also setup run configurations for single projects, of course.

For compilation the JDK has to be set as Java Runtime Environment, not only JRE. If you get an error message on the console during build indicating this error, please setup Eclipse to use your JDK installation (you might have to search it on your system) in

Window -&gt; Preferences -&gt; Java -&gt; Installed JREs:

![](attachments/1343798/2916369.bmp){width="835"}

If you do not need any other JRE in Eclise (which is usually not the case), remove installed JREs that are no JDKs to make sure Eclipse really uses the JDK. This will not remove them from your windows installation, just removes them from Eclipse.

If you want to build single projects via Run as -&gt; Maven install and you still get an error regarding the compile environment, right click on the project and choose Properties -&gt; Java Build Path -&gt; Libraries -&gt; mark JRE System Library -&gt; Edit. Check whether the Java environment contains a note towards JDK, otherwise change to the highest version available containing JDK. You can also check Properties -&gt; Java Compiler, disabling "project specific settings" may also help.

 

## Troubleshooting

-   If building the entire framework fails, you can check the CI server if the current development version has a problem:
    <https://repok.iwes.fraunhofer.de/bamboo>
-   Maven downloads a lot of pre compiled components that are required. If the download is corrupted you may get an error that there is a problem inside a component that is not part of OGEMA itself. In this case it may help to delete the respective directory inside the git repository, e.g. C:\\Users\\userName\\.m2\\repository\\org\\maven, After deleting the directory MAVEN will download the respective components again.
-   If you have not set the clean option, condsider also this: A property of Maven is that it tries to grab dependencies from different locations (local repository or the web). Especially for a new Maven user, this can lead to confusion, as Maven may have used a different bundle than one expected. Also, sometimes old files prevent proper building of the new version (I don't understand the exact mechanism of this, so don't expect me to give a better explanation here). If a Maven build fails for unknown reasons, it is recommended to clean the whole project (`mvn clean` for console users, Run as-&gt;Maven clean for Eclipse) before building it.

 

## Advanced usage: Deploying to Artifactory

Maven offers the option to "deploy" a version of a project on the web for use by external users. For the early development phase of OGEMA2.0, this option will not be needed. Further explanation will be added here, in case this situation changes.

 

## Next

------------------------------------------------------------------------

-   [Continue with Running OGEMA ](Running_OGEMA_2.0) 
-   [Back to installation index](Installation_Instructions)

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [RunConfiguration.BMP](attachments/1343798/2916368.bmp) (image/bmp)
![](images/icons/bullet_blue.gif){width="8" height="8"} [PrefJDK.BMP](attachments/1343798/2916369.bmp) (image/bmp)

