-- trureturing-ref: 3ce4a1dcbf904044db85d3f5f13d9a0ae92f5871
import Target
import D5.S1.Dynamics.Shadowing.LacunaryShadowingHierarchy

open D5.S1.Dynamics.Shadowing

theorem wishpool_solution : wishpool_target_prop := by
  intro N hN
  obtain ⟨points, _, _, _, upper, lower⟩ := lacunary_shadowing_hierarchy N hN
  let X := lacunarySubshift (N + 2)
  rcases points with ⟨x⟩
  exact ⟨2, X, ⟨x.1, x.2⟩, upper, lower⟩
