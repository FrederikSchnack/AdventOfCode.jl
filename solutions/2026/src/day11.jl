module Day11
    using ..AdventOfCode26

    """
        day11()

    Solves the two puzzles of day 11. 
    """
    function day11(input::String = readInput(11))
        inst = [Instruction(match(r"acc = (?:acc|(-?\d+)) (\+|\-) (?:acc|(-?\d+))(?: if acc (\<|\>) (-?\d+))?", l).captures) for l in split(input, "\n")] 

        s0 = 2026
        for m in inst
            s0 = perform_instruction(s0, m)
        end

        bs = [2026:2026]
        for m in inst[end:-1:1]
            bs = inverse_instruction_ranges(bs, m)
        end
        s1 = sum(length, bs)

        return [s0, s1]
    end

    struct Instruction 
        plus::Bool
        val::Int
        condition::Tuple{UnitRange, UnitRange}
        limit::Int

        function Instruction(m::Vector{Union{Nothing, SubString{String}}})
            plus = (m[2] == "+")
            plus ? (val = parse(Int, m[3])) : (val = parse(Int, m[1]))

            if isnothing(m[4])
                condition = (typemin(Int):typemax(Int), 1:0)
                lim = typemax(Int)
            else
                lim = parse(Int, m[5])
                if m[4] == "<"
                    condition = (typemin(Int):(lim - 1), lim:typemax(Int))
                else
                    condition = ((lim + 1):typemax(Int), typemin(Int):lim)
                end
            end

            new(plus, val, condition, lim)
        end
    end

    function (m::Instruction)(a::Int, inv::Bool=false)
        if inv 
            m.plus ? (return a - m.val) : (return m.val - a)
        else
             m.plus ? (return a + m.val) : (return m.val - a)
        end
    end

    function perform_instruction(a::Int, m::Instruction)
        fires, _ = m.condition
        a in fires ? (return m(a)) : (return a) 
    end

    function inverse_range(r::UnitRange{Int}, m::Instruction)
        m.plus ? (return m(r.start, true):m(r.stop, true)) : (return m(r.stop, true):m(r.start, true))
    end

    function merge_ranges(rs::Vector{UnitRange{Int}})
        merged = UnitRange{Int}[]
        for r in sort!(filter(!isempty, rs), by = first)
            if !isempty(merged) && first(r) <= last(merged[end]) + 1
                merged[end] = first(merged[end]):max(last(merged[end]), last(r))
            else
                push!(merged, r)
            end
        end
        return merged
    end

    function inverse_instruction_ranges(bs::Vector{UnitRange{Int}}, m::Instruction)
        fires, stays = m.condition
        as = UnitRange{Int}[]
        for b in bs
            push!(as, intersect(b, stays))                   
            push!(as, intersect(inverse_range(b, m), fires)) 
        end

        return merge_ranges(as)
    end

end

