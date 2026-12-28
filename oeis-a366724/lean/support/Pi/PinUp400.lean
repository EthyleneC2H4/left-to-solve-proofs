import PinRun
namespace A366724.Pin
set_option maxRecDepth 20000
set_option maxHeartbeats 50000000
theorem v400 : run ⟨400,true⟩ = true := by decide +kernel
theorem v401 : run ⟨401,true⟩ = true := by decide +kernel
theorem v402 : run ⟨402,true⟩ = true := by decide +kernel
theorem v403 : run ⟨403,true⟩ = true := by decide +kernel
theorem v404 : run ⟨404,true⟩ = true := by decide +kernel
theorem v405 : run ⟨405,true⟩ = true := by decide +kernel
theorem v406 : run ⟨406,true⟩ = true := by decide +kernel
theorem v407 : run ⟨407,true⟩ = true := by decide +kernel
theorem v408 : run ⟨408,true⟩ = true := by decide +kernel
theorem v409 : run ⟨409,true⟩ = true := by decide +kernel
theorem v410 : run ⟨410,true⟩ = true := by decide +kernel
theorem v411 : run ⟨411,true⟩ = true := by decide +kernel
theorem v412 : run ⟨412,true⟩ = true := by decide +kernel
theorem v413 : run ⟨413,true⟩ = true := by decide +kernel
theorem v414 : run ⟨414,true⟩ = true := by decide +kernel
theorem v415 : run ⟨415,true⟩ = true := by decide +kernel
theorem v416 : run ⟨416,true⟩ = true := by decide +kernel
theorem v417 : run ⟨417,true⟩ = true := by decide +kernel
theorem v418 : run ⟨418,true⟩ = true := by decide +kernel
theorem v419 : run ⟨419,true⟩ = true := by decide +kernel
theorem batchUp400 : Band true 400 420 :=
  (joinB (joinB (joinB (joinB (unitB v400) (unitB v401)) (joinB (unitB v402) (joinB (unitB v403) (unitB v404)))) (joinB (joinB (unitB v405) (unitB v406)) (joinB (unitB v407) (joinB (unitB v408) (unitB v409))))) (joinB (joinB (joinB (unitB v410) (unitB v411)) (joinB (unitB v412) (joinB (unitB v413) (unitB v414)))) (joinB (joinB (unitB v415) (unitB v416)) (joinB (unitB v417) (joinB (unitB v418) (unitB v419))))))
end A366724.Pin
#print axioms A366724.Pin.batchUp400
