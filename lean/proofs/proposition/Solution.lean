-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Divergence.ModelLevelEnsembleEquivalenceConverseRefutation

open D5.S3.Divergence.ModelLevelEnsembleEquivalenceConverseRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [
    wishpool_target_prop, claim,
    EnsembleEquivalenceConverse.modelDiv, EnsembleEquivalenceConverse.measureDiv,
    EnsembleEquivalenceConverse.IsMatched, EnsembleEquivalenceConverse.nmlMic,
    EnsembleEquivalenceConverse.nmlCan, EnsembleEquivalenceConverse.lMic,
    EnsembleEquivalenceConverse.lCan, EnsembleEquivalenceConverse.pMic,
    EnsembleEquivalenceConverse.omega, EnsembleEquivalenceConverse.pCan,
    EnsembleEquivalenceConverse.klDivergence,
    modelDiv, measureDiv, IsMatched, nmlMic, nmlCan, lMic, lCan, pMic, omega,
    D5.S3.Divergence.ClassicalDPI.klDivergence
  ] using D5.S3.Divergence.ModelLevelEnsembleEquivalenceConverseRefutation.result
