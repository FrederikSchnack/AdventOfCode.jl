module Day10
    using ..AdventOfCode26
    using DataStructures

    """
        day10()

    Solves the two puzzles of day 10. 
    """
    function day10(input::String = readInput(10))
        mazes = [Maze(l) for l in split(input,"\n\n")]

        s0 = prod(sum(m.distances[r] for r in m.robots) for m in mazes)
        s1 = prod(a_star(m) for m in mazes)

        return [s0, s1]
    end

    struct Maze
        robots::Vector{Int}
        distances::Vector{Int}
        step::Matrix{Int}
        issafe::BitVector

        function Maze(l::AbstractString) 
            g = stack(split(l))
            step = Matrix{Int}(undef, length(directions), length(g))

            L = LinearIndices(g)
            for c in CartesianIndices(g), (k,d) in enumerate(directions)
                next = c + d
                step[k, L[c]] = checkbounds(Bool, g, next) && g[next] != '#' ? L[next] : L[c] 
            end

            issafe = vec(g .== 'S')

            new(L[findall(==('@'), g)] , bfs(step, issafe), step, issafe)
        end
    end

    function bfs(step::Matrix{Int}, issafe::BitVector)
        Q = findall(issafe) 
        dist = fill(-1, length(issafe))
        dist[Q] .= 0 

        i = 1
        while i <= length(Q)
            q = Q[i]
            i += 1

            for k in axes(step, 1)
                n = step[k, q]
                if dist[n] < 0
                    dist[n] = dist[q] + 1
                    push!(Q, n)
                end
            end
        end

        return dist 
    end

    const directions = [CartesianIndex(1,0), CartesianIndex(-1,0), CartesianIndex(0,1), CartesianIndex(0,-1)]
    
    a_star(m::Maze) = a_star(m, Tuple(m.robots))
    function a_star(m::Maze, start::NTuple{N, Int}) where N
        h(s) = maximum(r -> m.distances[r], s)

        best = Dict(start => 0)

        Q = BinaryMinHeap([(h(start), 0, start)])

        while !isempty(Q)
            _, g, s = pop!(Q)

            g > best[s] && continue 
            all(r -> m.issafe[r], s) && return g

            for k in axes(m.step, 1)
                next = map(r -> m.step[k, r], s)

                if g+1 < get(best, next, typemax(Int))
                    best[next] = g + 1
                    push!(Q, (g + 1 + h(next), g+1, next))
                end
            end
        end

        return -1
    end


end 

