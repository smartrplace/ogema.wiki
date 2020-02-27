# Remote REST connector

# Explanation

The Remote REST connector is a component that connects to other OGEMA gateways via their REST interface, and synchronizes parts of the resource tree of the remote gateway with the local one. It can be configured to pull resource data from remote, push local data to remote, or both. In pull mode, it queries the remote gateway periodically for updates in a particular resource, and writes new values to a local resource. In push mode, it listens for updates in a local resource, and writes any new values immediately to the remote resource.

Note that the complete subtree of the configured resources is transferred between the gateways, except for the configuration resources (see below). The types of the synchronized resources must be compatible ![(question)](images/icons/emoticons/help_16.png){.emoticon .emoticon-question}

 

 

 

 

 

# Configuration

The connector is configured by means of special configuration resources. For this purpos, it defines its own custom Resource type. In order to synchronize a resource on the local system with some remote one, attach a config resource of type RestConnection to it, with appropriate subresources. The model definition looks as follows:

![](attachments/7963493/7930774.png)

**RestConnection**

```
/**
 * Resource describing a connection to a remote OGEMA resource via REST,
 * should be added as decorator.
 * RestConnection resources are used by {@link RemoteRestConnector}.
 * 
 * @author jlapp
 */
public interface RestConnection extends Resource {
    
    /**
     * REST URL of the remote resource. This has to be the full URL that would
     * would be used to access the remote OGEMA instance's REST interface directly.
     * 
     * @return REST URL of the resource that shall be mapped to this resource's parent.
     */
    StringResource remotePath();
    
    /**
     * @return interval at which to update the parent resource from the remote resource.
     * Time unit: ms
     */
    IntegerResource pollingInterval();
    
    /**
     * @return push local changes to the remote resource?
     */
    BooleanResource push();
    
    /**
     * @return push when a value of a subresource changes? Only 
     * evaluated if {@link #push()} is true.
     */
    BooleanResource pushOnSubresourceChanged();
    /**
     * Write new value even if it does not differ from old one? 
     * (which may trigger {@see ResourceValueListener} callbacks)
     * @return
     */
    BooleanResource forceWrite();
    
    /**
     * remote REST user
     * @return
     */
    StringResource remoteUser();
    
    /**
     * Remote REST user pw
     * @return
     */
    StringResource remotePw();
    
}
```

Some of the subresources are optional, i.e. if they are not created, a default value is assumed. The meaning of the mandatory subresources is as follows

<table>
<colgroup>
<col width="50%" />
<col width="50%" />
</colgroup>
<thead>
<tr class="header">
<th>Mandatory subresource</th>
<th>Description</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>remotePath</td>
<td><p>The path to the remote resource to synchronize with. This consists of the Gateway base URL, plus the REST path to the resource. Example:</p>
<ul>
<li>&quot;<a href="https://192.168.178.2:8443/rest/resources/test_switch_box" class="uri">https://192.168.178.2:8443/rest/resources/test_switch_box</a>&quot;</li>
</ul></td>
</tr>
<tr class="even">
<td>remoteUser</td>
<td>Remote gateway user for the REST interface (&quot;machine user&quot;). In the initial demokit configuration, there is a test user called &quot;rest&quot;.</td>
</tr>
<tr class="odd">
<td>remotePw</td>
<td>Password of the remote user. In the initial demokit configuration, the password for the &quot;rest&quot;-user is: &quot;rest&quot;.</td>
</tr>
</tbody>
</table>

and the optional ones are:

<table>
<colgroup>
<col width="33%" />
<col width="33%" />
<col width="33%" />
</colgroup>
<thead>
<tr class="header">
<th>Optional subresource</th>
<th>Description</th>
<th>Default value</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td><p>pollingInterval</p></td>
<td>Interval in ms, in which the remote gateway is queried for updates. If this is &lt;= 0, then no updates from remote are performed (tbc).</td>
<td> </td>
</tr>
<tr class="even">
<td>push</td>
<td>If true, local changes are reported to the remote gateway, otherwise only changes from remote are pulled to the local gateway</td>
<td>false</td>
</tr>
<tr class="odd">
<td><p>pushOnSubresourceChanged</p></td>
<td>This is related to the field push; if both are true, the remote resource will be update when a subresource changes. If pushOnSubresourceChanges is false, but push is true, only changes in the configured resource itself lead to updates in remote.</td>
<td>false</td>
</tr>
<tr class="even">
<td>forceWrite</td>
<td>If true, the local resource is updated periodically, even when the remote value did not change. This can have an effect on ResourceValueListeners (see <a href="Working_with_OGEMA_Resources">Working with OGEMA Resources</a>), which may receive a callback, if so configured.</td>
<td>false</td>
</tr>
</tbody>
</table>

# Related Pages

------------------------------------------------------------------------

-   [Public Applications and Drivers](Public_Applications_and_Drivers)

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [RemoteRESTconnector.png](attachments/7963493/7930774.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [RemoteRESTconnector.pptx](attachments/7963493/7930775.pptx) (application/vnd.openxmlformats-officedocument.presentationml.presentation)

