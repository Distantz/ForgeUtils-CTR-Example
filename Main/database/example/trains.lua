-- These `require` statements are used to import the necessary
-- modules for building the train and its components.
-- They are in similar "namespaces", some are data containers
-- and some are database builders which use those data containers.
-- Note that the database builders are always in the `forgeutils.builders` namespace,
-- while the data containers are in the `forgeutils.builders.data` namespace.
local trainBuilder = require("forgeutils.builders.trainbuilder")
local trainData = require("forgeutils.builders.data.train.traindata")
local carData = require("forgeutils.builders.data.train.cardata")

-- Builders in ForgeUtils are designed to be used in a "fluent" style, meaning that
-- you can chain method calls together to build up your object.
-- This is done by having each method return the object itself, allowing for chaining.
-- For example, you can create a new train builder and set its ID in one line:
-- local train = trainBuilder.new():withId("CC_Example")
-- All builders in ForgeUtils follow this pattern.

--
-- Car Data
-- This section defines the data for each car in the train.
--

-- Front car.
-- Always spawns. Only at the front!
local frontCar = carData.new()
    -- Car ID is a unique identifier for the car.
    -- It is used to reference the car in the database.
    -- And the game expects a trackedridecar file with the same name.
    -- Eg:
    -- CC_ExampleCarF.trackedridecar
    :withCarId("CC_ExampleCarF")
    -- The prefab is the visual representation of the car in the game.
    -- It is the actual "object" with restraints, articulation eg.
    -- Note that we are using an in-game one and not our own.
    -- You can use your own, but you will need to create a prefab for it.
    :withPrefab("CC_WerewolfCarF_Art")
    -- Cars are marked as front, middle, or rear cars.
    --This is used to determine where they spawn in the train.
    :asFrontCar()

-- Middle car.
-- Spawns if there are more than 2 cars in the train.
-- Fills up the middle cars between the front and rear ones.
local middleCar = carData.new()
    :withCarId("CC_ExampleCarM")
    :withPrefab("CC_WerewolfCarM_Art")
    :asMiddleCar()

-- Rear car.
-- This car always spawns if there is more than 1 car in the train.
local rearCar = carData.new()
    :withCarId("CC_ExampleCarR")
    :withPrefab("CC_WerewolfCarR_Art")
    :asRearCar()

--
-- Train Data
-- This section defines the data for the train itself.
--

-- We define the train here.
local train = trainBuilder.new()
    -- Train IDs are important. You will need to reference this train when creating your trackedride.
    :withId("CC_Example_Train")
    -- Train data determines the physical simulation of the train.
    -- Note that we can create forge data objects inline within the brackets.
    :withTrainData(
        trainData.new()
        -- Static friction is the force required to start moving the train from a standstill.
        -- This is the default value in the DB.
        :withStaticFriction(0.06)
        -- Dynamic friction is a force that pushes back on the train as it moves.
        -- It is a constant force in this game and always is the same regardless of speed.
        -- This is the default value in the DB.
        :withDynamicFriction(0.04)
        -- Air resistance is a force that pushes back on the train as it moves.
        -- It is a force that increases with speed quadratically.
        -- This is the default value in the DB.
        :withAirResistance(0.02)
    )
    -- We add all of our cars to the train here.
    -- The order does not matter, just as long as they are registered correctly.
    :withCar(frontCar)
    :withCar(middleCar)
    :withCar(rearCar)

--
-- Database insert.
-- This section inserts the train into the database.
-- The `tryBuild` method is a helper function provided by ForgeUtils which
-- attempts to build the train and will log an error if it fails.
-- Very useful to avoid common pitfalls.
--

train:tryBuild()
