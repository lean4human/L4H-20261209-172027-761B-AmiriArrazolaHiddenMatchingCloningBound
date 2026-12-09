-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.AmiriArrazolaHiddenMatchingCloningBound

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn he Ψ hTrace
  let channel : D5.S3.Quantum.Foundation.FiniteStateChannel.QuantumChannel
      (Fin n) (Fin n × Fin n) := ⟨Ψ, hTrace⟩
  exact D5.S3.Quantum.QuantumChannels.AmiriArrazolaHiddenMatchingCloningBound.result n hn he channel
