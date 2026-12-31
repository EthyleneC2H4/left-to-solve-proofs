import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at57001p0 : part 57001 0 = true := by decide +kernel
theorem at57001p1 : part 57001 1 = true := by decide +kernel
theorem at57001p2 : part 57001 2 = true := by decide +kernel
theorem at57001p3 : part 57001 3 = true := by decide +kernel
theorem tested57001 : Done 57001 57002 := one (join at57001p0 at57001p1 at57001p2 at57001p3)
theorem at57002 : batch kept 57002 2 = true := by decide +kernel
theorem tested57002 : Done 57002 57004 := lane at57002
theorem at57004p0 : part 57004 0 = true := by decide +kernel
theorem at57004p1 : part 57004 1 = true := by decide +kernel
theorem at57004p2 : part 57004 2 = true := by decide +kernel
theorem at57004p3 : part 57004 3 = true := by decide +kernel
theorem tested57004 : Done 57004 57005 := one (join at57004p0 at57004p1 at57004p2 at57004p3)
theorem at57005 : batch kept 57005 2 = true := by decide +kernel
theorem tested57005 : Done 57005 57007 := lane at57005
theorem at57007 : batch kept 57007 2 = true := by decide +kernel
theorem tested57007 : Done 57007 57009 := lane at57007
theorem at57009p0 : part 57009 0 = true := by decide +kernel
theorem at57009p1 : part 57009 1 = true := by decide +kernel
theorem at57009p2 : part 57009 2 = true := by decide +kernel
theorem at57009p3 : part 57009 3 = true := by decide +kernel
theorem tested57009 : Done 57009 57010 := one (join at57009p0 at57009p1 at57009p2 at57009p3)
theorem at57010p0 : part 57010 0 = true := by decide +kernel
theorem at57010p1 : part 57010 1 = true := by decide +kernel
theorem at57010p2 : part 57010 2 = true := by decide +kernel
theorem at57010p3 : part 57010 3 = true := by decide +kernel
theorem tested57010 : Done 57010 57011 := one (join at57010p0 at57010p1 at57010p2 at57010p3)
theorem at57011 : job kept 57011 = true := by decide +kernel
theorem tested57011 : Done 57011 57012 := one at57011
theorem at57012 : job kept 57012 = true := by decide +kernel
theorem tested57012 : Done 57012 57013 := one at57012
theorem at57013 : batch kept 57013 2 = true := by decide +kernel
theorem tested57013 : Done 57013 57015 := lane at57013
theorem at57015 : job kept 57015 = true := by decide +kernel
theorem tested57015 : Done 57015 57016 := one at57015
theorem at57016p0 : part 57016 0 = true := by decide +kernel
theorem at57016p1 : part 57016 1 = true := by decide +kernel
theorem at57016p2 : part 57016 2 = true := by decide +kernel
theorem at57016p3 : part 57016 3 = true := by decide +kernel
theorem tested57016 : Done 57016 57017 := one (join at57016p0 at57016p1 at57016p2 at57016p3)
theorem at57017 : batch kept 57017 2 = true := by decide +kernel
theorem tested57017 : Done 57017 57019 := lane at57017
theorem at57019 : job kept 57019 = true := by decide +kernel
theorem tested57019 : Done 57019 57020 := one at57019
theorem at57020 : job kept 57020 = true := by decide +kernel
theorem tested57020 : Done 57020 57021 := one at57020
theorem at57021 : job kept 57021 = true := by decide +kernel
theorem tested57021 : Done 57021 57022 := one at57021
theorem at57022 : batch kept 57022 2 = true := by decide +kernel
theorem tested57022 : Done 57022 57024 := lane at57022
theorem at57024p0 : part 57024 0 = true := by decide +kernel
theorem at57024p1 : part 57024 1 = true := by decide +kernel
theorem at57024p2 : part 57024 2 = true := by decide +kernel
theorem at57024p3 : part 57024 3 = true := by decide +kernel
theorem tested57024 : Done 57024 57025 := one (join at57024p0 at57024p1 at57024p2 at57024p3)
theorem at57025p0 : part 57025 0 = true := by decide +kernel
theorem at57025p1 : part 57025 1 = true := by decide +kernel
theorem at57025p2 : part 57025 2 = true := by decide +kernel
theorem at57025p3 : part 57025 3 = true := by decide +kernel
theorem tested57025 : Done 57025 57026 := one (join at57025p0 at57025p1 at57025p2 at57025p3)
theorem at57026 : batch kept 57026 2 = true := by decide +kernel
theorem tested57026 : Done 57026 57028 := lane at57026
theorem at57028p0 : part 57028 0 = true := by decide +kernel
theorem at57028p1 : part 57028 1 = true := by decide +kernel
theorem at57028p2 : part 57028 2 = true := by decide +kernel
theorem at57028p3 : part 57028 3 = true := by decide +kernel
theorem tested57028 : Done 57028 57029 := one (join at57028p0 at57028p1 at57028p2 at57028p3)
theorem at57029 : job kept 57029 = true := by decide +kernel
theorem tested57029 : Done 57029 57030 := one at57029
theorem at57030 : job kept 57030 = true := by decide +kernel
theorem tested57030 : Done 57030 57031 := one at57030
theorem at57031 : job kept 57031 = true := by decide +kernel
theorem tested57031 : Done 57031 57032 := one at57031
theorem at57032 : job kept 57032 = true := by decide +kernel
theorem tested57032 : Done 57032 57033 := one at57032
theorem at57033 : job kept 57033 = true := by decide +kernel
theorem tested57033 : Done 57033 57034 := one at57033
theorem at57034 : job kept 57034 = true := by decide +kernel
theorem tested57034 : Done 57034 57035 := one at57034
theorem at57035 : job kept 57035 = true := by decide +kernel
theorem tested57035 : Done 57035 57036 := one at57035
theorem at57036 : job kept 57036 = true := by decide +kernel
theorem tested57036 : Done 57036 57037 := one at57036
theorem at57037 : batch kept 57037 2 = true := by decide +kernel
theorem tested57037 : Done 57037 57039 := lane at57037
theorem at57039 : job kept 57039 = true := by decide +kernel
theorem tested57039 : Done 57039 57040 := one at57039
theorem at57040 : job kept 57040 = true := by decide +kernel
theorem tested57040 : Done 57040 57041 := one at57040
theorem at57041 : job kept 57041 = true := by decide +kernel
theorem tested57041 : Done 57041 57042 := one at57041
theorem at57042 : job kept 57042 = true := by decide +kernel
theorem tested57042 : Done 57042 57043 := one at57042
theorem at57043 : job kept 57043 = true := by decide +kernel
theorem tested57043 : Done 57043 57044 := one at57043
theorem at57044 : job kept 57044 = true := by decide +kernel
theorem tested57044 : Done 57044 57045 := one at57044
theorem at57045 : job kept 57045 = true := by decide +kernel
theorem tested57045 : Done 57045 57046 := one at57045
theorem at57046 : job kept 57046 = true := by decide +kernel
theorem tested57046 : Done 57046 57047 := one at57046
theorem at57047 : batch kept 57047 2 = true := by decide +kernel
theorem tested57047 : Done 57047 57049 := lane at57047
theorem at57049p0 : part 57049 0 = true := by decide +kernel
theorem at57049p1 : part 57049 1 = true := by decide +kernel
theorem at57049p2 : part 57049 2 = true := by decide +kernel
theorem at57049p3 : part 57049 3 = true := by decide +kernel
theorem tested57049 : Done 57049 57050 := one (join at57049p0 at57049p1 at57049p2 at57049p3)
theorem at57050 : batch kept 57050 2 = true := by decide +kernel
theorem tested57050 : Done 57050 57052 := lane at57050
theorem at57052p0 : part 57052 0 = true := by decide +kernel
theorem at57052p1 : part 57052 1 = true := by decide +kernel
theorem at57052p2 : part 57052 2 = true := by decide +kernel
theorem at57052p3 : part 57052 3 = true := by decide +kernel
theorem tested57052 : Done 57052 57053 := one (join at57052p0 at57052p1 at57052p2 at57052p3)
theorem at57053 : batch kept 57053 2 = true := by decide +kernel
theorem tested57053 : Done 57053 57055 := lane at57053
theorem at57055 : job kept 57055 = true := by decide +kernel
theorem tested57055 : Done 57055 57056 := one at57055
theorem at57056 : job kept 57056 = true := by decide +kernel
theorem tested57056 : Done 57056 57057 := one at57056
theorem at57057 : job kept 57057 = true := by decide +kernel
theorem tested57057 : Done 57057 57058 := one at57057
theorem at57058 : job kept 57058 = true := by decide +kernel
theorem tested57058 : Done 57058 57059 := one at57058
theorem at57059 : job kept 57059 = true := by decide +kernel
theorem tested57059 : Done 57059 57060 := one at57059
theorem at57060 : job kept 57060 = true := by decide +kernel
theorem tested57060 : Done 57060 57061 := one at57060
theorem at57061 : batch kept 57061 2 = true := by decide +kernel
theorem tested57061 : Done 57061 57063 := lane at57061
theorem at57063 : job kept 57063 = true := by decide +kernel
theorem tested57063 : Done 57063 57064 := one at57063
theorem at57064p0 : part 57064 0 = true := by decide +kernel
theorem at57064p1 : part 57064 1 = true := by decide +kernel
theorem at57064p2 : part 57064 2 = true := by decide +kernel
theorem at57064p3 : part 57064 3 = true := by decide +kernel
theorem tested57064 : Done 57064 57065 := one (join at57064p0 at57064p1 at57064p2 at57064p3)
theorem at57065 : job kept 57065 = true := by decide +kernel
theorem tested57065 : Done 57065 57066 := one at57065
theorem at57066 : job kept 57066 = true := by decide +kernel
theorem tested57066 : Done 57066 57067 := one at57066
theorem at57067 : batch kept 57067 2 = true := by decide +kernel
theorem tested57067 : Done 57067 57069 := lane at57067
theorem at57069 : job kept 57069 = true := by decide +kernel
theorem tested57069 : Done 57069 57070 := one at57069
theorem at57070p0 : part 57070 0 = true := by decide +kernel
theorem at57070p1 : part 57070 1 = true := by decide +kernel
theorem at57070p2 : part 57070 2 = true := by decide +kernel
theorem at57070p3 : part 57070 3 = true := by decide +kernel
theorem tested57070 : Done 57070 57071 := one (join at57070p0 at57070p1 at57070p2 at57070p3)
theorem at57071 : job kept 57071 = true := by decide +kernel
theorem tested57071 : Done 57071 57072 := one at57071
theorem at57072 : job kept 57072 = true := by decide +kernel
theorem tested57072 : Done 57072 57073 := one at57072
theorem at57073p0 : part 57073 0 = true := by decide +kernel
theorem at57073p1 : part 57073 1 = true := by decide +kernel
theorem at57073p2 : part 57073 2 = true := by decide +kernel
theorem at57073p3 : part 57073 3 = true := by decide +kernel
theorem tested57073 : Done 57073 57074 := one (join at57073p0 at57073p1 at57073p2 at57073p3)
theorem at57074 : batch kept 57074 2 = true := by decide +kernel
theorem tested57074 : Done 57074 57076 := lane at57074
theorem at57076p0 : part 57076 0 = true := by decide +kernel
theorem at57076p1 : part 57076 1 = true := by decide +kernel
theorem at57076p2 : part 57076 2 = true := by decide +kernel
theorem at57076p3 : part 57076 3 = true := by decide +kernel
theorem tested57076 : Done 57076 57077 := one (join at57076p0 at57076p1 at57076p2 at57076p3)
theorem at57077 : batch kept 57077 2 = true := by decide +kernel
theorem tested57077 : Done 57077 57079 := lane at57077
theorem at57079 : job kept 57079 = true := by decide +kernel
theorem tested57079 : Done 57079 57080 := one at57079
theorem at57080 : job kept 57080 = true := by decide +kernel
theorem tested57080 : Done 57080 57081 := one at57080
theorem at57081 : job kept 57081 = true := by decide +kernel
theorem tested57081 : Done 57081 57082 := one at57081
theorem at57082 : batch kept 57082 2 = true := by decide +kernel
theorem tested57082 : Done 57082 57084 := lane at57082
theorem at57084p0 : part 57084 0 = true := by decide +kernel
theorem at57084p1 : part 57084 1 = true := by decide +kernel
theorem at57084p2 : part 57084 2 = true := by decide +kernel
theorem at57084p3 : part 57084 3 = true := by decide +kernel
theorem tested57084 : Done 57084 57085 := one (join at57084p0 at57084p1 at57084p2 at57084p3)
theorem at57085 : job kept 57085 = true := by decide +kernel
theorem tested57085 : Done 57085 57086 := one at57085
theorem at57086 : batch kept 57086 2 = true := by decide +kernel
theorem tested57086 : Done 57086 57088 := lane at57086
theorem at57088 : job kept 57088 = true := by decide +kernel
theorem tested57088 : Done 57088 57089 := one at57088
theorem at57089 : job kept 57089 = true := by decide +kernel
theorem tested57089 : Done 57089 57090 := one at57089
theorem at57090 : job kept 57090 = true := by decide +kernel
theorem tested57090 : Done 57090 57091 := one at57090
theorem at57091 : job kept 57091 = true := by decide +kernel
theorem tested57091 : Done 57091 57092 := one at57091
theorem at57092 : batch kept 57092 2 = true := by decide +kernel
theorem tested57092 : Done 57092 57094 := lane at57092
theorem at57094p0 : part 57094 0 = true := by decide +kernel
theorem at57094p1 : part 57094 1 = true := by decide +kernel
theorem at57094p2 : part 57094 2 = true := by decide +kernel
theorem at57094p3 : part 57094 3 = true := by decide +kernel
theorem tested57094 : Done 57094 57095 := one (join at57094p0 at57094p1 at57094p2 at57094p3)
theorem at57095 : job kept 57095 = true := by decide +kernel
theorem tested57095 : Done 57095 57096 := one at57095
theorem at57096 : job kept 57096 = true := by decide +kernel
theorem tested57096 : Done 57096 57097 := one at57096
theorem at57097 : job kept 57097 = true := by decide +kernel
theorem tested57097 : Done 57097 57098 := one at57097
theorem at57098 : batch kept 57098 2 = true := by decide +kernel
theorem tested57098 : Done 57098 57100 := lane at57098
theorem at57100p0 : part 57100 0 = true := by decide +kernel
theorem at57100p1 : part 57100 1 = true := by decide +kernel
theorem at57100p2 : part 57100 2 = true := by decide +kernel
theorem at57100p3 : part 57100 3 = true := by decide +kernel
theorem tested57100 : Done 57100 57101 := one (join at57100p0 at57100p1 at57100p2 at57100p3)
theorem at57101 : batch kept 57101 2 = true := by decide +kernel
theorem tested57101 : Done 57101 57103 := lane at57101
theorem at57103 : batch kept 57103 2 = true := by decide +kernel
theorem tested57103 : Done 57103 57105 := lane at57103
theorem at57105p0 : part 57105 0 = true := by decide +kernel
theorem at57105p1 : part 57105 1 = true := by decide +kernel
theorem at57105p2 : part 57105 2 = true := by decide +kernel
theorem at57105p3 : part 57105 3 = true := by decide +kernel
theorem tested57105 : Done 57105 57106 := one (join at57105p0 at57105p1 at57105p2 at57105p3)
theorem at57106 : job kept 57106 = true := by decide +kernel
theorem tested57106 : Done 57106 57107 := one at57106
theorem at57107 : job kept 57107 = true := by decide +kernel
theorem tested57107 : Done 57107 57108 := one at57107
theorem at57108 : job kept 57108 = true := by decide +kernel
theorem tested57108 : Done 57108 57109 := one at57108
theorem at57109 : job kept 57109 = true := by decide +kernel
theorem tested57109 : Done 57109 57110 := one at57109
theorem at57110 : batch kept 57110 2 = true := by decide +kernel
theorem tested57110 : Done 57110 57112 := lane at57110
theorem at57112p0 : part 57112 0 = true := by decide +kernel
theorem at57112p1 : part 57112 1 = true := by decide +kernel
theorem at57112p2 : part 57112 2 = true := by decide +kernel
theorem at57112p3 : part 57112 3 = true := by decide +kernel
theorem tested57112 : Done 57112 57113 := one (join at57112p0 at57112p1 at57112p2 at57112p3)
theorem at57113 : job kept 57113 = true := by decide +kernel
theorem tested57113 : Done 57113 57114 := one at57113
theorem at57114 : job kept 57114 = true := by decide +kernel
theorem tested57114 : Done 57114 57115 := one at57114
theorem at57115 : job kept 57115 = true := by decide +kernel
theorem tested57115 : Done 57115 57116 := one at57115
theorem at57116 : batch kept 57116 2 = true := by decide +kernel
theorem tested57116 : Done 57116 57118 := lane at57116
theorem at57118 : job kept 57118 = true := by decide +kernel
theorem tested57118 : Done 57118 57119 := one at57118
theorem at57119 : job kept 57119 = true := by decide +kernel
theorem tested57119 : Done 57119 57120 := one at57119
theorem at57120 : job kept 57120 = true := by decide +kernel
theorem tested57120 : Done 57120 57121 := one at57120
theorem at57121p0 : part 57121 0 = true := by decide +kernel
theorem at57121p1 : part 57121 1 = true := by decide +kernel
theorem at57121p2 : part 57121 2 = true := by decide +kernel
theorem at57121p3 : part 57121 3 = true := by decide +kernel
theorem tested57121 : Done 57121 57122 := one (join at57121p0 at57121p1 at57121p2 at57121p3)
theorem at57122 : batch kept 57122 2 = true := by decide +kernel
theorem tested57122 : Done 57122 57124 := lane at57122
theorem at57124p0 : part 57124 0 = true := by decide +kernel
theorem at57124p1 : part 57124 1 = true := by decide +kernel
theorem at57124p2 : part 57124 2 = true := by decide +kernel
theorem at57124p3 : part 57124 3 = true := by decide +kernel
theorem tested57124 : Done 57124 57125 := one (join at57124p0 at57124p1 at57124p2 at57124p3)
theorem at57125 : job kept 57125 = true := by decide +kernel
theorem tested57125 : Done 57125 57126 := one at57125
theorem at57126 : job kept 57126 = true := by decide +kernel
theorem tested57126 : Done 57126 57127 := one at57126
theorem at57127 : batch kept 57127 2 = true := by decide +kernel
theorem tested57127 : Done 57127 57129 := lane at57127
theorem at57129p0 : part 57129 0 = true := by decide +kernel
theorem at57129p1 : part 57129 1 = true := by decide +kernel
theorem at57129p2 : part 57129 2 = true := by decide +kernel
theorem at57129p3 : part 57129 3 = true := by decide +kernel
theorem tested57129 : Done 57129 57130 := one (join at57129p0 at57129p1 at57129p2 at57129p3)
theorem at57130 : job kept 57130 = true := by decide +kernel
theorem tested57130 : Done 57130 57131 := one at57130
theorem at57131 : batch kept 57131 2 = true := by decide +kernel
theorem tested57131 : Done 57131 57133 := lane at57131
theorem at57133 : batch kept 57133 2 = true := by decide +kernel
theorem tested57133 : Done 57133 57135 := lane at57133
theorem at57135 : job kept 57135 = true := by decide +kernel
theorem tested57135 : Done 57135 57136 := one at57135
theorem at57136p0 : part 57136 0 = true := by decide +kernel
theorem at57136p1 : part 57136 1 = true := by decide +kernel
theorem at57136p2 : part 57136 2 = true := by decide +kernel
theorem at57136p3 : part 57136 3 = true := by decide +kernel
theorem tested57136 : Done 57136 57137 := one (join at57136p0 at57136p1 at57136p2 at57136p3)
theorem at57137 : batch kept 57137 2 = true := by decide +kernel
theorem tested57137 : Done 57137 57139 := lane at57137
theorem at57139 : job kept 57139 = true := by decide +kernel
theorem tested57139 : Done 57139 57140 := one at57139
theorem at57140 : job kept 57140 = true := by decide +kernel
theorem tested57140 : Done 57140 57141 := one at57140
theorem at57141 : job kept 57141 = true := by decide +kernel
theorem tested57141 : Done 57141 57142 := one at57141
theorem at57142 : job kept 57142 = true := by decide +kernel
theorem tested57142 : Done 57142 57143 := one at57142
theorem at57143 : job kept 57143 = true := by decide +kernel
theorem tested57143 : Done 57143 57144 := one at57143
theorem at57144 : job kept 57144 = true := by decide +kernel
theorem tested57144 : Done 57144 57145 := one at57144
theorem at57145p0 : part 57145 0 = true := by decide +kernel
theorem at57145p1 : part 57145 1 = true := by decide +kernel
theorem at57145p2 : part 57145 2 = true := by decide +kernel
theorem at57145p3 : part 57145 3 = true := by decide +kernel
theorem tested57145 : Done 57145 57146 := one (join at57145p0 at57145p1 at57145p2 at57145p3)
theorem at57146 : batch kept 57146 2 = true := by decide +kernel
theorem tested57146 : Done 57146 57148 := lane at57146
theorem at57148 : job kept 57148 = true := by decide +kernel
theorem tested57148 : Done 57148 57149 := one at57148
theorem at57149 : job kept 57149 = true := by decide +kernel
theorem tested57149 : Done 57149 57150 := one at57149
theorem at57150 : job kept 57150 = true := by decide +kernel
theorem tested57150 : Done 57150 57151 := one at57150
theorem at57151 : job kept 57151 = true := by decide +kernel
theorem tested57151 : Done 57151 57152 := one at57151
theorem at57152 : job kept 57152 = true := by decide +kernel
theorem tested57152 : Done 57152 57153 := one at57152
theorem at57153 : job kept 57153 = true := by decide +kernel
theorem tested57153 : Done 57153 57154 := one at57153
theorem at57154p0 : part 57154 0 = true := by decide +kernel
theorem at57154p1 : part 57154 1 = true := by decide +kernel
theorem at57154p2 : part 57154 2 = true := by decide +kernel
theorem at57154p3 : part 57154 3 = true := by decide +kernel
theorem tested57154 : Done 57154 57155 := one (join at57154p0 at57154p1 at57154p2 at57154p3)
theorem at57155 : job kept 57155 = true := by decide +kernel
theorem tested57155 : Done 57155 57156 := one at57155
theorem at57156p0 : part 57156 0 = true := by decide +kernel
theorem at57156p1 : part 57156 1 = true := by decide +kernel
theorem at57156p2 : part 57156 2 = true := by decide +kernel
theorem at57156p3 : part 57156 3 = true := by decide +kernel
theorem tested57156 : Done 57156 57157 := one (join at57156p0 at57156p1 at57156p2 at57156p3)
theorem at57157 : batch kept 57157 2 = true := by decide +kernel
theorem tested57157 : Done 57157 57159 := lane at57157
theorem at57159 : job kept 57159 = true := by decide +kernel
theorem tested57159 : Done 57159 57160 := one at57159
theorem at57160 : job kept 57160 = true := by decide +kernel
theorem tested57160 : Done 57160 57161 := one at57160
theorem at57161 : job kept 57161 = true := by decide +kernel
theorem tested57161 : Done 57161 57162 := one at57161
theorem at57162 : job kept 57162 = true := by decide +kernel
theorem tested57162 : Done 57162 57163 := one at57162
theorem at57163 : job kept 57163 = true := by decide +kernel
theorem tested57163 : Done 57163 57164 := one at57163
theorem at57164 : job kept 57164 = true := by decide +kernel
theorem tested57164 : Done 57164 57165 := one at57164
theorem at57165 : job kept 57165 = true := by decide +kernel
theorem tested57165 : Done 57165 57166 := one at57165
theorem at57166 : job kept 57166 = true := by decide +kernel
theorem tested57166 : Done 57166 57167 := one at57166
theorem at57167 : job kept 57167 = true := by decide +kernel
theorem tested57167 : Done 57167 57168 := one at57167
theorem at57168 : job kept 57168 = true := by decide +kernel
theorem tested57168 : Done 57168 57169 := one at57168
theorem at57169p0 : part 57169 0 = true := by decide +kernel
theorem at57169p1 : part 57169 1 = true := by decide +kernel
theorem at57169p2 : part 57169 2 = true := by decide +kernel
theorem at57169p3 : part 57169 3 = true := by decide +kernel
theorem tested57169 : Done 57169 57170 := one (join at57169p0 at57169p1 at57169p2 at57169p3)
theorem at57170 : job kept 57170 = true := by decide +kernel
theorem tested57170 : Done 57170 57171 := one at57170
theorem at57171 : job kept 57171 = true := by decide +kernel
theorem tested57171 : Done 57171 57172 := one at57171
theorem at57172 : job kept 57172 = true := by decide +kernel
theorem tested57172 : Done 57172 57173 := one at57172
theorem at57173 : job kept 57173 = true := by decide +kernel
theorem tested57173 : Done 57173 57174 := one at57173
theorem at57174 : job kept 57174 = true := by decide +kernel
theorem tested57174 : Done 57174 57175 := one at57174
theorem at57175 : job kept 57175 = true := by decide +kernel
theorem tested57175 : Done 57175 57176 := one at57175
theorem at57176 : job kept 57176 = true := by decide +kernel
theorem tested57176 : Done 57176 57177 := one at57176
theorem at57177 : job kept 57177 = true := by decide +kernel
theorem tested57177 : Done 57177 57178 := one at57177
theorem at57178 : job kept 57178 = true := by decide +kernel
theorem tested57178 : Done 57178 57179 := one at57178
theorem at57179 : job kept 57179 = true := by decide +kernel
theorem tested57179 : Done 57179 57180 := one at57179
theorem at57180 : job kept 57180 = true := by decide +kernel
theorem tested57180 : Done 57180 57181 := one at57180
theorem at57181 : job kept 57181 = true := by decide +kernel
theorem tested57181 : Done 57181 57182 := one at57181
theorem at57182 : batch kept 57182 2 = true := by decide +kernel
theorem tested57182 : Done 57182 57184 := lane at57182
theorem at57184p0 : part 57184 0 = true := by decide +kernel
theorem at57184p1 : part 57184 1 = true := by decide +kernel
theorem at57184p2 : part 57184 2 = true := by decide +kernel
theorem at57184p3 : part 57184 3 = true := by decide +kernel
theorem tested57184 : Done 57184 57185 := one (join at57184p0 at57184p1 at57184p2 at57184p3)
theorem at57185 : job kept 57185 = true := by decide +kernel
theorem tested57185 : Done 57185 57186 := one at57185
theorem at57186 : job kept 57186 = true := by decide +kernel
theorem tested57186 : Done 57186 57187 := one at57186
theorem at57187 : batch kept 57187 2 = true := by decide +kernel
theorem tested57187 : Done 57187 57189 := lane at57187
theorem at57189 : job kept 57189 = true := by decide +kernel
theorem tested57189 : Done 57189 57190 := one at57189
theorem at57190 : job kept 57190 = true := by decide +kernel
theorem tested57190 : Done 57190 57191 := one at57190
theorem at57191 : job kept 57191 = true := by decide +kernel
theorem tested57191 : Done 57191 57192 := one at57191
theorem at57192 : job kept 57192 = true := by decide +kernel
theorem tested57192 : Done 57192 57193 := one at57192
theorem at57193 : job kept 57193 = true := by decide +kernel
theorem tested57193 : Done 57193 57194 := one at57193
theorem at57194 : batch kept 57194 2 = true := by decide +kernel
theorem tested57194 : Done 57194 57196 := lane at57194
theorem at57196p0 : part 57196 0 = true := by decide +kernel
theorem at57196p1 : part 57196 1 = true := by decide +kernel
theorem at57196p2 : part 57196 2 = true := by decide +kernel
theorem at57196p3 : part 57196 3 = true := by decide +kernel
theorem tested57196 : Done 57196 57197 := one (join at57196p0 at57196p1 at57196p2 at57196p3)
theorem at57197 : batch kept 57197 2 = true := by decide +kernel
theorem tested57197 : Done 57197 57199 := lane at57197
theorem at57199 : job kept 57199 = true := by decide +kernel
theorem tested57199 : Done 57199 57200 := one at57199
theorem at57200 : job kept 57200 = true := by decide +kernel
theorem tested57200 : Done 57200 57201 := one at57200
theorem at57201p0 : part 57201 0 = true := by decide +kernel
theorem at57201p1 : part 57201 1 = true := by decide +kernel
theorem at57201p2 : part 57201 2 = true := by decide +kernel
theorem at57201p3 : part 57201 3 = true := by decide +kernel
theorem tested57201 : Done 57201 57202 := one (join at57201p0 at57201p1 at57201p2 at57201p3)
theorem at57202 : batch kept 57202 2 = true := by decide +kernel
theorem tested57202 : Done 57202 57204 := lane at57202
theorem at57204 : job kept 57204 = true := by decide +kernel
theorem tested57204 : Done 57204 57205 := one at57204
theorem at57205 : job kept 57205 = true := by decide +kernel
theorem tested57205 : Done 57205 57206 := one at57205
theorem at57206 : batch kept 57206 2 = true := by decide +kernel
theorem tested57206 : Done 57206 57208 := lane at57206
theorem at57208 : job kept 57208 = true := by decide +kernel
theorem tested57208 : Done 57208 57209 := one at57208
theorem at57209 : job kept 57209 = true := by decide +kernel
theorem tested57209 : Done 57209 57210 := one at57209
theorem at57210 : job kept 57210 = true := by decide +kernel
theorem tested57210 : Done 57210 57211 := one at57210
theorem at57211 : job kept 57211 = true := by decide +kernel
theorem tested57211 : Done 57211 57212 := one at57211
theorem at57212 : batch kept 57212 2 = true := by decide +kernel
theorem tested57212 : Done 57212 57214 := lane at57212
theorem at57214 : job kept 57214 = true := by decide +kernel
theorem tested57214 : Done 57214 57215 := one at57214
theorem at57215 : job kept 57215 = true := by decide +kernel
theorem tested57215 : Done 57215 57216 := one at57215
theorem at57216 : job kept 57216 = true := by decide +kernel
theorem tested57216 : Done 57216 57217 := one at57216
theorem at57217p0 : part 57217 0 = true := by decide +kernel
theorem at57217p1 : part 57217 1 = true := by decide +kernel
theorem at57217p2 : part 57217 2 = true := by decide +kernel
theorem at57217p3 : part 57217 3 = true := by decide +kernel
theorem tested57217 : Done 57217 57218 := one (join at57217p0 at57217p1 at57217p2 at57217p3)
theorem at57218 : job kept 57218 = true := by decide +kernel
theorem tested57218 : Done 57218 57219 := one at57218
theorem at57219 : job kept 57219 = true := by decide +kernel
theorem tested57219 : Done 57219 57220 := one at57219
theorem at57220p0 : part 57220 0 = true := by decide +kernel
theorem at57220p1 : part 57220 1 = true := by decide +kernel
theorem at57220p2 : part 57220 2 = true := by decide +kernel
theorem at57220p3 : part 57220 3 = true := by decide +kernel
theorem tested57220 : Done 57220 57221 := one (join at57220p0 at57220p1 at57220p2 at57220p3)
theorem at57221 : batch kept 57221 3 = true := by decide +kernel
theorem tested57221 : Done 57221 57224 := lane at57221
theorem at57224 : job kept 57224 = true := by decide +kernel
theorem tested57224 : Done 57224 57225 := one at57224
theorem at57225 : job kept 57225 = true := by decide +kernel
theorem tested57225 : Done 57225 57226 := one at57225
theorem at57226p0 : part 57226 0 = true := by decide +kernel
theorem at57226p1 : part 57226 1 = true := by decide +kernel
theorem at57226p2 : part 57226 2 = true := by decide +kernel
theorem at57226p3 : part 57226 3 = true := by decide +kernel
theorem tested57226 : Done 57226 57227 := one (join at57226p0 at57226p1 at57226p2 at57226p3)
theorem at57227 : batch kept 57227 2 = true := by decide +kernel
theorem tested57227 : Done 57227 57229 := lane at57227
theorem at57229 : job kept 57229 = true := by decide +kernel
theorem tested57229 : Done 57229 57230 := one at57229
theorem at57230 : batch kept 57230 2 = true := by decide +kernel
theorem tested57230 : Done 57230 57232 := lane at57230
theorem at57232 : job kept 57232 = true := by decide +kernel
theorem tested57232 : Done 57232 57233 := one at57232
theorem at57233 : job kept 57233 = true := by decide +kernel
theorem tested57233 : Done 57233 57234 := one at57233
theorem at57234 : job kept 57234 = true := by decide +kernel
theorem tested57234 : Done 57234 57235 := one at57234
theorem at57235 : job kept 57235 = true := by decide +kernel
theorem tested57235 : Done 57235 57236 := one at57235
theorem at57236 : batch kept 57236 2 = true := by decide +kernel
theorem tested57236 : Done 57236 57238 := lane at57236
theorem at57238 : job kept 57238 = true := by decide +kernel
theorem tested57238 : Done 57238 57239 := one at57238
theorem at57239 : job kept 57239 = true := by decide +kernel
theorem tested57239 : Done 57239 57240 := one at57239
theorem at57240 : job kept 57240 = true := by decide +kernel
theorem tested57240 : Done 57240 57241 := one at57240
theorem at57241p0 : part 57241 0 = true := by decide +kernel
theorem at57241p1 : part 57241 1 = true := by decide +kernel
theorem at57241p2 : part 57241 2 = true := by decide +kernel
theorem at57241p3 : part 57241 3 = true := by decide +kernel
theorem tested57241 : Done 57241 57242 := one (join at57241p0 at57241p1 at57241p2 at57241p3)

theorem page57001 : Done 57001 57242 :=
  (pair (pair (pair (pair (pair (pair (pair tested57001 (pair tested57002 tested57004)) (pair tested57005 (pair tested57007 tested57009))) (pair (pair tested57010 (pair tested57011 tested57012)) (pair tested57013 (pair tested57015 tested57016)))) (pair (pair (pair tested57017 (pair tested57019 tested57020)) (pair tested57021 (pair tested57022 tested57024))) (pair (pair tested57025 (pair tested57026 tested57028)) (pair tested57029 (pair tested57030 tested57031))))) (pair (pair (pair (pair tested57032 (pair tested57033 tested57034)) (pair tested57035 (pair tested57036 tested57037))) (pair (pair tested57039 (pair tested57040 tested57041)) (pair tested57042 (pair tested57043 tested57044)))) (pair (pair (pair tested57045 (pair tested57046 tested57047)) (pair tested57049 (pair tested57050 tested57052))) (pair (pair tested57053 (pair tested57055 tested57056)) (pair (pair tested57057 tested57058) (pair tested57059 tested57060)))))) (pair (pair (pair (pair (pair tested57061 (pair tested57063 tested57064)) (pair tested57065 (pair tested57066 tested57067))) (pair (pair tested57069 (pair tested57070 tested57071)) (pair tested57072 (pair tested57073 tested57074)))) (pair (pair (pair tested57076 (pair tested57077 tested57079)) (pair tested57080 (pair tested57081 tested57082))) (pair (pair tested57084 (pair tested57085 tested57086)) (pair (pair tested57088 tested57089) (pair tested57090 tested57091))))) (pair (pair (pair (pair tested57092 (pair tested57094 tested57095)) (pair tested57096 (pair tested57097 tested57098))) (pair (pair tested57100 (pair tested57101 tested57103)) (pair tested57105 (pair tested57106 tested57107)))) (pair (pair (pair tested57108 (pair tested57109 tested57110)) (pair tested57112 (pair tested57113 tested57114))) (pair (pair tested57115 (pair tested57116 tested57118)) (pair (pair tested57119 tested57120) (pair tested57121 tested57122))))))) (pair (pair (pair (pair (pair (pair tested57124 (pair tested57125 tested57126)) (pair tested57127 (pair tested57129 tested57130))) (pair (pair tested57131 (pair tested57133 tested57135)) (pair tested57136 (pair tested57137 tested57139)))) (pair (pair (pair tested57140 (pair tested57141 tested57142)) (pair tested57143 (pair tested57144 tested57145))) (pair (pair tested57146 (pair tested57148 tested57149)) (pair (pair tested57150 tested57151) (pair tested57152 tested57153))))) (pair (pair (pair (pair tested57154 (pair tested57155 tested57156)) (pair tested57157 (pair tested57159 tested57160))) (pair (pair tested57161 (pair tested57162 tested57163)) (pair tested57164 (pair tested57165 tested57166)))) (pair (pair (pair tested57167 (pair tested57168 tested57169)) (pair tested57170 (pair tested57171 tested57172))) (pair (pair tested57173 (pair tested57174 tested57175)) (pair (pair tested57176 tested57177) (pair tested57178 tested57179)))))) (pair (pair (pair (pair (pair tested57180 (pair tested57181 tested57182)) (pair tested57184 (pair tested57185 tested57186))) (pair (pair tested57187 (pair tested57189 tested57190)) (pair tested57191 (pair tested57192 tested57193)))) (pair (pair (pair tested57194 (pair tested57196 tested57197)) (pair tested57199 (pair tested57200 tested57201))) (pair (pair tested57202 (pair tested57204 tested57205)) (pair (pair tested57206 tested57208) (pair tested57209 tested57210))))) (pair (pair (pair (pair tested57211 (pair tested57212 tested57214)) (pair tested57215 (pair tested57216 tested57217))) (pair (pair tested57218 (pair tested57219 tested57220)) (pair tested57221 (pair tested57224 tested57225)))) (pair (pair (pair tested57226 (pair tested57227 tested57229)) (pair tested57230 (pair tested57232 tested57233))) (pair (pair tested57234 (pair tested57235 tested57236)) (pair (pair tested57238 tested57239) (pair tested57240 tested57241))))))))

end A366724.Junco
#print axioms A366724.Junco.page57001
