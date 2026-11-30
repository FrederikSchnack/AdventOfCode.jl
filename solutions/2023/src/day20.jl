module Day20
    using ..AdventOfCode23

    """
        day20()

    Solves the two puzzles of day 20. 
    """
    abstract type Module end  

    struct FlipFlop <: Module
        name::String
        output::Vector{String}
        on::Vector{Bool}

        FlipFlop(name::String, output::Vector{String}) = new(name, output, [false])
    end

    function (ff::FlipFlop)(input::String, i::Int)
        i == 1 && return 
        ff.on[1] = !(ff.on[1])
        ff.on[1] ? (return 1) : (return 0)
    end

    struct Conjunction <: Module
        name::String
        output::Vector{String}
        states::Dict{String, Int}

        Conjunction(name::String, output::Vector{String}, inp::Vector{String}) = new(name, output, Dict{String, Int}(l => 0 for l in inp))
    end

    function (cj::Conjunction)(input::String, i::Int)
        cj.states[input] = i
        !isnothing(findfirst(==(0), cj.states)) && return 1
        return 0
    end

    struct Broadcaster <: Module
        name::String
        output::Vector{String}

        Broadcaster(output::Vector{String}) = new("broadcaster", output)
    end

    function (br::Broadcaster)(input::String, i::Int)
        return i
    end

    struct Button <: Module
        name::String
        output::Vector{String}

        Button() = new("button", ["broadcaster"])
    end

    function (bt::Button)(input::String, i::Int)
        return 0
    end

    function day20(input::String = readInput(20))
        inputs = Dict{String, Vector{String}}()
        modules = Tuple{String, String, Vector{String}}[]
       
        count = Dict{Int, Int}(0 => 0, 1 => 0)
        period = Dict{String, Tuple{Int, Int}}()

        r = r"(.+) -> (.+)\n?"
        for m in eachmatch(r, input)
            i, o = m.captures
            i = string(i)
            o = split(o, ", ") .|> string
            if  i == "broadcaster"
                push!(modules, (i, i, o))
            else
                m = string(i[1])
                i = string(i[2:end])
                push!(modules, (m, i, o))
            end

            for oo in o
                inputs[oo] = push!(get!(inputs, oo, []), i) 
            end

        end

        Modules = Dict{String, Module}("button" => Button())
        for (t, n, o) in modules
            if t == "broadcaster"
                Modules["broadcaster"] = Broadcaster(o)
            elseif t == "&"
                Modules[n] = Conjunction(n, o, inputs[n])
            elseif t == "%"
                Modules[n] = FlipFlop(n, o)
                period[n] = (0, 0)
            end
        end


         s0 = 0
         i = 1

         while any(p[2] == 0 for p in values(period))
            push_button!(Modules, count) 
            (i == 1000) && (s0 = prod(values(count)))
            check_period!(i, Modules, period)
            i += 1
         end

         s1 = calculate_period("rx", inputs, period)

         return [s0, s1]
    end


    function push_button!(Modules::Dict{String, Module}, count::Dict{Int, Int})
        
        Q = Tuple{String, Int, String}[("button", 0, "")]

        while !isempty(Q)
            n, i, l = popfirst!(Q)
            opt = Modules[n](l, i)
            isnothing(opt) && continue

            for o in Modules[n].output
                count[opt] += 1
               !haskey(Modules, o) && (continue)
                push!(Q, (o, opt, n))
            end

        end

    end

    function check_period!(i::Int, Modules::Dict{String, Module}, period::Dict{String, Tuple{Int, Int}})
        for (n, v) in Modules
            !(v isa FlipFlop) && continue

            if period[n] == (0,0) && v.on[1] == true
                period[n] = (1, 0)
            elseif period[n] == (1,0) && v.on[1] == false
                period[n] = (1, i)
            end
        end
    end

    function calculate_period(n::String, inputs::Dict{String, Vector{String}}, period::Dict{String, Tuple{Int, Int}})
        r = Int[]

        for k in inputs[n]
            !haskey(period, k) && (push!(r, calculate_period(k, inputs, period)); continue)
            (period[k][2] % 2 != 0) && push!(r, period[k][2])
        end

        return lcm(r)
    end
end 

