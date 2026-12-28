import PeakPage3n3
import PeakVerify
namespace A366724.Peak

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i0 : (stored3n3.take 14).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i1 : ((stored3n3.drop 14).take 3).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i2 : ((stored3n3.drop 17).take 2).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i3 : ((stored3n3.drop 19).take 2).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i4 : ((stored3n3.drop 21).take 1).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i5 : ((stored3n3.drop 22).take 1).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i6 : ((stored3n3.drop 23).take 1).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i7 : ((stored3n3.drop 24).take 1).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i8 : ((stored3n3.drop 25).take 1).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion3n3i9 : (stored3n3.drop 26).all (genuine 3 (-3))=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested3n3 : Valid 3 (-3) stored3n3 :=
  convert (combine (n:=14) portion3n3i0 (combine (n:=3) portion3n3i1 (combine (n:=2) portion3n3i2 (combine (n:=2) portion3n3i3 (combine (n:=1) portion3n3i4 (combine (n:=1) portion3n3i5 (combine (n:=1) portion3n3i6 (combine (n:=1) portion3n3i7 (combine (n:=1) portion3n3i8 portion3n3i9)))))))))

end A366724.Peak
#print axioms A366724.Peak.tested3n3
