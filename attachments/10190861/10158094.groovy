/*
run from OGEMA OSGi console:
  ogs:run bacnet-testapp.groovy
*/

def appname = "bacnet-relais-pushbutton-toggle"
if (this.binding.hasVariable(appname)) {
  this.binding.getVariable(appname).unregister()
}

def myApp = [
    start : { appMan ->
      def lastValue = false;

      def sensor = appMan.resourceAccess.getResource(
        "/BACnetConfig/remoteDevices/bacnet_421001/objects/binary_input_3")
      def onoff = appMan.resourceAccess.getResource(
        "/BACnetConfig/remoteDevices/bacnet_421001/objects/binary_output_2")
      
      sensor.reading().addValueListener( { v -> 
      	      if (!lastValue && v.getValue()) {
      	      	      println "switch"
      	      	      onoff.stateControl().value = !onoff.stateControl().value
      	      }
      	      lastValue = v.getValue()
      } )
      println "started"
    },
    stop : { println "stopped" }
  ] as org.ogema.core.application.Application

def sr = ctx.registerService(org.ogema.core.application.Application.class, myApp, null)
this.binding.setVariable(appname, sr)
