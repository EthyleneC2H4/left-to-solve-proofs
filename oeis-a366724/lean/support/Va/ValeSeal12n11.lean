import ValePage12n11
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i0 : (stored12n11.take 14).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i1 : ((stored12n11.drop 14).take 3).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i2 : ((stored12n11.drop 17).take 2).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i3 : ((stored12n11.drop 19).take 2).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i4 : ((stored12n11.drop 21).take 1).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n11i5 : (stored12n11.drop 22).all (genuine 12 (-11))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n11 : Valid 12 (-11) stored12n11 :=
  convert (combine (n:=14) portion12n11i0 (combine (n:=3) portion12n11i1 (combine (n:=2) portion12n11i2 (combine (n:=2) portion12n11i3 (combine (n:=1) portion12n11i4 portion12n11i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12n11
