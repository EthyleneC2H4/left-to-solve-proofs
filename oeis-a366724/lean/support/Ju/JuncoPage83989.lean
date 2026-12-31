import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at83989 : batch kept 83989 3 = true := by decide +kernel
theorem tested83989 : Done 83989 83992 := lane at83989
theorem at83992 : job kept 83992 = true := by decide +kernel
theorem tested83992 : Done 83992 83993 := one at83992
theorem at83993 : job kept 83993 = true := by decide +kernel
theorem tested83993 : Done 83993 83994 := one at83993
theorem at83994 : job kept 83994 = true := by decide +kernel
theorem tested83994 : Done 83994 83995 := one at83994
theorem at83995 : batch kept 83995 3 = true := by decide +kernel
theorem tested83995 : Done 83995 83998 := lane at83995
theorem at83998 : batch kept 83998 2 = true := by decide +kernel
theorem tested83998 : Done 83998 84000 := lane at83998
theorem at84000 : job kept 84000 = true := by decide +kernel
theorem tested84000 : Done 84000 84001 := one at84000
theorem at84001p0 : part 84001 0 = true := by decide +kernel
theorem at84001p1 : part 84001 1 = true := by decide +kernel
theorem at84001p2 : part 84001 2 = true := by decide +kernel
theorem at84001p3 : part 84001 3 = true := by decide +kernel
theorem tested84001 : Done 84001 84002 := one (join at84001p0 at84001p1 at84001p2 at84001p3)
theorem at84002 : batch kept 84002 2 = true := by decide +kernel
theorem tested84002 : Done 84002 84004 := lane at84002
theorem at84004 : job kept 84004 = true := by decide +kernel
theorem tested84004 : Done 84004 84005 := one at84004
theorem at84005 : batch kept 84005 2 = true := by decide +kernel
theorem tested84005 : Done 84005 84007 := lane at84005
theorem at84007 : batch kept 84007 2 = true := by decide +kernel
theorem tested84007 : Done 84007 84009 := lane at84007
theorem at84009 : job kept 84009 = true := by decide +kernel
theorem tested84009 : Done 84009 84010 := one at84009
theorem at84010 : batch kept 84010 2 = true := by decide +kernel
theorem tested84010 : Done 84010 84012 := lane at84010
theorem at84012 : batch kept 84012 3 = true := by decide +kernel
theorem tested84012 : Done 84012 84015 := lane at84012
theorem at84015 : job kept 84015 = true := by decide +kernel
theorem tested84015 : Done 84015 84016 := one at84015
theorem at84016p0 : part 84016 0 = true := by decide +kernel
theorem at84016p1 : part 84016 1 = true := by decide +kernel
theorem at84016p2 : part 84016 2 = true := by decide +kernel
theorem at84016p3 : part 84016 3 = true := by decide +kernel
theorem tested84016 : Done 84016 84017 := one (join at84016p0 at84016p1 at84016p2 at84016p3)
theorem at84017 : batch kept 84017 3 = true := by decide +kernel
theorem tested84017 : Done 84017 84020 := lane at84017
theorem at84020 : batch kept 84020 2 = true := by decide +kernel
theorem tested84020 : Done 84020 84022 := lane at84020
theorem at84022 : batch kept 84022 2 = true := by decide +kernel
theorem tested84022 : Done 84022 84024 := lane at84022
theorem at84024 : job kept 84024 = true := by decide +kernel
theorem tested84024 : Done 84024 84025 := one at84024
theorem at84025 : job kept 84025 = true := by decide +kernel
theorem tested84025 : Done 84025 84026 := one at84025
theorem at84026 : batch kept 84026 3 = true := by decide +kernel
theorem tested84026 : Done 84026 84029 := lane at84026
theorem at84029 : batch kept 84029 2 = true := by decide +kernel
theorem tested84029 : Done 84029 84031 := lane at84029
theorem at84031 : batch kept 84031 2 = true := by decide +kernel
theorem tested84031 : Done 84031 84033 := lane at84031
theorem at84033 : job kept 84033 = true := by decide +kernel
theorem tested84033 : Done 84033 84034 := one at84033
theorem at84034 : job kept 84034 = true := by decide +kernel
theorem tested84034 : Done 84034 84035 := one at84034
theorem at84035 : job kept 84035 = true := by decide +kernel
theorem tested84035 : Done 84035 84036 := one at84035
theorem at84036 : job kept 84036 = true := by decide +kernel
theorem tested84036 : Done 84036 84037 := one at84036
theorem at84037 : batch kept 84037 3 = true := by decide +kernel
theorem tested84037 : Done 84037 84040 := lane at84037
theorem at84040 : job kept 84040 = true := by decide +kernel
theorem tested84040 : Done 84040 84041 := one at84040
theorem at84041 : batch kept 84041 2 = true := by decide +kernel
theorem tested84041 : Done 84041 84043 := lane at84041
theorem at84043 : batch kept 84043 3 = true := by decide +kernel
theorem tested84043 : Done 84043 84046 := lane at84043
theorem at84046 : batch kept 84046 2 = true := by decide +kernel
theorem tested84046 : Done 84046 84048 := lane at84046
theorem at84048 : job kept 84048 = true := by decide +kernel
theorem tested84048 : Done 84048 84049 := one at84048
theorem at84049 : job kept 84049 = true := by decide +kernel
theorem tested84049 : Done 84049 84050 := one at84049
theorem at84050 : batch kept 84050 2 = true := by decide +kernel
theorem tested84050 : Done 84050 84052 := lane at84050
theorem at84052 : batch kept 84052 2 = true := by decide +kernel
theorem tested84052 : Done 84052 84054 := lane at84052
theorem at84054 : batch kept 84054 2 = true := by decide +kernel
theorem tested84054 : Done 84054 84056 := lane at84054
theorem at84056 : job kept 84056 = true := by decide +kernel
theorem tested84056 : Done 84056 84057 := one at84056
theorem at84057 : job kept 84057 = true := by decide +kernel
theorem tested84057 : Done 84057 84058 := one at84057
theorem at84058 : batch kept 84058 2 = true := by decide +kernel
theorem tested84058 : Done 84058 84060 := lane at84058
theorem at84060 : batch kept 84060 2 = true := by decide +kernel
theorem tested84060 : Done 84060 84062 := lane at84060
theorem at84062 : batch kept 84062 2 = true := by decide +kernel
theorem tested84062 : Done 84062 84064 := lane at84062
theorem at84064p0 : part 84064 0 = true := by decide +kernel
theorem at84064p1 : part 84064 1 = true := by decide +kernel
theorem at84064p2 : part 84064 2 = true := by decide +kernel
theorem at84064p3 : part 84064 3 = true := by decide +kernel
theorem tested84064 : Done 84064 84065 := one (join at84064p0 at84064p1 at84064p2 at84064p3)
theorem at84065 : batch kept 84065 2 = true := by decide +kernel
theorem tested84065 : Done 84065 84067 := lane at84065
theorem at84067 : batch kept 84067 3 = true := by decide +kernel
theorem tested84067 : Done 84067 84070 := lane at84067
theorem at84070 : batch kept 84070 2 = true := by decide +kernel
theorem tested84070 : Done 84070 84072 := lane at84070
theorem at84072 : job kept 84072 = true := by decide +kernel
theorem tested84072 : Done 84072 84073 := one at84072
theorem at84073 : job kept 84073 = true := by decide +kernel
theorem tested84073 : Done 84073 84074 := one at84073
theorem at84074 : batch kept 84074 2 = true := by decide +kernel
theorem tested84074 : Done 84074 84076 := lane at84074
theorem at84076p0 : part 84076 0 = true := by decide +kernel
theorem at84076p1 : part 84076 1 = true := by decide +kernel
theorem at84076p2 : part 84076 2 = true := by decide +kernel
theorem at84076p3 : part 84076 3 = true := by decide +kernel
theorem tested84076 : Done 84076 84077 := one (join at84076p0 at84076p1 at84076p2 at84076p3)
theorem at84077 : batch kept 84077 2 = true := by decide +kernel
theorem tested84077 : Done 84077 84079 := lane at84077
theorem at84079 : batch kept 84079 2 = true := by decide +kernel
theorem tested84079 : Done 84079 84081 := lane at84079
theorem at84081 : job kept 84081 = true := by decide +kernel
theorem tested84081 : Done 84081 84082 := one at84081
theorem at84082 : batch kept 84082 2 = true := by decide +kernel
theorem tested84082 : Done 84082 84084 := lane at84082
theorem at84084 : job kept 84084 = true := by decide +kernel
theorem tested84084 : Done 84084 84085 := one at84084
theorem at84085 : batch kept 84085 3 = true := by decide +kernel
theorem tested84085 : Done 84085 84088 := lane at84085
theorem at84088 : batch kept 84088 2 = true := by decide +kernel
theorem tested84088 : Done 84088 84090 := lane at84088
theorem at84090 : batch kept 84090 2 = true := by decide +kernel
theorem tested84090 : Done 84090 84092 := lane at84090
theorem at84092 : batch kept 84092 2 = true := by decide +kernel
theorem tested84092 : Done 84092 84094 := lane at84092
theorem at84094 : batch kept 84094 2 = true := by decide +kernel
theorem tested84094 : Done 84094 84096 := lane at84094
theorem at84096 : job kept 84096 = true := by decide +kernel
theorem tested84096 : Done 84096 84097 := one at84096
theorem at84097 : job kept 84097 = true := by decide +kernel
theorem tested84097 : Done 84097 84098 := one at84097
theorem at84098 : batch kept 84098 2 = true := by decide +kernel
theorem tested84098 : Done 84098 84100 := lane at84098
theorem at84100 : job kept 84100 = true := by decide +kernel
theorem tested84100 : Done 84100 84101 := one at84100
theorem at84101 : batch kept 84101 4 = true := by decide +kernel
theorem tested84101 : Done 84101 84105 := lane at84101
theorem at84105 : job kept 84105 = true := by decide +kernel
theorem tested84105 : Done 84105 84106 := one at84105
theorem at84106 : job kept 84106 = true := by decide +kernel
theorem tested84106 : Done 84106 84107 := one at84106
theorem at84107 : batch kept 84107 4 = true := by decide +kernel
theorem tested84107 : Done 84107 84111 := lane at84107
theorem at84111 : job kept 84111 = true := by decide +kernel
theorem tested84111 : Done 84111 84112 := one at84111
theorem at84112 : batch kept 84112 2 = true := by decide +kernel
theorem tested84112 : Done 84112 84114 := lane at84112
theorem at84114 : job kept 84114 = true := by decide +kernel
theorem tested84114 : Done 84114 84115 := one at84114
theorem at84115 : batch kept 84115 3 = true := by decide +kernel
theorem tested84115 : Done 84115 84118 := lane at84115
theorem at84118 : batch kept 84118 2 = true := by decide +kernel
theorem tested84118 : Done 84118 84120 := lane at84118
theorem at84120 : job kept 84120 = true := by decide +kernel
theorem tested84120 : Done 84120 84121 := one at84120
theorem at84121p0 : part 84121 0 = true := by decide +kernel
theorem at84121p1 : part 84121 1 = true := by decide +kernel
theorem at84121p2 : part 84121 2 = true := by decide +kernel
theorem at84121p3 : part 84121 3 = true := by decide +kernel
theorem tested84121 : Done 84121 84122 := one (join at84121p0 at84121p1 at84121p2 at84121p3)
theorem at84122 : batch kept 84122 2 = true := by decide +kernel
theorem tested84122 : Done 84122 84124 := lane at84122
theorem at84124 : job kept 84124 = true := by decide +kernel
theorem tested84124 : Done 84124 84125 := one at84124
theorem at84125 : batch kept 84125 3 = true := by decide +kernel
theorem tested84125 : Done 84125 84128 := lane at84125
theorem at84128 : job kept 84128 = true := by decide +kernel
theorem tested84128 : Done 84128 84129 := one at84128
theorem at84129 : job kept 84129 = true := by decide +kernel
theorem tested84129 : Done 84129 84130 := one at84129
theorem at84130 : batch kept 84130 2 = true := by decide +kernel
theorem tested84130 : Done 84130 84132 := lane at84130
theorem at84132 : batch kept 84132 2 = true := by decide +kernel
theorem tested84132 : Done 84132 84134 := lane at84132
theorem at84134 : batch kept 84134 2 = true := by decide +kernel
theorem tested84134 : Done 84134 84136 := lane at84134
theorem at84136 : job kept 84136 = true := by decide +kernel
theorem tested84136 : Done 84136 84137 := one at84136
theorem at84137 : batch kept 84137 2 = true := by decide +kernel
theorem tested84137 : Done 84137 84139 := lane at84137
theorem at84139 : batch kept 84139 2 = true := by decide +kernel
theorem tested84139 : Done 84139 84141 := lane at84139
theorem at84141 : job kept 84141 = true := by decide +kernel
theorem tested84141 : Done 84141 84142 := one at84141
theorem at84142 : batch kept 84142 2 = true := by decide +kernel
theorem tested84142 : Done 84142 84144 := lane at84142
theorem at84144 : job kept 84144 = true := by decide +kernel
theorem tested84144 : Done 84144 84145 := one at84144
theorem at84145 : job kept 84145 = true := by decide +kernel
theorem tested84145 : Done 84145 84146 := one at84145
theorem at84146 : batch kept 84146 2 = true := by decide +kernel
theorem tested84146 : Done 84146 84148 := lane at84146
theorem at84148 : job kept 84148 = true := by decide +kernel
theorem tested84148 : Done 84148 84149 := one at84148
theorem at84149 : batch kept 84149 4 = true := by decide +kernel
theorem tested84149 : Done 84149 84153 := lane at84149
theorem at84153 : job kept 84153 = true := by decide +kernel
theorem tested84153 : Done 84153 84154 := one at84153
theorem at84154 : batch kept 84154 2 = true := by decide +kernel
theorem tested84154 : Done 84154 84156 := lane at84154
theorem at84156 : job kept 84156 = true := by decide +kernel
theorem tested84156 : Done 84156 84157 := one at84156
theorem at84157 : batch kept 84157 3 = true := by decide +kernel
theorem tested84157 : Done 84157 84160 := lane at84157
theorem at84160 : job kept 84160 = true := by decide +kernel
theorem tested84160 : Done 84160 84161 := one at84160
theorem at84161 : batch kept 84161 2 = true := by decide +kernel
theorem tested84161 : Done 84161 84163 := lane at84161
theorem at84163 : batch kept 84163 3 = true := by decide +kernel
theorem tested84163 : Done 84163 84166 := lane at84163
theorem at84166 : batch kept 84166 2 = true := by decide +kernel
theorem tested84166 : Done 84166 84168 := lane at84166
theorem at84168 : job kept 84168 = true := by decide +kernel
theorem tested84168 : Done 84168 84169 := one at84168
theorem at84169p0 : part 84169 0 = true := by decide +kernel
theorem at84169p1 : part 84169 1 = true := by decide +kernel
theorem at84169p2 : part 84169 2 = true := by decide +kernel
theorem at84169p3 : part 84169 3 = true := by decide +kernel
theorem tested84169 : Done 84169 84170 := one (join at84169p0 at84169p1 at84169p2 at84169p3)
theorem at84170 : batch kept 84170 2 = true := by decide +kernel
theorem tested84170 : Done 84170 84172 := lane at84170
theorem at84172 : batch kept 84172 2 = true := by decide +kernel
theorem tested84172 : Done 84172 84174 := lane at84172
theorem at84174 : job kept 84174 = true := by decide +kernel
theorem tested84174 : Done 84174 84175 := one at84174
theorem at84175 : batch kept 84175 2 = true := by decide +kernel
theorem tested84175 : Done 84175 84177 := lane at84175
theorem at84177 : job kept 84177 = true := by decide +kernel
theorem tested84177 : Done 84177 84178 := one at84177
theorem at84178 : batch kept 84178 2 = true := by decide +kernel
theorem tested84178 : Done 84178 84180 := lane at84178
theorem at84180 : job kept 84180 = true := by decide +kernel
theorem tested84180 : Done 84180 84181 := one at84180
theorem at84181 : batch kept 84181 2 = true := by decide +kernel
theorem tested84181 : Done 84181 84183 := lane at84181
theorem at84183 : job kept 84183 = true := by decide +kernel
theorem tested84183 : Done 84183 84184 := one at84183
theorem at84184p0 : part 84184 0 = true := by decide +kernel
theorem at84184p1 : part 84184 1 = true := by decide +kernel
theorem at84184p2 : part 84184 2 = true := by decide +kernel
theorem at84184p3 : part 84184 3 = true := by decide +kernel
theorem tested84184 : Done 84184 84185 := one (join at84184p0 at84184p1 at84184p2 at84184p3)
theorem at84185 : batch kept 84185 3 = true := by decide +kernel
theorem tested84185 : Done 84185 84188 := lane at84185
theorem at84188 : batch kept 84188 2 = true := by decide +kernel
theorem tested84188 : Done 84188 84190 := lane at84188
theorem at84190 : job kept 84190 = true := by decide +kernel
theorem tested84190 : Done 84190 84191 := one at84190
theorem at84191 : batch kept 84191 2 = true := by decide +kernel
theorem tested84191 : Done 84191 84193 := lane at84191
theorem at84193 : job kept 84193 = true := by decide +kernel
theorem tested84193 : Done 84193 84194 := one at84193
theorem at84194 : batch kept 84194 2 = true := by decide +kernel
theorem tested84194 : Done 84194 84196 := lane at84194
theorem at84196 : job kept 84196 = true := by decide +kernel
theorem tested84196 : Done 84196 84197 := one at84196
theorem at84197 : batch kept 84197 3 = true := by decide +kernel
theorem tested84197 : Done 84197 84200 := lane at84197
theorem at84200 : job kept 84200 = true := by decide +kernel
theorem tested84200 : Done 84200 84201 := one at84200
theorem at84201 : job kept 84201 = true := by decide +kernel
theorem tested84201 : Done 84201 84202 := one at84201
theorem at84202 : batch kept 84202 2 = true := by decide +kernel
theorem tested84202 : Done 84202 84204 := lane at84202
theorem at84204 : job kept 84204 = true := by decide +kernel
theorem tested84204 : Done 84204 84205 := one at84204
theorem at84205 : batch kept 84205 3 = true := by decide +kernel
theorem tested84205 : Done 84205 84208 := lane at84205
theorem at84208 : job kept 84208 = true := by decide +kernel
theorem tested84208 : Done 84208 84209 := one at84208
theorem at84209 : batch kept 84209 2 = true := by decide +kernel
theorem tested84209 : Done 84209 84211 := lane at84209
theorem at84211 : batch kept 84211 2 = true := by decide +kernel
theorem tested84211 : Done 84211 84213 := lane at84211
theorem at84213 : batch kept 84213 2 = true := by decide +kernel
theorem tested84213 : Done 84213 84215 := lane at84213
theorem at84215 : job kept 84215 = true := by decide +kernel
theorem tested84215 : Done 84215 84216 := one at84215
theorem at84216 : job kept 84216 = true := by decide +kernel
theorem tested84216 : Done 84216 84217 := one at84216
theorem at84217 : job kept 84217 = true := by decide +kernel
theorem tested84217 : Done 84217 84218 := one at84217
theorem at84218 : batch kept 84218 2 = true := by decide +kernel
theorem tested84218 : Done 84218 84220 := lane at84218
theorem at84220 : job kept 84220 = true := by decide +kernel
theorem tested84220 : Done 84220 84221 := one at84220
theorem at84221 : batch kept 84221 4 = true := by decide +kernel
theorem tested84221 : Done 84221 84225 := lane at84221
theorem at84225 : job kept 84225 = true := by decide +kernel
theorem tested84225 : Done 84225 84226 := one at84225
theorem at84226 : job kept 84226 = true := by decide +kernel
theorem tested84226 : Done 84226 84227 := one at84226
theorem at84227 : batch kept 84227 3 = true := by decide +kernel
theorem tested84227 : Done 84227 84230 := lane at84227
theorem at84230 : batch kept 84230 2 = true := by decide +kernel
theorem tested84230 : Done 84230 84232 := lane at84230
theorem at84232 : job kept 84232 = true := by decide +kernel
theorem tested84232 : Done 84232 84233 := one at84232
theorem at84233 : batch kept 84233 2 = true := by decide +kernel
theorem tested84233 : Done 84233 84235 := lane at84233
theorem at84235 : batch kept 84235 3 = true := by decide +kernel
theorem tested84235 : Done 84235 84238 := lane at84235
theorem at84238 : batch kept 84238 2 = true := by decide +kernel
theorem tested84238 : Done 84238 84240 := lane at84238
theorem at84240 : job kept 84240 = true := by decide +kernel
theorem tested84240 : Done 84240 84241 := one at84240
theorem at84241 : job kept 84241 = true := by decide +kernel
theorem tested84241 : Done 84241 84242 := one at84241
theorem at84242 : batch kept 84242 2 = true := by decide +kernel
theorem tested84242 : Done 84242 84244 := lane at84242
theorem at84244p0 : part 84244 0 = true := by decide +kernel
theorem at84244p1 : part 84244 1 = true := by decide +kernel
theorem at84244p2 : part 84244 2 = true := by decide +kernel
theorem at84244p3 : part 84244 3 = true := by decide +kernel
theorem tested84244 : Done 84244 84245 := one (join at84244p0 at84244p1 at84244p2 at84244p3)
theorem at84245 : job kept 84245 = true := by decide +kernel
theorem tested84245 : Done 84245 84246 := one at84245
theorem at84246 : job kept 84246 = true := by decide +kernel
theorem tested84246 : Done 84246 84247 := one at84246
theorem at84247 : batch kept 84247 2 = true := by decide +kernel
theorem tested84247 : Done 84247 84249 := lane at84247
theorem at84249 : job kept 84249 = true := by decide +kernel
theorem tested84249 : Done 84249 84250 := one at84249
theorem at84250 : batch kept 84250 2 = true := by decide +kernel
theorem tested84250 : Done 84250 84252 := lane at84250
theorem at84252 : batch kept 84252 3 = true := by decide +kernel
theorem tested84252 : Done 84252 84255 := lane at84252
theorem at84255 : job kept 84255 = true := by decide +kernel
theorem tested84255 : Done 84255 84256 := one at84255
theorem at84256 : job kept 84256 = true := by decide +kernel
theorem tested84256 : Done 84256 84257 := one at84256
theorem at84257 : batch kept 84257 3 = true := by decide +kernel
theorem tested84257 : Done 84257 84260 := lane at84257
theorem at84260 : batch kept 84260 2 = true := by decide +kernel
theorem tested84260 : Done 84260 84262 := lane at84260
theorem at84262 : batch kept 84262 2 = true := by decide +kernel
theorem tested84262 : Done 84262 84264 := lane at84262
theorem at84264 : job kept 84264 = true := by decide +kernel
theorem tested84264 : Done 84264 84265 := one at84264
theorem at84265p0 : part 84265 0 = true := by decide +kernel
theorem at84265p1 : part 84265 1 = true := by decide +kernel
theorem at84265p2 : part 84265 2 = true := by decide +kernel
theorem at84265p3 : part 84265 3 = true := by decide +kernel
theorem tested84265 : Done 84265 84266 := one (join at84265p0 at84265p1 at84265p2 at84265p3)
theorem at84266 : batch kept 84266 2 = true := by decide +kernel
theorem tested84266 : Done 84266 84268 := lane at84266
theorem at84268 : job kept 84268 = true := by decide +kernel
theorem tested84268 : Done 84268 84269 := one at84268
theorem at84269 : batch kept 84269 3 = true := by decide +kernel
theorem tested84269 : Done 84269 84272 := lane at84269
theorem at84272 : batch kept 84272 2 = true := by decide +kernel
theorem tested84272 : Done 84272 84274 := lane at84272
theorem at84274 : job kept 84274 = true := by decide +kernel
theorem tested84274 : Done 84274 84275 := one at84274
theorem at84275 : batch kept 84275 2 = true := by decide +kernel
theorem tested84275 : Done 84275 84277 := lane at84275
theorem at84277 : batch kept 84277 3 = true := by decide +kernel
theorem tested84277 : Done 84277 84280 := lane at84277
theorem at84280 : job kept 84280 = true := by decide +kernel
theorem tested84280 : Done 84280 84281 := one at84280
theorem at84281 : batch kept 84281 2 = true := by decide +kernel
theorem tested84281 : Done 84281 84283 := lane at84281
theorem at84283 : batch kept 84283 3 = true := by decide +kernel
theorem tested84283 : Done 84283 84286 := lane at84283
theorem at84286 : job kept 84286 = true := by decide +kernel
theorem tested84286 : Done 84286 84287 := one at84286
theorem at84287 : batch kept 84287 2 = true := by decide +kernel
theorem tested84287 : Done 84287 84289 := lane at84287
theorem at84289p0 : part 84289 0 = true := by decide +kernel
theorem at84289p1 : part 84289 1 = true := by decide +kernel
theorem at84289p2 : part 84289 2 = true := by decide +kernel
theorem at84289p3 : part 84289 3 = true := by decide +kernel
theorem tested84289 : Done 84289 84290 := one (join at84289p0 at84289p1 at84289p2 at84289p3)
theorem at84290 : batch kept 84290 2 = true := by decide +kernel
theorem tested84290 : Done 84290 84292 := lane at84290
theorem at84292 : batch kept 84292 2 = true := by decide +kernel
theorem tested84292 : Done 84292 84294 := lane at84292
theorem at84294 : batch kept 84294 2 = true := by decide +kernel
theorem tested84294 : Done 84294 84296 := lane at84294
theorem at84296 : batch kept 84296 2 = true := by decide +kernel
theorem tested84296 : Done 84296 84298 := lane at84296
theorem at84298 : batch kept 84298 2 = true := by decide +kernel
theorem tested84298 : Done 84298 84300 := lane at84298
theorem at84300 : job kept 84300 = true := by decide +kernel
theorem tested84300 : Done 84300 84301 := one at84300
theorem at84301 : batch kept 84301 3 = true := by decide +kernel
theorem tested84301 : Done 84301 84304 := lane at84301
theorem at84304 : job kept 84304 = true := by decide +kernel
theorem tested84304 : Done 84304 84305 := one at84304
theorem at84305 : batch kept 84305 2 = true := by decide +kernel
theorem tested84305 : Done 84305 84307 := lane at84305
theorem at84307 : batch kept 84307 3 = true := by decide +kernel
theorem tested84307 : Done 84307 84310 := lane at84307
theorem at84310 : job kept 84310 = true := by decide +kernel
theorem tested84310 : Done 84310 84311 := one at84310
theorem at84311 : batch kept 84311 2 = true := by decide +kernel
theorem tested84311 : Done 84311 84313 := lane at84311
theorem at84313 : job kept 84313 = true := by decide +kernel
theorem tested84313 : Done 84313 84314 := one at84313
theorem at84314 : batch kept 84314 2 = true := by decide +kernel
theorem tested84314 : Done 84314 84316 := lane at84314
theorem at84316p0 : part 84316 0 = true := by decide +kernel
theorem at84316p1 : part 84316 1 = true := by decide +kernel
theorem at84316p2 : part 84316 2 = true := by decide +kernel
theorem at84316p3 : part 84316 3 = true := by decide +kernel
theorem tested84316 : Done 84316 84317 := one (join at84316p0 at84316p1 at84316p2 at84316p3)
theorem at84317 : batch kept 84317 4 = true := by decide +kernel
theorem tested84317 : Done 84317 84321 := lane at84317
theorem at84321 : job kept 84321 = true := by decide +kernel
theorem tested84321 : Done 84321 84322 := one at84321
theorem at84322 : batch kept 84322 2 = true := by decide +kernel
theorem tested84322 : Done 84322 84324 := lane at84322
theorem at84324 : job kept 84324 = true := by decide +kernel
theorem tested84324 : Done 84324 84325 := one at84324
theorem at84325 : batch kept 84325 3 = true := by decide +kernel
theorem tested84325 : Done 84325 84328 := lane at84325
theorem at84328 : job kept 84328 = true := by decide +kernel
theorem tested84328 : Done 84328 84329 := one at84328
theorem at84329 : batch kept 84329 2 = true := by decide +kernel
theorem tested84329 : Done 84329 84331 := lane at84329
theorem at84331 : batch kept 84331 3 = true := by decide +kernel
theorem tested84331 : Done 84331 84334 := lane at84331
theorem at84334 : batch kept 84334 2 = true := by decide +kernel
theorem tested84334 : Done 84334 84336 := lane at84334
theorem at84336 : job kept 84336 = true := by decide +kernel
theorem tested84336 : Done 84336 84337 := one at84336
theorem at84337 : job kept 84337 = true := by decide +kernel
theorem tested84337 : Done 84337 84338 := one at84337
theorem at84338 : batch kept 84338 2 = true := by decide +kernel
theorem tested84338 : Done 84338 84340 := lane at84338
theorem at84340 : job kept 84340 = true := by decide +kernel
theorem tested84340 : Done 84340 84341 := one at84340
theorem at84341 : batch kept 84341 3 = true := by decide +kernel
theorem tested84341 : Done 84341 84344 := lane at84341
theorem at84344 : job kept 84344 = true := by decide +kernel
theorem tested84344 : Done 84344 84345 := one at84344
theorem at84345 : job kept 84345 = true := by decide +kernel
theorem tested84345 : Done 84345 84346 := one at84345
theorem at84346 : batch kept 84346 2 = true := by decide +kernel
theorem tested84346 : Done 84346 84348 := lane at84346
theorem at84348 : job kept 84348 = true := by decide +kernel
theorem tested84348 : Done 84348 84349 := one at84348
theorem at84349 : batch kept 84349 2 = true := by decide +kernel
theorem tested84349 : Done 84349 84351 := lane at84349
theorem at84351 : job kept 84351 = true := by decide +kernel
theorem tested84351 : Done 84351 84352 := one at84351
theorem at84352 : job kept 84352 = true := by decide +kernel
theorem tested84352 : Done 84352 84353 := one at84352
theorem at84353 : batch kept 84353 2 = true := by decide +kernel
theorem tested84353 : Done 84353 84355 := lane at84353
theorem at84355 : batch kept 84355 3 = true := by decide +kernel
theorem tested84355 : Done 84355 84358 := lane at84355
theorem at84358 : batch kept 84358 2 = true := by decide +kernel
theorem tested84358 : Done 84358 84360 := lane at84358
theorem at84360 : job kept 84360 = true := by decide +kernel
theorem tested84360 : Done 84360 84361 := one at84360
theorem at84361 : job kept 84361 = true := by decide +kernel
theorem tested84361 : Done 84361 84362 := one at84361
theorem at84362 : batch kept 84362 2 = true := by decide +kernel
theorem tested84362 : Done 84362 84364 := lane at84362
theorem at84364 : job kept 84364 = true := by decide +kernel
theorem tested84364 : Done 84364 84365 := one at84364
theorem at84365 : batch kept 84365 2 = true := by decide +kernel
theorem tested84365 : Done 84365 84367 := lane at84365
theorem at84367 : batch kept 84367 2 = true := by decide +kernel
theorem tested84367 : Done 84367 84369 := lane at84367
theorem at84369 : job kept 84369 = true := by decide +kernel
theorem tested84369 : Done 84369 84370 := one at84369
theorem at84370 : job kept 84370 = true := by decide +kernel
theorem tested84370 : Done 84370 84371 := one at84370
theorem at84371 : batch kept 84371 2 = true := by decide +kernel
theorem tested84371 : Done 84371 84373 := lane at84371
theorem at84373 : batch kept 84373 3 = true := by decide +kernel
theorem tested84373 : Done 84373 84376 := lane at84373
theorem at84376 : job kept 84376 = true := by decide +kernel
theorem tested84376 : Done 84376 84377 := one at84376
theorem at84377 : batch kept 84377 2 = true := by decide +kernel
theorem tested84377 : Done 84377 84379 := lane at84377
theorem at84379 : batch kept 84379 2 = true := by decide +kernel
theorem tested84379 : Done 84379 84381 := lane at84379
theorem at84381 : batch kept 84381 3 = true := by decide +kernel
theorem tested84381 : Done 84381 84384 := lane at84381
theorem at84384 : job kept 84384 = true := by decide +kernel
theorem tested84384 : Done 84384 84385 := one at84384
theorem at84385 : job kept 84385 = true := by decide +kernel
theorem tested84385 : Done 84385 84386 := one at84385
theorem at84386 : batch kept 84386 2 = true := by decide +kernel
theorem tested84386 : Done 84386 84388 := lane at84386
theorem at84388 : batch kept 84388 2 = true := by decide +kernel
theorem tested84388 : Done 84388 84390 := lane at84388
theorem at84390 : job kept 84390 = true := by decide +kernel
theorem tested84390 : Done 84390 84391 := one at84390
theorem at84391 : batch kept 84391 2 = true := by decide +kernel
theorem tested84391 : Done 84391 84393 := lane at84391
theorem at84393 : job kept 84393 = true := by decide +kernel
theorem tested84393 : Done 84393 84394 := one at84393
theorem at84394 : job kept 84394 = true := by decide +kernel
theorem tested84394 : Done 84394 84395 := one at84394
theorem at84395 : batch kept 84395 3 = true := by decide +kernel
theorem tested84395 : Done 84395 84398 := lane at84395
theorem at84398 : batch kept 84398 2 = true := by decide +kernel
theorem tested84398 : Done 84398 84400 := lane at84398
theorem at84400 : job kept 84400 = true := by decide +kernel
theorem tested84400 : Done 84400 84401 := one at84400
theorem at84401 : batch kept 84401 3 = true := by decide +kernel
theorem tested84401 : Done 84401 84404 := lane at84401
theorem at84404 : batch kept 84404 2 = true := by decide +kernel
theorem tested84404 : Done 84404 84406 := lane at84404
theorem at84406 : batch kept 84406 2 = true := by decide +kernel
theorem tested84406 : Done 84406 84408 := lane at84406
theorem at84408 : job kept 84408 = true := by decide +kernel
theorem tested84408 : Done 84408 84409 := one at84408
theorem at84409 : job kept 84409 = true := by decide +kernel
theorem tested84409 : Done 84409 84410 := one at84409
theorem at84410 : batch kept 84410 2 = true := by decide +kernel
theorem tested84410 : Done 84410 84412 := lane at84410
theorem at84412 : job kept 84412 = true := by decide +kernel
theorem tested84412 : Done 84412 84413 := one at84412
theorem at84413 : batch kept 84413 2 = true := by decide +kernel
theorem tested84413 : Done 84413 84415 := lane at84413
theorem at84415 : batch kept 84415 2 = true := by decide +kernel
theorem tested84415 : Done 84415 84417 := lane at84415
theorem at84417 : job kept 84417 = true := by decide +kernel
theorem tested84417 : Done 84417 84418 := one at84417
theorem at84418 : batch kept 84418 2 = true := by decide +kernel
theorem tested84418 : Done 84418 84420 := lane at84418
theorem at84420 : job kept 84420 = true := by decide +kernel
theorem tested84420 : Done 84420 84421 := one at84420
theorem at84421 : batch kept 84421 3 = true := by decide +kernel
theorem tested84421 : Done 84421 84424 := lane at84421
theorem at84424 : job kept 84424 = true := by decide +kernel
theorem tested84424 : Done 84424 84425 := one at84424
theorem at84425 : job kept 84425 = true := by decide +kernel
theorem tested84425 : Done 84425 84426 := one at84425
theorem at84426 : job kept 84426 = true := by decide +kernel
theorem tested84426 : Done 84426 84427 := one at84426
theorem at84427 : batch kept 84427 3 = true := by decide +kernel
theorem tested84427 : Done 84427 84430 := lane at84427
theorem at84430 : batch kept 84430 2 = true := by decide +kernel
theorem tested84430 : Done 84430 84432 := lane at84430
theorem at84432 : job kept 84432 = true := by decide +kernel
theorem tested84432 : Done 84432 84433 := one at84432
theorem at84433 : job kept 84433 = true := by decide +kernel
theorem tested84433 : Done 84433 84434 := one at84433
theorem at84434 : batch kept 84434 2 = true := by decide +kernel
theorem tested84434 : Done 84434 84436 := lane at84434
theorem at84436p0 : part 84436 0 = true := by decide +kernel
theorem at84436p1 : part 84436 1 = true := by decide +kernel
theorem at84436p2 : part 84436 2 = true := by decide +kernel
theorem at84436p3 : part 84436 3 = true := by decide +kernel
theorem tested84436 : Done 84436 84437 := one (join at84436p0 at84436p1 at84436p2 at84436p3)
theorem at84437 : batch kept 84437 4 = true := by decide +kernel
theorem tested84437 : Done 84437 84441 := lane at84437
theorem at84441 : job kept 84441 = true := by decide +kernel
theorem tested84441 : Done 84441 84442 := one at84441
theorem at84442 : batch kept 84442 2 = true := by decide +kernel
theorem tested84442 : Done 84442 84444 := lane at84442
theorem at84444 : job kept 84444 = true := by decide +kernel
theorem tested84444 : Done 84444 84445 := one at84444
theorem at84445 : batch kept 84445 3 = true := by decide +kernel
theorem tested84445 : Done 84445 84448 := lane at84445
theorem at84448 : job kept 84448 = true := by decide +kernel
theorem tested84448 : Done 84448 84449 := one at84448
theorem at84449 : job kept 84449 = true := by decide +kernel
theorem tested84449 : Done 84449 84450 := one at84449
theorem at84450 : batch kept 84450 2 = true := by decide +kernel
theorem tested84450 : Done 84450 84452 := lane at84450
theorem at84452 : batch kept 84452 2 = true := by decide +kernel
theorem tested84452 : Done 84452 84454 := lane at84452
theorem at84454 : job kept 84454 = true := by decide +kernel
theorem tested84454 : Done 84454 84455 := one at84454
theorem at84455 : job kept 84455 = true := by decide +kernel
theorem tested84455 : Done 84455 84456 := one at84455
theorem at84456 : job kept 84456 = true := by decide +kernel
theorem tested84456 : Done 84456 84457 := one at84456
theorem at84457 : job kept 84457 = true := by decide +kernel
theorem tested84457 : Done 84457 84458 := one at84457
theorem at84458 : batch kept 84458 2 = true := by decide +kernel
theorem tested84458 : Done 84458 84460 := lane at84458
theorem at84460 : job kept 84460 = true := by decide +kernel
theorem tested84460 : Done 84460 84461 := one at84460
theorem at84461 : batch kept 84461 3 = true := by decide +kernel
theorem tested84461 : Done 84461 84464 := lane at84461
theorem at84464 : job kept 84464 = true := by decide +kernel
theorem tested84464 : Done 84464 84465 := one at84464
theorem at84465 : job kept 84465 = true := by decide +kernel
theorem tested84465 : Done 84465 84466 := one at84465
theorem at84466 : job kept 84466 = true := by decide +kernel
theorem tested84466 : Done 84466 84467 := one at84466

theorem page83989 : Done 83989 84467 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested83989 tested83992) (pair tested83993 tested83994)) (pair (pair tested83995 tested83998) (pair tested84000 tested84001))) (pair (pair (pair tested84002 tested84004) (pair tested84005 tested84007)) (pair (pair tested84009 tested84010) (pair tested84012 (pair tested84015 tested84016))))) (pair (pair (pair (pair tested84017 tested84020) (pair tested84022 tested84024)) (pair (pair tested84025 tested84026) (pair tested84029 (pair tested84031 tested84033)))) (pair (pair (pair tested84034 tested84035) (pair tested84036 tested84037)) (pair (pair tested84040 tested84041) (pair tested84043 (pair tested84046 tested84048)))))) (pair (pair (pair (pair (pair tested84049 tested84050) (pair tested84052 tested84054)) (pair (pair tested84056 tested84057) (pair tested84058 tested84060))) (pair (pair (pair tested84062 tested84064) (pair tested84065 tested84067)) (pair (pair tested84070 tested84072) (pair tested84073 (pair tested84074 tested84076))))) (pair (pair (pair (pair tested84077 tested84079) (pair tested84081 tested84082)) (pair (pair tested84084 tested84085) (pair tested84088 (pair tested84090 tested84092)))) (pair (pair (pair tested84094 tested84096) (pair tested84097 tested84098)) (pair (pair tested84100 tested84101) (pair tested84105 (pair tested84106 tested84107))))))) (pair (pair (pair (pair (pair (pair tested84111 tested84112) (pair tested84114 tested84115)) (pair (pair tested84118 tested84120) (pair tested84121 tested84122))) (pair (pair (pair tested84124 tested84125) (pair tested84128 tested84129)) (pair (pair tested84130 tested84132) (pair tested84134 (pair tested84136 tested84137))))) (pair (pair (pair (pair tested84139 tested84141) (pair tested84142 tested84144)) (pair (pair tested84145 tested84146) (pair tested84148 (pair tested84149 tested84153)))) (pair (pair (pair tested84154 tested84156) (pair tested84157 tested84160)) (pair (pair tested84161 tested84163) (pair tested84166 (pair tested84168 tested84169)))))) (pair (pair (pair (pair (pair tested84170 tested84172) (pair tested84174 tested84175)) (pair (pair tested84177 tested84178) (pair tested84180 tested84181))) (pair (pair (pair tested84183 tested84184) (pair tested84185 tested84188)) (pair (pair tested84190 tested84191) (pair tested84193 (pair tested84194 tested84196))))) (pair (pair (pair (pair tested84197 tested84200) (pair tested84201 tested84202)) (pair (pair tested84204 tested84205) (pair tested84208 (pair tested84209 tested84211)))) (pair (pair (pair tested84213 tested84215) (pair tested84216 tested84217)) (pair (pair tested84218 tested84220) (pair tested84221 (pair tested84225 tested84226)))))))) (pair (pair (pair (pair (pair (pair (pair tested84227 tested84230) (pair tested84232 tested84233)) (pair (pair tested84235 tested84238) (pair tested84240 tested84241))) (pair (pair (pair tested84242 tested84244) (pair tested84245 tested84246)) (pair (pair tested84247 tested84249) (pair tested84250 (pair tested84252 tested84255))))) (pair (pair (pair (pair tested84256 tested84257) (pair tested84260 tested84262)) (pair (pair tested84264 tested84265) (pair tested84266 (pair tested84268 tested84269)))) (pair (pair (pair tested84272 tested84274) (pair tested84275 tested84277)) (pair (pair tested84280 tested84281) (pair tested84283 (pair tested84286 tested84287)))))) (pair (pair (pair (pair (pair tested84289 tested84290) (pair tested84292 tested84294)) (pair (pair tested84296 tested84298) (pair tested84300 tested84301))) (pair (pair (pair tested84304 tested84305) (pair tested84307 tested84310)) (pair (pair tested84311 tested84313) (pair tested84314 (pair tested84316 tested84317))))) (pair (pair (pair (pair tested84321 tested84322) (pair tested84324 tested84325)) (pair (pair tested84328 tested84329) (pair tested84331 (pair tested84334 tested84336)))) (pair (pair (pair tested84337 tested84338) (pair tested84340 tested84341)) (pair (pair tested84344 tested84345) (pair tested84346 (pair tested84348 tested84349))))))) (pair (pair (pair (pair (pair (pair tested84351 tested84352) (pair tested84353 tested84355)) (pair (pair tested84358 tested84360) (pair tested84361 tested84362))) (pair (pair (pair tested84364 tested84365) (pair tested84367 tested84369)) (pair (pair tested84370 tested84371) (pair tested84373 (pair tested84376 tested84377))))) (pair (pair (pair (pair tested84379 tested84381) (pair tested84384 tested84385)) (pair (pair tested84386 tested84388) (pair tested84390 (pair tested84391 tested84393)))) (pair (pair (pair tested84394 tested84395) (pair tested84398 tested84400)) (pair (pair tested84401 tested84404) (pair tested84406 (pair tested84408 tested84409)))))) (pair (pair (pair (pair (pair tested84410 tested84412) (pair tested84413 tested84415)) (pair (pair tested84417 tested84418) (pair tested84420 (pair tested84421 tested84424)))) (pair (pair (pair tested84425 tested84426) (pair tested84427 tested84430)) (pair (pair tested84432 tested84433) (pair tested84434 (pair tested84436 tested84437))))) (pair (pair (pair (pair tested84441 tested84442) (pair tested84444 tested84445)) (pair (pair tested84448 tested84449) (pair tested84450 (pair tested84452 tested84454)))) (pair (pair (pair tested84455 tested84456) (pair tested84457 tested84458)) (pair (pair tested84460 tested84461) (pair tested84464 (pair tested84465 tested84466)))))))))

end A366724.Junco
#print axioms A366724.Junco.page83989
