import PeakPage4p3
namespace A366724.Peak

def hitsPeakRun4p3m0 : Ark.Hits := [
  (3879904,-3923,12),(3872052,-3919,12),(3864208,-3915,12),(3856372,-3911,12),(3848544,-3907,12),
  (3840724,-3903,12),(3832912,-3899,12),(3825108,-3895,12),(3817312,-3891,12),(3809524,-3887,12),
  (3801744,-3883,12),(3793972,-3879,12),(3786208,-3875,12),(3778452,-3871,12),(3770704,-3867,12),
  (3762964,-3863,12),(3755232,-3859,12),(3747508,-3855,12),(3739792,-3851,12),(3732084,-3847,12),
  (3724384,-3843,12),(3716692,-3839,12),(3709008,-3835,12),(3701332,-3831,12),(3693664,-3827,12),
  (3686004,-3823,12),(3678352,-3819,12),(3670708,-3815,12),(3663072,-3811,12),(3655444,-3807,12),
  (3647824,-3803,12),(3640212,-3799,12),(1464744,-3798,12),(3632608,-3795,12),(3625012,-3791,12),
  (3617424,-3787,12),(3609844,-3783,12),(3602272,-3779,12),(3594708,-3775,12),(3587152,-3771,12),
  (3579604,-3767,12),(3572064,-3763,12),(3564532,-3759,12),(3557008,-3755,12),(3549492,-3751,12),
  (3541984,-3747,12),(3534484,-3743,12),(3526992,-3739,12),(3519508,-3735,12),(3512032,-3731,12),
  (3504564,-3727,12),(3497104,-3723,12),(3489652,-3719,12),(3482208,-3715,12),(3474772,-3711,12),
  (3467344,-3707,12),(3459924,-3703,12),(3452512,-3699,12),(3445108,-3695,12),(3437712,-3691,12),
  (3430324,-3687,12),(3422944,-3683,12),(3415572,-3679,12),(3408208,-3675,12),(3400852,-3671,12),
  (3393504,-3667,12),(3386164,-3663,12),(3378832,-3659,12),(3371508,-3655,12),(3364192,-3651,12),
  (3356884,-3647,12),(3349584,-3643,12),(3342292,-3639,12),(3335008,-3635,12),(3327732,-3631,12),
  (3320464,-3627,12),(3313204,-3623,12),(3305952,-3619,12),(3298708,-3615,12),(3291472,-3611,12),
  (3284244,-3607,12),(3277024,-3603,12),(3269812,-3599,12),(3262608,-3595,12),(3255412,-3591,12),
  (3248224,-3587,12),(3241044,-3583,12),(3233872,-3579,12),(3226708,-3575,12),(3219552,-3571,12),
  (2929560,-3569,12),(3212404,-3567,12),(3205264,-3563,12),(3198132,-3559,12),(3191008,-3555,12),
  (3183892,-3551,12),(3176784,-3547,12),(3169684,-3543,12),(3162592,-3539,12),(3155508,-3535,12),
  (3148432,-3531,12),(3141364,-3527,12),(3134304,-3523,12),(3127252,-3519,12),(3120208,-3515,12),
  (3113172,-3511,12),(3106144,-3507,12),(-131752,-3505,12),(3099124,-3503,12),(3092112,-3499,12),
  (3085108,-3495,12),(3078112,-3491,12),(3071124,-3487,12),(3064144,-3483,12),(3057172,-3479,12),
  (3050208,-3475,12),(3043252,-3471,12),(3036304,-3467,12),(3029364,-3463,12),(3022432,-3459,12),
  (3015508,-3455,12),(3008592,-3451,12),(3001684,-3447,12),(2994784,-3443,12),(2987892,-3439,12),
  (2981008,-3435,12),(2974132,-3431,12),(2967264,-3427,12),(2960404,-3423,12),(2953552,-3419,12),
  (2946708,-3415,12),(2939872,-3411,12),(2933044,-3407,12),(2926224,-3403,12),(2919412,-3399,12),
  (2912608,-3395,12),(2905812,-3391,12),(2899024,-3387,12),(2892244,-3383,12),(2885472,-3379,12),
  (2878708,-3375,12),(2871952,-3371,12),(2865204,-3367,12),(2858464,-3363,12),(2851732,-3359,12),
  (2845008,-3355,12),(2838292,-3351,12),(2831584,-3347,12),(2824884,-3343,12),(2818192,-3339,12),
  (2811508,-3335,12),(2804832,-3331,12),(2798164,-3327,12),(2791504,-3323,12),(2784852,-3319,12),
  (2778208,-3315,12),(2771572,-3311,12),(2764944,-3307,12),(2758324,-3303,12),(2751712,-3299,12),
  (2745108,-3295,12),(2738512,-3291,12),(2731924,-3287,12),(2725344,-3283,12),(2718772,-3279,12),
  (2712208,-3275,12),(2705652,-3271,12),(7024088,-3268,12),(2699104,-3267,12),(2692564,-3263,12),
  (2686032,-3259,12),(2679508,-3255,12),(2672992,-3251,12),(2666484,-3247,12),(2659984,-3243,12),
  (2653492,-3239,12),(2647008,-3235,12)
  ]

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j0 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-7232) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j1 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-5632) 1600=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j2 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-4032) 139=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j3 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3893) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j4 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3863) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j5 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3833) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j6 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3803) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j7 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3773) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j8 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3743) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j9 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3713) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j10 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3683) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j11 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3653) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j12 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3623) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j13 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3593) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j14 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3563) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j15 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3533) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j16 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3503) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j17 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3473) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j18 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3443) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j19 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3413) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j20 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3383) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j21 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3353) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j22 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3323) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j23 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3293) 30=true := by decide +kernel

set_option maxHeartbeats 42000000 in
set_option maxRecDepth 65000 in
theorem checkedPeakRun4p3m0j24 : Ark.batch (row 11571000 4 12 hitsPeakRun4p3m0 stored4p3) (-3263) 30=true := by decide +kernel

end A366724.Peak
#print axioms A366724.Peak.checkedPeakRun4p3m0j0
#print axioms A366724.Peak.checkedPeakRun4p3m0j1
#print axioms A366724.Peak.checkedPeakRun4p3m0j2
#print axioms A366724.Peak.checkedPeakRun4p3m0j3
#print axioms A366724.Peak.checkedPeakRun4p3m0j4
#print axioms A366724.Peak.checkedPeakRun4p3m0j5
#print axioms A366724.Peak.checkedPeakRun4p3m0j6
#print axioms A366724.Peak.checkedPeakRun4p3m0j7
#print axioms A366724.Peak.checkedPeakRun4p3m0j8
#print axioms A366724.Peak.checkedPeakRun4p3m0j9
#print axioms A366724.Peak.checkedPeakRun4p3m0j10
#print axioms A366724.Peak.checkedPeakRun4p3m0j11
#print axioms A366724.Peak.checkedPeakRun4p3m0j12
#print axioms A366724.Peak.checkedPeakRun4p3m0j13
#print axioms A366724.Peak.checkedPeakRun4p3m0j14
#print axioms A366724.Peak.checkedPeakRun4p3m0j15
#print axioms A366724.Peak.checkedPeakRun4p3m0j16
#print axioms A366724.Peak.checkedPeakRun4p3m0j17
#print axioms A366724.Peak.checkedPeakRun4p3m0j18
#print axioms A366724.Peak.checkedPeakRun4p3m0j19
#print axioms A366724.Peak.checkedPeakRun4p3m0j20
#print axioms A366724.Peak.checkedPeakRun4p3m0j21
#print axioms A366724.Peak.checkedPeakRun4p3m0j22
#print axioms A366724.Peak.checkedPeakRun4p3m0j23
#print axioms A366724.Peak.checkedPeakRun4p3m0j24
