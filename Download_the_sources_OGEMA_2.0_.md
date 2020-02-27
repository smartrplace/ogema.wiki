# Download the sources (OGEMA 2.0)

 

Git lets you choose to download the sources either from the command line, or via its graphical interface. Furthermore, it is possible to download directly from Eclipse. If you intend to work with Eclipse and commit changes back to the server repository, we recommend the direct Eclipse checkout. Otherwise, the console checkout may be simpler.

## Download

------------------------------------------------------------------------

## Console checkout

On both Windows (Git Bash or cmd.exe) and Linux (Git Bash or any other command line tool) the source files can be downloaded from the console as follows. Change to the directory where you want to install OGEMA 2.0, and type

```
git clone https://github.com/ogema/ogema.git
```

For the Fraunhofer internal version, type instead:

```
git clone -b <branch> git@nat6.bouncezone.de:ogema [directory]
```

The main branches are

-   -   master: This should only be used for reading and merging from the institute-specific branches.

    -   mainIIS, mainISE, mainIWES: The institute-specific branches used for the development in the respective institutes.

The optional parameter directory, which specifies the target directory, can be left out.

 

### Git-GUI Checkout

Choose Project archive -&gt; Clone 

Source: git@nat6.bouncezone.de:ogema

Target: the target directory

### Eclipse Import

If you checked out the sources from the command line, you can import them into Eclipse as follows.

-   in Eclipse, go to  the Git Repository Exploring perspective: Window -&gt; Open Perspective -&gt; Other -&gt; Git Repository Exploring (or just "Git").
-   Click on "add an existing repository", and on the pop-up window, add the location you cloned to.
-   the OGEMA 2.0 repository should appear in the list of Git repositories. Right-click on it, and choose: Import Maven Projects. Ignore the packaging bundle error. If the option Import Maven Projects does not appear, make sure you have all the necessary Eclipse plugins installed.
-   Import the folder src/, which contains all of the Java code.

It might be necessary to share projects, see Direct Eclipse Checkout for this step. To commit any changes back to the repository, first commit to the local repository via right-click: Team -&gt; Commit. Then, in the Git Bash, change to the directory of the local repository, and type git push. It may be necessary to import any changes in the repository first, by executing git pull in the repository directory.

 

### Direct Eclipse Checkout

The following instructions have been tested on Eclipse Juno. You may have to set your Eclipse proxy settings to *manual* before proceeding, as explained below in the Troubleshooting section.

![](attachments/1343506/1540130.png?effects=border-simple,blur-border,tape){.image-right width="300" height="244"}

 

-   Go to the Git Repository Exploring perspective: Window -&gt; Open Perspective -&gt; Other -&gt; Git Repository Exploring (or just "Git") 
-   click on the Clone a Git repository ... button
-   ![](attachments/1343506/6946836.jpg?effects=border-simple,blur-border,tape){.image-right width="300"}enter the URI: *nat6.bouncezone.de:ogema* (Host: *nat6.bouncezone.de*, Repository path: *ogema*)
    protocol: *ssh*
    user: *git*
    and leave the port and password fields blank. Click Next, and
    - if you get an error, check "Eclipse Troubleshooting" below. Especially proxy settings and finding the right SSH key are common issues !
-   choose the branch you want to download, corresponding to your institute -&gt; Next -&gt; Next -&gt; Finish
    In some cases all branches are pre-selected. Click on "Deselect all" and only choose a single branch (if you are not sure, use "master")
-   the repository should now appear in the list. Right-click on the repository, choose: Import Maven Projects... -&gt; Next -&gt; Next -&gt; Finish. Ignore the packaging bundle error. If the option Import Maven Projects does not appear, make sure you have all the necessary Eclipse plugins installed.Be patient & get a coffee! Wait until the importing progress bar in the right bottom corner of eclipse finishes before you take any more action in Eclipse (you can double click on the progress bar to see more details)
-   imported projects need to be shared: In the Java view select all new projects, open the context menu, choose Team -&gt; Share Project -&gt; Git -&gt; FinishIn the RCP distribution (maybe also other latest Eclipse/EGit versions) this is done automatically when the projects are checked out.
-   the projects now appear in the workspace, and you can commit/push/pull/branch/merge directly from Eclipse (instructions can be found in the [Common Tasks](https://www.ogema-source.net/wiki/display/O2/Common+Tasks) section)

The following page seems as a promising resource for working with EGit: <http://wiki.eclipse.org/EGit/User_Guide>

 

## Eclipse Troubleshooting

 

------------------------------------------------------------------------

 

Experience has shown that a direct Eclipse download is somewhat error-prone. Most problems arise from network settings and incorrect ssh settings in Eclipse.

-   It is sometimes necessary to set the proxy settings to manual (Window -&gt; Preferences -&gt; General -&gt; Network Connections), in particular on Windows systems, as described here: 
    http://www.mkyong.com/web-development/how-to-configure-proxy-settings-in-eclipse/
    Even if you are behind a proxy it seems to be necessary to leave the host and port fields blank.
-   make sure that Eclipse uses the correct SSH path and files: Window -&gt; Preferences -&gt; General -&gt; Network Connections -&gt; SSH2Eclipse might find the right directory, but if you have more than one file there, it might not choose the correct one
-   check whether MAVEN settings file settings.xml exists and can be accessed from Eclipse: Window -&gt; Preferences -&gt; Maven -&gt; User Settings -&gt; open File should open a MAVEN settings file. Otherwise you have to search your file system to find the MAVEN settings file (in some cases just the user name has to be changed). The windows user entered should be the same as the user under which Eclipse is running. For windows users: most probably, you will find the file in  C:\\Users\\username\\.m2\\repository\\settings.xmlREMARK: Eclipse Juno seems to ignore missing settings.xml files, so that this problem should not cause any trouble.
-   Note: In case SSH and/or MAVEN settings have to be adjusted, this has to be done for each new Eclipse workspace created
-   eclipse git checkout with a remote workspace does not work.
-   NOTE: you do not always see a packaging bundle error during the Import Maven Projects dialog.

## Next

------------------------------------------------------------------------

-   Continue with Building OGEMA
-   [Back to installation index](Installation_Instructions)

 

 

## Attachments:

![](images/icons/bullet_blue.gif){width="8" height="8"} [ImportMavenProjects.png](attachments/1343506/1540130.png) (image/png)
![](images/icons/bullet_blue.gif){width="8" height="8"} [EclipseGitCheckout.jpg](attachments/1343506/6946836.jpg) (image/jpeg)

## Comments:

<table>
<colgroup>
<col width="100%" />
</colgroup>
<tbody>
<tr class="odd">
<td><p>The direct checkout via Eclipse does not seem to work for me. I can check out, but the checked-out maven projects do not seem to be associated with Git, so any changes I make to my checked-out code cannot be committed back. Anyone else has this problem or even a solution?</p>
<div class="smallfont" align="left" style="color: #666666; width: 98%; margin-bottom: 10px;">
<img src="images/icons/contenttypes/comment_16.png" width="16" height="16" /> Posted by tfischer at Mar 14, 2013 20:14
</div></td>
</tr>
<tr class="even">
<td><p><strong>Installation of the m2e-egit Eclipse Plugin failed</strong></p>
<p>During the installation process the following error occured:</p>
<p>Operation details</p>
<p>Cannot complete the install because one or more required items could not be found.</p>
<p>Software being installed: Maven SCM Handler for EGit 0.14.0.201207041402 (org.sonatype.m2e.egit.feature.feature.group 0.14.0.201207041402)</p>
<p>Missing requirement: Maven SCM Handler for EGit 0.14.0.201207041402 (org.sonatype.m2e.egit 0.14.0.201207041402) requires 'bundle org.eclipse.egit.core [1.0.0,3.0.0)' but it could not be found</p>
<p>Cannot satisfy dependency:</p>
<p>From: Maven SCM Handler for EGit 0.14.0.201207041402 (org.sonatype.m2e.egit.feature.feature.group 0.14.0.201207041402)</p>
<p>To: org.sonatype.m2e.egit [0.14.0.201207041402]</p>
<p> </p>
<p><strong>Workaround</strong></p>
<p>The following workaround seems to work, without in depth analysis of the occured problem.</p>
<p><a href="http://stackoverflow.com/questions/11707971/cant-install-maven-scm-handler-for-egit-for-juno" class="uri">http://stackoverflow.com/questions/11707971/cant-install-maven-scm-handler-for-egit-for-juno</a></p>
<p>This is the &quot;source&quot; for the workaround: <a href="http://www.machineversus.me/2012/08/if-youve-upgraded-to-eclipse-juno.html" class="uri">http://www.machineversus.me/2012/08/if-youve-upgraded-to-eclipse-juno.html</a></p>
<p>In general it seems to be a common problem, founded in the not latest versions of the eclipse git plugin, etc..</p>
<p><a href="https://bugs.eclipse.org/bugs/show_bug.cgi?id=390598" class="uri">https://bugs.eclipse.org/bugs/show_bug.cgi?id=390598</a></p>
<p> </p>
<div class="smallfont" align="left" style="color: #666666; width: 98%; margin-bottom: 10px;">
<img src="images/icons/contenttypes/comment_16.png" width="16" height="16" /> Posted by mdoleys at Aug 15, 2013 14:31
</div></td>
</tr>
</tbody>
</table>


