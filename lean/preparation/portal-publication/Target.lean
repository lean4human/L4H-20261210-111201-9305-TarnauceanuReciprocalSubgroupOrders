import Mathlib

/-- The sum of the reciprocals of all subgroup orders. -/
noncomputable def tarnauceanuReciprocalSubgroupOrderSum (G : Type) [Group G] : ℝ :=
  ∑ᶠ H : Subgroup G, (1 : ℝ) / (Nat.card H : ℝ)

/-- Tărnăuceanu's Conjecture 3.1 (2024). -/
def wishpool_target_prop : Prop :=
  ¬ ∃ c : ℝ, 1 < c ∧
    ∀ (G : Type) [Group G] [Finite G], ¬ IsCyclic G →
      c < tarnauceanuReciprocalSubgroupOrderSum G
