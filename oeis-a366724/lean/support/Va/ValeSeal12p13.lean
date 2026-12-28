import ValePage12p13
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i0 : (stored12p13.take 14).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i1 : ((stored12p13.drop 14).take 3).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i2 : ((stored12p13.drop 17).take 2).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i3 : ((stored12p13.drop 19).take 2).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i4 : ((stored12p13.drop 21).take 1).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p13i5 : (stored12p13.drop 22).all (genuine 12 13)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12p13 : Valid 12 13 stored12p13 :=
  convert (combine (n:=14) portion12p13i0 (combine (n:=3) portion12p13i1 (combine (n:=2) portion12p13i2 (combine (n:=2) portion12p13i3 (combine (n:=1) portion12p13i4 portion12p13i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12p13
