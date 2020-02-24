Finding your model
==================

See <span class="wikilink">[Understand the Resource tree and prepare the
standard rundir for the first
project](/xwiki/bin/view/Main/Getting%20started%20with%20the%20OGEMA%20SDK/#HUnderstandtheResourcetreeandpreparethestandardrundirforthefirstproject)</span>

Manage new elements in your resources
=====================================

Sometimes your custom config resources or other resources are extended
to represent all information required by your application. In this case
add the new values to your pattern, but make them optional. In the
resourceAvailable method of the listener you create missing elements. A
collection of util methods that help with this is planned to be given
here soon.

Manage shift of elements in your patterns
=========================================

Sometimes the original place you expected a value in a pattern is not
the real place anymore. The old place should still be in the models, but
usually deprecated. In this case you define a new pattern, but also keep
the old pattern as compatilbility pattern. See in app backup-install
(V1) the pattern
org.smartrplace.os.zmodelcompatibility.BackupCompatibilityPattern for an
example. The pattern creates the new elements based on the old elements
via the ResourceCompatibilityHelper. Then the new pattern also finds the
resources and processes them as usually.
