using LinearFunc: solve
using LinearFunc: LinearFunc2D
#isdefined(:solve) || include("solve.jl")
function isVisible(eyes, obstacles, point)

    first = LinearFunc2D(eyes.x,eyes.y,point.x,point.y)

    for obstacle in obstacles
        ##if first.xMin < obstacle.funcCache.xMax || first.yMin < obstacle.funcCache.yMin || first.xMax > obstacle.funcCache.xMin || first.yMax > obstacle.funcCache.yMin
            if !solve(first,obstacle.funcCache)
                return false
            end
        ##end
    end
    return true
end
