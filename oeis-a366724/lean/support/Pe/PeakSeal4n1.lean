import PeakPage4n1
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i0 : (stored4n1.take 14).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i1 : ((stored4n1.drop 14).take 3).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i2 : ((stored4n1.drop 17).take 2).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i3 : ((stored4n1.drop 19).take 2).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i4 : ((stored4n1.drop 21).take 1).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i5 : ((stored4n1.drop 22).take 1).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i6 : ((stored4n1.drop 23).take 1).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i7 : ((stored4n1.drop 24).take 1).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i8 : ((stored4n1.drop 25).take 1).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion4n1i9 : (stored4n1.drop 26).all (genuine 4 (-1))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested4n1 : Valid 4 (-1) stored4n1 :=
  convert (combine (n:=14) portion4n1i0 (combine (n:=3) portion4n1i1 (combine (n:=2) portion4n1i2 (combine (n:=2) portion4n1i3 (combine (n:=1) portion4n1i4 (combine (n:=1) portion4n1i5 (combine (n:=1) portion4n1i6 (combine (n:=1) portion4n1i7 (combine (n:=1) portion4n1i8 portion4n1i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested4n1
