# Checks on the author’s graph census through sixteen vertices

The checks read Filković’s original `Thrackle.instances` arrays. For each listed rotation instance they verify the declared vertex count, exactly one more edge than vertex, simplicity, and the permitted degree profiles. They check that no two distinct vertices have two common neighbors, which excludes a four-cycle in a simple graph. Each rotation lists all incident edge indices exactly once at every branch vertex.

The counts from 5 through 16 vertices are 2, 4, 8, 14, 20, 28, 38, 48, 60, 74, 88, and 104. These sum to 488 rotation instances. On five vertices the two instances are the two rotations of the figure-eight made from two triangles. A pair of vertices in the same triangle has a single common neighbor. A pair of non-hub vertices in different triangles has the hub as its only common neighbor.

Save the author’s pinned `Graphs.lean` as `AuthorGraphs.lean`. Its SHA-256 is `878ecb961a72cb5458f6fb98dd01842070beda549bf1939d37b731f59c66ce51`. Build it as `AuthorGraphs.olean` on the Lean search path before checking `CensusChecks.lean`. [Pinned author source](https://github.com/trivial-si/ctc/blob/80fed7267f0df626ac98b610164c63117e195310/lean/formula/ThrackleFormula/Graphs.lean)

The separate classification step must identify each minimal connected counterexample with a census entry, including its edge and rotation indexing. The exclusion certificates must then be replayed against those entries. [Chain cover](https://github.com/lean4human/L4H-20261217-082230-1775-PlaneThracklesThroughSixteenVertices/issues/4#issuecomment-7835207867) · [Frozen target](https://github.com/lean4human/L4H-20261217-082230-1775-PlaneThracklesThroughSixteenVertices/blob/2116c66c195c63a43f78f84b9714d1daa2b7c3c8/lean/targets/proposition/Target.lean)

Developed in Codex with GPT-6 and shared under CC BY 4.0.

## The dumbbell edge and rotation arrays

For cycle lengths $3\le p\le q$ and bridge length $\ell\ge1$ with
$p+q+\ell\le17$, Lean checks the vertex count, every ordered edge and
both rotations against the pinned `Thrackle.dumbbell` function.

The left cycle starts at vertex zero. The bridge also starts there and
ends at the right hub $p+\ell-1$. From that hub the right cycle visits
the consecutive vertices $p+\ell,\ldots,p+\ell+q-2$ and returns to the
hub. The left rotation starts with the first and last edges of the left
cycle, then the first bridge edge. The right rotation starts with the
last bridge edge, followed by the two possible orders of the first and
last edges of the right cycle. When $p=q=8$ and $\ell=1$, the 16-vertex
array has bridge edge $(0,8)$ at index 8 and closing edge $(15,8)$ at
index 16.

Use the same pinned `AuthorGraphs.olean` as above to check
`DumbbellIndex.lean`. The equality is decided in the Lean kernel for
every triple in range. The remaining steps are to identify the chains
of a minimal drawing with these ordered arrays and combine the
identification with the exclusion certificates. The comparison follows
the approach used for the theta arrays. [Theta comparison](https://github.com/lean4human/L4H-20261217-082230-1775-PlaneThracklesThroughSixteenVertices/issues/4#issuecomment-7877651711)
