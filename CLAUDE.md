# Rogue Factory

A first-person roguelike factory builder in Godot 4.8 (GDScript). Setup and commands are in [README.md](README.md).

## The design document comes first

[docs/DESIGN.md](docs/DESIGN.md) is the source of truth for what this game is. For every task that touches the game:

1. **Read it before you start**, and list the requirement IDs your task touches (such as `FAC-04`).
2. **Don't contradict it.** Requirements marked **D** were decided by Thijn. If your task conflicts with one, ask Thijn first.
   Check "Tried and rejected" before you suggest a new idea.
3. **Don't fill gaps silently.** If your task depends on something under "Still open", propose an answer and ask.
4. **Stay within the current milestone.** Don't build features from later ones.
5. **Verify against it before you say you're done**, following "Checking your work" in the document. Put the table of
   IDs, results and evidence in the pull request.

Only change the design itself when Thijn asks for it or agrees to it.
