import PinFlat99
import PinFlat149
import PinFlat199
import PinFlat249
import PinFlat299
import PinFlat349
import PinFlat399
import PinFlat449
import PinFlat499
import PinFlat549

namespace A366724.Pin
theorem batchFlatFull : Band false 99 599 :=
  (joinB (joinB (joinB batchFlat99 batchFlat149) (joinB batchFlat199 (joinB batchFlat249 batchFlat299))) (joinB (joinB batchFlat349 batchFlat399) (joinB batchFlat449 (joinB batchFlat499 batchFlat549))))
end A366724.Pin
#print axioms A366724.Pin.batchFlatFull
