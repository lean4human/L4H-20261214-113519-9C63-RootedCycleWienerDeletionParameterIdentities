import Target

theorem wishpool_solution : wishpool_target_prop := by
  intro t ht
  dsimp only [cycleSize, removedDistance, branchCount, pendantCount]
  have hs : 1 ≤ t ^ 2 := by nlinarith [sq_nonneg (t - 1)]
  have hmul : 0 ≤ t * (t - 1) :=
    mul_nonneg (by omega) (by omega)
  refine ⟨by linarith, by nlinarith, by linarith, by linarith, by linarith, ?_, ?_⟩
  · ring
  · ring
