import ValePage12p5
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i0 : (stored12p5.take 14).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i1 : ((stored12p5.drop 14).take 3).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i2 : ((stored12p5.drop 17).take 2).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i3 : ((stored12p5.drop 19).take 2).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i4 : ((stored12p5.drop 21).take 1).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12p5i5 : (stored12p5.drop 22).all (genuine 12 5)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12p5 : Valid 12 5 stored12p5 :=
  convert (combine (n:=14) portion12p5i0 (combine (n:=3) portion12p5i1 (combine (n:=2) portion12p5i2 (combine (n:=2) portion12p5i3 (combine (n:=1) portion12p5i4 portion12p5i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12p5
