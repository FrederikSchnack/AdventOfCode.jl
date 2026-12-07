module Day07
    using ..AdventOfCode26
    """
        day07()

    Solves the two puzzles of day 07. 
    """
    function day07(input::String = readInput(07))

        pivots = Dict{AbstractString, Tuple{Dict{AbstractString, Rational}, Complex{Rational}}}()

        for l in split(input, "\n")
            m = match(r"(?:(\w+) is (at) (\d+),(\d+))|(?:(\w+) is (.+)\,(.+) (from) (\w+))|(?:(\w+) is (between) (\w+) and (\w+))", l).captures
            if m[2] == "at"
                row = Dict{AbstractString, Rational}(m[1] =>  1)
                x = parse(Int, m[3]) + im * parse(Int, m[4])
                add_equation(row, x, pivots)

            elseif m[8] == "from"
                row = Dict{AbstractString, Rational}(m[5] => 1, m[9] => -1)
                x = parse(Int, m[6]) + im*parse(Int, m[7])
                add_equation(row, x, pivots)

            elseif m[11] == "between"
                row = Dict{AbstractString, Rational}(m[10] => 2, m[12] => -1, m[13] => -1)
                x = 0*im
                add_equation(row, x, pivots)

            end
        end

        s0 = solve_for("SHOVEL", pivots)
        s1 = solve_for("X", pivots)

        return [s0, s1]
    end

    function solve_for(s::String, pivots)
        _, x = reduce_down(Dict{AbstractString, Rational}(s=>1//1), 0, pivots)
        return (-Int(x.re), -Int(x.im))
    end

    function add_equation(row, x, pivots)
        row, x = reduce_down(row, x, pivots)

        pivot = first(row)[1]
        f = row[pivot]

        for k in keys(row)
            row[k] *= 1//f
        end
        x *= 1//f

        reduce_up(pivot, row, x, pivots)

        pivots[pivot] = (row, x)

    end

    function reduce_down(row, x, pivots)
        for v in keys(row)
            !(haskey(pivots, v)) && continue 
            other, ox = pivots[v]
            row, x = eliminate(row, x, v, other, ox)
        end

        return row, x
    end

    function reduce_up(pivot, row, x, pivots)
        for (p, (other, ox)) in pivots
            !(haskey(other, pivot)) && continue 

            other, ox = eliminate(other, ox, pivot, row, x)
            pivots[p] = (other, ox)
        end
    end

    function eliminate(row, x, p, other, ox)
         f = row[p]

        for (n, c) in other
            row[n] = get(row, n, 0) - f*c

            row[n] == 0//1 && (delete!(row, n))
        end

        x -= f*ox

        return row, x
    end

end