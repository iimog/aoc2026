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


if __name__ == "__main__":
    app.run()
