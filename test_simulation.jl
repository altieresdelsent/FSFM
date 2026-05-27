include("src/FSFM.jl")
using .FSFM
println("=== FSFM End-to-End Simulation Test ===")

# Create a simple scene with 1 obstacle, 1 waypoint, 1 objective
obs = Obstacle(Point(-2.0, 0.0), Point(2.0, 0.0))
wp = WayPoint(Point(6.0, 0.0), 1.0, 0.0, 0.0)
obj = Objective(Point(10.0, 0.0), 1.0)

# One pedestrian region covering the whole area
pr = PedestrianRegion(Point(0.0, 0.0), 20.0, 20.0, 1.0)

scene = Scene([pr], [obs], [wp], [obj])

# Create one pedestrian at origin, moving right
ped = Pedestrian(1, 1.5, Point(0.0, 0.0), Point(0.4, 0.0), true)
crowd = Crowd([ped])

println("Scene created: ", length(scene.obstacles), " obstacles, ",
        length(scene.wayPoints), " waypoints, ",
        length(crowd.pedestrians), " pedestrian")

# Run 10 iterations of evacuation
println("Running 10 iterations...")
log = doEvacuation(scene, crowd, 10)

println("Simulation completed!")
println("Pedestrian final position: ", ped.position)
println("Pedestrian final velocity: ", ped.velocity)
println("Pedestrian active: ", ped.active)
println("")
println("===========================================")
println("SUCCESS: FSFM simulation ran without errors!")
println("===========================================")
