import Mathlib

private def IsEdgeCliquePartition {V : Type} (G : SimpleGraph V)
    (parts : Finset (Finset V)) : Prop :=
  (∀ C ∈ parts, 2 ≤ C.card ∧ G.IsClique (C : Set V)) ∧
    ∀ u v : V, G.Adj u v →
      ∃! C : Finset V, C ∈ parts ∧ u ∈ C ∧ v ∈ C

private def joinedCliques (h s : ℕ) : SimpleGraph (Fin 2 × Fin h × Fin s) :=
  SimpleGraph.fromRel fun u v => u.1 ≠ v.1 ∨ u.2.1 = v.2.1

def wishpool_target_prop : Prop :=
  ∀ h s : ℕ, 0 < h → 0 < s → s % 2 = 0 → s - 1 ≤ h →
    let G := joinedCliques h s
    let m := (h * s)^2 - (3 * h * s * (s - 1)) / 2
    (∃ P : Finset (Finset (Fin 2 × Fin h × Fin s)),
      IsEdgeCliquePartition G P ∧ P.card = m) ∧
      ∀ P : Finset (Finset (Fin 2 × Fin h × Fin s)), IsEdgeCliquePartition G P → m ≤ P.card
