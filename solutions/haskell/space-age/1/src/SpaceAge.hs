module SpaceAge (Planet(..), ageOn) where

data Planet = Mercury
            | Venus
            | Earth
            | Mars
            | Jupiter
            | Saturn
            | Uranus
            | Neptune

ageOn :: Planet -> Float -> Float
ageOn Mercury age = toYears age / 0.2408467
ageOn Venus age = toYears age / 0.61519726
ageOn Earth age = toYears age
ageOn Mars age = toYears age / 1.8808158
ageOn Jupiter age = toYears age / 11.862615 
ageOn Saturn age = toYears age / 29.447498
ageOn Uranus age = toYears age / 84.016846
ageOn Neptune age = toYears age / 164.79132

toYears age = age / 60 / 60 / 24 / 365.25
