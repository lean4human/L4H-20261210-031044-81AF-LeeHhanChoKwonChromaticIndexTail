import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex

noncomputable def LeeHhanChoKwonTail.chromaticIndex {k α : ℕ} (e : Fin α → Finset (Fin k)) : ℕ :=
  sInf {c | ∃ f : Fin α → Fin c, ∀ i j, i ≠ j → (e i ∩ e j).Nonempty → f i ≠ f j}
open Classical in
noncomputable def LeeHhanChoKwonTail.tailProb (k m α : ℕ) (x : ℝ) : ℝ :=
  (((Fintype.piFinset (Function.const (Fin α) ((Finset.univ : Finset (Fin k)).powersetCard m))).filter fun e => x < LeeHhanChoKwonTail.chromaticIndex e).card : ℝ) /
    ((((Finset.univ : Finset (Fin k)).powersetCard m)).card ^ α : ℕ)

noncomputable def LeeHhanChoKwonTail.eps (c : ℝ) (t : ℕ) : ℝ := (2 : ℝ) ^ (-((t : ℝ) ^ (1 + c)))
noncomputable def LeeHhanChoKwonTail.kParam (c : ℝ) (t : ℕ) : ℕ := ⌈3 * Real.logb 2 ((t : ℝ) ^ 2 / LeeHhanChoKwonTail.eps c t)⌉₊
noncomputable def LeeHhanChoKwonTail.alphaParam (c β : ℝ) (t : ℕ) : ℕ := ⌈β * t * Real.logb 2 (1 / LeeHhanChoKwonTail.eps c t)⌉₊

def wishpool_target_prop : Prop :=
  ∀ c β : ℝ, 0 < c → 1 + c < β → ∃ C : ℝ, ∃ T : ℕ, ∀ t : ℕ, T ≤ t →
    LeeHhanChoKwonTail.tailProb (LeeHhanChoKwonTail.kParam c t) (⌈Real.logb 2 (t : ℝ)⌉₊) (LeeHhanChoKwonTail.alphaParam c β t) (C * t * Real.logb 2 t) < LeeHhanChoKwonTail.eps c t
