import ValePage64p6
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i0 : (stored64p6.take 14).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i1 : ((stored64p6.drop 14).take 3).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i2 : ((stored64p6.drop 17).take 2).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i3 : ((stored64p6.drop 19).take 2).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i4 : ((stored64p6.drop 21).take 1).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion64p6i5 : (stored64p6.drop 22).all (genuine 64 6)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested64p6 : Valid 64 6 stored64p6 :=
  convert (combine (n:=14) portion64p6i0 (combine (n:=3) portion64p6i1 (combine (n:=2) portion64p6i2 (combine (n:=2) portion64p6i3 (combine (n:=1) portion64p6i4 portion64p6i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested64p6
