# How To Get the Sources and Compile OGEMA

### Prerequisites

-   [Git](http://git-scm.com/downloads) (optional)
-   [Maven](http://maven.apache.org/download.cgi) 3 or higher (NOTE: if you're on linux and installing maven via a package manager don't select maven2 -&gt; instead select maven. E.g. with aptitude on Ubuntu: sudo apt-get install maven)
-   Java 7 or higher

See [System requirements](System_requirements) for detailed instructions on how to set up your system.

### Getting the Sources from GitHub

The sources of OGEMA are available at <https://github.com/ogema/ogema>. If you have Git installed then simply execute the following command:

```
git clone https://github.com/ogema/ogema.git [directory]
```

where \[directory\] is an optional parameter telling git where to clone the repository to. If you don't have Git installed simply go to <https://github.com/ogema/ogema> and click the "Download ZIP" button on the bottom right.

### Compiling the Sources

To compile OGEMA simply go to the directory where you've cloned the repository or unpacked the ZIP file. This folder contains a "src" directory. Go into the src directory and execute the following commands:

```
mvn clean install -DskipTests
mvn test
```

Note: the command "mvn test" is optional.

To run OGEMA you need to download the [demokit](https://www.ogema-source.net/wiki/download/attachments/6522416/ogema.zip)that contains the necessary rundirectory.

# Related Pages

------------------------------------------------------------------------

-   [Rundirectories](Rundirectories) - Explanation how to configure and run an OGEMA system
-   [OGEMA User Guide](OGEMA_User_Guide) - What to do with a running system
-   [Creating a new Application](Creating_a_new_Application) - A sketch explaining how users can create a new OGEMA application from scratch.

