# Exact centers extracted from a cut

For the two surviving endpoint subsets of a fixed matching, the unit-capacity cut inequality forces their retained path centers to be exactly the common parents, including the pivot parent. The sets may have arbitrary finite size.

Translating a matching witness into a low-capacity cut uses the network argument. The NP-hardness construction and the recognition algorithm are in the manuscript.

[Lean proof](Certificate.lean) · [Paper](../../paper/manuscript.pdf)

Run `python3 formal/closing/verify.py` from the repository root with the pinned Lean toolchain and mathlib dependencies available. The workflow sets up those versions, compiles the proof, and checks the names and axioms of the public declarations printed by the file.
