import ValePage256n5
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i0 : (stored256n5.take 14).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i1 : ((stored256n5.drop 14).take 3).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i2 : ((stored256n5.drop 17).take 2).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i3 : ((stored256n5.drop 19).take 2).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i4 : ((stored256n5.drop 21).take 1).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256n5i5 : (stored256n5.drop 22).all (genuine 256 (-5))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested256n5 : Valid 256 (-5) stored256n5 :=
  convert (combine (n:=14) portion256n5i0 (combine (n:=3) portion256n5i1 (combine (n:=2) portion256n5i2 (combine (n:=2) portion256n5i3 (combine (n:=1) portion256n5i4 portion256n5i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested256n5
