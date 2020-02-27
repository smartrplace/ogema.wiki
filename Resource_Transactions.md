# Resource Transactions

(Available from version 2.1.0 onwards)

Content

-   [Database consistency issues](#ResourceTransactions-Databaseconsistencyissues)
-   [Resource Transactions](#ResourceTransactions-ResourceTransactions)
-   [Dealing with exceptions](#ResourceTransactions-Dealingwithexceptions)
-   [Listening for transactions](#ResourceTransactions-Listeningfortransactions)

 

 

 

# Database consistency issues

When we access the OGEMA database in the usual way, by [reading and/or writing resources like this](Working_with_OGEMA_Resources):

```
ApplicationManager am = ...;
Room room = am.getResourceAccess().getResource("res1", Room.class);
room.name().<StringResource> create().setValue("Test room");
TemperatureSensor tempSens = am.getResourceManagement().createResource("res2", TemperatureSensor.class);
tempSens.location().room().setAsReference(room);
System.out.println("New room for our temperature sensor is " + tempSens.location().room().name().getValue());
```

then we cannot control if other apps manipulate the resources we are dealing with in parallel. Hence, it could happen, for instance, that the name of the room that we created here is no longer "Test room" when we set the reference in the second to last row of the example. Even worse, it could happen that another app has already deleted the name()-subresource.

A common way to solve this problem would be to allow the app to lock the database for a certain amount of time:

```
db.lock();
try {
   ... // some resource operations
} finally {
   db.unlock();
}
```

However, this would essentially stop all other apps during the time the lock is held, and hence slow down the system considerably. Explicit database locks are fine in a system where all components are provided by the same supplier, but are problematic when the system grants access to shared resources to different independent components. 

# Resource Transactions

As a weaker possibility to ensure that at least the database is always in a consistent state, the concept of ResourceTransactions has been introduced. A ResourceTransaction consists of multiple read and/or write operations on the database, which are executed in an atomic way, i.e. it is guaranteed that no other write operations occur in parallel. If an exception occurs during a transaction, for instance because we try to write to a resource that has been deleted, a rollback is performed, undoing all operations that have hitherto been executed in the same transaction.

Create a resource transaction from the ResourceAccess (obtained from the ApplicationManager, as usual), and add some write operations:

**Example1: ResourceTransaction write**

```
@Override
start(ApplicationManager am) {
    
    ResourceTransaction transaction = am.getResourceAccess().createResourceTransaction();
    FloatResource float1 = am.getResourceManagement().createResource("float1", FloatResource.class);
    FloatResource float2 = am.getResourceManagement().createResource("float2", FloatResource.class);
    float value = (float) Math.random();
    transaction.setFloat(float1, value);
    transaction.setFloat(float2, 1-value);
    transaction.commit();
    System.out.println("Transaction executed successfully");
 }
```

Read operations work similarly, they involve a so-called TransactionFuture as a container for the value. The value of the TransactionFuture must be read only after the transaction has been commited, otherwise an exception is thrown.

**Example2: ResourceTransaction read**

```
   ...
    ResourceTransaction transaction2 = am.getResourceAccess().createResourceTransaction();
    TransactionFuture<Float> val1 = transaction2.getFloat(float1);
    TransactionFuture<Float> val2 = transaction2.getFloat(float2);
    transaction2.commit();
    System.out.println("Values obtained in a transaction: " + val1.getValue() + ", " + val2.getValue());
```

It is important to note that the default write operations on a virtual or inactive resource create and activate the resource before setting its value, so that writing to non-existent or inactive resources does not lead to a failure. A strict mode can be activated however, in which case writing to virtual resources will lead to a failure; depending on the mode, the same is true for inactive resources. The write mode can passed as a third argument:

```
transaction.setFloat(float1, Math.random(), WriteConfiguration.FAIL);
```

The following write configurations exist (default is CREATE\_AND\_ACTIVATE):

**WriteConfiguration**

```
/**
 * Specifies how a write operation in a 
 * {@link ResourceTransaction} deals with inactive and virtual resources.
 */
public enum WriteConfiguration {
    
    /**
     * Write the resource value, even if the resource is inactive, but do not
     * change its active status. Ignore virtual resources.
     */
    IGNORE,
    
    /**
     * Activate a resource if it exists but is inactive.
     * Virtual resources are ignored.
     */
    ACTIVATE,
    
    /**
     * Create and activate a resource if it does not exist, respectively
     * is inactive.
     */
    CREATE_AND_ACTIVATE,
    
    /**
     * Abort the transaction if the resource is inactive or virtual.
     */
    FAIL
}
```

and the read configurations(default is FAIL):

**ReadConfiguration**

```
/**
 * Specifies how a read operation deals with inactive resources, in a 
 * {@link ResourceTransaction}. 
 */
public enum ReadConfiguration {
    
    /**
     * Return the resource value, even if the resource is inactive.
     * Return null if the resource does not exist/is virtual.
     */
    IGNORE,
    
    /**
     * Return null for inactive resources, including virtual ones.
     */
    RETURN_NULL,
    
    /**
     * Abort the transaction.
     */
    FAIL
}
```

# Dealing with exceptions

If the transaction fails, a ResourceOperationException is thrown. The cause of the failure is available via the *getCause()* method.

**Example3: ResourceTransaction exception**

```
@Override
start(ApplicationManager am) {
    try {
        ResourceTransaction transaction = am.getResourceAccess().createResourceTransaction();
        FloatResource float1 = am.getResourceManagement().createResource("float1", FloatResource.class);
        float value = (float) Math.random();
        transaction.setFloat(float1, value, WriteConfiguration.FAIL);
        transaction.commit(); // causes an exception, because the resource float1 is inactive
        System.out.println("Transaction executed successfully");
    } catch (ResourceOperationException e) {
        System.out.println("Transaction failed, due to " + e.getCause());
    }
 } 
```

If an exception occurs, all previous operations of the transaction are undone:

**Example4: ResourceTransaction rollback**

```
@Override
start(ApplicationManager am) {
    FloatResource float1;
    try {
        ResourceTransaction transaction = am.getResourceAccess().createResourceTransaction();
        float1 = am.getResourceManagement().createResource("float1", FloatResource.class);
        FloatResource float2 = am.getResourceManagement().createResource("float2", FloatResource.class); 
        float1.setValue(5);     
        transaction.setFloat(float1, 10);
        transaction.setFloat(float2, 100, Configuration.FAIL);
        transaction.commit(); // causes an exception, because the resource float2 is inactive and is written in strict mode
        System.out.println("Transaction executed successfully");
    } catch (ResourceOperationException e) {
        System.out.println("Transaction failed, due to " + e.getCause());
    }
    System.out.println("Value of float1 is " + float1.getValue()); // prints "5"
 } 
```

# Listening for transactions

OGEMA supports several types of listeners, as explained on the pages [Working with OGEMA Resources](Working_with_OGEMA_Resources) (in particular ResourceDemandListener, ResourceStructureListener, ResourceValueListener) and [Advanced Resource Access (Resource Patterns)](Advanced_Resource_Access_Resource_Patterns_) (PatternListener, PatternChangeListener). The PatternListener serves as a convenient wrapper for the ResourceDemandListener in combination with Structure- and ValueListeners; it only leads to a callback when several conditions are satisfied, in particular one can specify a set of subresources for a given "master" resource, which need to be available for the *patternAvailable()* callback to be triggered. It does not matter for this purpose whether the resources are created in a transaction or not.

However, if one needs to be informed about value and structure changes in the subtree below some resource, using the ResourceValueListener and ResourceStructureListeners one receives one callback per modified resource, which may be inconvenient. Therefore, callbacks from a single transaction can be bundled, by using a PatternChangeListener. Multiple value and structure operations on a single pattern instance are hence reported in one callback. The PatternChangeListener could also be called a *TransactionListener*; but, of course, it not only reports modifications made in a transaction, but also ordinary resource operations. In general, these lead to inidividual callbacks, but this is not guaranteed; two consecutive write operations may still be reported in a single callback, and vice versa, it is not necessarily the case that a given callback only contains information about a single transaction or individual resource operation. An example for the use of a PatternChange listener can be found on the page [Advanced Resource Access (Resource Patterns)](Advanced_Resource_Access_Resource_Patterns_).

 

# Next

------------------------------------------------------------------------

-   Back to [Support Section](Support_Section)
-   [Working with OGEMA Resources](Working_with_OGEMA_Resources)
-   [Advanced Resource Access (Resource Patterns)](Advanced_Resource_Access_Resource_Patterns_)

