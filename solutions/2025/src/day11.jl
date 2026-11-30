module Day11
    using ..AdventOfCode25
    using Memoize

    """
        day11()

    Solves the two puzzles of day 11. 
    """
    function day11(input::String = readInput(11))
        devices = Dict{String, Vector{String}}()

        for l in split(input, "\n")
            devices[l[1:3]] = split(l[5:end])
        end

        s0 = data_step(devices)

        s1 = 1
        seq = ["svr", "fft", "dac", "out"]
        for i in 1:3
            s1 *= data_step(devices, seq[i], seq[i+1])
        end

        return [s0, s1]
    end

    @memoize function data_step(devices::Dict{String, Vector{String}}, state::String="you", goal::String="out")
        (state == goal) && (return 1)

        total = 0
        for next in get!(devices, state, [])
            total += data_step(devices, next, goal)
        end

        return total
    end


end 

