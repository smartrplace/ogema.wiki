# Installation Preparations

Before you can download and work with OGEMA 2.0, some setup steps have to be performed. To download the code, you need to get an account for the Git repository, which you get by creating a pair of keys and sending the public key to Fraunhofer ISE, who host the OGEMA 2.0 development respoitory. For the actual download, Git needs to be installed. Finally, since OGEMA2.0 uses Maven as its primary build tool, you need to install Maven.

**Important notice:** In the likely case that you want to use Eclipse, some Eclipse plugins need to be installed. Be sure to check the Eclipse settings page linked below for details about this.

## Installing Git

------------------------------------------------------------------------

-   **On Windows**:download Git from <http://git-scm.com/download/win>
-   **On Linux**: Chances are you can get Git from your distribution's standard package repository. E.g. in Ubuntu 12.10 you can get Git by typing ''sudo apt-get install git''.
-   **On Eclipse:** Install the EGit plugin from Eclipse. Check the [Eclipse settings page](https://www.ogema-source.net/wiki/display/O2/Eclipse+setup%3A+Maven+and+Git) for details. A guide for using EGit is available at <http://wiki.eclipse.org/EGit/User_Guide>, or see our Wiki pages: [Common Git Tasks](https://www.ogema-source.net/wiki/display/O2/Common+Git+Tasks).

**Configuring Git:**

-   On Windows: make sure "`core.autocrlf`" is set to false (which is the default).
    Use '`git config --global -l`' to check and '`git config --global user.crlf false`' to set, if necessary.
-   Set useful values for `user.name` and `user.email`.

 

## Generating a pair of keys (not required for github)

------------------------------------------------------------------------

#### Windows

1.  Start the programme Git Bash, which is a command line tool provided by Git.
2.  Type

    ```
    ssh-keygen.exe
    ```

    Keep the default name and installation target. This will create a pair of keys in $HOME/.ssh/, where $HOME denotes the path to your home directory. The two keys consist of a private (*id\_rsa*) and a public (*id\_rsa.pub*) one. Never share your private key!

 

## Installing Maven

------------------------------------------------------------------------

If you want to use an IDE that comes with its own Maven plugins (e.g. Eclipse) you can skip this step, unless you want to be able to work with the code from outside the IDE. If you want to use Maven from within Eclipse, make sure to install the required Eclipse plugins, as described in the [Eclipse settings page](https://www.ogema-source.net/wiki/display/O2/Eclipse+setup%3A+Maven+and+Git).

-   **On Windows**: Download the Maven binaries from [Apache](http://maven.apache.org/download.html). Follow the installation instructions on the bottom of the page.
-   **Under Linux**: Chances are you can get Maven from your distribution's standard package repository. E.g. in Ubuntu 12.04 you can get Maven by typing ''sudo apt-get install maven''.

 

## Continue to

------------------------------------------------------------------------

Next: [Download the sources (OGEMA 2.0)](Download_the_sources_OGEMA_2.0_)

 

 

 
