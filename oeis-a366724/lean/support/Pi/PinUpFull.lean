import PinUp82
import PinUp132
import PinUp182
import PinUp232
import PinUp282
import PinUp307
import PinUp332
import PinUp357
import PinUp382
import PinUp400
import PinUp420
import PinUp440
import PinUp460
import PinUp480
import PinUp500
import PinUp520
import PinUp540
import PinUp560
import PinUp580

namespace A366724.Pin
theorem batchUpFull : Band true 82 596 :=
  (joinB (joinB (joinB (joinB batchUp82 batchUp132) (joinB batchUp182 batchUp232)) (joinB (joinB batchUp282 batchUp307) (joinB batchUp332 (joinB batchUp357 batchUp382)))) (joinB (joinB (joinB batchUp400 batchUp420) (joinB batchUp440 (joinB batchUp460 batchUp480))) (joinB (joinB batchUp500 batchUp520) (joinB batchUp540 (joinB batchUp560 batchUp580)))))
end A366724.Pin
#print axioms A366724.Pin.batchUpFull
