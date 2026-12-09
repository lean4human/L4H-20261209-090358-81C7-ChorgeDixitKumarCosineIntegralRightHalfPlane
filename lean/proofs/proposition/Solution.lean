-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Analytic.Fourier.ChorgeCosineRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro extendsToHalfPlane
  apply D5.S3.Analytic.Fourier.ChorgeCosineRefutation.result
  intro k w hw
  have hwRe : 0 < (w : ℂ).re := by
    simpa only [Complex.ofReal_re] using hw
  exact (extendsToHalfPlane k (w : ℂ) hwRe).limUnder_eq
