# OGEMA on the Raspberry-Pi

# **Implementation of OGEMA on a Raspberry Pi**

# Hardware

The hardware which is used for this tutorial is the [Raspberry-Pi model B](http://www.raspberrypi.org/products/model-b/). In general this should work similarly with any hardware supporting Linux, except for the installation of the operating system. In this tutorial we are going to work with Raspbian, a Linux Debian-distribution adapted for the Raspberry-Pi.

Tested Hardware / Operating systems:

-   [Raspberry Pi](https://www.raspberrypi.org/) (model B, v1&2)/ Raspbian
-   [Cubietruck](http://cubieboard.org/) / Lubuntu
-   PC / [Ubuntu](http://www.ubuntu.com), [SUSE Linux Enterprise Server](https://www.suse.com/products/server/)

If you already have setup the Raspberry and have SSH-Access to it, you can [skip the preperation-steps](OGEMA_on_the_Raspberry-Pi).

[![](attachments/6522685/6946955.png){width="100"}](https://www.raspberrypi.org/)    

# Preparations

Download the latest image-file for Raspbian

<http://downloads.raspberrypi.org/raspbian_latest>

Install the image to an SD-card

<http://www.raspberrypi.org/documentation/installation/installing-images/README.md>

Connect the Raspberry-Pi via LAN, insert the SD-card and power it.

## Connection

You can now either connect to the device via SSH or connect mouse, keyboard and a monitor if you can't tell its IP-address. You should switch to SSH as soon as possible if you need remote-access to the Raspberry.

The default login-details are

```
pi
raspberry
```

### SSH

#### Windows:

Download PuTTY: <http://www.chiark.greenend.org.uk/~sgtatham/putty/download.html>

Enter the IP-adress of the Raspberry-Pi and press "Connect".

#### Linux:

Open a new terminal (STRG + Alt + T) and connect with the following command:

```
ssh pi@<IP>
```

# Setup

Once logged in run the command:

```
sudo raspi-config
```

![](attachments/6522685/6946953.png)

Complete the steps to finish the Raspberry-Setup (1,2 is recommended, the rest is optional).

## System Updates

Install the latest system-updates available for Raspbian:

```
sudo apt-get update && sudo apt-get upgrade && sudo apt-get dist-upgrade
```

## Firewall

A user-friendly firewall for Ubuntu is UFW, install it via apt-get:

```
sudo apt-get install ufw
```

Assuming we only need the ogema-ports (8080, 8443) and ssh (22) opened we can use the following commands: 

```
sudo ufw allow ssh
sudo ufw allow 8080/tcp
sudo ufw allow 8443/tcp 
sudo ufw enable
```

More information about ufw: <https://help.ubuntu.com/community/UFW>

## Java

**Note: Raspbian comes with Oracle Java by default now, so usually you can skip this step of installing Java !**

[Download Java 8 for ARM from the Oracle-website](http://www.oracle.com/technetwork/java/javase/downloads/jdk8-arm-downloads-2187472.html) and extract it to **/opt**

```
sudo tar zxvf jdk-8*.tar.gz -C /opt
```

Set it as default (your path might be slightly different):

```
sudo update-alternatives --install /usr/bin/javac javac /opt/jdk1.8.0/bin/javac 1
sudo update-alternatives --install /usr/bin/java java /opt/jdk1.8.0/bin/java 1

sudo update-alternatives --config javac
sudo update-alternatives --config java
```

Verify you're running Java 1.8:

```
java -version
javac -version
```

## OGEMA Installation

There are two options, ther recommended one is to copy a precompiled version of OGEMA to the Raspberry Pi (e.g. the demokit), the alternative is to install git and maven, download the OGEMA sources, and compile, as explained in[this tutorial](Installation_Instructions).

### Run OGEMA in the Background

To keep the framework running when closing the console, the program *screen* can be used. Install it:

```
sudo apt-get install screen
```

We will now create a script which starts OGEMA in a screen (in some run directories the script is already provided).

```
nano start_ogemascreen.sh
```

Paste the following code into the console. You might want to change *ogemaPath* to the directory you installed OGEMA in, set the run-directory and select a name for the screen-session OGEMA should run in.

**start\_ogema.sh**

```
#Start the OGEMA-framework in a new screen
#
#Path to ogema-directory
ogemaPath="/home/pi/ogema"
#Run-directory to use
rundir="default"
#Name of screen
name="ogema"
echo "Starting OGEMA ..."
screen -dmS $name
screen -S $name -X stuff "cd $ogemaPath/rundirs/$rundir/\n"
screen -S $name -X stuff "./start.sh\n"
echo "OGEMA started. Use 'screen -r $name' to attach to console"
```

Save the file with **STRG+O** and **ENTER** and mark it as executable:

```
chmod +x start_ogemascreen.sh
```

If you want to restart the framework not only on reboot but also when it was killed, for instance, it is sensible to add a check at the beginning of the script whether OGEMA is already running. For the following to work, it is important though not to use the string 'ogema' in the name of the screen session and the file itself, otherwise the check for a running 'ogema' process may return true although the framework is not running:

**start\_paranoid.sh**

```
#!/bin/bash
SERVICE='ogema'
if ps ax | grep -v grep | grep $SERVICE >/dev/null
then
    echo "$SERVICE service running, everything is fine"
    exit 1  # leave script
else
    echo "$SERVICE is not running"
fi

#Start the OGEMA-framework in a new screen
#
#Path to ogema-directory
ogemaPath="/home/pi/ogema"
#Run-directory to use
rundir="default"
#Name of screen
name="ogScreen"
echo "Starting OGEMA ..."
if ! screen -list | grep -q "$name"; then
    screen -dmS $name
fi
screen -S $name -X stuff "cd $ogemaPath/rundirs/$rundir/\n"
screen -S $name -X stuff "./start.sh\n"
echo "OGEMA started. Use 'screen -r $name' to attach to console"
```

In this case one can check for instance every minute whether OGEMA is running, and if not start it, by replacing  the crontab entry below by

```
* * * * * /home/pi/start_paranoid.sh
```

Note that crontab requires a line break at the end of the last line in the file, otherwise the line is ignored.

#### Screen troubleshooting

If the command

```
screen -S $name -X stuff "myCommand\n"
```

does not work on some platform, try replacing it by

```
screen -S $name -p 0 -X stuff "`printf "myCommand\r\n"`"
```

### Autorun

To make the script we just created run on system-start we have to add it to the crontab-configuration. Crontab is a scheduler for system-tasks. It can run tasks in a specific intervall but also on system-start.
Make sure to run the following command as the user you want to run ogema with (not root): 

```
crontab -e 
```

This should open the crontab-configuration. Append the last line as shown below (The directory of the start-script might be different for you):

```
# Edit this file to introduce tasks to be run by cron.
#
# Each task to run has to be defined through a single line
# indicating with different fields when the task will be run
# and what command to run for the task
#
# To define the time you can provide concrete values for
# minute (m), hour (h), day of month (dom), month (mon),
# and day of week (dow) or use '*' in these fields (for 'any').#
# Notice that tasks will be started based on the cron's system
# daemon's notion of time and timezones.
#
# Output of the crontab jobs (including errors) is sent through
# email to the user the crontab file belongs to (unless redirected).
#
# For example, you can run a backup of all your user accounts
# at 5 a.m every week with:
# 0 5 * * 1 tar -zcf /var/backups/home.tgz /home/
#
# For more information see the manual pages of crontab(5) and cron(8)
#
# m h  dom mon dow   command
@reboot /home/pi/start_ogemascreen.sh
 
```

Note: If you are using the start\_ogemascreen from your rundirectory you have to adjust the path to

    @reboot /home/pi/ogema/start_ogemascreen.sh

. In this case the framework will update your bundles from the bin/ directory of your rundir when the Raspberry is restarted.

Save the file with **STRG+O** and **ENTER**

Restart the Raspberry-Pi to verify the script works.
You can now attach to the framework-console with

```
screen -r <name>
```

To detach again, simply press **STRG + A** and **D
**Once the framework is stopped you can close the screen with the command **exit**.

More information about the command 'screen': <https://help.ubuntu.com/community/Screen>

## Next

------------------------------------------------------------------------

-   [Back to installation index](Installation_Instructions)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [raspi-config.PNG](attachments/6522685/6946953.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [Raspberry\_Pi\_Logo.PNG](attachments/6522685/6946955.png) (image/png)

