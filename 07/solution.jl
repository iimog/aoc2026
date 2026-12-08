### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ e577ef6f-18ae-4c15-953b-ef24d9f5e008
using DataStructures

# ╔═╡ edbd8698-f20b-11f1-ad76-81a978f1e2de
lines = readlines("input")

# ╔═╡ 1235a17a-7b82-427d-b332-7888857f842b
begin
    function line2instruction(line)
        (target, instruction) = split(line, " is ")
        coords = (0, 0)
        if occursin("at", instruction)
            coords = () -> parse.(Int, split(split(instruction, " ")[2], ","))
        elseif occursin("from", instruction)
            (offset, from) = split(instruction, " from ")
            offset = parse.(Int, split(offset, ","))
            coords = () -> get_coords(from) .+ offset
        else
            (_, a, _, b) = split(instruction, " ")
            coords = () -> (get_coords(a) .+ get_coords(b)) .÷ 2
        end
        return (target, coords)
    end
    instructions = Dict([line2instruction(l) for l in lines])
    get_coords(key) = instructions[key]()
end

# ╔═╡ 11a830b5-a56f-434f-acf4-213ea0211471
join(get_coords("SHOVEL"), ",")

# ╔═╡ 79bcd830-6aab-4e0d-918a-24fd3ea022a8
md"## Part 2"

# ╔═╡ 5aff5261-d10b-4a75-9659-f38613dbb2fe


# ╔═╡ 6eb0cc82-fdaf-4403-bb5f-68fabd5536c4
join(get_coords("X"), ",")

# ╔═╡ 41c06751-983f-4b24-bb63-604cc869ad2a
md"HFMTW is between X and CM"

# ╔═╡ 257fc1a3-87cf-4b95-ae9a-51db0b99560d
get_coords("HFMTW")

# ╔═╡ 771ab50f-3af8-4b57-a5e4-4faa086d4cbe
[x for x in lines if occursin("HFMTW", x)]

# ╔═╡ 44454ad3-8ad2-42da-ac8a-245a75eedda2
function add_alias(aliases, a, b)
    if a == b
        return
    end
    push!(aliases[b], a)
    push!(aliases[a], b)
    for al in aliases[a]
        if al != b
            push!(aliases[b], al)
        end
    end
    for al in aliases[b]
        if al != a
            push!(aliases[a], al)
        end
    end
end

# ╔═╡ f7c47156-3b61-4eb7-b70d-849a43ce4b34
begin
    aliases = DefaultDict(()->Set())
    for l1 in lines
        for l2 in lines
            if l1 == l2
                continue
            end
            (t1, i1) = split(l1, " is ")
            (t2, i2) = split(l2, " is ")
            if i1 == i2
                add_alias(aliases, t1, t2)
            elseif t1 == t2
                if occursin("from", i1) && occursin("from", i2)
                    (o1, f1) = split(i1, " from ")
                    (o2, f2) = split(i2, " from ")
                    if o1 == o2
                        add_alias(aliases, f1, f2)
                    end
                elseif occursin("between", i1) && occursin("between", i2)
                    (_, b1a, _, b1b) = split(i1, " ")
                    (_, b2a, _, b2b) = split(i2, " ")
                    if b1a == b2a
                        add_alias(aliases, b1b, b2b)
                    elseif b1a == b2b
                        add_alias(aliases, b2a, b1b)
                    elseif b1b == b2a
                        add_alias(aliases, b1a, b2b)
                    elseif b1b == b2b
                        add_alias(aliases, b1a, b2a)
                    end
                end
            end
        end
    end
end

# ╔═╡ 7c2356cc-fb5a-40b0-8915-7753a57b1ed0
aliases["HFMTW"]

# ╔═╡ c066bdf9-a0dc-434a-a8ca-5d6896ad4992
canonical(x) = sort(vcat(x, collect(aliases[x])), rev=true)[1]

# ╔═╡ d085088b-0a88-4a16-a67a-7afa63d0a61f
canonical("RDJ")

# ╔═╡ bc5e7503-db93-4380-a3be-68b4d88dc86f
length(aliases)

# ╔═╡ e19f14cb-1bf7-47b4-9157-8eb02d88357f
md"Idea: iteratively determine all coordinates - until no new ones are found. Interpret each rule in all possible directions"

# ╔═╡ 748859af-6a69-4da1-bce9-d931a7d33d1d
is_eq(a, b) = canonical(a)==canonical(b)

# ╔═╡ 642eeb2f-522a-4777-9502-0b152ebe624b
is_eq("X", "RDDJ")

# ╔═╡ baed98ae-af43-417d-9d2c-fdc349ae8db5


# ╔═╡ c98d005e-a43b-4abb-8724-b6f18129bde8
vcat("X", collect(aliases["X"]))

# ╔═╡ 0c4337cf-d351-4a98-b862-4afa9567dc1c
begin
    implicit_rules = []
    for l1 in lines
        for l2 in lines
            if occursin("from", l1) && occursin("between", l2)
                (t1, i1) = split(l1, " is ")
                (offset, from) = split(i1, " from ")
                offset = parse.(Int, split(offset, ","))
                (t2, i2) = split(l2, " is ")
                (_, a, _, b) = split(i2, " ")
                if is_eq(from, t2)
                    if is_eq(t1, a)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $b")
                    end
                    if is_eq(t1, b)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $a")
                    end
                end
                if is_eq(from, a)
                    if is_eq(t1, t2)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $b")
                    end
                    if is_eq(t1, b)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $a")
                    end
                end
                if is_eq(from, b)
                    if is_eq(t1, t2)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $b")
                    end
                    if is_eq(t1, a)
                        push!(implicit_rules, "$t1 is $(0 .-offset) from $a")
                    end
                end
            end
        end
    end
    implicit_rules
end

# ╔═╡ 549410b4-bd0f-4082-ba2f-eec9a86c9b8f
for line in lines
    (target, instruction) = split(line, " is ")
    if occursin("at", instruction)
        println(canonical(target), " is ", instruction)
    elseif occursin("from", instruction)
        (offset, from) = split(instruction, " from ")
        println(canonical(target), " is ", offset, " from ", canonical(from))
    else
        (f1, a, f2, b) = split(instruction, " ")
        println(canonical(target), " is ", f1, " ", canonical(a), " $f2 ", canonical(b))
    end
end

# ╔═╡ 2c5c03bc-4246-4a8a-96aa-252f01f674c5
clines = readlines("canonical_input2")

# ╔═╡ 5d5f5309-d5f7-4c5e-8007-a280647df2c1


# ╔═╡ 486a521c-3c22-48a8-beef-0be25eba9173


# ╔═╡ 7b532267-7b63-4b10-af83-3214ec8582e2


# ╔═╡ e354e44c-579e-4b0c-b7f7-a8103067dfcb


# ╔═╡ df91447f-5f49-4892-932e-606c4549aa99


# ╔═╡ b23dbb7b-bae7-46e6-9fc4-26b3f8d2923f


# ╔═╡ 07c1a388-ca39-4310-a51f-28a6b9a1ed07


# ╔═╡ e126c5e6-3798-4dd1-8c49-ad0185021704


# ╔═╡ a483e095-d8e8-457b-8237-7a853d105c27


# ╔═╡ 03c715a0-100f-4edb-9c65-ef1e5fd524bb


# ╔═╡ 6e91f841-383b-42ea-a384-8181a392594d
function add_coords_with_aliases(existing_coords, target, coords, aliases)
    existing_coords[target] = coords
    for alias in aliases[target]
        existing_coords[alias] = coords
    end
end

# ╔═╡ e92f6513-c5e8-4692-bf74-c6ed882d33be
begin
    known_coords = Dict()
    for line in clines
        (target, instruction) = split(line, " is ")
        if occursin("at", instruction)
            coords = parse.(Int, split(split(instruction, " ")[2], ","))
            add_coords_with_aliases(known_coords, target, coords, aliases)
        end
    end
end

# ╔═╡ 88532b98-d764-4d67-857a-3336c6a77e9a
begin
    previous_size = 0
    extended_coords = copy(known_coords)
    while length(extended_coords) > previous_size
        previous_size = length(extended_coords)
        println(previous_size)
        for line in clines
            (target, instruction) = split(line, " is ")
            if occursin("from", instruction)
                (offset, from) = split(instruction, " from ")
                offset = parse.(Int, split(offset, ","))
                if from in keys(extended_coords)
                    coords = extended_coords[from] .+ offset
                    add_coords_with_aliases(extended_coords, target, coords, aliases)
                elseif target in keys(extended_coords)
                    coords = extended_coords[target] .- offset
                    add_coords_with_aliases(extended_coords, from, coords, aliases)
                end
            elseif occursin("between", instruction)
                (_, a, _, b) = split(instruction, " ")
                if a in keys(extended_coords) && b in keys(extended_coords)
                    coords = (extended_coords[a] .+ extended_coords[b]) .÷ 2
                    add_coords_with_aliases(extended_coords, target, coords, aliases)
                elseif a in keys(extended_coords) && target in keys(extended_coords)
                    shift = extended_coords[target] .- extended_coords[a]
                    coords = extended_coords[target] .+ shift
                    add_coords_with_aliases(extended_coords, b, coords, aliases)
                elseif b in keys(extended_coords) && target in keys(extended_coords)
                    shift = extended_coords[target] .- extended_coords[b]
                    coords = extended_coords[target] .+ shift
                    add_coords_with_aliases(extended_coords, a, coords, aliases)
                end
            end
        end
    end
end

# ╔═╡ df8f2e5c-730b-4ff0-80c4-db5cd41c6bea
aliases

# ╔═╡ 5d7e92e6-71b1-49ee-81e2-e04a34446943


# ╔═╡ 306e2614-5de2-4469-877d-e22bcc006744
aliases["X"]

# ╔═╡ 1cbe7ab5-02bc-46c0-8675-568f0b77f4cd
length(extended_coords)

# ╔═╡ 4d5f8967-8c52-4c3a-bcad-a3aeca012daa
extended_coords["X"]

# ╔═╡ d31e3d80-2031-4a4b-b130-a4540b2dc274
md"X is between NGNMKJ and WRTHRV"

# ╔═╡ 8953a526-f13a-430f-b837-8ed2ea287d7d
aliases["TBMPGF"]

# ╔═╡ dd6856ec-a3ac-434e-be12-b5dbc912e881
FCB=JWJB=MKRWNP, SNHN
PRSQFN
TBMPGF=MKRWNP, FSBN, WTHBFC
RMPFJH, QNHKG

QNHKG, PSNWTV, TK

KR, H
NDQ

# ╔═╡ 95e59e4e-dfb9-4154-b84a-4e57377e6ca4
H, KR, - VKW, QV

# ╔═╡ 42a96446-14e1-40d8-b06c-332ac8b5fb9e
extended_coords

# ╔═╡ ae2e9dcf-17f5-46a7-8262-5d2550c093e4


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
DataStructures = "864edb3b-99cc-5e75-8d2d-829cb0a9cfe8"

[compat]
DataStructures = "~0.19.7"
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.4"
manifest_format = "2.1"
project_hash = "895d94317f906c8d7eecdb79afb12d3a95176d3c"

[[deps.DataStructures]]
deps = ["OrderedCollections"]
git-tree-sha1 = "50fc132ca085b05b7e09fe54447adc179c96df41"
registries = "General"
uuid = "864edb3b-99cc-5e75-8d2d-829cb0a9cfe8"
version = "0.19.7"

[[deps.OrderedCollections]]
git-tree-sha1 = "b079a6affebde167dad8ffe0d670b53917fbcb68"
registries = "General"
uuid = "bac558e1-5e72-5ebc-8fee-abe8a469f55d"
version = "2.0.3"

[registries.General]
url = "https://github.com/JuliaRegistries/General.git"
uuid = "23338594-aafe-5451-b93e-139f81909106"
"""

# ╔═╡ Cell order:
# ╠═edbd8698-f20b-11f1-ad76-81a978f1e2de
# ╠═1235a17a-7b82-427d-b332-7888857f842b
# ╠═11a830b5-a56f-434f-acf4-213ea0211471
# ╠═79bcd830-6aab-4e0d-918a-24fd3ea022a8
# ╠═5aff5261-d10b-4a75-9659-f38613dbb2fe
# ╠═6eb0cc82-fdaf-4403-bb5f-68fabd5536c4
# ╠═41c06751-983f-4b24-bb63-604cc869ad2a
# ╠═257fc1a3-87cf-4b95-ae9a-51db0b99560d
# ╠═771ab50f-3af8-4b57-a5e4-4faa086d4cbe
# ╠═7c2356cc-fb5a-40b0-8915-7753a57b1ed0
# ╠═44454ad3-8ad2-42da-ac8a-245a75eedda2
# ╠═f7c47156-3b61-4eb7-b70d-849a43ce4b34
# ╠═c066bdf9-a0dc-434a-a8ca-5d6896ad4992
# ╠═d085088b-0a88-4a16-a67a-7afa63d0a61f
# ╠═e577ef6f-18ae-4c15-953b-ef24d9f5e008
# ╠═bc5e7503-db93-4380-a3be-68b4d88dc86f
# ╠═e19f14cb-1bf7-47b4-9157-8eb02d88357f
# ╠═748859af-6a69-4da1-bce9-d931a7d33d1d
# ╠═642eeb2f-522a-4777-9502-0b152ebe624b
# ╠═baed98ae-af43-417d-9d2c-fdc349ae8db5
# ╠═c98d005e-a43b-4abb-8724-b6f18129bde8
# ╠═0c4337cf-d351-4a98-b862-4afa9567dc1c
# ╠═549410b4-bd0f-4082-ba2f-eec9a86c9b8f
# ╠═2c5c03bc-4246-4a8a-96aa-252f01f674c5
# ╠═5d5f5309-d5f7-4c5e-8007-a280647df2c1
# ╠═486a521c-3c22-48a8-beef-0be25eba9173
# ╠═7b532267-7b63-4b10-af83-3214ec8582e2
# ╠═e354e44c-579e-4b0c-b7f7-a8103067dfcb
# ╠═df91447f-5f49-4892-932e-606c4549aa99
# ╠═b23dbb7b-bae7-46e6-9fc4-26b3f8d2923f
# ╠═07c1a388-ca39-4310-a51f-28a6b9a1ed07
# ╠═e126c5e6-3798-4dd1-8c49-ad0185021704
# ╠═a483e095-d8e8-457b-8237-7a853d105c27
# ╠═03c715a0-100f-4edb-9c65-ef1e5fd524bb
# ╠═6e91f841-383b-42ea-a384-8181a392594d
# ╠═e92f6513-c5e8-4692-bf74-c6ed882d33be
# ╠═88532b98-d764-4d67-857a-3336c6a77e9a
# ╠═df8f2e5c-730b-4ff0-80c4-db5cd41c6bea
# ╠═5d7e92e6-71b1-49ee-81e2-e04a34446943
# ╠═306e2614-5de2-4469-877d-e22bcc006744
# ╠═1cbe7ab5-02bc-46c0-8675-568f0b77f4cd
# ╠═4d5f8967-8c52-4c3a-bcad-a3aeca012daa
# ╠═d31e3d80-2031-4a4b-b130-a4540b2dc274
# ╠═8953a526-f13a-430f-b837-8ed2ea287d7d
# ╠═dd6856ec-a3ac-434e-be12-b5dbc912e881
# ╠═95e59e4e-dfb9-4154-b84a-4e57377e6ca4
# ╠═42a96446-14e1-40d8-b06c-332ac8b5fb9e
# ╠═ae2e9dcf-17f5-46a7-8262-5d2550c093e4
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
