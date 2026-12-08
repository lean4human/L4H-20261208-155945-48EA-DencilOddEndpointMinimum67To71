-- trureturing-ref: f7dd4bf063b4a6460155178b45e0a74951cffd26
import Target
import D5.S3.Analytic.Polynomial.DencilEndpointFinite67To71

theorem wishpool_solution : wishpool_target_prop := by
  intro n α x hn hα₁ hα₂ hx₁ hx₂
  have hodd : Odd n := by
    rcases hn with rfl | rfl | rfl
    · decide
    · decide
    · decide
  exact D5.S3.Analytic.Polynomial.DencilEndpointMinimum.odd_endpoint_minimum_67_to_71
    n α x hodd (by omega) (by omega) hα₁ hα₂ hx₁ hx₂
