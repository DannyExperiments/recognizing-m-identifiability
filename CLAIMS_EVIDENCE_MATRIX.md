# Claims and evidence

| Claim | Evidence |
| --- | --- |
| Unrestricted ordinary M-identifiability recognition is NP-complete | [Theorem 1 and reduction](paper/manuscript.pdf) |
| A pivot certificate can use exactly all common parents of its sides | [Lemma 2 and cut argument](paper/manuscript.pdf) |
| Recognition is fixed-parameter tractable in the number of latent factors with O*(3^m) time | [Theorem 3](paper/manuscript.pdf) |
| The small networks, full certification orders and worked graph pass exact checks | [Recorded replay](verification/results/replay.txt) |

**Partial formalization.** For the two surviving endpoint subsets of a fixed matching, the unit-capacity cut inequality forces their retained path centers to be exactly the common parents, including the pivot parent. The sets may have arbitrary finite size. Translating a matching witness into a low-capacity cut uses the network argument. The NP-hardness construction and the recognition algorithm are in the manuscript. [Lean source](formal/closing/Certificate.lean)
