import ValePage768p0
import ValeVerify
namespace A366724.Vale

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i0 : (stored768p0.take 14).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i1 : ((stored768p0.drop 14).take 3).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i2 : ((stored768p0.drop 17).take 2).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i3 : ((stored768p0.drop 19).take 2).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i4 : ((stored768p0.drop 21).take 1).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 45000 in
set_option maxHeartbeats 44000000 in
theorem portion768p0i5 : (stored768p0.drop 22).all (genuine 768 0)=true := by decide +kernel

set_option maxRecDepth 16000 in
theorem tested768p0 : Valid 768 0 stored768p0 :=
  convert (combine (n:=14) portion768p0i0 (combine (n:=3) portion768p0i1 (combine (n:=2) portion768p0i2 (combine (n:=2) portion768p0i3 (combine (n:=1) portion768p0i4 portion768p0i5)))))

end A366724.Vale
#print axioms A366724.Vale.tested768p0
