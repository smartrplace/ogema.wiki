# Homematic XML-RPC debugging

# Shell commands

The driver comes with a set of shell commands to manage the connected devices. Start by typing

```
homematic:list
```

which will print the list of connected devices and their channels. The string behind the "@" symbol is the homematic address of a device, it will be required for the commands below.

Next, type (replace "OEQ0669436:0" by an actual address present in your system)

```
homematic:params OEQ0669436:0
```

This prints a set of parameters for the channel at hand. The example given here is for a thermostat. Among others, it has a parameter "UNREACH" which can be used to check if the device is permanently unreachable. To query the value of the parameter, type

```
homematic:readvalue OEQ0669436:0 UNREACH
```

You can even set parameter values via the command line, e.g. to set a thermostat into manual mode (which is required in order for the driver to be able to control a thermostat):

```
homematic:set OEQ0669436:4 CONTROL_MODE MANU-MODE
```

# Scripting

Scripts can be written either in the OSGi Gogo shell language or in Groovy (assuming the ogema-console-scripting bundle to be running). Below is a Groovy script (which uses the Homematic shell service) that parses through all Homematic thermostats in the system and prints out whether they are in manual mode and whether they are currently unreachable. The script uses the Homematic shell service to access this information (HomeMaticClientCli) and furthermore a global "manager" variable, which is an instance of the OGEMA [ApplicationManager](https://www.ogema-source.net/apidocs/org/ogema/core/application/ApplicationManager.html), and a global "ctx"-variable, which is the OSGi [BundleContext](https://osgi.org/javadoc/osgi.core/7.0.0/org/osgi/framework/BundleContext.html).

**thermostats.groovy**

```
import org.ogema.model.devices.buildingtechnology.Thermostat
import org.ogema.drivers.homematic.xmlrpc.hl.types.HmDevice
import org.ogema.drivers.homematic.xmlrpc.ll.HomeMaticClientCli

def checkThermostats() {
     def ref = ctx.getServiceReference(HomeMaticClientCli.class)
     def cli = ctx.getService(ref)
     def thermos = manager.getResourceAccess().getResources(Thermostat.class).stream()
        .filter{th -> th.getParent() instanceof HmDevice}
        .map{th -> th.getParent().address().getValue()}
        .forEach{addr -> L:{
            System.out.println()
            System.out.println(" Thermo " + addr)
            System.out.println("   control mode (0: auto, 1: manual):")
            cli.readValue(addr + ":4", "CONTROL_MODE")
            System.out.println("   unreachable?")
            cli.readValue(addr + ":0", "UNREACH")
            System.out.println("   sticky unreach?")
            cli.readValue(addr + ":0", "STICKY_UNREACH")
            System.out.println()
            System.out.println("=========")
        }}
     ctx.ungetService(ref)
}

checkThermostats()
```

To run the script, create a file "thermostats.groovy" in the OGEMA rundir, paste the content into the file, save it, go to the OSGi shell and type

```
ogs:run thermostats.groovy
```

![](attachments/13467905/13435076.png)

Figure 1: Sample output of *homematic:list*

*![](attachments/13467905/13435078.png)*

Figure 2: Sample output of *homematic:params*

*![](attachments/13467905/13435079.png){width="300"}*

Figure 3: Sample output of *homematic:readvalue*

*![](attachments/13467905/13435080.png){width="300"}*

Figure 4: Sample output of *homematic:set*

*
*

 

 

*![](attachments/13467905/13435081.png){width="300"}*

Figure 5: Sample output of [t](http://homematicparams)he thermostat health check script to the left.

# Next

------------------------------------------------------------------------

-   Back to [Homematic XML-RPC high level driver](Homematic_XML-RPC_high_level_driver)

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [image2019-1-9 17:26:49.png](attachments/13467905/13435075.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [list.png](attachments/13467905/13435077.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [list.png](attachments/13467905/13435076.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [params.png](attachments/13467905/13435078.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [readvalue.png](attachments/13467905/13435079.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [set.png](attachments/13467905/13435080.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [thermostatscheck.png](attachments/13467905/13435081.png) (image/png)

