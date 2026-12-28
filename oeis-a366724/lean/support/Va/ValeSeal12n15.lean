import ValePage12n15
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i0 : (stored12n15.take 14).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i1 : ((stored12n15.drop 14).take 3).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i2 : ((stored12n15.drop 17).take 2).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i3 : ((stored12n15.drop 19).take 2).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i4 : ((stored12n15.drop 21).take 1).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n15i5 : (stored12n15.drop 22).all (genuine 12 (-15))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n15 : Valid 12 (-15) stored12n15 :=
  convert (combine (n:=14) portion12n15i0 (combine (n:=3) portion12n15i1 (combine (n:=2) portion12n15i2 (combine (n:=2) portion12n15i3 (combine (n:=1) portion12n15i4 portion12n15i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12n15
