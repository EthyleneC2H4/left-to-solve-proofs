import ValePage256p1
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i0 : (stored256p1.take 14).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i1 : ((stored256p1.drop 14).take 3).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i2 : ((stored256p1.drop 17).take 2).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i3 : ((stored256p1.drop 19).take 2).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i4 : ((stored256p1.drop 21).take 1).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion256p1i5 : (stored256p1.drop 22).all (genuine 256 1)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested256p1 : Valid 256 1 stored256p1 :=
  convert (combine (n:=14) portion256p1i0 (combine (n:=3) portion256p1i1 (combine (n:=2) portion256p1i2 (combine (n:=2) portion256p1i3 (combine (n:=1) portion256p1i4 portion256p1i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested256p1
