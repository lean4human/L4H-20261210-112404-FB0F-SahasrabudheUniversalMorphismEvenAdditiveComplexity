-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Words.Complexity.SahasrabudheEvenAdditiveComplexityMorphism

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  unfold wishpool_target_prop at h
  obtain ⟨α, hFinite, hNonempty, w, φ, y, hw, hy, k, hk, hcard⟩ := h
  have hObstruction : D5.S1.Words.Complexity.SahasrabudheEvenAdditiveComplexityMorphism.claim :=
    D5.S1.Words.Complexity.SahasrabudheEvenAdditiveComplexityMorphism.result
  unfold D5.S1.Words.Complexity.SahasrabudheEvenAdditiveComplexityMorphism.claim at hObstruction
  exact (@hObstruction α hFinite hNonempty w φ y hw hy) ⟨k, hk, hcard⟩
