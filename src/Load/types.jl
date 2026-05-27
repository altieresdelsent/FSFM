    # types.jl

#
isdefined(@__MODULE__, :JuliaFuzzy) || include("../JuliaFuzzy/JuliaFuzzy.jl")

macro minus(arg1, arg2)
    :(Point($arg1.x - $arg2.x, $arg1.y - $arg2.y))
end

macro plus(arg1, arg2)
    :(Point($arg1.x + $arg2.x, $arg1.y + $arg2.y))
end

macro multiply(arg1, arg2)
    :(Point($arg1.x * $arg2.x, $arg1.y * $arg2.y))
end

macro multiplyFloat(arg1, arg2)
    :(Point($arg1.x * $arg2, $arg1.y * $arg2))
end

macro dot(arg1, arg2)
    :($arg1.x * $arg2.x + $arg1.y * $arg2.y)
end

macro length(arg1)
    :(sqrt($arg1.x * $arg1.x + $arg1.y * $arg1.y))
end

macro divideFloat(arg1, arg2)
    :(Point($arg1.x / $arg2, $arg1.y / $arg2))
end

macro isPointNan(arg1)
    :(isnan($arg1.x) || isnan($arg1.y))
end

module types

    using JuliaFuzzy: Engine
    export WayPoint, Objective, Obstacle, ObstacleCache, Pedestrian, Scene, Region, PedestrianRegion, Point, Crowd
    abstract type baseRegion end

    isdefined(@__MODULE__, :Point) || include("types/Point.jl")

    isdefined(@__MODULE__, :WayPoint) || include("types/WayPoint.jl")
    isdefined(@__MODULE__, :Objective) || include("types/Objective.jl")

    isdefined(@__MODULE__, :RegionRadian) || include("types/RegionRadian.jl")
    isdefined(@__MODULE__, :isVisible) || include("../visibility/isVisible.jl")
    isdefined(@__MODULE__, :closestPoint) || include("../forces/obstacleForce/closestPoint.jl")

    isdefined(@__MODULE__, :Obstacle) || include("types/Obstacle.jl")
    isdefined(@__MODULE__, :ObstacleCache) || include("types/ObstacleCache.jl")
    isdefined(@__MODULE__, :Pedestrian) || include("types/Pedestrian.jl")
    isdefined(@__MODULE__, :PedestrianRegion) || include("types/PedestrianRegion.jl")

    isdefined(@__MODULE__, :Region) || include("types/Region.jl")
    isdefined(@__MODULE__, :Crowd) || include("types/Crowd.jl")
    isdefined(@__MODULE__, :Scene) || include("types/Scene.jl")
    isdefined(@__MODULE__, :plotScene) || include("types/plotScene.jl")
end


