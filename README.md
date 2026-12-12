Hi all! I'm a PhD student in number theory and I'd like to add Fitting ideals to mathlib. This would be my first attempt at a mathlib contribution, so I'm still learning the conventions and any advice on how to split this into PRs is very welcome. I plan to follow Stacks Section 15.8 (tag 07Z6). As far as I can tell there is nothing on this in mathlib yet and no open PR; please tell me if I've missed something.

Planned design (comments very welcome before I write much code):

Matrix.minorsIdeal r A: the ideal of r×r minors of A : Matrix m n R, plus the same notion for a submodule N ≤ (n → R), which only depends on the span of the rows.
Module.fittingIdeal k M: the sup over all surjections π : (Fin n → R) →ₗ M of minorsIdeal (n - k) (ker π). This needs no choice of presentation and gives 0 when M is not finite. The main theorem is then that every surjection computes it (Stacks 07Z8), plus a lemma computing it from a Module.Presentation.
I'd avoid Cauchy–Binet (I_r(CA) ≤ I_r(A) follows from the row-span lemma), since the Cauchy–Binet PRs seem to have stalled.
Then the standard properties: direct sums, base change/localisation, Fit₀ ≤ ann, V(Fit₀) = Supp, Fit₀(R/I) = I, local number of generators, locally free modules (07ZA–07ZD).
Longer term I'm interested in determinants of modules / lattice index ideals (in the sense of Cassels–Fröhlich), which is what I need for my thesis, but that will be a separate project.

Blueprint: https://paucantos.github.io/FittingIdeals/blueprint/ (dependency graph: https://paucantos.github.io/FittingIdeals/blueprint/dep_graph_document.html), repo: https://github.com/PauCantos/FittingIdeals
