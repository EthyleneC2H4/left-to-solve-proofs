import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at56021 : job kept 56021 = true := by decide +kernel
theorem tested56021 : Done 56021 56022 := one at56021
theorem at56022 : job kept 56022 = true := by decide +kernel
theorem tested56022 : Done 56022 56023 := one at56022
theorem at56023 : job kept 56023 = true := by decide +kernel
theorem tested56023 : Done 56023 56024 := one at56023
theorem at56024 : job kept 56024 = true := by decide +kernel
theorem tested56024 : Done 56024 56025 := one at56024
theorem at56025 : job kept 56025 = true := by decide +kernel
theorem tested56025 : Done 56025 56026 := one at56025
theorem at56026 : job kept 56026 = true := by decide +kernel
theorem tested56026 : Done 56026 56027 := one at56026
theorem at56027 : batch kept 56027 2 = true := by decide +kernel
theorem tested56027 : Done 56027 56029 := lane at56027
theorem at56029 : job kept 56029 = true := by decide +kernel
theorem tested56029 : Done 56029 56030 := one at56029
theorem at56030 : batch kept 56030 2 = true := by decide +kernel
theorem tested56030 : Done 56030 56032 := lane at56030
theorem at56032 : job kept 56032 = true := by decide +kernel
theorem tested56032 : Done 56032 56033 := one at56032
theorem at56033 : job kept 56033 = true := by decide +kernel
theorem tested56033 : Done 56033 56034 := one at56033
theorem at56034 : job kept 56034 = true := by decide +kernel
theorem tested56034 : Done 56034 56035 := one at56034
theorem at56035 : job kept 56035 = true := by decide +kernel
theorem tested56035 : Done 56035 56036 := one at56035
theorem at56036 : job kept 56036 = true := by decide +kernel
theorem tested56036 : Done 56036 56037 := one at56036
theorem at56037 : job kept 56037 = true := by decide +kernel
theorem tested56037 : Done 56037 56038 := one at56037
theorem at56038 : batch kept 56038 2 = true := by decide +kernel
theorem tested56038 : Done 56038 56040 := lane at56038
theorem at56040 : job kept 56040 = true := by decide +kernel
theorem tested56040 : Done 56040 56041 := one at56040
theorem at56041p0 : part 56041 0 = true := by decide +kernel
theorem at56041p1 : part 56041 1 = true := by decide +kernel
theorem at56041p2 : part 56041 2 = true := by decide +kernel
theorem at56041p3 : part 56041 3 = true := by decide +kernel
theorem tested56041 : Done 56041 56042 := one (join at56041p0 at56041p1 at56041p2 at56041p3)
theorem at56042 : batch kept 56042 2 = true := by decide +kernel
theorem tested56042 : Done 56042 56044 := lane at56042
theorem at56044p0 : part 56044 0 = true := by decide +kernel
theorem at56044p1 : part 56044 1 = true := by decide +kernel
theorem at56044p2 : part 56044 2 = true := by decide +kernel
theorem at56044p3 : part 56044 3 = true := by decide +kernel
theorem tested56044 : Done 56044 56045 := one (join at56044p0 at56044p1 at56044p2 at56044p3)
theorem at56045 : batch kept 56045 2 = true := by decide +kernel
theorem tested56045 : Done 56045 56047 := lane at56045
theorem at56047 : batch kept 56047 2 = true := by decide +kernel
theorem tested56047 : Done 56047 56049 := lane at56047
theorem at56049p0 : part 56049 0 = true := by decide +kernel
theorem at56049p1 : part 56049 1 = true := by decide +kernel
theorem at56049p2 : part 56049 2 = true := by decide +kernel
theorem at56049p3 : part 56049 3 = true := by decide +kernel
theorem tested56049 : Done 56049 56050 := one (join at56049p0 at56049p1 at56049p2 at56049p3)
theorem at56050p0 : part 56050 0 = true := by decide +kernel
theorem at56050p1 : part 56050 1 = true := by decide +kernel
theorem at56050p2 : part 56050 2 = true := by decide +kernel
theorem at56050p3 : part 56050 3 = true := by decide +kernel
theorem tested56050 : Done 56050 56051 := one (join at56050p0 at56050p1 at56050p2 at56050p3)
theorem at56051 : batch kept 56051 2 = true := by decide +kernel
theorem tested56051 : Done 56051 56053 := lane at56051
theorem at56053 : batch kept 56053 2 = true := by decide +kernel
theorem tested56053 : Done 56053 56055 := lane at56053
theorem at56055 : job kept 56055 = true := by decide +kernel
theorem tested56055 : Done 56055 56056 := one at56055
theorem at56056p0 : part 56056 0 = true := by decide +kernel
theorem at56056p1 : part 56056 1 = true := by decide +kernel
theorem at56056p2 : part 56056 2 = true := by decide +kernel
theorem at56056p3 : part 56056 3 = true := by decide +kernel
theorem tested56056 : Done 56056 56057 := one (join at56056p0 at56056p1 at56056p2 at56056p3)
theorem at56057 : job kept 56057 = true := by decide +kernel
theorem tested56057 : Done 56057 56058 := one at56057
theorem at56058 : job kept 56058 = true := by decide +kernel
theorem tested56058 : Done 56058 56059 := one at56058
theorem at56059 : job kept 56059 = true := by decide +kernel
theorem tested56059 : Done 56059 56060 := one at56059
theorem at56060 : batch kept 56060 2 = true := by decide +kernel
theorem tested56060 : Done 56060 56062 := lane at56060
theorem at56062 : job kept 56062 = true := by decide +kernel
theorem tested56062 : Done 56062 56063 := one at56062
theorem at56063 : job kept 56063 = true := by decide +kernel
theorem tested56063 : Done 56063 56064 := one at56063
theorem at56064p0 : part 56064 0 = true := by decide +kernel
theorem at56064p1 : part 56064 1 = true := by decide +kernel
theorem at56064p2 : part 56064 2 = true := by decide +kernel
theorem at56064p3 : part 56064 3 = true := by decide +kernel
theorem tested56064 : Done 56064 56065 := one (join at56064p0 at56064p1 at56064p2 at56064p3)
theorem at56065p0 : part 56065 0 = true := by decide +kernel
theorem at56065p1 : part 56065 1 = true := by decide +kernel
theorem at56065p2 : part 56065 2 = true := by decide +kernel
theorem at56065p3 : part 56065 3 = true := by decide +kernel
theorem tested56065 : Done 56065 56066 := one (join at56065p0 at56065p1 at56065p2 at56065p3)
theorem at56066 : batch kept 56066 2 = true := by decide +kernel
theorem tested56066 : Done 56066 56068 := lane at56066
theorem at56068 : job kept 56068 = true := by decide +kernel
theorem tested56068 : Done 56068 56069 := one at56068
theorem at56069 : batch kept 56069 2 = true := by decide +kernel
theorem tested56069 : Done 56069 56071 := lane at56069
theorem at56071 : job kept 56071 = true := by decide +kernel
theorem tested56071 : Done 56071 56072 := one at56071
theorem at56072 : job kept 56072 = true := by decide +kernel
theorem tested56072 : Done 56072 56073 := one at56072
theorem at56073 : job kept 56073 = true := by decide +kernel
theorem tested56073 : Done 56073 56074 := one at56073
theorem at56074 : job kept 56074 = true := by decide +kernel
theorem tested56074 : Done 56074 56075 := one at56074
theorem at56075 : job kept 56075 = true := by decide +kernel
theorem tested56075 : Done 56075 56076 := one at56075
theorem at56076p0 : part 56076 0 = true := by decide +kernel
theorem at56076p1 : part 56076 1 = true := by decide +kernel
theorem at56076p2 : part 56076 2 = true := by decide +kernel
theorem at56076p3 : part 56076 3 = true := by decide +kernel
theorem tested56076 : Done 56076 56077 := one (join at56076p0 at56076p1 at56076p2 at56076p3)
theorem at56077 : batch kept 56077 2 = true := by decide +kernel
theorem tested56077 : Done 56077 56079 := lane at56077
theorem at56079 : job kept 56079 = true := by decide +kernel
theorem tested56079 : Done 56079 56080 := one at56079
theorem at56080 : job kept 56080 = true := by decide +kernel
theorem tested56080 : Done 56080 56081 := one at56080
theorem at56081 : job kept 56081 = true := by decide +kernel
theorem tested56081 : Done 56081 56082 := one at56081
theorem at56082 : job kept 56082 = true := by decide +kernel
theorem tested56082 : Done 56082 56083 := one at56082
theorem at56083 : job kept 56083 = true := by decide +kernel
theorem tested56083 : Done 56083 56084 := one at56083
theorem at56084 : job kept 56084 = true := by decide +kernel
theorem tested56084 : Done 56084 56085 := one at56084
theorem at56085 : job kept 56085 = true := by decide +kernel
theorem tested56085 : Done 56085 56086 := one at56085
theorem at56086p0 : part 56086 0 = true := by decide +kernel
theorem at56086p1 : part 56086 1 = true := by decide +kernel
theorem at56086p2 : part 56086 2 = true := by decide +kernel
theorem at56086p3 : part 56086 3 = true := by decide +kernel
theorem tested56086 : Done 56086 56087 := one (join at56086p0 at56086p1 at56086p2 at56086p3)
theorem at56087 : batch kept 56087 2 = true := by decide +kernel
theorem tested56087 : Done 56087 56089 := lane at56087
theorem at56089p0 : part 56089 0 = true := by decide +kernel
theorem at56089p1 : part 56089 1 = true := by decide +kernel
theorem at56089p2 : part 56089 2 = true := by decide +kernel
theorem at56089p3 : part 56089 3 = true := by decide +kernel
theorem tested56089 : Done 56089 56090 := one (join at56089p0 at56089p1 at56089p2 at56089p3)
theorem at56090 : batch kept 56090 2 = true := by decide +kernel
theorem tested56090 : Done 56090 56092 := lane at56090
theorem at56092p0 : part 56092 0 = true := by decide +kernel
theorem at56092p1 : part 56092 1 = true := by decide +kernel
theorem at56092p2 : part 56092 2 = true := by decide +kernel
theorem at56092p3 : part 56092 3 = true := by decide +kernel
theorem tested56092 : Done 56092 56093 := one (join at56092p0 at56092p1 at56092p2 at56092p3)
theorem at56093 : job kept 56093 = true := by decide +kernel
theorem tested56093 : Done 56093 56094 := one at56093
theorem at56094 : job kept 56094 = true := by decide +kernel
theorem tested56094 : Done 56094 56095 := one at56094
theorem at56095 : job kept 56095 = true := by decide +kernel
theorem tested56095 : Done 56095 56096 := one at56095
theorem at56096 : job kept 56096 = true := by decide +kernel
theorem tested56096 : Done 56096 56097 := one at56096
theorem at56097 : job kept 56097 = true := by decide +kernel
theorem tested56097 : Done 56097 56098 := one at56097
theorem at56098 : job kept 56098 = true := by decide +kernel
theorem tested56098 : Done 56098 56099 := one at56098
theorem at56099 : job kept 56099 = true := by decide +kernel
theorem tested56099 : Done 56099 56100 := one at56099
theorem at56100 : job kept 56100 = true := by decide +kernel
theorem tested56100 : Done 56100 56101 := one at56100
theorem at56101 : batch kept 56101 2 = true := by decide +kernel
theorem tested56101 : Done 56101 56103 := lane at56101
theorem at56103 : job kept 56103 = true := by decide +kernel
theorem tested56103 : Done 56103 56104 := one at56103
theorem at56104p0 : part 56104 0 = true := by decide +kernel
theorem at56104p1 : part 56104 1 = true := by decide +kernel
theorem at56104p2 : part 56104 2 = true := by decide +kernel
theorem at56104p3 : part 56104 3 = true := by decide +kernel
theorem tested56104 : Done 56104 56105 := one (join at56104p0 at56104p1 at56104p2 at56104p3)
theorem at56105 : job kept 56105 = true := by decide +kernel
theorem tested56105 : Done 56105 56106 := one at56105
theorem at56106 : job kept 56106 = true := by decide +kernel
theorem tested56106 : Done 56106 56107 := one at56106
theorem at56107 : batch kept 56107 2 = true := by decide +kernel
theorem tested56107 : Done 56107 56109 := lane at56107
theorem at56109 : job kept 56109 = true := by decide +kernel
theorem tested56109 : Done 56109 56110 := one at56109
theorem at56110 : job kept 56110 = true := by decide +kernel
theorem tested56110 : Done 56110 56111 := one at56110
theorem at56111 : job kept 56111 = true := by decide +kernel
theorem tested56111 : Done 56111 56112 := one at56111
theorem at56112 : job kept 56112 = true := by decide +kernel
theorem tested56112 : Done 56112 56113 := one at56112
theorem at56113p0 : part 56113 0 = true := by decide +kernel
theorem at56113p1 : part 56113 1 = true := by decide +kernel
theorem at56113p2 : part 56113 2 = true := by decide +kernel
theorem at56113p3 : part 56113 3 = true := by decide +kernel
theorem tested56113 : Done 56113 56114 := one (join at56113p0 at56113p1 at56113p2 at56113p3)
theorem at56114 : batch kept 56114 2 = true := by decide +kernel
theorem tested56114 : Done 56114 56116 := lane at56114
theorem at56116p0 : part 56116 0 = true := by decide +kernel
theorem at56116p1 : part 56116 1 = true := by decide +kernel
theorem at56116p2 : part 56116 2 = true := by decide +kernel
theorem at56116p3 : part 56116 3 = true := by decide +kernel
theorem tested56116 : Done 56116 56117 := one (join at56116p0 at56116p1 at56116p2 at56116p3)
theorem at56117 : batch kept 56117 2 = true := by decide +kernel
theorem tested56117 : Done 56117 56119 := lane at56117
theorem at56119 : job kept 56119 = true := by decide +kernel
theorem tested56119 : Done 56119 56120 := one at56119
theorem at56120 : job kept 56120 = true := by decide +kernel
theorem tested56120 : Done 56120 56121 := one at56120
theorem at56121p0 : part 56121 0 = true := by decide +kernel
theorem at56121p1 : part 56121 1 = true := by decide +kernel
theorem at56121p2 : part 56121 2 = true := by decide +kernel
theorem at56121p3 : part 56121 3 = true := by decide +kernel
theorem tested56121 : Done 56121 56122 := one (join at56121p0 at56121p1 at56121p2 at56121p3)
theorem at56122 : batch kept 56122 2 = true := by decide +kernel
theorem tested56122 : Done 56122 56124 := lane at56122
theorem at56124 : job kept 56124 = true := by decide +kernel
theorem tested56124 : Done 56124 56125 := one at56124
theorem at56125 : job kept 56125 = true := by decide +kernel
theorem tested56125 : Done 56125 56126 := one at56125
theorem at56126 : batch kept 56126 2 = true := by decide +kernel
theorem tested56126 : Done 56126 56128 := lane at56126
theorem at56128p0 : part 56128 0 = true := by decide +kernel
theorem at56128p1 : part 56128 1 = true := by decide +kernel
theorem at56128p2 : part 56128 2 = true := by decide +kernel
theorem at56128p3 : part 56128 3 = true := by decide +kernel
theorem tested56128 : Done 56128 56129 := one (join at56128p0 at56128p1 at56128p2 at56128p3)
theorem at56129 : job kept 56129 = true := by decide +kernel
theorem tested56129 : Done 56129 56130 := one at56129
theorem at56130 : job kept 56130 = true := by decide +kernel
theorem tested56130 : Done 56130 56131 := one at56130
theorem at56131 : job kept 56131 = true := by decide +kernel
theorem tested56131 : Done 56131 56132 := one at56131
theorem at56132 : batch kept 56132 2 = true := by decide +kernel
theorem tested56132 : Done 56132 56134 := lane at56132
theorem at56134p0 : part 56134 0 = true := by decide +kernel
theorem at56134p1 : part 56134 1 = true := by decide +kernel
theorem at56134p2 : part 56134 2 = true := by decide +kernel
theorem at56134p3 : part 56134 3 = true := by decide +kernel
theorem tested56134 : Done 56134 56135 := one (join at56134p0 at56134p1 at56134p2 at56134p3)
theorem at56135 : job kept 56135 = true := by decide +kernel
theorem tested56135 : Done 56135 56136 := one at56135
theorem at56136 : job kept 56136 = true := by decide +kernel
theorem tested56136 : Done 56136 56137 := one at56136
theorem at56137 : job kept 56137 = true := by decide +kernel
theorem tested56137 : Done 56137 56138 := one at56137
theorem at56138 : job kept 56138 = true := by decide +kernel
theorem tested56138 : Done 56138 56139 := one at56138
theorem at56139 : job kept 56139 = true := by decide +kernel
theorem tested56139 : Done 56139 56140 := one at56139
theorem at56140 : job kept 56140 = true := by decide +kernel
theorem tested56140 : Done 56140 56141 := one at56140
theorem at56141 : batch kept 56141 2 = true := by decide +kernel
theorem tested56141 : Done 56141 56143 := lane at56141
theorem at56143 : batch kept 56143 2 = true := by decide +kernel
theorem tested56143 : Done 56143 56145 := lane at56143
theorem at56145 : job kept 56145 = true := by decide +kernel
theorem tested56145 : Done 56145 56146 := one at56145
theorem at56146p0 : part 56146 0 = true := by decide +kernel
theorem at56146p1 : part 56146 1 = true := by decide +kernel
theorem at56146p2 : part 56146 2 = true := by decide +kernel
theorem at56146p3 : part 56146 3 = true := by decide +kernel
theorem tested56146 : Done 56146 56147 := one (join at56146p0 at56146p1 at56146p2 at56146p3)
theorem at56147 : job kept 56147 = true := by decide +kernel
theorem tested56147 : Done 56147 56148 := one at56147
theorem at56148 : job kept 56148 = true := by decide +kernel
theorem tested56148 : Done 56148 56149 := one at56148
theorem at56149 : job kept 56149 = true := by decide +kernel
theorem tested56149 : Done 56149 56150 := one at56149
theorem at56150 : batch kept 56150 2 = true := by decide +kernel
theorem tested56150 : Done 56150 56152 := lane at56150
theorem at56152 : job kept 56152 = true := by decide +kernel
theorem tested56152 : Done 56152 56153 := one at56152
theorem at56153 : job kept 56153 = true := by decide +kernel
theorem tested56153 : Done 56153 56154 := one at56153
theorem at56154 : job kept 56154 = true := by decide +kernel
theorem tested56154 : Done 56154 56155 := one at56154
theorem at56155 : job kept 56155 = true := by decide +kernel
theorem tested56155 : Done 56155 56156 := one at56155
theorem at56156 : batch kept 56156 2 = true := by decide +kernel
theorem tested56156 : Done 56156 56158 := lane at56156
theorem at56158 : batch kept 56158 2 = true := by decide +kernel
theorem tested56158 : Done 56158 56160 := lane at56158
theorem at56160 : job kept 56160 = true := by decide +kernel
theorem tested56160 : Done 56160 56161 := one at56160
theorem at56161p0 : part 56161 0 = true := by decide +kernel
theorem at56161p1 : part 56161 1 = true := by decide +kernel
theorem at56161p2 : part 56161 2 = true := by decide +kernel
theorem at56161p3 : part 56161 3 = true := by decide +kernel
theorem tested56161 : Done 56161 56162 := one (join at56161p0 at56161p1 at56161p2 at56161p3)
theorem at56162 : batch kept 56162 2 = true := by decide +kernel
theorem tested56162 : Done 56162 56164 := lane at56162
theorem at56164p0 : part 56164 0 = true := by decide +kernel
theorem at56164p1 : part 56164 1 = true := by decide +kernel
theorem at56164p2 : part 56164 2 = true := by decide +kernel
theorem at56164p3 : part 56164 3 = true := by decide +kernel
theorem tested56164 : Done 56164 56165 := one (join at56164p0 at56164p1 at56164p2 at56164p3)
theorem at56165 : job kept 56165 = true := by decide +kernel
theorem tested56165 : Done 56165 56166 := one at56165
theorem at56166 : job kept 56166 = true := by decide +kernel
theorem tested56166 : Done 56166 56167 := one at56166
theorem at56167 : batch kept 56167 2 = true := by decide +kernel
theorem tested56167 : Done 56167 56169 := lane at56167
theorem at56169p0 : part 56169 0 = true := by decide +kernel
theorem at56169p1 : part 56169 1 = true := by decide +kernel
theorem at56169p2 : part 56169 2 = true := by decide +kernel
theorem at56169p3 : part 56169 3 = true := by decide +kernel
theorem tested56169 : Done 56169 56170 := one (join at56169p0 at56169p1 at56169p2 at56169p3)
theorem at56170p0 : part 56170 0 = true := by decide +kernel
theorem at56170p1 : part 56170 1 = true := by decide +kernel
theorem at56170p2 : part 56170 2 = true := by decide +kernel
theorem at56170p3 : part 56170 3 = true := by decide +kernel
theorem tested56170 : Done 56170 56171 := one (join at56170p0 at56170p1 at56170p2 at56170p3)
theorem at56171 : batch kept 56171 2 = true := by decide +kernel
theorem tested56171 : Done 56171 56173 := lane at56171
theorem at56173 : batch kept 56173 2 = true := by decide +kernel
theorem tested56173 : Done 56173 56175 := lane at56173
theorem at56175 : job kept 56175 = true := by decide +kernel
theorem tested56175 : Done 56175 56176 := one at56175
theorem at56176p0 : part 56176 0 = true := by decide +kernel
theorem at56176p1 : part 56176 1 = true := by decide +kernel
theorem at56176p2 : part 56176 2 = true := by decide +kernel
theorem at56176p3 : part 56176 3 = true := by decide +kernel
theorem tested56176 : Done 56176 56177 := one (join at56176p0 at56176p1 at56176p2 at56176p3)
theorem at56177 : batch kept 56177 2 = true := by decide +kernel
theorem tested56177 : Done 56177 56179 := lane at56177
theorem at56179 : job kept 56179 = true := by decide +kernel
theorem tested56179 : Done 56179 56180 := one at56179
theorem at56180 : job kept 56180 = true := by decide +kernel
theorem tested56180 : Done 56180 56181 := one at56180
theorem at56181 : job kept 56181 = true := by decide +kernel
theorem tested56181 : Done 56181 56182 := one at56181
theorem at56182 : batch kept 56182 2 = true := by decide +kernel
theorem tested56182 : Done 56182 56184 := lane at56182
theorem at56184p0 : part 56184 0 = true := by decide +kernel
theorem at56184p1 : part 56184 1 = true := by decide +kernel
theorem at56184p2 : part 56184 2 = true := by decide +kernel
theorem at56184p3 : part 56184 3 = true := by decide +kernel
theorem tested56184 : Done 56184 56185 := one (join at56184p0 at56184p1 at56184p2 at56184p3)
theorem at56185p0 : part 56185 0 = true := by decide +kernel
theorem at56185p1 : part 56185 1 = true := by decide +kernel
theorem at56185p2 : part 56185 2 = true := by decide +kernel
theorem at56185p3 : part 56185 3 = true := by decide +kernel
theorem tested56185 : Done 56185 56186 := one (join at56185p0 at56185p1 at56185p2 at56185p3)
theorem at56186 : batch kept 56186 2 = true := by decide +kernel
theorem tested56186 : Done 56186 56188 := lane at56186
theorem at56188p0 : part 56188 0 = true := by decide +kernel
theorem at56188p1 : part 56188 1 = true := by decide +kernel
theorem at56188p2 : part 56188 2 = true := by decide +kernel
theorem at56188p3 : part 56188 3 = true := by decide +kernel
theorem tested56188 : Done 56188 56189 := one (join at56188p0 at56188p1 at56188p2 at56188p3)
theorem at56189 : job kept 56189 = true := by decide +kernel
theorem tested56189 : Done 56189 56190 := one at56189
theorem at56190 : job kept 56190 = true := by decide +kernel
theorem tested56190 : Done 56190 56191 := one at56190
theorem at56191 : job kept 56191 = true := by decide +kernel
theorem tested56191 : Done 56191 56192 := one at56191
theorem at56192 : job kept 56192 = true := by decide +kernel
theorem tested56192 : Done 56192 56193 := one at56192
theorem at56193 : job kept 56193 = true := by decide +kernel
theorem tested56193 : Done 56193 56194 := one at56193
theorem at56194 : job kept 56194 = true := by decide +kernel
theorem tested56194 : Done 56194 56195 := one at56194
theorem at56195 : job kept 56195 = true := by decide +kernel
theorem tested56195 : Done 56195 56196 := one at56195
theorem at56196 : job kept 56196 = true := by decide +kernel
theorem tested56196 : Done 56196 56197 := one at56196
theorem at56197 : batch kept 56197 2 = true := by decide +kernel
theorem tested56197 : Done 56197 56199 := lane at56197
theorem at56199 : job kept 56199 = true := by decide +kernel
theorem tested56199 : Done 56199 56200 := one at56199
theorem at56200 : job kept 56200 = true := by decide +kernel
theorem tested56200 : Done 56200 56201 := one at56200
theorem at56201 : job kept 56201 = true := by decide +kernel
theorem tested56201 : Done 56201 56202 := one at56201
theorem at56202 : job kept 56202 = true := by decide +kernel
theorem tested56202 : Done 56202 56203 := one at56202
theorem at56203 : job kept 56203 = true := by decide +kernel
theorem tested56203 : Done 56203 56204 := one at56203
theorem at56204 : job kept 56204 = true := by decide +kernel
theorem tested56204 : Done 56204 56205 := one at56204
theorem at56205 : job kept 56205 = true := by decide +kernel
theorem tested56205 : Done 56205 56206 := one at56205
theorem at56206 : job kept 56206 = true := by decide +kernel
theorem tested56206 : Done 56206 56207 := one at56206
theorem at56207 : batch kept 56207 2 = true := by decide +kernel
theorem tested56207 : Done 56207 56209 := lane at56207
theorem at56209p0 : part 56209 0 = true := by decide +kernel
theorem at56209p1 : part 56209 1 = true := by decide +kernel
theorem at56209p2 : part 56209 2 = true := by decide +kernel
theorem at56209p3 : part 56209 3 = true := by decide +kernel
theorem tested56209 : Done 56209 56210 := one (join at56209p0 at56209p1 at56209p2 at56209p3)
theorem at56210 : job kept 56210 = true := by decide +kernel
theorem tested56210 : Done 56210 56211 := one at56210
theorem at56211 : job kept 56211 = true := by decide +kernel
theorem tested56211 : Done 56211 56212 := one at56211
theorem at56212p0 : part 56212 0 = true := by decide +kernel
theorem at56212p1 : part 56212 1 = true := by decide +kernel
theorem at56212p2 : part 56212 2 = true := by decide +kernel
theorem at56212p3 : part 56212 3 = true := by decide +kernel
theorem tested56212 : Done 56212 56213 := one (join at56212p0 at56212p1 at56212p2 at56212p3)
theorem at56213 : batch kept 56213 2 = true := by decide +kernel
theorem tested56213 : Done 56213 56215 := lane at56213
theorem at56215 : job kept 56215 = true := by decide +kernel
theorem tested56215 : Done 56215 56216 := one at56215
theorem at56216 : job kept 56216 = true := by decide +kernel
theorem tested56216 : Done 56216 56217 := one at56216
theorem at56217 : job kept 56217 = true := by decide +kernel
theorem tested56217 : Done 56217 56218 := one at56217
theorem at56218 : job kept 56218 = true := by decide +kernel
theorem tested56218 : Done 56218 56219 := one at56218
theorem at56219 : job kept 56219 = true := by decide +kernel
theorem tested56219 : Done 56219 56220 := one at56219
theorem at56220 : job kept 56220 = true := by decide +kernel
theorem tested56220 : Done 56220 56221 := one at56220
theorem at56221 : batch kept 56221 2 = true := by decide +kernel
theorem tested56221 : Done 56221 56223 := lane at56221
theorem at56223 : job kept 56223 = true := by decide +kernel
theorem tested56223 : Done 56223 56224 := one at56223
theorem at56224p0 : part 56224 0 = true := by decide +kernel
theorem at56224p1 : part 56224 1 = true := by decide +kernel
theorem at56224p2 : part 56224 2 = true := by decide +kernel
theorem at56224p3 : part 56224 3 = true := by decide +kernel
theorem tested56224 : Done 56224 56225 := one (join at56224p0 at56224p1 at56224p2 at56224p3)
theorem at56225 : job kept 56225 = true := by decide +kernel
theorem tested56225 : Done 56225 56226 := one at56225
theorem at56226 : job kept 56226 = true := by decide +kernel
theorem tested56226 : Done 56226 56227 := one at56226
theorem at56227 : batch kept 56227 2 = true := by decide +kernel
theorem tested56227 : Done 56227 56229 := lane at56227
theorem at56229 : job kept 56229 = true := by decide +kernel
theorem tested56229 : Done 56229 56230 := one at56229
theorem at56230p0 : part 56230 0 = true := by decide +kernel
theorem at56230p1 : part 56230 1 = true := by decide +kernel
theorem at56230p2 : part 56230 2 = true := by decide +kernel
theorem at56230p3 : part 56230 3 = true := by decide +kernel
theorem tested56230 : Done 56230 56231 := one (join at56230p0 at56230p1 at56230p2 at56230p3)
theorem at56231 : job kept 56231 = true := by decide +kernel
theorem tested56231 : Done 56231 56232 := one at56231
theorem at56232 : job kept 56232 = true := by decide +kernel
theorem tested56232 : Done 56232 56233 := one at56232
theorem at56233p0 : part 56233 0 = true := by decide +kernel
theorem at56233p1 : part 56233 1 = true := by decide +kernel
theorem at56233p2 : part 56233 2 = true := by decide +kernel
theorem at56233p3 : part 56233 3 = true := by decide +kernel
theorem tested56233 : Done 56233 56234 := one (join at56233p0 at56233p1 at56233p2 at56233p3)
theorem at56234 : batch kept 56234 2 = true := by decide +kernel
theorem tested56234 : Done 56234 56236 := lane at56234
theorem at56236p0 : part 56236 0 = true := by decide +kernel
theorem at56236p1 : part 56236 1 = true := by decide +kernel
theorem at56236p2 : part 56236 2 = true := by decide +kernel
theorem at56236p3 : part 56236 3 = true := by decide +kernel
theorem tested56236 : Done 56236 56237 := one (join at56236p0 at56236p1 at56236p2 at56236p3)
theorem at56237 : batch kept 56237 2 = true := by decide +kernel
theorem tested56237 : Done 56237 56239 := lane at56237
theorem at56239 : job kept 56239 = true := by decide +kernel
theorem tested56239 : Done 56239 56240 := one at56239
theorem at56240 : job kept 56240 = true := by decide +kernel
theorem tested56240 : Done 56240 56241 := one at56240
theorem at56241 : job kept 56241 = true := by decide +kernel
theorem tested56241 : Done 56241 56242 := one at56241
theorem at56242 : batch kept 56242 2 = true := by decide +kernel
theorem tested56242 : Done 56242 56244 := lane at56242
theorem at56244p0 : part 56244 0 = true := by decide +kernel
theorem at56244p1 : part 56244 1 = true := by decide +kernel
theorem at56244p2 : part 56244 2 = true := by decide +kernel
theorem at56244p3 : part 56244 3 = true := by decide +kernel
theorem tested56244 : Done 56244 56245 := one (join at56244p0 at56244p1 at56244p2 at56244p3)
theorem at56245 : job kept 56245 = true := by decide +kernel
theorem tested56245 : Done 56245 56246 := one at56245
theorem at56246 : batch kept 56246 2 = true := by decide +kernel
theorem tested56246 : Done 56246 56248 := lane at56246
theorem at56248 : job kept 56248 = true := by decide +kernel
theorem tested56248 : Done 56248 56249 := one at56248
theorem at56249 : job kept 56249 = true := by decide +kernel
theorem tested56249 : Done 56249 56250 := one at56249
theorem at56250 : job kept 56250 = true := by decide +kernel
theorem tested56250 : Done 56250 56251 := one at56250
theorem at56251 : job kept 56251 = true := by decide +kernel
theorem tested56251 : Done 56251 56252 := one at56251
theorem at56252 : batch kept 56252 2 = true := by decide +kernel
theorem tested56252 : Done 56252 56254 := lane at56252
theorem at56254p0 : part 56254 0 = true := by decide +kernel
theorem at56254p1 : part 56254 1 = true := by decide +kernel
theorem at56254p2 : part 56254 2 = true := by decide +kernel
theorem at56254p3 : part 56254 3 = true := by decide +kernel
theorem tested56254 : Done 56254 56255 := one (join at56254p0 at56254p1 at56254p2 at56254p3)
theorem at56255 : job kept 56255 = true := by decide +kernel
theorem tested56255 : Done 56255 56256 := one at56255
theorem at56256 : job kept 56256 = true := by decide +kernel
theorem tested56256 : Done 56256 56257 := one at56256
theorem at56257 : job kept 56257 = true := by decide +kernel
theorem tested56257 : Done 56257 56258 := one at56257
theorem at56258 : batch kept 56258 2 = true := by decide +kernel
theorem tested56258 : Done 56258 56260 := lane at56258
theorem at56260p0 : part 56260 0 = true := by decide +kernel
theorem at56260p1 : part 56260 1 = true := by decide +kernel
theorem at56260p2 : part 56260 2 = true := by decide +kernel
theorem at56260p3 : part 56260 3 = true := by decide +kernel
theorem tested56260 : Done 56260 56261 := one (join at56260p0 at56260p1 at56260p2 at56260p3)
theorem at56261 : batch kept 56261 2 = true := by decide +kernel
theorem tested56261 : Done 56261 56263 := lane at56261
theorem at56263 : batch kept 56263 2 = true := by decide +kernel
theorem tested56263 : Done 56263 56265 := lane at56263
theorem at56265p0 : part 56265 0 = true := by decide +kernel
theorem at56265p1 : part 56265 1 = true := by decide +kernel
theorem at56265p2 : part 56265 2 = true := by decide +kernel
theorem at56265p3 : part 56265 3 = true := by decide +kernel
theorem tested56265 : Done 56265 56266 := one (join at56265p0 at56265p1 at56265p2 at56265p3)

theorem page56021 : Done 56021 56266 :=
  (pair (pair (pair (pair (pair (pair (pair tested56021 (pair tested56022 tested56023)) (pair tested56024 (pair tested56025 tested56026))) (pair (pair tested56027 (pair tested56029 tested56030)) (pair tested56032 (pair tested56033 tested56034)))) (pair (pair (pair tested56035 (pair tested56036 tested56037)) (pair tested56038 (pair tested56040 tested56041))) (pair (pair tested56042 (pair tested56044 tested56045)) (pair tested56047 (pair tested56049 tested56050))))) (pair (pair (pair (pair tested56051 (pair tested56053 tested56055)) (pair tested56056 (pair tested56057 tested56058))) (pair (pair tested56059 (pair tested56060 tested56062)) (pair tested56063 (pair tested56064 tested56065)))) (pair (pair (pair tested56066 (pair tested56068 tested56069)) (pair tested56071 (pair tested56072 tested56073))) (pair (pair tested56074 (pair tested56075 tested56076)) (pair (pair tested56077 tested56079) (pair tested56080 tested56081)))))) (pair (pair (pair (pair (pair tested56082 (pair tested56083 tested56084)) (pair tested56085 (pair tested56086 tested56087))) (pair (pair tested56089 (pair tested56090 tested56092)) (pair tested56093 (pair tested56094 tested56095)))) (pair (pair (pair tested56096 (pair tested56097 tested56098)) (pair tested56099 (pair tested56100 tested56101))) (pair (pair tested56103 (pair tested56104 tested56105)) (pair (pair tested56106 tested56107) (pair tested56109 tested56110))))) (pair (pair (pair (pair tested56111 (pair tested56112 tested56113)) (pair tested56114 (pair tested56116 tested56117))) (pair (pair tested56119 (pair tested56120 tested56121)) (pair tested56122 (pair tested56124 tested56125)))) (pair (pair (pair tested56126 (pair tested56128 tested56129)) (pair tested56130 (pair tested56131 tested56132))) (pair (pair tested56134 (pair tested56135 tested56136)) (pair (pair tested56137 tested56138) (pair tested56139 tested56140))))))) (pair (pair (pair (pair (pair (pair tested56141 (pair tested56143 tested56145)) (pair tested56146 (pair tested56147 tested56148))) (pair (pair tested56149 (pair tested56150 tested56152)) (pair tested56153 (pair tested56154 tested56155)))) (pair (pair (pair tested56156 (pair tested56158 tested56160)) (pair tested56161 (pair tested56162 tested56164))) (pair (pair tested56165 (pair tested56166 tested56167)) (pair (pair tested56169 tested56170) (pair tested56171 tested56173))))) (pair (pair (pair (pair tested56175 (pair tested56176 tested56177)) (pair tested56179 (pair tested56180 tested56181))) (pair (pair tested56182 (pair tested56184 tested56185)) (pair tested56186 (pair tested56188 tested56189)))) (pair (pair (pair tested56190 (pair tested56191 tested56192)) (pair tested56193 (pair tested56194 tested56195))) (pair (pair tested56196 (pair tested56197 tested56199)) (pair (pair tested56200 tested56201) (pair tested56202 tested56203)))))) (pair (pair (pair (pair (pair tested56204 (pair tested56205 tested56206)) (pair tested56207 (pair tested56209 tested56210))) (pair (pair tested56211 (pair tested56212 tested56213)) (pair tested56215 (pair tested56216 tested56217)))) (pair (pair (pair tested56218 (pair tested56219 tested56220)) (pair tested56221 (pair tested56223 tested56224))) (pair (pair tested56225 (pair tested56226 tested56227)) (pair (pair tested56229 tested56230) (pair tested56231 tested56232))))) (pair (pair (pair (pair tested56233 (pair tested56234 tested56236)) (pair tested56237 (pair tested56239 tested56240))) (pair (pair tested56241 (pair tested56242 tested56244)) (pair tested56245 (pair tested56246 tested56248)))) (pair (pair (pair tested56249 (pair tested56250 tested56251)) (pair tested56252 (pair tested56254 tested56255))) (pair (pair tested56256 (pair tested56257 tested56258)) (pair (pair tested56260 tested56261) (pair tested56263 tested56265))))))))

end A366724.Junco
#print axioms A366724.Junco.page56021
