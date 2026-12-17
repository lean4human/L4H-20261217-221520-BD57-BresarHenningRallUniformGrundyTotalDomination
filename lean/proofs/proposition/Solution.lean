-- trureturing-ref: 58ce7c8d7b7a9325eceba70be1754eafbaad9643
import Target
import D5.S3.Combinatorics.Graph.Domination.BresarHenningRallGrundyRefutation

/-
Boštjan Brešar, Michael A. Henning and Douglas F. Rall,
Total Dominating Sequences in Graphs, arXiv:1601.07525v1 (27 January 2016),
§9 Question 1, p. 18. The sequence definitions are on p. 2.
https://arxiv.org/abs/1601.07525v1

The Omega Institute's trureturing supplies the theorem at lines 532–536.
https://github.com/the-omega-institute/trureturing/blob/58ce7c8d7b7a9325eceba70be1754eafbaad9643/D5/S3/Combinatorics/Graph/Domination/BresarHenningRallGrundyRefutation.lean
Apache-2.0. https://github.com/the-omega-institute/trureturing/blob/58ce7c8d7b7a9325eceba70be1754eafbaad9643/LICENSE

BresarNoFourCycle matches C4FreeRepresentatives.NoFourCycle.
BresarPaperLegal, BresarPaperTotal and bresarGrundyTotal match the upstream
PaperLegal, PaperTotal and grundyTotal. Both maxima use Nat.findGreatest with
Fintype.card as the search bound, and both legal predicates require a fresh
open neighbor from the second position onward.
-/

open D5.S3.Combinatorics.Graph.Domination

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  change ¬ BresarHenningRallGrundyRefutation.claim
  exact BresarHenningRallGrundyRefutation.result
