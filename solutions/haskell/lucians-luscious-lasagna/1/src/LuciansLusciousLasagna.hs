module LuciansLusciousLasagna (
  elapsedTimeInMinutes
  , expectedMinutesInOven
  , preparationTimeInMinutes
) where

expectedMinutesInOven = 40

preparationTimeInMinutes layer =
  layer * 2

elapsedTimeInMinutes layer timeInOven =
  preparationTimeInMinutes layer + timeInOven