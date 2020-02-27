# simulated-freezer

The simulated-freezer application is a demo application shipped with OGEMA. It creates a resource representation of a cooling device and simulates the (simplified) behavior of freezer on this representation. For other application, this will look like as if a real freezer had been added to the system via a device driver. Simulated devices can be used in the development phase of OGEMA projects or to create a testing environment to test own applications.

 

![Resources created by the simulated-freezer application](attachments/6521971/6946880.png "Resources created by the simulated-freezer application"){.image-left width="500"}

 

|                     |                   |
|---------------------|-------------------|
| group-Id            | org.ogema.apps    |
| artifact-Id         | simulated-freezer |
| latest release      |  2.0.2            |
| development version | 2.0.3-SNAPSHOT    |

Used in: Demo application in the main OGEMA repository

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<tbody>
<tr class="odd">
<td><p>Creates</p></td>
<td><p>Top-level CoolingDevice and some sub-resources that represent a freezer device</p></td>
</tr>
<tr class="even">
<td>Maintains</td>
<td>Updates stateFeedback based on stateControl set, updates the temperature over time according to stateFB settin</td>
</tr>
<tr class="odd">
<td>Requires</td>
<td>No requirements, but device temperature will run out of control limits if no application is present that sets the stateControl resource</td>
</tr>
</tbody>
</table>

# Related Pages

------------------------------------------------------------------------

-   [coolspace-controller](coolspace-controller): Demo controller application that can be used to keep this simulated freezer within its temperature limits.

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [SimFreezerResources.png](attachments/6521971/6946880.png) (image/png)

## Comments:

<table>
<colgroup>
<col width="100%" />
</colgroup>
<tbody>
<tr class="odd">
<td><p>Nice app for testing, but has not purpose for the real field I guess</p>
<div class="smallfont" align="left" style="color: #666666; width: 98%; margin-bottom: 10px;">
<img src="images/icons/contenttypes/comment_16.png" width="16" height="16" /> Posted by dnestle at Oct 09, 2015 16:41
</div></td>
</tr>
</tbody>
</table>


