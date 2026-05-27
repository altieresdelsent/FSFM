import ..Point
const factorsocialforce = 4.5
const factorobstacleforce = 1.0
const factordesiredforce = 1.0
const factorlookaheadforce = 1.0
const timeStep = 0.01
#const timeStep = 0.1
const obstacleForceSigma = 0.8

const agentRadius = 0.2

#const relaxationTime = 0.5
const zeroVector = Point(0.0, 0.0)

const baseFolder = joinpath(@__DIR__, "..", "..", "..")  # goes from src/Load/src/ up to repo root

const baseFolderScenario = joinpath(baseFolder, "scenarios")
const baseFolderSimulation = joinpath(baseFolder, "simulations")
