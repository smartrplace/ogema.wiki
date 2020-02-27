# FAQs

This page contains a list of frequently asked questions.

 

![](images/icons/grey_arrow_down.png){.expand-control-image}Is OGEMA open source?

Yes! The OGEMA sources that can be downloaded from [GitHub](https://github.com/ogema) are licensed under a GPL version 3. See <http://www.gnu.org/licenses>.

![](images/icons/grey_arrow_down.png){.expand-control-image}What is the simplest way to try out OGEMA on my computer?

Download the OGEMA DemoKit, and use one of the start scripts provided, as explained on the [DemoKit](OGEMA_Demokit) page. Note, however, that you need to have Java installed to run OGEMA; see [System requirements](System_requirements). The DemoKit can be used for the development of OGEMA applications as well.

![](images/icons/grey_arrow_down.png){.expand-control-image}How can I add or remove applications?

There is a file called config.xml in the OGEMA rundirectory (folder *default* in the demokit), that governs the bundles to be started. Note, however, that changes in this file only take effect upon clean starts of the framework. See [Rundirectories](Rundirectories) for details.

![](images/icons/grey_arrow_down.png){.expand-control-image}Are there any guidelines available for the application development?

Basic instructions on how to get started can be found on the page [Creating a new Application](Creating_a_new_Application). We aim to provide more detailed exampels for the use of specific OGEMA API components soon. In the meantime, you could use existing applications as a guideline. The API specification can be found at <https://www.ogema-source.net/apidocs/>.

![](images/icons/grey_arrow_down.png){.expand-control-image}Which drivers and applications are already available?

See [Public Applications and Drivers](Public_Applications_and_Drivers).

![](images/icons/grey_arrow_down.png){.expand-control-image}Does OGEMA have a security concept?

Security is implemented on application and users level. For instance, applications can be granted or refused the right to access specific resources, and users need the right to access a user interface or the OGEMA REST interface. A [user guide on OGEMA security](Security_Technical_Notes) is currently under creation.
