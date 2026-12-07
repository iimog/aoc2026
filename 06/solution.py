# /// script
# requires-python = ">=3.15"
# dependencies = [
#     "marimo>=0.23.11",
#     "matplotlib>=3.11.2",
#     "networkx>=3.7",
#     "numpy>=2.5.5",
# ]
# ///

import marimo

__generated_with = "0.25.2"
app = marimo.App()


@app.cell
def _():
    with open("input", "r") as file:
        lines = file.readlines()
    return (lines,)


@app.function
def parse_line(line: str):
    line = line.strip()
    source, target = line.split("-")
    targets = target.split(",")
    return source, targets


@app.cell
def _():
    import networkx as nx

    return (nx,)


@app.cell
def _(nx):
    def create_graph(lines):
        G = nx.Graph()
        for line in lines:
            source, targets = parse_line(line)
            for target in targets:
                G.add_edge(source, target)
        return G

    return (create_graph,)


@app.cell
def _(nx):
    def strip_outer_layer(old_graph: nx.Graph):
        new_graph = old_graph.copy()
        for node, deg in dict(old_graph.degree).items():
            if deg < 4:
                new_graph.remove_node(node)
        return new_graph

    return (strip_outer_layer,)


@app.cell
def _(strip_outer_layer):
    def strip_to_center(graph):
        if len(graph.nodes) == 1:
            return graph
        return strip_to_center(strip_outer_layer(graph))

    return (strip_to_center,)


@app.cell
def _(create_graph, lines):
    G = create_graph(lines)
    return (G,)


@app.cell
def _(G, strip_to_center):
    strip_to_center(G).nodes
    return


@app.cell(hide_code=True)
def _(mo):
    mo.md(r"""
    ## Part 2
    """)
    return


@app.cell
def _():
    import matplotlib.pyplot as plt

    return (plt,)


@app.cell
def _(G, nx, plt):
    fig, ax = plt.subplots()
    pos = nx.planar_layout(G)
    nx.draw(G, pos=pos, ax=ax)
    plt.show()
    return


@app.cell
def _(G, nx, plt):
    nx.draw_forceatlas2(G)
    plt.show()
    return


@app.cell(hide_code=True)
def _(mo):
    mo.md(r"""
    Use distances and triangulation instead of full-grid reconstruction
    """)
    return


@app.cell
def _(G, nx):
    nx.shortest_paths.shortest_path_length(G,"1","2")
    return


@app.cell
def _(G, nx):
    dist = nx.shortest_paths.shortest_path_length
    dist(G,"2026","1"), dist(G,"2026","2"), dist(G,"2026","3")
    return (dist,)


@app.cell
def _():
    import numpy as np

    return (np,)


@app.function
def get_all_in_distance(x,y,d):
    points_in_dist = []
    for i in range(-d,d+1):
        points_in_dist.append((x+i, y+d-abs(i)))
        points_in_dist.append((x+i, y-(d-abs(i))))
    return set(points_in_dist)


@app.cell
def _():
    get_all_in_distance(3,3,2)
    return


@app.cell
def _(G, dist):
    def triangulate(node):
        coords = {"1": [47,30], "2": [29,59], "3": [56,35]}
        possible_1 = get_all_in_distance(coords["1"][0], coords["1"][1], dist(G,"1",node))
        possible_2 = get_all_in_distance(coords["2"][0], coords["2"][1], dist(G,"2",node))
        possible_3 = get_all_in_distance(coords["3"][0], coords["3"][1], dist(G,"3",node))
        return possible_1.intersection(possible_2).intersection(possible_3)


    return (triangulate,)


@app.cell
def _(G, dist, np):
    def get_possibilities(node):
        coords = {"1": [47,30], "2": [29,59], "3": [56,35]}
        possible_1 = np.array(list(get_all_in_distance(coords["1"][0], coords["1"][1], dist(G,"1",node))))
        possible_2 = np.array(list(get_all_in_distance(coords["2"][0], coords["2"][1], dist(G,"2",node))))
        possible_3 = np.array(list(get_all_in_distance(coords["3"][0], coords["3"][1], dist(G,"3",node))))
        return possible_1, possible_2, possible_3

    return (get_possibilities,)


@app.cell
def _(get_possibilities):
    p1,p2,p3 = get_possibilities("2026")
    return p1, p2, p3


@app.cell
def _(p1, p2, p3, plt):
    plt.scatter(p1[:,0], p1[:,1])
    plt.scatter(p2[:,0], p2[:,1])
    plt.scatter(p3[:,0], p3[:,1])
    return


@app.cell
def _(triangulate):
    triangulate("2026")
    return


if __name__ == "__main__":
    app.run()
