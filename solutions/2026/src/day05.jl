module Day05
    using ..AdventOfCode26
    using Memoize

    """
        day05()

    Solves the two puzzles of day 05. 
    """
    function day05(input::String = readInput(05))
        buttons = [read_button(s) for s in split(input, " ")]
        vals = Set{Int}()

        for f1 in buttons
            for f2 in buttons
                for f3 in buttons
                    push!(vals, (f1 ∘ f2 ∘ f3)(0))
                end

                push!(vals, (f1 ∘ f2)(0))
            end

            push!(vals, f1(0))
        end

        s0 = sum(vals)

        vals = Set{Int}()
        apply_button!(vals, buttons, 0)
        s1 = sum(vals)

        return [s0, s1]
    end

    function apply_button!(vals::Set{Int}, buttons::Vector{Function}, x::Int)
        x in vals && return nothing
        push!(vals, x)

        for f in buttons
            apply_button!(vals, buttons, f(x))
        end
        
    end

    function read_button(c::AbstractString)
        if c[2] == '/'
            v = parse(Int, c[3:end-1])
            return x -> dive(v, x) 
                                
        elseif c[2] == '*'
            v = parse(Int, c[3:end-1])
            return x -> multi(v, x)
                               
        elseif c[3] == '-'
            f = parse(Int, c[2])
            l = parse(Int, c[5])
            return x ->  replace(f, l, x) 

        elseif c[2:end-1] == "oct"
            return oct

        elseif c[2:end-1] == "bksp"
            return backspce

        else
            v = parse(Int, c[2:end-1])

            return x -> app(v, x)
        end
    end


 function app(v::Int, x::Int) 
        x == 0 && return v
        vv = 10*x + v
        vv < 10000 ? (return vv) : (return x)
    end

     function backspce(x::Int) 
        x < 10 && return 0
        vv = evalpoly(10, digits(x)[2:end])
        vv < 10000 ? (return vv) : (return x)
    end

     function oct(x::Int)
        vv =  evalpoly(10, digits(x, base=8))
        vv < 10000 ? (return vv) : (return x)
    end

     function replace(f::Int, l::Int, x::Int) 
        d = digits(x)
        dd = findall(==(f), d)
        isempty(dd) && return x
        bs = sum(10 .^(dd .- 1))

        vv = x + l*bs - f*bs
        vv < 10000 ? (return vv) : (return x)
    end

     function multi(v::Int, x::Int)
        x == 0 && return v
        vv = x*v
        vv < 10000 ? (return vv) : (return x)
    end

     function dive(v::Int, x::Int) 
        vv = div(x, v)
        vv < 10000 ? (return vv) : (return x)
    end
end 

