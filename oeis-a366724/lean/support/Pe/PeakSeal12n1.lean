import PeakPage12n1
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i0 : (stored12n1.take 14).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i1 : ((stored12n1.drop 14).take 3).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i2 : ((stored12n1.drop 17).take 2).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i3 : ((stored12n1.drop 19).take 2).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i4 : ((stored12n1.drop 21).take 1).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i5 : ((stored12n1.drop 22).take 1).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i6 : ((stored12n1.drop 23).take 1).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i7 : ((stored12n1.drop 24).take 1).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i8 : ((stored12n1.drop 25).take 1).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion12n1i9 : (stored12n1.drop 26).all (genuine 12 (-1))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested12n1 : Valid 12 (-1) stored12n1 :=
  convert (combine (n:=14) portion12n1i0 (combine (n:=3) portion12n1i1 (combine (n:=2) portion12n1i2 (combine (n:=2) portion12n1i3 (combine (n:=1) portion12n1i4 (combine (n:=1) portion12n1i5 (combine (n:=1) portion12n1i6 (combine (n:=1) portion12n1i7 (combine (n:=1) portion12n1i8 portion12n1i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested12n1
