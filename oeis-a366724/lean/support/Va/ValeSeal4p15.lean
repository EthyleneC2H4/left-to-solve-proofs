import ValePage4p15
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i0 : (stored4p15.take 14).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i1 : ((stored4p15.drop 14).take 3).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i2 : ((stored4p15.drop 17).take 2).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i3 : ((stored4p15.drop 19).take 2).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i4 : ((stored4p15.drop 21).take 1).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4p15i5 : (stored4p15.drop 22).all (genuine 4 15)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4p15 : Valid 4 15 stored4p15 :=
  convert (combine (n:=14) portion4p15i0 (combine (n:=3) portion4p15i1 (combine (n:=2) portion4p15i2 (combine (n:=2) portion4p15i3 (combine (n:=1) portion4p15i4 portion4p15i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested4p15
