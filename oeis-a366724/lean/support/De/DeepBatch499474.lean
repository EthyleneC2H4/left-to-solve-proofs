import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499474 : cover rest 500000 499474 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499666 : cover rest 500000 499666 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got499858 : cover rest 500000 499858 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got500050 : cover rest 500000 500050 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got500242 : cover rest 500000 500242 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got500434 : cover rest 500000 500434 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got500626 : cover rest 500000 500626 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got500818 : cover rest 500000 500818 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501010 : cover rest 500000 501010 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501202 : cover rest 500000 501202 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501394 : cover rest 500000 501394 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501586 : cover rest 500000 501586 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501778 : cover rest 500000 501778 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got501970 : cover rest 500000 501970 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got502162 : cover rest 500000 502162 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got502354 : cover rest 500000 502354 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got502546 : cover rest 500000 502546 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got502738 : cover rest 500000 502738 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got502930 : cover rest 500000 502930 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got503122 : cover rest 500000 503122 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got503314 : cover rest 500000 503314 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got503506 : cover rest 500000 503506 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got503698 : cover rest 500000 503698 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got503890 : cover rest 500000 503890 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got504082 : cover rest 500000 504082 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got504274 : cover rest 500000 504274 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got504466 : cover rest 500000 504466 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got504658 : cover rest 500000 504658 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got504850 : cover rest 500000 504850 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505042 : cover rest 500000 505042 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505234 : cover rest 500000 505234 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505426 : cover rest 500000 505426 192=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505618 : cover rest 500000 505618 56=true := by decide +kernel

theorem chunk499474 : Safe 499474 6200 :=
  (union (l:=499474) (n:=3072) (j:=502546) (t:=3128) (union (l:=499474) (n:=1536) (j:=501010) (t:=1536) (union (l:=499474) (n:=768) (j:=500242) (t:=768) (union (l:=499474) (n:=384) (j:=499858) (t:=384) (union (l:=499474) (n:=192) (j:=499666) (t:=192) (window (cap:=500000) (l:=499474) (n:=192) clean got499474)
    (window (cap:=500000) (l:=499666) (n:=192) clean got499666) (by decide))
    (union (l:=499858) (n:=192) (j:=500050) (t:=192) (window (cap:=500000) (l:=499858) (n:=192) clean got499858)
    (window (cap:=500000) (l:=500050) (n:=192) clean got500050) (by decide)) (by decide))
    (union (l:=500242) (n:=384) (j:=500626) (t:=384) (union (l:=500242) (n:=192) (j:=500434) (t:=192) (window (cap:=500000) (l:=500242) (n:=192) clean got500242)
    (window (cap:=500000) (l:=500434) (n:=192) clean got500434) (by decide))
    (union (l:=500626) (n:=192) (j:=500818) (t:=192) (window (cap:=500000) (l:=500626) (n:=192) clean got500626)
    (window (cap:=500000) (l:=500818) (n:=192) clean got500818) (by decide)) (by decide)) (by decide))
    (union (l:=501010) (n:=768) (j:=501778) (t:=768) (union (l:=501010) (n:=384) (j:=501394) (t:=384) (union (l:=501010) (n:=192) (j:=501202) (t:=192) (window (cap:=500000) (l:=501010) (n:=192) clean got501010)
    (window (cap:=500000) (l:=501202) (n:=192) clean got501202) (by decide))
    (union (l:=501394) (n:=192) (j:=501586) (t:=192) (window (cap:=500000) (l:=501394) (n:=192) clean got501394)
    (window (cap:=500000) (l:=501586) (n:=192) clean got501586) (by decide)) (by decide))
    (union (l:=501778) (n:=384) (j:=502162) (t:=384) (union (l:=501778) (n:=192) (j:=501970) (t:=192) (window (cap:=500000) (l:=501778) (n:=192) clean got501778)
    (window (cap:=500000) (l:=501970) (n:=192) clean got501970) (by decide))
    (union (l:=502162) (n:=192) (j:=502354) (t:=192) (window (cap:=500000) (l:=502162) (n:=192) clean got502162)
    (window (cap:=500000) (l:=502354) (n:=192) clean got502354) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=502546) (n:=1536) (j:=504082) (t:=1592) (union (l:=502546) (n:=768) (j:=503314) (t:=768) (union (l:=502546) (n:=384) (j:=502930) (t:=384) (union (l:=502546) (n:=192) (j:=502738) (t:=192) (window (cap:=500000) (l:=502546) (n:=192) clean got502546)
    (window (cap:=500000) (l:=502738) (n:=192) clean got502738) (by decide))
    (union (l:=502930) (n:=192) (j:=503122) (t:=192) (window (cap:=500000) (l:=502930) (n:=192) clean got502930)
    (window (cap:=500000) (l:=503122) (n:=192) clean got503122) (by decide)) (by decide))
    (union (l:=503314) (n:=384) (j:=503698) (t:=384) (union (l:=503314) (n:=192) (j:=503506) (t:=192) (window (cap:=500000) (l:=503314) (n:=192) clean got503314)
    (window (cap:=500000) (l:=503506) (n:=192) clean got503506) (by decide))
    (union (l:=503698) (n:=192) (j:=503890) (t:=192) (window (cap:=500000) (l:=503698) (n:=192) clean got503698)
    (window (cap:=500000) (l:=503890) (n:=192) clean got503890) (by decide)) (by decide)) (by decide))
    (union (l:=504082) (n:=768) (j:=504850) (t:=824) (union (l:=504082) (n:=384) (j:=504466) (t:=384) (union (l:=504082) (n:=192) (j:=504274) (t:=192) (window (cap:=500000) (l:=504082) (n:=192) clean got504082)
    (window (cap:=500000) (l:=504274) (n:=192) clean got504274) (by decide))
    (union (l:=504466) (n:=192) (j:=504658) (t:=192) (window (cap:=500000) (l:=504466) (n:=192) clean got504466)
    (window (cap:=500000) (l:=504658) (n:=192) clean got504658) (by decide)) (by decide))
    (union (l:=504850) (n:=384) (j:=505234) (t:=440) (union (l:=504850) (n:=192) (j:=505042) (t:=192) (window (cap:=500000) (l:=504850) (n:=192) clean got504850)
    (window (cap:=500000) (l:=505042) (n:=192) clean got505042) (by decide))
    (union (l:=505234) (n:=192) (j:=505426) (t:=248) (window (cap:=500000) (l:=505234) (n:=192) clean got505234)
    (union (l:=505426) (n:=192) (j:=505618) (t:=56) (window (cap:=500000) (l:=505426) (n:=192) clean got505426)
    (window (cap:=500000) (l:=505618) (n:=56) clean got505618) (by decide)) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk499474
