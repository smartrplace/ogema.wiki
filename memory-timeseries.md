# memory-timeseries

A tool package that provides implementations for the TimeSeries objects defined in OGEMA and allows to read/write operations between these objects and the resource graph. The main intent for this package is to be used in complex calculations involving time series in which intermediate calculation steps shall not be written to a schedule resource (which otherwise would be the only way to get a modifiable instance of a TimeSeries in OGEMA). Additionally, some convenience methods like integration of a TimeSeries or addition of multiple TimeSeries is supported (only for float-values TimeSeries, at the moment).

 

Note: This tool package is required by the OGEMA reference implementation both at compile and run-time. The default configuration [rundirectories](Rundirectories) delivered with OGEMA already contain this bundle.

 

|                     |                           |
|---------------------|---------------------------|
| group-Id            | org.ogema.tools           |
| artifact-Id         | memory-timeseries ****    |
| latest release      | &lt;same as framework&gt; |
| development version | &lt;same as framework&gt; |

# Related Pages

------------------------------------------------------------------------

[Public Applications and Drivers](Public_Applications_and_Drivers)
