module Day09
    using ..AdventOfCode26

    """
        day09()

    Solves the two puzzles of day 09. 
    """
    function day09(input::String = readInput(09))
        lines = split(input)
        n = length(lines[1])

        G = [lines[i][j] for i in 1:n, j in 1:n]

        fill_grid!(G)
        s0 = sum(score(G[x], x) for x in CartesianIndices(G) if (G[x] != '.' && G[x] != '#'))

        eliminate_loops!(G)
        s1 = sum(score(G[x], x) for x in CartesianIndices(G) if G[x] != '#')

        return [s0, s1]

    end

    function eliminate_loops!(G::Matrix{Char})
        n_traces = count(!=('#'), G)
        progress = true 
        
        while progress 
            progress = false
            
            for k in CartesianIndices(G)
                possible = Set{Tuple{CartesianIndex{2}, Char}}()

                G[k] != '.' && continue

                for d in (CartesianIndex(-1,0), CartesianIndex(0,-1), CartesianIndex(1,0), CartesianIndex(0,1))
                    to = k + d
                    get(G, to, '#') != '.' && continue

                    s = check_obstructed(to, G, k)

                    if s == '?' 
                         push!(possible, (to, '?'))
                    elseif !isnothing(s) && s!= '?'
                        b = check_1s_loop(s, k, to, G, n_traces)
                        b != true &&  push!(possible, (to, s))
                    end

                end
                
                if length(possible) == 1
                    to, s = pop!(possible)

                    if s != '?'
                        G[to] = s

                        s = check_obstructed(k, G)
                        G[k] = s
                    else
                        s = check_obstructed(k, G, to)
                        G[k] = s
                    end

                    fill_grid!(G)

                    progress = true
                end
                
            end
        end


    end

    function check_1s_loop(s::Char, is::CartesianIndex{2}, to::CartesianIndex{2}, G::Matrix{Char}, n_traces::Int)

        pos = to
        prev = is 

        for _ in 1:n_traces-1
            next, s = follow_path(pos, prev, s, G)

            if next == is ||  s == '#'
                return true
            end

            s == '.' && return false

            prev = pos
            pos = next
        end
        
    end

    function follow_path(pos::CartesianIndex{2}, prev::CartesianIndex{2}, s::Char, G::Matrix{Char})
        dir = pos - prev
        
        if s == '-'
            dd = pos + dir
        elseif s == '7'
            dd = pos + CartesianIndex(dir[2], dir[1])
        elseif s == 'J' 
            dd = pos + CartesianIndex(-dir[2], -dir[1])
        elseif s ==  'L'
            dd = pos + CartesianIndex(dir[2], dir[1])
        elseif s ==  'F'
            dd = pos + CartesianIndex(-dir[2], -dir[1])
        elseif s ==  '|'
            dd = pos + dir
        end

        return dd, get(G, dd, '#') 
    end

    function fill_grid!(G::Matrix{Char})
        progress = true

         while progress
            progress = false

            for q in CartesianIndices(G)
                G[q] != '.' && continue
                r = check_obstructed(q, G)

                if !isnothing(r)
                    progress = true
                    G[q] = r 
                end
            end
        end

    end


    function check_obstructed(i::CartesianIndex{2}, G::Matrix{Char}, part2::CartesianIndex{2}=CartesianIndex(-1,-1))
        u, l, d, r = (get(G, i+d, '#') for d in (CartesianIndex(-1,0), CartesianIndex(0,-1), CartesianIndex(1,0), CartesianIndex(0,1)))
        
        if part2 != CartesianIndex(-1, -1)
            dir = i-part2
            if dir == CartesianIndex(-1,0)
                d = '|'
            elseif dir == CartesianIndex(0,-1)
                r = '-'
            elseif dir == CartesianIndex(1,0) 
                u = '|'
            elseif dir == CartesianIndex(0,1)
                l = '-'
            end
        end

        #check obstructions
        if l in ('#', '7', '|', 'J') 
            if u in ('#', '-', 'L', 'J')
                return 'F'
            elseif r in ('#', '|', 'L', 'F')
                return '|'
            elseif d in  ('#', '-', 'F', '7')
                return 'L'
            end
        elseif r in ('#', '|', 'L', 'F')
            if u in ('#', '-', 'L', 'J')
                return '7'
            elseif d in  ('#', '-', 'F', '7')
                return 'J'
            end
        elseif d in  ('#', '-', 'F', '7')
            if u in ('#', '-', 'L', 'J')
                return '-'
            end
        end

        #check forced connections
        if l in ('-', 'F', 'L')
            if r in ('-',  'J', '7')
                return '-'
            elseif u in ('|', '7', 'F')
                return 'J'
            elseif d in ('|', 'J', 'L')
                return '7'
            end
        elseif r in ('-',  'J', '7')
            if u in ('|', '7', 'F')
                return 'L'
            elseif d in ('|', 'J', 'L')
                return 'F'
            end
        elseif u in ('|', '7', 'F')
            if d in ('|', 'J', 'L')
                return '|'
            end
        end

            
        if part2 != CartesianIndex(-1, -1)
            if l == '.'
                if d == '.'
                    return '?'
                elseif u == '.'
                    return '?'
                elseif r == '.'
                    return '?'
                end
            elseif u == '.'
                if d == '.'
                    return '?'
                elseif r == '.'
                    return '?'
                end
            elseif d == '.'
                if r == '.'
                    return '?'
                end    
            end
        end

        nothing
    end

    function score(r::Char, i::CartesianIndex{2})
        return val[r]*(1+(i[1]-1)+(i[2]-1)*1000)
    end

    const val = Dict{Char, Int}('|' => 2, '-' => 3, 'F' => 5, '7' => 7, 'L' => 11, 'J' => 13)
end 

