# coolspace-controller

Demo application for a simple two-point controller. The application looks for CoolingDevices found in a system that provide temperature readings, temperature limits and an on/off switch. When found, the controller will set the on/off switch such that the temperature remains within the limits set.

|                     |                      |
|---------------------|----------------------|
| group-Id            | org.ogema.apps       |
| artifact-Id         | coolspace-controller |
| latest release      |  2.0.0               |
| development version | 2.0.1-SNAPSHOT       |

Used in: Demo application in the main OGEMA repository

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<tbody>
<tr class="odd">
<td><p>Creates</p></td>
<td><p>-</p></td>
</tr>
<tr class="even">
<td>Maintains</td>
<td>Sets the stateControl of cooling devices in order to keep them within their set temperature limits</td>
</tr>
<tr class="odd">
<td>Requires</td>
<td>Reacts to CoolingDevices found that provide a target temperature interval and a stateControl field that can be set</td>
</tr>
</tbody>
</table>

# Related Pages

------------------------------------------------------------------------

-   [simulated-freezer](simulated-freezer): Demo simulation application that creates the required input for this

