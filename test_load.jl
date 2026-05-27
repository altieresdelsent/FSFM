include("src/FSFM.jl")
println("Module loaded!")
using .FSFM
println("Point: ", Point(1.0, 2.0))
println("Minus: ", @minus(Point(3.0, 5.0), Point(1.0, 2.0)))
println("SUCCESS: FSFM works on Julia 1.12.6!")
