For security reasons usual OGEMA Apps and drivers shall not have direct
access to the file system of the OGEMA Gateway and also remote file
access, e.g. via SCP, shall be restricted. There are many
functionalities, though, that require some access to the file system -
e.g. when controlling audio/video streaming, when managing backups, when
performing housekeeping and search functionalities etc. For this reason
the protected actions offer the possibilty to give limited file access
via trusted admin applications.

\[Describe concept in more detail here\]

These trusted applications typically use standard file locations for
certain file types and functionalities:

<table>
<colgroup>
<col style="width: 33%" />
<col style="width: 33%" />
<col style="width: 33%" />
</colgroup>
<thead>
<tr class="header">
<th>Description</th>
<th> Path</th>
<th>Remark</th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td>Backup on Remote Storage (backups that are just stored, not used in local OGEMA system</td>
<td>&lt;home&gt;/ogemaCollect/&lt;Source-System-Name&gt;/backup/&lt;Date&gt;</td>
<td>This is usually a collection of all backup data from one system that is non-incremental</td>
</tr>
<tr class="even">
<td>Collection of backup data to be sent to remote storage</td>
<td> &lt;rundir&gt;/data/extBackup/&lt;directoryForSpecificbackup&gt;<br />
/&lt;specificBackupData&gt;.zip<br />
/sourceInfo.txt</td>
<td> sourceInfo.txt contains information on the system generating the backup data so that on the storage location one can still find out the origin of the data</td>
</tr>
<tr class="odd">
<td>Incremental backup data Remote Storage</td>
<td> &lt;home&gt;/ogemaCollect/&lt;Source-System-Name&gt;/backup/&lt;directoryForSpecificbackup&gt;</td>
<td> Incremental backups usually have to be stored in a separate directory for each backup application. Rsync might be used.</td>
</tr>
<tr class="even">
<td> Audio data</td>
<td> &lt;home&gt;/file-storage/Music</td>
<td>Audio and video data are not stored inside the rundir. Below Music there is a structure sorting the audio files into genres and albums (or similar)</td>
</tr>
<tr class="odd">
<td> Shared data</td>
<td> </td>
<td>If audio data, logging data etc. is to be shared between two systems a specific synchronisation app has to be used</td>
</tr>
</tbody>
</table>
