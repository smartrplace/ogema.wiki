Introduction
============

In OGEMA Java properties are mainly used to provide configurations that
are read on startup of the system and do not change while the OGEMA
system is up. For this reason such properties are NOT suitable to be
used for configurations that shall be made by the user of an app,
especially for apps installed via the appstore. Properties are useful,
though, to provide special settings for testing and running an app in
the development environment and to adapt an app to different OGEMA
target systems. For this reason properties used by an app should be
documented in the "Internal" data section of an application in the
appstore or on the wiki page documenting an application.

Usage
=====

The properties are usually set in the config/ogema.properties file of a
rundir.If you have to define a new property name you can choose any
name, but it is recommended to used the Maven coordinates of the app as
initial name &lt;GroupId&gt;.&lt;ArtifactId&gt;.&lt;Identifier&gt;. In
your code you can read the property via System.getProperty or
Boolean.getProperty, Float.getProperty etc. if you are looking for a
value of the respective type. You should always provide or define a
defautl value at least for apps that are distributued via the appstore
as the respective property may not be persent in the target system.
