import ValePage12n6
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i0 : (stored12n6.take 14).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i1 : ((stored12n6.drop 14).take 3).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i2 : ((stored12n6.drop 17).take 2).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i3 : ((stored12n6.drop 19).take 2).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i4 : ((stored12n6.drop 21).take 1).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n6i5 : (stored12n6.drop 22).all (genuine 12 (-6))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n6 : Valid 12 (-6) stored12n6 :=
  convert (combine (n:=14) portion12n6i0 (combine (n:=3) portion12n6i1 (combine (n:=2) portion12n6i2 (combine (n:=2) portion12n6i3 (combine (n:=1) portion12n6i4 portion12n6i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12n6
