module Day18
    using ..AdventOfCode24
    using DataStructures

    """
        day18()

    Solves the two puzzles of day 18. 
    """
    const m = 70 

    function day18(input::String = readInput(18))
        r = r"(\d+)\,(\d+)"
        bytes = [Tuple(parse.(Int, m.captures)) for m in eachmatch(r, input)]
        S = (0,0)
        E = (m,m)

        s0 = find_path(S, E, bytes[1:1024])
        s1 = binarysearch(S, E, bytes, 1025, length(bytes))
        
        return [s0, s1]
    end

    const dir = ((1, 0), (0, 1), (-1, 0), (0, -1))

    function find_path(start::Tuple{Int, Int}, goal::Tuple{Int, Int}, bytes::Vector{Tuple{Int, Int}})

        not_visited = Tuple{Int, Tuple{Int, Int}}[(0, start)]
        visited = Set{Tuple{Int, Int}}()

        while !isempty(not_visited)
            s, curr = heappop!(not_visited)
            curr in visited && continue

            push!(visited, curr)
            
            (curr == goal) && (return s)

            for d in dir
                next = curr .+ d
                (!(0 <= next[1] <= m) || !(0 <= next[2] <= m) || (next in bytes)) && continue

                heappush!(not_visited, (s+1, next))
            end

        end
    end

    function binarysearch(start::Tuple{Int, Int}, goal::Tuple{Int, Int}, bytes::Vector{Tuple{Int, Int}}, low::Int, high::Int)
        (high - low == 1) && return "$(bytes[high][1]),$(bytes[high][2])"

        mid = (low + high) ÷ 2

        p = find_path(start, goal, bytes[1:mid])

        if !isnothing(p)
            return binarysearch(start, goal, bytes, mid, high)
        else
            return binarysearch(start, goal, bytes, low, mid)
        end
    end

end 

