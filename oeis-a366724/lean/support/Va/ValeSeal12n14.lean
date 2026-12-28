import ValePage12n14
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i0 : (stored12n14.take 14).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i1 : ((stored12n14.drop 14).take 3).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i2 : ((stored12n14.drop 17).take 2).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i3 : ((stored12n14.drop 19).take 2).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i4 : ((stored12n14.drop 21).take 1).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n14i5 : (stored12n14.drop 22).all (genuine 12 (-14))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n14 : Valid 12 (-14) stored12n14 :=
  convert (combine (n:=14) portion12n14i0 (combine (n:=3) portion12n14i1 (combine (n:=2) portion12n14i2 (combine (n:=2) portion12n14i3 (combine (n:=1) portion12n14i4 portion12n14i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12n14
