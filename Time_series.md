# Time series

# Interfaces

Time series in OGEMA are represented by a set of data points and an [InterpolationMode](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/InterpolationMode.html), which specifies how to interprete the discrete set of points. Possible interpolation modes are LINEAR, NEAREST, STEPS and NONE. The basic time series interface is [ReadOnlyTimeSeries](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html), which defines methods for accessing the data points in a time series, but does not allow to add or modify points. The latter are provided by the derived interface [TimeSeries](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/TimeSeries.html). In the following two expandable code blocks the interface definitions are shown.

**ReadOnlyTimeSeries**  Expand source

```
/**
 * Function over time that is read-only for OGEMA applications. The function is defined by a set of support points
 * (t,x,q) that define the function to have value x and quality q at time t and an interpolation mode that defines how
 * values for intermediate times are inferred from the support points. Bad qualities can be used to model gaps in the
 * range of the function.<br>
 * 
 * Entries in a ReadOnlyTimeSeries can not be modified, but values may be written by the OGEMA framework, e.g. if this
 * represents log data.
 */
public interface ReadOnlyTimeSeries {
    /**
     * Gets a value for given time, taking into account the interpolation mode.
     * 
     * @param time
     *            time for which the value shall be returned
     * @return a newly-created SampledValue object for the given time. Due to interpolation a valid return can be
     *         created even for times for which no schedule entry exists - as long as time is within the schedule range.
     *         If time is outside the schedule range, null is returned. If any of the schedule entries used in the
     *         interpolation has a bad quality, the result's quality is bad. Otherwise, the result's quality is good.
     */
    SampledValue getValue(long time);
    /**
     * Gets the first entry in the schedule for which {@code timestamp >= time}. Since this method only works against the
     * defined entries its result does not depend on the interpolation mode.
     * <br>
     * In order to retrieve the first value in the schedule, pass {@value Long#MIN_VALUE} as argument.
     * 
     * @param time
     *            Minimum time for the schedule entry.
     * @return Gets a copy of the schedule entry. Returns null if no schedule entry satisfies the time constraint.
     */
    SampledValue getNextValue(long time);
    
    /**
     * Gets the first entry in the schedule for which {@code timestamp <= time}. Since this method only works against the
     * defined entries its result does not depend on the interpolation mode.
     * <br>
     * In order to retrieve the last value in the schedule, pass {@value Long#MAX_VALUE} as argument.
     * 
     * @param time
     *            Maximum time for the schedule entry.
     * @return Gets a copy of the schedule entry. Returns null if no schedule entry satisfies the time constraint.
     */
    SampledValue getPreviousValue(long time);
    /**
     * Gets all values (time series) from startTime. 
     * 
     * @param startTime
     *            Time of the first value in the time series in ms since epoche. inclusive
     * @return A List of value objects or an empty list if no matching object has been found.
     */
    List<SampledValue> getValues(long startTime);
    /**
     * Gets all values (time series) from startTime until endTime.
     * 
     * @param startTime
     *            Time of the first value in the time series in ms since epoche. inclusive
     * @param endTime
     *            Time of the last value in the time series in ms since epoche. exclusive
     * @return A List of value objects or an empty list if no matching objects have been found.
     */
    List<SampledValue> getValues(long startTime, long endTime);
    /**
     * Reads how the schedule entries are to be interpreted to yield a function over time.
     * 
     * @return returns the current interpolation mode set for the time series.
     */
    InterpolationMode getInterpolationMode();
    
    /**
     * Returns true if and only if this time series contains no points.
     * @return
     */
    boolean isEmpty();
    
    /**
     * Return true if and only if this time series contains no points in the specified 
     * interval (both time stamps included)
     * @param startTime    
     * @param endTime
     * @return
     */
    boolean isEmpty(long startTime, long endTime);
    
    /**
     * Returns the number of data points in the time series.
     */
    int size();
    
    /**
     * Returns the number of data points within the specified interval (both time stamps
     * included)
     * @param startTime
     * @param endTime
     * @return
     */
    int size(long startTime, long endTime);
    
    /**
     * Get an iterator over all points in the time series
     * @return
     */
    Iterator<SampledValue> iterator();
    
    /**
     * Get an iterator over all points in the requested interval
     * @param startTime 
     *             Start time of the interval. Inclusive. 
     * @param endTime 
     *             End time of the interval. Inclusive.
     * @return
     */
    Iterator<SampledValue> iterator(long startTime, long endTime);
    /**
     * Get time of last write operation into time series.
     * 
     * @return time of the last write operation into the time series. TimeSeries
     * implementations that cannot sensibly support this, as well as instances of
     * implementations that support it but have never been written to (virtual 
     * schedules), return null.
     * @deprecated Only schedules can sensibly support this. For getting the time
     * of the last write entry into a schedule, use {@link ValueResource#getLastUpdateTime() }, instead.
     */
    @Deprecated
    Long getTimeOfLatestEntry();
}
```

**TimeSeries**  Expand source

```
/**
 * Function over time (which is stored as ms since 1970 in OGEMA). Extends the
 * {@link ReadOnlyTimeSeries} by methods to manipulate the function. <br>
 *
 * @see ReadOnlyTimeSeries
 */
public interface TimeSeries extends ReadOnlyTimeSeries {
    /**
     * add single value to schedule. If a value for the same timestamp already
     * exists, it is overwritten
     *
     * @param timestamp time to which the value applies (ms since epoch)
     * @param value
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean addValue(long timestamp, Value value);
    /**
     * Adds a set of new entries.
     *
     * @param values new entries to add.
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean addValues(Collection<SampledValue> values);
    /**
     * @deprecated Use {@link #replaceValuesFixedStep(long, java.util.List, long)}, instead.
     */
    @Deprecated
    boolean addValueSchedule(long startTime, long stepSize, List<Value> values);
    /**
     * add single value to schedule. If a value for the same timestamp already
     * exists, it is overwritten
     *
     * @param timestamp
     * @param value
     * @param timeOfCalculation time when the value was calculated (ms since
     * epoch)
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean addValue(long timestamp, Value value, long timeOfCalculation);
    /**
     * Adds a set of new entries
     *
     * @param values new entries to add.
     * @param timeOfCalculation time the entries were calculated. Updates the
     * schedule's time of calculation.
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean addValues(Collection<SampledValue> values, long timeOfCalculation);
    /**
     * @deprecated User {@link #replaceValuesFixedStep(long, java.util.List, long, long)}, instead
     */
    @Deprecated
    boolean addValueSchedule(long startTime, long stepSize, List<Value> values, long timeOfCalculation);
    /**
     * get time of calculation provided with last write operation into time
     * series
     *
     * @return ms since epoch if the time of calculation was provided with last
     * write operation. Otherwise null is returned.
     */
    Long getLastCalculationTime();
    /**
     * Deletes all support points defining the time series.
     *
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean deleteValues();
    /**
     * Deletes the support points in the time interval [0;endTime-1] (i.e. the
     * time at endTime is not included).
     *
     * @param endTime time up to which the values are deleted.
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean deleteValues(long endTime);
    /**
     * Delete the values in the time interval [startTime; endTime-1] (i.e. with
     * startTime being included in the interval but endTime not).
     *
     * @param startTime first time stamp of the interval to delete
     * @param endTime time up to which the values are deleted.
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean deleteValues(long startTime, long endTime);
    /**
     * Delete the values in the interval [startTime;endTime-1] and add the
     * values passed into this interval. If a value to be inserted has a
     * timestamp outside the given interval, it is not added. If Null is passed
     * for the list of values, the argument is interpreted as an empty list.
     *
     * @param startTime first time stamp of the interval to delete
     * @param endTime time up to which the values are deleted.
     * @param values the values to be inserted into the interval
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean replaceValues(long startTime, long endTime, Collection<SampledValue> values);
    /**
     * add schedule based on values with a fixed time step. All existing values
     * in the range between startTime and the time of the last value are
     * deleted.
     *
     * @param startTime time to which first value applies (ms since epoch)
     * @param stepSize duration of each step
     * @param values array containing values for each step size
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean replaceValuesFixedStep(long startTime, List<Value> values, long stepSize);
    /**
     * Same as
     * {@link #replaceValuesFixedStep(long, java.util.List, long)}
     * but additionally stores the calculation time.
     *
     * @param startTime timestamp at which the first value is inserted
     * @param stepSize time between two subsequently-inserted values
     * @param values the list of values that is inserted in a time order equal
     * to the list order
     * @param timeOfCalculation timestamp of the time when the values were
     * created. This provides extra information about the schedule that may be
     * relevant for application (e.g. in case of the time of calculation of a
     * weather forecast).
     * @see #getLastCalculationTime()
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean replaceValuesFixedStep(long startTime, List<Value> values, long stepSize, long timeOfCalculation);
    /**
     * (Re-) defines how the schedule entries are to be interpreted.
     *
     * @param mode New interpolation mode to set.
     * @return returns true if the operation was performed, false if it was
     * rejected (this can occur in TimeSeries on which a write restriction is
     * enforced or that can be virtual).
     */
    boolean setInterpolationMode(InterpolationMode mode);
}
```

Data points are represented by objects of type [SampledValue](https://www.ogema-source.net/apidocs/org/ogema/core/channelmanager/measurements/SampledValue.html), which consist of a timestamp, value container (see [Value](https://www.ogema-source.net/apidocs/org/ogema/core/channelmanager/measurements/Value.html)), and a [Quality](https://www.ogema-source.net/apidocs/org/ogema/core/channelmanager/measurements/Quality.html). The latter is an enum with two values, GOOD and BAD. BAD quality values are used to define gaps in the domain of the function. 

# Implementations

The time series interfaces are used in three different contexts in the OGEMA framework:

-   **Log data**: value resources can be configured for logging (TODO link), and the resulting time series object is of type [RecordedData](https://www.ogema-source.net/apidocs/org/ogema/core/recordeddata/RecordedData.html), which extends ReadOnlyTimeSeries. RecordedData always has interpolation mode NONE.
-   **Schedules**: [Schedules](https://www.ogema-source.net/apidocs/org/ogema/core/model/schedule/Schedule.html) are persistent time series, i.e. they also implement the Resource interface (see [Working with OGEMA Resources](Working_with_OGEMA_Resources)). Schedules are created just like ordinary resources, and they extend TimeSeries.
-   **MemoryTimeSeries**: a set of TimeSeries implementations that can be used for working with time series that need not be stored persistently:
    -   [TreeTimeSeries](https://www.ogema-source.net/apidocs/org/ogema/tools/timeseries/implementations/TreeTimeSeries.html): the default implementation, used internally to represent schedules
    -   [FloatTreeTimeSeries](https://www.ogema-source.net/apidocs/org/ogema/tools/timeseries/implementations/FloatTreeTimeSeries.html): an extension of TreeTimeSeries, which provides a few additional methods specific for float-valued time series, such as addition of two time series, multiplication by scalars and other float time series, etc.
    -   [ArrayTimeSeries](https://www.ogema-source.net/apidocs/org/ogema/tools/timeseries/implementations/ArrayTimeSeries.html): an alternative implementation

# Bulk access

In order to retrieve the set of points defining the time series, use one of the methods

-   [\#getValues(long start)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getValues-long-)  (pass Long.MIN\_VALUE in order to retrieve all points)
-   [\#getValues(long start, long end)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getValues-long-long-)

The method [\#getValue(long timestamp)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getValue-long-) on the other hand takes into account the interpolation mode, and hence may return a point with good quality even if the defining set does not contain a point for the specified timestamp.

For writing a lot of values, it is recommended to use [\#addValues(Collection)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/TimeSeries.html#addValues-java.util.Collection-) instead of calling [\#addValue(long,Value)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/TimeSeries.html#addValue-long-org.ogema.core.channelmanager.measurements.Value-) multiple times. 

# Iteration

There are in general two alternative methods to iterate through the points of a time series, either using an iterator (see [ReadOnlyTimeSeries\#iterator()](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#iterator--) and [\#iterator(long start, long end)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#iterator-long-long-)), or the methods [\#getNextValue(long timestamp)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getNextValue-long-) and [\#getPreviousValue(long timestamp)](https://www.ogema-source.net/apidocs/org/ogema/core/timeseries/ReadOnlyTimeSeries.html#getPreviousValue-long-). The latter allows to iterate from end to start, whereas all other methods proceed chronologically. For larger data sets it may be more efficient to use an iterator over \#getNextValue. For instance, log data is stored internally in a database which uses one file per day. Repeated use of \#getNextValue will lead to a lot of file access, hence slowing down the application. The iterator preloads all data points for a single day when the first point of the day is requested, and hence reduces file access to a minimum.

The iterators provided by schedules and log data do not throw ConcurrentModificationException; changes to the time series during iteration may or may not be reflected in the iterator. The iterator of a MemoryTimeSeries is fail-fast, on the other hand, and requries synchronization if concurrent modification can occur.

# Next

------------------------------------------------------------------------

-   Back to [Support Section](Support_Section)

