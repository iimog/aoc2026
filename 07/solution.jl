### A Pluto.jl notebook ###
# v1.1.0

using Markdown
using InteractiveUtils

# ╔═╡ edbd8698-f20b-11f1-ad76-81a978f1e2de
lines = readlines("input")

# ╔═╡ 1235a17a-7b82-427d-b332-7888857f842b
begin
	function line2instruction(line)
		(target, instruction) = split(line, " is ")
		coords = (0,0)
		if occursin("at", instruction)
			coords = () -> parse.(Int, split(split(instruction, " ")[2], ","))
		elseif occursin("from", instruction)
			(offset, from) = split(instruction," from ")
			offset = parse.(Int, split(offset,","))
			coords = () -> get_coords(from) .+ offset
		else
			(_,a,_,b) = split(instruction, " ")
			coords = () -> (get_coords(a) .+ get_coords(b)) .÷ 2
		end
		return (target, coords)
	end
	instructions = Dict([line2instruction(l) for l in lines])
	get_coords(key) = instructions[key]()
end

# ╔═╡ 11a830b5-a56f-434f-acf4-213ea0211471
join(get_coords("SHOVEL"),",")

# ╔═╡ 6eb0cc82-fdaf-4403-bb5f-68fabd5536c4


# ╔═╡ d79763b5-1235-40d7-a42b-1b66ba33f57f


# ╔═╡ 98f22309-a660-40bf-a75c-e1d04f8ab0c6


# ╔═╡ 6a9dead0-6de1-4ea8-a911-0201dc68ab36


# ╔═╡ f2bbaa81-f056-457f-a809-7670ecceee34


# ╔═╡ 8b8fe39d-83c4-4417-be4d-c81fedeecff1


# ╔═╡ 73b7ed20-17c2-4783-b06f-c1c7652a5434


# ╔═╡ 9e9693a0-ca4f-4b20-a850-9e24a6f77620


# ╔═╡ fb219e1f-7303-4830-b53c-42a52db36495


# ╔═╡ 917215df-138c-49b1-be83-fd24bf6c2619
line2instruction("MKQSCM is at 193,21")[2]()

# ╔═╡ 67a81f23-f00f-42b7-a9cb-c22fc6bfb078
5 ÷ 2

# ╔═╡ fdf79cbc-95ba-46be-a352-aa15d8e1bf4d


# ╔═╡ 59fabf4e-c084-47f1-a3f3-81c0997bac34


# ╔═╡ 9ae705f0-5c35-4273-b8ec-f5c26ef87e8b


# ╔═╡ e0ec5f49-a3b2-47c3-9899-200392418809


# ╔═╡ 3752c52c-bf47-4ca9-b737-e9c898a2fdd3


# ╔═╡ 686eef11-687a-4bf9-8fee-c7f1ee0bf012


# ╔═╡ 1d58959c-20f6-4b3e-ba2a-254573fa3c02


# ╔═╡ a1571200-8787-418c-a57a-31bbcfd96b69


# ╔═╡ 1d25df34-239d-4fb7-b2fe-e941a81f809a


# ╔═╡ 448c8ba2-a98f-4de6-84a0-9d80a0ac7cc9


# ╔═╡ fd4dfd12-f277-48c5-8a4e-966d779dd587
"at" in "at 15693,19083"

# ╔═╡ 9423d329-0fe5-4622-90ff-a2a323583cf5


# ╔═╡ 5fb4d46a-0821-4f93-93e1-be730166588f


# ╔═╡ 18d33184-2be6-444f-a0d8-5200c1f29070


# ╔═╡ 6eb43dee-9178-4fa5-97ab-c26f681fba49


# ╔═╡ bf250f5e-ce25-48a3-afeb-f96dabe66fc5


# ╔═╡ 0b190a96-4b78-4c03-a697-30a77477c753


# ╔═╡ 4963f2b9-0f1b-4a0b-b578-c60dafa78d0b


# ╔═╡ 00000000-0000-0000-0000-000000000001
PLUTO_PROJECT_TOML_CONTENTS = """
[deps]
"""

# ╔═╡ 00000000-0000-0000-0000-000000000002
PLUTO_MANIFEST_TOML_CONTENTS = """
# This file is machine-generated - editing it directly is not advised

julia_version = "1.13.4"
manifest_format = "2.1"
project_hash = "71853c6197a6a7f222db0f1978c7cb232b87c5ee"

[deps]
"""

# ╔═╡ Cell order:
# ╠═edbd8698-f20b-11f1-ad76-81a978f1e2de
# ╠═1235a17a-7b82-427d-b332-7888857f842b
# ╠═11a830b5-a56f-434f-acf4-213ea0211471
# ╠═6eb0cc82-fdaf-4403-bb5f-68fabd5536c4
# ╠═d79763b5-1235-40d7-a42b-1b66ba33f57f
# ╠═98f22309-a660-40bf-a75c-e1d04f8ab0c6
# ╠═6a9dead0-6de1-4ea8-a911-0201dc68ab36
# ╠═f2bbaa81-f056-457f-a809-7670ecceee34
# ╠═8b8fe39d-83c4-4417-be4d-c81fedeecff1
# ╠═73b7ed20-17c2-4783-b06f-c1c7652a5434
# ╠═9e9693a0-ca4f-4b20-a850-9e24a6f77620
# ╠═fb219e1f-7303-4830-b53c-42a52db36495
# ╠═917215df-138c-49b1-be83-fd24bf6c2619
# ╠═67a81f23-f00f-42b7-a9cb-c22fc6bfb078
# ╠═fdf79cbc-95ba-46be-a352-aa15d8e1bf4d
# ╠═59fabf4e-c084-47f1-a3f3-81c0997bac34
# ╠═9ae705f0-5c35-4273-b8ec-f5c26ef87e8b
# ╠═e0ec5f49-a3b2-47c3-9899-200392418809
# ╠═3752c52c-bf47-4ca9-b737-e9c898a2fdd3
# ╠═686eef11-687a-4bf9-8fee-c7f1ee0bf012
# ╠═1d58959c-20f6-4b3e-ba2a-254573fa3c02
# ╠═a1571200-8787-418c-a57a-31bbcfd96b69
# ╠═1d25df34-239d-4fb7-b2fe-e941a81f809a
# ╠═448c8ba2-a98f-4de6-84a0-9d80a0ac7cc9
# ╠═fd4dfd12-f277-48c5-8a4e-966d779dd587
# ╠═9423d329-0fe5-4622-90ff-a2a323583cf5
# ╠═5fb4d46a-0821-4f93-93e1-be730166588f
# ╠═18d33184-2be6-444f-a0d8-5200c1f29070
# ╠═6eb43dee-9178-4fa5-97ab-c26f681fba49
# ╠═bf250f5e-ce25-48a3-afeb-f96dabe66fc5
# ╠═0b190a96-4b78-4c03-a697-30a77477c753
# ╠═4963f2b9-0f1b-4a0b-b578-c60dafa78d0b
# ╟─00000000-0000-0000-0000-000000000001
# ╟─00000000-0000-0000-0000-000000000002
