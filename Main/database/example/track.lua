-- These `require` statements are used to import the necessary
-- modules for building the train and its components.
-- They are in similar "namespaces", some are data containers
-- and some are database builders which use those data containers.
-- Note that the database builders are always in the `forgeutils.builders` namespace,
-- while the data containers are in the `forgeutils.builders.data` namespace.
local trackedRideBuilder = require("forgeutils.builders.trackedridebuilder")
local simulationData = require("forgeutils.builders.data.trackedride.simulation")
local rideData = require("forgeutils.builders.data.trackedride.ridedata")
local browserEntryData = require("forgeutils.builders.data.trackedride.browserentry")
local trainData = require("forgeutils.builders.data.trackedride.train")

-- This is a bit riskier of a require.
-- Forge provides constants extracted from the Database.
-- But Frontier can change these whenever. So they may go missing and make your mod break.
-- For stuff like this, they generally don't remove elements so we should be fine here.
local trackedRidesConstants = require("forgeutils.internal.database.constants.TrackedRides")

-- Builders in ForgeUtils are designed to be used in a "fluent" style, meaning that
-- you can chain method calls together to build up your object.
-- This is done by having each method return the object itself, allowing for chaining.
-- For example, you can create a new train builder and set its ID in one line:
-- local train = trainBuilder.new():withId("CC_Example")
-- All builders in ForgeUtils follow this pattern.

--
-- Data objects.
-- This section defines the data for the train of the tracked ride.
--

-- This block creates a train data object.
-- Notice that we save the train data to a variable called `train`.
-- This is because we will use this variable later when we add the train to the tracked ride.
local train = trainData.new()
    -- This is the ID of the train in the trackedridecar database.
    -- Please see the other file in this folder for that registration!
    :withTrainId("CC_Example_Train")
    -- Self explanatory.
    :withMinCars(2)
    :withMaxCars(8)
    -- Default car count. Will be less if the station is shorter.
    :withNumCars(7)
    -- If you're adding more than one train,
    -- you will need to set this to false for all but one of them.
    :withIsDefaultTrainForRide(true)

--
-- Database Builders.
-- This section configures the actual tracked ride.
--

-- We create the trackedRideBuilder, configure it,
-- then save it to a variable called `trackedRide`.
local trackedRide = trackedRideBuilder.new()
    -- The most important part. We need an id!
    -- This is the ID of the tracked ride in the trackedride database.
    -- The track prefab used will always be Track_<TrackedRideId>, so make sure you have a prefab with that name!
    -- For this tracked ride, the track prefab must be called Track_CC_Example.
    :withId("CC_Example")
    -- We configure its simulation data, using defaults.
    :withSimulationData(simulationData.new())
    -- Then its ride data.
    :withRideData(
        rideData.new()
        -- Gap in path where the track is.
        :withTrackGapWidth(1.8363)
        -- Station path settings.
        :withStationWidth(8.0)
        :withTrackBlockWidth(8.0)
        :withPlatformBlockWidth(4.0)
    )
    -- Then its browser entry.
    :withBrowserEntry(browserEntryData.new())
    -- And then we configure it to use the train we defined earlier in the file.
    :withTrain(train)
    -- And we also need to give it some elements! Otherwise we won't be able to build track.
    -- We are using the tracked ride constants we required earlier to use basegame elements.
    -- You can also use your own by typing their names in manually.
    :withElements(
        {
            -- Normal looping spline.
            trackedRidesConstants.Elements_default_spline,

            -- Utilities.
            trackedRidesConstants.Elements_default_chainlift,
            trackedRidesConstants.Elements_default_blocksection,
            trackedRidesConstants.Elements_default_brakes,
            trackedRidesConstants.Elements_default_booster,

            -- Default stations.
            trackedRidesConstants.Elements_station_leftleft,
            trackedRidesConstants.Elements_station_leftright,
            trackedRidesConstants.Elements_station_rightleft,
            trackedRidesConstants.Elements_station_rightright,

            -- Unload Load stations.
            trackedRidesConstants.Elements_station_lefton,
            trackedRidesConstants.Elements_station_leftoff,
            trackedRidesConstants.Elements_station_righton,
            trackedRidesConstants.Elements_station_rightoff,
        }
    )

--
-- Database insert.
-- This section inserts the tracked ride into the database.
-- The `tryBuild` method is a helper function provided by ForgeUtils which
-- attempts to build the tracked ride and will log an error if it fails.
-- Very useful to avoid common pitfalls.
--

trackedRide:tryBuild()
