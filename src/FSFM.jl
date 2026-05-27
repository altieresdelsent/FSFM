module FSFM
    export WayPoint, Objective, Obstacle, Pedestrian, PedestrianRegion, Scene, Point, Crowd, doEvacuation, @minus
    abstract type baseRegion end

    include("compressLog.jl")
    include("Point.jl")

    include("WayPoint.jl")
    include("Objective.jl")

    #isdefined(:RegionRadian) || include("load/types/RegionRadian.jl")
    #isdefined(:isVisible) || include("visibility/isVisible.jl")
    #isdefined(:closestPoint) || include("forces/obstacleForce/closestPoint.jl")

    include("Obstacle.jl")
    #isdefined(:ObstacleCache) || include("types/ObstacleCache.jl")
    include("Pedestrian.jl")
    include("PedestrianRegion.jl")

    #isdefined(:Region) || include("load/types/Region.jl")
    include("Crowd.jl")
    include("Scene.jl")
    ##functions at the module
    include("isVisible.jl")

    include("Trajectory/src/Trajectory.jl")
    include("Load/src/Load.jl")
    include("Forces/src/Forces.jl")

    include("doEvacuation.jl")
    include("move.jl")
    include("movePedestrian.jl")
    include("saveLog.jl")

    try
        include("plotScene.jl")
    catch e
        @warn "plotScene.jl could not be loaded (optional plotting - Gadfly unavailable): $(sprint(showerror, e))"
        function plotScene(scene, point)
            @warn "plotScene requires Gadly which is unavailable on this system"
        end
    end

    x = Point(0.0,1.0)
    y = Point(0.0,1.0)

end
