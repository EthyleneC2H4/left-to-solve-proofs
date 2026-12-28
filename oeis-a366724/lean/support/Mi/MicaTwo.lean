import MicaOne
namespace A366724.Briar.Mica
set_option maxRecDepth 140000 in
set_option maxHeartbeats 148000000 in
theorem two : far aim=true := by decide +kernel
theorem adequate : times < 2^1291 := by decide +kernel
theorem scale_pos : 0 < S := by decide +kernel
theorem lower_root : F^3 < 2684*F*S^2+57600*S^3 := by decide +kernel
theorem upper_root : 2684*(F+1)*S^2+57600*S^3 < (F+1)^3 := by decide +kernel
theorem place : 60*S < F ∧ F+1 < 61*S := by decide +kernel
end A366724.Briar.Mica
#print axioms A366724.Briar.Mica.two
#print axioms A366724.Briar.Mica.adequate
#print axioms A366724.Briar.Mica.scale_pos
#print axioms A366724.Briar.Mica.lower_root
#print axioms A366724.Briar.Mica.upper_root
#print axioms A366724.Briar.Mica.place
