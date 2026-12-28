import ValePage12n10
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i0 : (stored12n10.take 14).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i1 : ((stored12n10.drop 14).take 3).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i2 : ((stored12n10.drop 17).take 2).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i3 : ((stored12n10.drop 19).take 2).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i4 : ((stored12n10.drop 21).take 1).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n10i5 : (stored12n10.drop 22).all (genuine 12 (-10))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n10 : Valid 12 (-10) stored12n10 :=
  convert (combine (n:=14) portion12n10i0 (combine (n:=3) portion12n10i1 (combine (n:=2) portion12n10i2 (combine (n:=2) portion12n10i3 (combine (n:=1) portion12n10i4 portion12n10i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested12n10
