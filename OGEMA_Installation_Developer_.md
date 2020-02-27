# OGEMA Installation (Developer)

Note: This page is a summary of [Installation Preparations](Installation_Preparations) for developers of OGEMA applications. This page strongly focuses on an installation with Eclipse, and the use of [git](https://git-scm.com/) repositories for version control management, although these choices are not mandatory for OGEMA. For more general instructions see the [Support Section](Support_Section), and for a short guide on how to run OGEMA see [OGEMA Demokit](OGEMA_Demokit).

Before you can work with OGEMA 2.0, some setup steps have to be performed. Since OGEMA2.0 uses Maven as its primary build tool, you need to install Maven. Furthermore, if you want to download the OGEMA sources from github (which is not normally required, since the compiled OGEMA files can be obtained automatically from a central repository by Maven), or need to download some existing project from a git repository, Git needs to be installed.

## Installing Java JDK

------------------------------------------------------------------------

-   Check your Java installation: Open the directory  *C:\\Program Files (x86)\\Java* . There you can see all Java versions installed. There are java versions called JRE and those called JDK. In order to build from source code you need a version containing "jdk" and the version should start with 1.8 (not lower).
-   If this is not the case, install the latest JDK from <http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html> (Windows, 32bit)

## Installing Eclipse

------------------------------------------------------------------------

-   If you are going to use Eclipse as development environment, we recommend to set up a new installation when getting started with OGEMA. As Eclipse does not need to be installed on windows you can have several instances of Eclipse in parallel on your machine (which is helpful in case you are already using Eclipse for other projects). The RCP and RAP version of eclipse uses approx. 300 MB of hard disk space. Go to
    <https://www.eclipse.org/downloads/>
    and choose 32.bit version "[Eclipse for RCP and RAP Developers](https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/luna/SR2/eclipse-rcp-luna-SR2-win32.zip)".
-   Unzip the file downloaded and place it on your hard disk where you like - no windows installation! Create a shortcut on your desktop to start the eclipse.exe file in the top folder.
-   Start eclipse and create a new workspace folder anywhere on your hard disk (you will be asked for a folder during start up)
-   When using Eclipse on Windows: Set formatting rules: In Eclipse go to  Window -&gt; Preferences -&gt; General -&gt; Workspace (top page)
    Set "Text file encoding": Other: UTF-8 and line feed to UNIX-style (has to be set again for each new workspace created in Eclipse)

![](attachments/7242537/7405810.jpg)

-   For compilation, the JDK has to be set as Java Runtime Environment, not only JRE (If the settings are wrong, you will get an error message on the console during later build indicating this error). Very likely, Eclipse didn't automatically choose the right settings. Thus, please check whether Eclipse is setup correctly to use your JDK installation: (*Window -&gt; Preferences -&gt; Java -&gt; Installed JREs -&gt; Search*). Choose the directory where you found or installed the JDK in the previous Section "Installing Java JDK".

    A correct configuration can look like this:

    ![](attachments/1343798/2916369.bmp){width="700"}

## Installing Git

------------------------------------------------------------------------

-   **On Windows**:If you are not sure whether Git is installed, look for the Git Bash program. <sub>![](attachments/7242537/7405857.jpg)</sub>
    If it is not there yet download Git from <http://git-scm.com/download/win> and start the executable for installation. Note that this installation may not be required if you install Eclipse. It is recommended, though to get the Git Bash via this installation.
-   In Eclipse install **m2e connector for EGit: 
    **
    -   Window -&gt; Preferences -&gt; Maven -&gt; Discovery -&gt; Open Catalog
    -   install the m2e connector for EGit (m2e-egit)   ![](attachments/7242537/7405866.jpg){width="30"}
-   **On Linux**: Chances are you can get Git from your distribution's standard package repository. E.g. in Ubuntu 12.10 you can get Git by typing ''sudo apt-get install git''. If you are using Eclipse you should also install the m2e connector.

## Generating a pair of keys (not required for github)

------------------------------------------------------------------------

A typical git repository with restricted access rights requires the generation of a pair of private/public keys.

#### Windows

1.  Check if you already have SSH keys in $HOME/.ssh/, where $HOME denotes the path to your home directory. On Windows you usually can find your home directory in the explorer below "Desktop" (a folder with your name on the computer).
2.  Start the programme Git Bash, which is a command line tool provided by Git.
3.  Type

    ```
    ssh-keygen.exe
    ```

    Keep the default name and installation target. This will create a pair of keys in $HOME/.ssh/ . The two keys consist of a private (*id\_rsa*) and a public (*id\_rsa.pub*) one. Never share your private key!

4.  Change the name of the private and public key to reflect your name (without changing the file type)
5.  Make sure that Eclipse uses the correct SSH path and files: Window -&gt; Preferences -&gt; General -&gt; Network Connections -&gt; SSH2Eclipse might find the right directory, but if you have more than one file there, it might not choose the correct one

## Get access to the repositories

------------------------------------------------------------------------

Check on Development and testing configurations which configuration you want to use / test (it is recommended to start with such a documented configuration). Get access to all repositories required as documented on Repositories. You should send your public key to each administrator of the repository asking to give you access. For public repositories you do not have to this, of course. 

## Installing Maven

------------------------------------------------------------------------

Note: Maven is used to build OGEMA allplications and to manage pre-built object code of the OGEMA framework so that you do not have to build the entire OGEMA framework on your own machine. Maven does not come with a front-end, though - so you will not see any program icon on your windows system. To check if you have Maven already installed, open the Git Bash (see above) and enter

*mvn -version*

If Maven is installed correctly, you will get several lines of version information.

If you want to use an IDE that comes with its own Maven plugins (e.g. Eclipse) you can skip this step, unless you want to be able to work with the code from outside the IDE. If you want to use Maven from within Eclipse, make sure to install the required Eclipse plugins, as described in the [Eclipse settings page](https://www.ogema-source.net/wiki/display/O2/Eclipse+setup%3A+Maven+and+Git).

-   **On Windows**: Download the Maven binaries from [Apache](http://maven.apache.org/download.html). Follow the installation instructions on the bottom of the page.
-   **Under Linux**: Chances are you can get Maven from your distribution's standard package repository. E.g. in Ubuntu 12.04 you can get Maven by typing ''sudo apt-get install maven''.

## Download the Sources

------------------------------------------------------------------------

This section describes the download using Git from Eclipse. Alternatively, it is possible to use Git from the command line (e.g. the Git Bash in Windows), see [How To Get the Sources and Compile OGEMA](How_To_Get_the_Sources_and_Compile_OGEMA).

-   Go to the Git Repository Exploring perspective: Window -&gt; Open Perspective -&gt; Other -&gt; Git Repository Exploring (or just "Git") 

For each Git repository you need to connect to (In Git phiosophy this means cloning a remote repository to your local machine):

-   Click on the Clone a Git repository ... button
-   ![](attachments/thumbnails/1343506/6946836){.image-right width="300"}Enter the URI from the "Link" column of the respective repository in [Repositories](https://www.ogema-source.net/wiki/display/OV/Repositories) (e.g. *nat6.bouncezone.[de:ogema](http://deogema)* (Host: *nat6.bouncezone.de*, Repository path: *ogema or <git@ffe-hap.iwes.fraunhofer>.[de:ogema-praktikum](http://deogema-praktikum) for the OGEMA Praktikum*)
    For SSH based repositories:
    -   protocol: *ssh*
    -   user: *git*
        and leave the port and password fields blank. Click Next, and
    -   if you get an error, check "Eclipse Troubleshooting" on [Download the sources (OGEMA 2.0)](Download_the_sources_OGEMA_2.0_). Especially proxy settings and finding the right SSH key are common issues !
-   Choose the branch you want to download also from the respective column of the project table in [Development and testing configurations](https://www.ogema-source.net/wiki/display/OV/Development+and+testing+configurations); click on -&gt; Next -&gt; Next -&gt; Finish
    In some cases all branches are pre-selected. Click on "Deselect all" and only choose a single branch.
-   The repository should now appear in the list
-   Open the repository, open Working Directory, go to the project paths to checkout and build specified in the respecitve development/testing configuration for the repository. Right-click on the repository, choose: Import Maven Projects... -&gt; Next -&gt; Next -&gt; Finish. Ignore the packaging bundle error. If the option Import Maven Projects does not appear, make sure you have all the necessary [Eclipse plugins](https://www.ogema-source.net/wiki/display/O2/Eclipse+setup%3A+Maven+and+Git) installed.
    Be patient & get a coffee! Wait until the importing progress bar in the right bottom corner of eclipse finishes before you take any more action in Eclipse (you can double click on the progress bar to see more details)
-   Note: Rundirs cannot be checked out as MAVEN projects. To checkout the rundir right-click on the project, choose "import projects"-&gt;"Import as general project"-&gt;Next-&gt;Finsh .

<!-- -->

-   The projects now appear in the workspace (perspective: Java)
-   Get your initial rundir:
    -   You can use the [Demokit](http://ogema-source.net/demokit.zip): The top folder ogema would be the project folder in Eclipse. For a detailed description see [Rundirectories](Rundirectories), go down to the Section "Eclipse".
    -   If you are using the OGEMA Praktikum Repository: Right-click on rundirs/lab-rundir -&gt;  "Import Projects..." -&gt; Import existing projects -&gt; Finish
    -   If you are using the internal OGEMA2.0 directory you can also check out from the OGEMA 2.0 framework repository /rundirs/OgemaRunnersEclipse into a general project (not MAVEN project).

## Building your projects

------------------------------------------------------------------------

See also [Building OGEMA](Building_OGEMA)

When you have all projects checked out in your workspace, you can build the projects. Note: Do not build the run configuration projects!

-   Right-click on each "top-level project" mentioned in the configuration, choose -&gt; Run As -&gt; Maven install.
-   If you do the work frequently choose -&gt; Run As -&gt; Maven build... enter "install" in field "Goals", check "skip tests", click run. This will provide a run configuration that can be re-started using the run configurations button.

## Run your configuration

------------------------------------------------------------------------

-   Go to Run Configurations (green play button; in Java perspection)
-   Choose "Java Application" -&gt; "default\_clean" (should be available if you have imported OgemaRunnersEclipse as described before) or "lab\_default\_clean" (for OGEMA Praktikum) or "Run OGEMA2.0" im you have used the description in [Rundirectories](Rundirectories).
    right-click on the configuration and choose "duplicate"; change the name so that you know to which configuration it will belong
-   Go to tab "Arguments", click on "Workspace..." and choose the rundir you have imported for your configuration
-   Click run. You can now restart this run configuration via the Run button as often as you want
-   Now open your browser and log into your OGEMA system at [https://localhost:8443/ogema/index.html](index) as described in [OGEMA User Guide](OGEMA_User_Guide)

## Update your projects from Git

------------------------------------------------------------------------

-   Open the Git perspective, right click on a repository -&gt; Fetch from Upstream. After downloading the updated Eclipse will show a window with information, which branches have new information. If the branch you checked out has new information, you should update your projects.
    At this time the information on the updates is in your Git repository, but your local branches have not been updated. To do this, right click on the repository again and choose "merge..." The branch for merging pre-selected should be the remote branch with the same name as your local branch (if you have e.g. checked out the branch master, the remote branch would be origin/master). Klick "Merge". If you have not made any changes to your code, you should get a success message. If you get conflicts and you do not know why and what to do, get support from an experienced developer.
-   Note: you have to do this separatly for each repository you want to update.
-   Note: You can combine the two steps by directly choosing "Pull" after the right-click. It is recommended to do the steps separatly at the beginning, though, as this makes trouble shooting much easier.

## Commit your changes to Git

------------------------------------------------------------------------

-   If you have successfully made changes to your projects, built with these changes and tested them by runinng you want to commit these changes. If you have used a [template project](https://www.ogema-source.net/wiki/display/OV/Template+Apps+and+Template+Structures) you should first make a copy (see tutorial on the bottom of the page).
-   Open the Git perspective, right-click on a repository -&gt;  Commit... -&gt; (wait until changes are calculated) -&gt; check whether you want to commit all files -&gt; Enter a commit message -&gt; "Commit and Push".
    This first commits your changes into your local branch. This should be no problem. As a second step it pushes your local branch into the respective remote branch. If somebody has pushed something into this remote branch, this will not work as you have to merge first.
    If you get such an error message, update your projects from Git (see above). After the merge you can again right-click-&gt; Push Branch-&gt;Push to push the merged result.

## Create your own Application

------------------------------------------------------------------------

A simple way to do this is by copying an existing application, and performing a few changes on the pom.xml file, which governs the Maven settings for an app.

-   Choose an existing application, and locate its base folder; it should contain at least a subfolder called *src* and a file called *pom.xml*.
-   Copy the base folder and rename it. 
-   Open the pom.xml file in your newly created folder, and change at least the entry *artifactId* to the name of your new app. It is recommended but not required that this name coincides with the name of the new folder. Be sure not to change the artifactId of the parent project instead, which is often located above the actual artifactId-entry of the current app (see screenshot on the right).
-   Import the new project to Eclipse as a Maven project (File -&gt; Import -&gt; Maven -&gt; Import as Maven project -&gt; browse to folder... -&gt; Finish)
-   If the new folder resides within a local git repository clone, you can commit the new app just like changes to existing files.

In order to start your new application with OGEMA, add the corresponding configuration to the file *config/config.xml* (path relative to rundir). The configuration should look similar to the following:

```
<bundle dir="bin/apps" groupId="org.ogema.praktikum" artifactId="datalog-bathing" version="2.0.4-SNAPSHOT" />
```

You have to adjust in particular the artifactId (see pom.xml), and the groupId and version only if they differ from the above values.

## Create your own Rundir in Git

Like for the application we assume that you set up your new rundir based on an existing one

-   Like for the applications find out the folder location and copy the rundir in the Windows explorer
-   Clean up the new rundir: Remove subfolders of bin that do not contain libraries
-   Change name of .launch files as otherwise you would have two run configurations with the same name in your workspace once you have imported the rundir
-   Open the file .project and with an editor and change the project name
-   Import the rundir from Git as "existing project"
-   Change the destination directory of the run condigurations to the new run configuration

![](attachments/7242537/7405861.png){width="500"}

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [Eclipse\_Sreenshot.JPG](attachments/7242537/7405810.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [GB.jpg](attachments/7242537/7405856.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [GB1.jpg](attachments/7242537/7405857.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [GB2.jpg](attachments/7242537/7405858.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [me2.jpg](attachments/7242537/7405860.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [me2.jpg](attachments/7242537/7405859.jpg) (image/jpeg)
![](images/icons/bullet_blue.gif){width="8" height="8"} [pom\_artifact.png](attachments/7242537/7405862.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [pom\_artifact.png](attachments/7242537/7405863.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [pom\_artifact.png](attachments/7242537/7405861.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [eGit.JPG](attachments/7242537/7405866.jpg) (image/jpeg)

