import ValePage64p7
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i0 : (stored64p7.take 14).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i1 : ((stored64p7.drop 14).take 3).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i2 : ((stored64p7.drop 17).take 2).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i3 : ((stored64p7.drop 19).take 2).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i4 : ((stored64p7.drop 21).take 1).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p7i5 : (stored64p7.drop 22).all (genuine 64 7)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64p7 : Valid 64 7 stored64p7 :=
  convert (combine (n:=14) portion64p7i0 (combine (n:=3) portion64p7i1 (combine (n:=2) portion64p7i2 (combine (n:=2) portion64p7i3 (combine (n:=1) portion64p7i4 portion64p7i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64p7
