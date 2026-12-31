import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at75026 : batch kept 75026 2 = true := by decide +kernel
theorem tested75026 : Done 75026 75028 := lane at75026
theorem at75028 : job kept 75028 = true := by decide +kernel
theorem tested75028 : Done 75028 75029 := one at75028
theorem at75029 : batch kept 75029 2 = true := by decide +kernel
theorem tested75029 : Done 75029 75031 := lane at75029
theorem at75031 : batch kept 75031 2 = true := by decide +kernel
theorem tested75031 : Done 75031 75033 := lane at75031
theorem at75033 : job kept 75033 = true := by decide +kernel
theorem tested75033 : Done 75033 75034 := one at75033
theorem at75034 : job kept 75034 = true := by decide +kernel
theorem tested75034 : Done 75034 75035 := one at75034
theorem at75035 : batch kept 75035 2 = true := by decide +kernel
theorem tested75035 : Done 75035 75037 := lane at75035
theorem at75037 : batch kept 75037 2 = true := by decide +kernel
theorem tested75037 : Done 75037 75039 := lane at75037
theorem at75039 : job kept 75039 = true := by decide +kernel
theorem tested75039 : Done 75039 75040 := one at75039
theorem at75040 : job kept 75040 = true := by decide +kernel
theorem tested75040 : Done 75040 75041 := one at75040
theorem at75041 : job kept 75041 = true := by decide +kernel
theorem tested75041 : Done 75041 75042 := one at75041
theorem at75042 : batch kept 75042 2 = true := by decide +kernel
theorem tested75042 : Done 75042 75044 := lane at75042
theorem at75044 : batch kept 75044 2 = true := by decide +kernel
theorem tested75044 : Done 75044 75046 := lane at75044
theorem at75046 : job kept 75046 = true := by decide +kernel
theorem tested75046 : Done 75046 75047 := one at75046
theorem at75047 : job kept 75047 = true := by decide +kernel
theorem tested75047 : Done 75047 75048 := one at75047
theorem at75048 : job kept 75048 = true := by decide +kernel
theorem tested75048 : Done 75048 75049 := one at75048
theorem at75049p0 : part 75049 0 = true := by decide +kernel
theorem at75049p1 : part 75049 1 = true := by decide +kernel
theorem at75049p2 : part 75049 2 = true := by decide +kernel
theorem at75049p3 : part 75049 3 = true := by decide +kernel
theorem tested75049 : Done 75049 75050 := one (join at75049p0 at75049p1 at75049p2 at75049p3)
theorem at75050 : batch kept 75050 2 = true := by decide +kernel
theorem tested75050 : Done 75050 75052 := lane at75050
theorem at75052 : batch kept 75052 2 = true := by decide +kernel
theorem tested75052 : Done 75052 75054 := lane at75052
theorem at75054 : job kept 75054 = true := by decide +kernel
theorem tested75054 : Done 75054 75055 := one at75054
theorem at75055 : job kept 75055 = true := by decide +kernel
theorem tested75055 : Done 75055 75056 := one at75055
theorem at75056 : job kept 75056 = true := by decide +kernel
theorem tested75056 : Done 75056 75057 := one at75056
theorem at75057 : job kept 75057 = true := by decide +kernel
theorem tested75057 : Done 75057 75058 := one at75057
theorem at75058 : batch kept 75058 2 = true := by decide +kernel
theorem tested75058 : Done 75058 75060 := lane at75058
theorem at75060 : job kept 75060 = true := by decide +kernel
theorem tested75060 : Done 75060 75061 := one at75060
theorem at75061 : batch kept 75061 3 = true := by decide +kernel
theorem tested75061 : Done 75061 75064 := lane at75061
theorem at75064 : job kept 75064 = true := by decide +kernel
theorem tested75064 : Done 75064 75065 := one at75064
theorem at75065 : job kept 75065 = true := by decide +kernel
theorem tested75065 : Done 75065 75066 := one at75065
theorem at75066 : job kept 75066 = true := by decide +kernel
theorem tested75066 : Done 75066 75067 := one at75066
theorem at75067 : batch kept 75067 2 = true := by decide +kernel
theorem tested75067 : Done 75067 75069 := lane at75067
theorem at75069 : job kept 75069 = true := by decide +kernel
theorem tested75069 : Done 75069 75070 := one at75069
theorem at75070 : job kept 75070 = true := by decide +kernel
theorem tested75070 : Done 75070 75071 := one at75070
theorem at75071 : batch kept 75071 2 = true := by decide +kernel
theorem tested75071 : Done 75071 75073 := lane at75071
theorem at75073 : job kept 75073 = true := by decide +kernel
theorem tested75073 : Done 75073 75074 := one at75073
theorem at75074 : batch kept 75074 2 = true := by decide +kernel
theorem tested75074 : Done 75074 75076 := lane at75074
theorem at75076p0 : part 75076 0 = true := by decide +kernel
theorem at75076p1 : part 75076 1 = true := by decide +kernel
theorem at75076p2 : part 75076 2 = true := by decide +kernel
theorem at75076p3 : part 75076 3 = true := by decide +kernel
theorem tested75076 : Done 75076 75077 := one (join at75076p0 at75076p1 at75076p2 at75076p3)
theorem at75077 : batch kept 75077 3 = true := by decide +kernel
theorem tested75077 : Done 75077 75080 := lane at75077
theorem at75080 : job kept 75080 = true := by decide +kernel
theorem tested75080 : Done 75080 75081 := one at75080
theorem at75081 : job kept 75081 = true := by decide +kernel
theorem tested75081 : Done 75081 75082 := one at75081
theorem at75082 : batch kept 75082 2 = true := by decide +kernel
theorem tested75082 : Done 75082 75084 := lane at75082
theorem at75084 : job kept 75084 = true := by decide +kernel
theorem tested75084 : Done 75084 75085 := one at75084
theorem at75085 : batch kept 75085 3 = true := by decide +kernel
theorem tested75085 : Done 75085 75088 := lane at75085
theorem at75088 : job kept 75088 = true := by decide +kernel
theorem tested75088 : Done 75088 75089 := one at75088
theorem at75089 : job kept 75089 = true := by decide +kernel
theorem tested75089 : Done 75089 75090 := one at75089
theorem at75090 : job kept 75090 = true := by decide +kernel
theorem tested75090 : Done 75090 75091 := one at75090
theorem at75091 : job kept 75091 = true := by decide +kernel
theorem tested75091 : Done 75091 75092 := one at75091
theorem at75092 : batch kept 75092 2 = true := by decide +kernel
theorem tested75092 : Done 75092 75094 := lane at75092
theorem at75094 : job kept 75094 = true := by decide +kernel
theorem tested75094 : Done 75094 75095 := one at75094
theorem at75095 : batch kept 75095 2 = true := by decide +kernel
theorem tested75095 : Done 75095 75097 := lane at75095
theorem at75097 : job kept 75097 = true := by decide +kernel
theorem tested75097 : Done 75097 75098 := one at75097
theorem at75098 : batch kept 75098 2 = true := by decide +kernel
theorem tested75098 : Done 75098 75100 := lane at75098
theorem at75100 : job kept 75100 = true := by decide +kernel
theorem tested75100 : Done 75100 75101 := one at75100
theorem at75101 : batch kept 75101 2 = true := by decide +kernel
theorem tested75101 : Done 75101 75103 := lane at75101
theorem at75103 : batch kept 75103 2 = true := by decide +kernel
theorem tested75103 : Done 75103 75105 := lane at75103
theorem at75105 : job kept 75105 = true := by decide +kernel
theorem tested75105 : Done 75105 75106 := one at75105
theorem at75106 : job kept 75106 = true := by decide +kernel
theorem tested75106 : Done 75106 75107 := one at75106
theorem at75107 : batch kept 75107 2 = true := by decide +kernel
theorem tested75107 : Done 75107 75109 := lane at75107
theorem at75109 : job kept 75109 = true := by decide +kernel
theorem tested75109 : Done 75109 75110 := one at75109
theorem at75110 : batch kept 75110 2 = true := by decide +kernel
theorem tested75110 : Done 75110 75112 := lane at75110
theorem at75112 : job kept 75112 = true := by decide +kernel
theorem tested75112 : Done 75112 75113 := one at75112
theorem at75113 : batch kept 75113 2 = true := by decide +kernel
theorem tested75113 : Done 75113 75115 := lane at75113
theorem at75115 : batch kept 75115 2 = true := by decide +kernel
theorem tested75115 : Done 75115 75117 := lane at75115
theorem at75117 : job kept 75117 = true := by decide +kernel
theorem tested75117 : Done 75117 75118 := one at75117
theorem at75118 : job kept 75118 = true := by decide +kernel
theorem tested75118 : Done 75118 75119 := one at75118
theorem at75119 : job kept 75119 = true := by decide +kernel
theorem tested75119 : Done 75119 75120 := one at75119
theorem at75120 : job kept 75120 = true := by decide +kernel
theorem tested75120 : Done 75120 75121 := one at75120
theorem at75121p0 : part 75121 0 = true := by decide +kernel
theorem at75121p1 : part 75121 1 = true := by decide +kernel
theorem at75121p2 : part 75121 2 = true := by decide +kernel
theorem at75121p3 : part 75121 3 = true := by decide +kernel
theorem tested75121 : Done 75121 75122 := one (join at75121p0 at75121p1 at75121p2 at75121p3)
theorem at75122 : batch kept 75122 2 = true := by decide +kernel
theorem tested75122 : Done 75122 75124 := lane at75122
theorem at75124 : job kept 75124 = true := by decide +kernel
theorem tested75124 : Done 75124 75125 := one at75124
theorem at75125 : job kept 75125 = true := by decide +kernel
theorem tested75125 : Done 75125 75126 := one at75125
theorem at75126 : job kept 75126 = true := by decide +kernel
theorem tested75126 : Done 75126 75127 := one at75126
theorem at75127 : batch kept 75127 2 = true := by decide +kernel
theorem tested75127 : Done 75127 75129 := lane at75127
theorem at75129 : job kept 75129 = true := by decide +kernel
theorem tested75129 : Done 75129 75130 := one at75129
theorem at75130 : job kept 75130 = true := by decide +kernel
theorem tested75130 : Done 75130 75131 := one at75130
theorem at75131 : batch kept 75131 2 = true := by decide +kernel
theorem tested75131 : Done 75131 75133 := lane at75131
theorem at75133 : batch kept 75133 3 = true := by decide +kernel
theorem tested75133 : Done 75133 75136 := lane at75133
theorem at75136 : job kept 75136 = true := by decide +kernel
theorem tested75136 : Done 75136 75137 := one at75136
theorem at75137 : batch kept 75137 2 = true := by decide +kernel
theorem tested75137 : Done 75137 75139 := lane at75137
theorem at75139 : job kept 75139 = true := by decide +kernel
theorem tested75139 : Done 75139 75140 := one at75139
theorem at75140 : batch kept 75140 2 = true := by decide +kernel
theorem tested75140 : Done 75140 75142 := lane at75140
theorem at75142 : batch kept 75142 2 = true := by decide +kernel
theorem tested75142 : Done 75142 75144 := lane at75142
theorem at75144 : job kept 75144 = true := by decide +kernel
theorem tested75144 : Done 75144 75145 := one at75144
theorem at75145 : job kept 75145 = true := by decide +kernel
theorem tested75145 : Done 75145 75146 := one at75145
theorem at75146 : batch kept 75146 2 = true := by decide +kernel
theorem tested75146 : Done 75146 75148 := lane at75146
theorem at75148 : batch kept 75148 2 = true := by decide +kernel
theorem tested75148 : Done 75148 75150 := lane at75148
theorem at75150 : job kept 75150 = true := by decide +kernel
theorem tested75150 : Done 75150 75151 := one at75150
theorem at75151 : job kept 75151 = true := by decide +kernel
theorem tested75151 : Done 75151 75152 := one at75151
theorem at75152 : job kept 75152 = true := by decide +kernel
theorem tested75152 : Done 75152 75153 := one at75152
theorem at75153 : job kept 75153 = true := by decide +kernel
theorem tested75153 : Done 75153 75154 := one at75153
theorem at75154 : job kept 75154 = true := by decide +kernel
theorem tested75154 : Done 75154 75155 := one at75154
theorem at75155 : job kept 75155 = true := by decide +kernel
theorem tested75155 : Done 75155 75156 := one at75155
theorem at75156 : job kept 75156 = true := by decide +kernel
theorem tested75156 : Done 75156 75157 := one at75156
theorem at75157 : batch kept 75157 3 = true := by decide +kernel
theorem tested75157 : Done 75157 75160 := lane at75157
theorem at75160p0 : part 75160 0 = true := by decide +kernel
theorem at75160p1 : part 75160 1 = true := by decide +kernel
theorem at75160p2 : part 75160 2 = true := by decide +kernel
theorem at75160p3 : part 75160 3 = true := by decide +kernel
theorem tested75160 : Done 75160 75161 := one (join at75160p0 at75160p1 at75160p2 at75160p3)
theorem at75161 : batch kept 75161 2 = true := by decide +kernel
theorem tested75161 : Done 75161 75163 := lane at75161
theorem at75163 : batch kept 75163 2 = true := by decide +kernel
theorem tested75163 : Done 75163 75165 := lane at75163
theorem at75165 : job kept 75165 = true := by decide +kernel
theorem tested75165 : Done 75165 75166 := one at75165
theorem at75166 : job kept 75166 = true := by decide +kernel
theorem tested75166 : Done 75166 75167 := one at75166
theorem at75167 : batch kept 75167 2 = true := by decide +kernel
theorem tested75167 : Done 75167 75169 := lane at75167
theorem at75169p0 : part 75169 0 = true := by decide +kernel
theorem at75169p1 : part 75169 1 = true := by decide +kernel
theorem at75169p2 : part 75169 2 = true := by decide +kernel
theorem at75169p3 : part 75169 3 = true := by decide +kernel
theorem tested75169 : Done 75169 75170 := one (join at75169p0 at75169p1 at75169p2 at75169p3)
theorem at75170 : batch kept 75170 2 = true := by decide +kernel
theorem tested75170 : Done 75170 75172 := lane at75170
theorem at75172 : job kept 75172 = true := by decide +kernel
theorem tested75172 : Done 75172 75173 := one at75172
theorem at75173 : job kept 75173 = true := by decide +kernel
theorem tested75173 : Done 75173 75174 := one at75173
theorem at75174 : job kept 75174 = true := by decide +kernel
theorem tested75174 : Done 75174 75175 := one at75174
theorem at75175 : job kept 75175 = true := by decide +kernel
theorem tested75175 : Done 75175 75176 := one at75175
theorem at75176 : batch kept 75176 2 = true := by decide +kernel
theorem tested75176 : Done 75176 75178 := lane at75176
theorem at75178 : batch kept 75178 2 = true := by decide +kernel
theorem tested75178 : Done 75178 75180 := lane at75178
theorem at75180 : job kept 75180 = true := by decide +kernel
theorem tested75180 : Done 75180 75181 := one at75180
theorem at75181 : job kept 75181 = true := by decide +kernel
theorem tested75181 : Done 75181 75182 := one at75181
theorem at75182 : batch kept 75182 2 = true := by decide +kernel
theorem tested75182 : Done 75182 75184 := lane at75182
theorem at75184 : job kept 75184 = true := by decide +kernel
theorem tested75184 : Done 75184 75185 := one at75184
theorem at75185 : job kept 75185 = true := by decide +kernel
theorem tested75185 : Done 75185 75186 := one at75185
theorem at75186 : job kept 75186 = true := by decide +kernel
theorem tested75186 : Done 75186 75187 := one at75186
theorem at75187 : batch kept 75187 2 = true := by decide +kernel
theorem tested75187 : Done 75187 75189 := lane at75187
theorem at75189 : job kept 75189 = true := by decide +kernel
theorem tested75189 : Done 75189 75190 := one at75189
theorem at75190 : batch kept 75190 2 = true := by decide +kernel
theorem tested75190 : Done 75190 75192 := lane at75190
theorem at75192 : job kept 75192 = true := by decide +kernel
theorem tested75192 : Done 75192 75193 := one at75192
theorem at75193 : job kept 75193 = true := by decide +kernel
theorem tested75193 : Done 75193 75194 := one at75193
theorem at75194 : batch kept 75194 2 = true := by decide +kernel
theorem tested75194 : Done 75194 75196 := lane at75194
theorem at75196p0 : part 75196 0 = true := by decide +kernel
theorem at75196p1 : part 75196 1 = true := by decide +kernel
theorem at75196p2 : part 75196 2 = true := by decide +kernel
theorem at75196p3 : part 75196 3 = true := by decide +kernel
theorem tested75196 : Done 75196 75197 := one (join at75196p0 at75196p1 at75196p2 at75196p3)
theorem at75197 : batch kept 75197 3 = true := by decide +kernel
theorem tested75197 : Done 75197 75200 := lane at75197
theorem at75200 : job kept 75200 = true := by decide +kernel
theorem tested75200 : Done 75200 75201 := one at75200
theorem at75201 : job kept 75201 = true := by decide +kernel
theorem tested75201 : Done 75201 75202 := one at75201
theorem at75202 : job kept 75202 = true := by decide +kernel
theorem tested75202 : Done 75202 75203 := one at75202
theorem at75203 : job kept 75203 = true := by decide +kernel
theorem tested75203 : Done 75203 75204 := one at75203
theorem at75204 : job kept 75204 = true := by decide +kernel
theorem tested75204 : Done 75204 75205 := one at75204
theorem at75205 : batch kept 75205 3 = true := by decide +kernel
theorem tested75205 : Done 75205 75208 := lane at75205
theorem at75208 : job kept 75208 = true := by decide +kernel
theorem tested75208 : Done 75208 75209 := one at75208
theorem at75209 : job kept 75209 = true := by decide +kernel
theorem tested75209 : Done 75209 75210 := one at75209
theorem at75210 : job kept 75210 = true := by decide +kernel
theorem tested75210 : Done 75210 75211 := one at75210
theorem at75211 : batch kept 75211 3 = true := by decide +kernel
theorem tested75211 : Done 75211 75214 := lane at75211
theorem at75214 : job kept 75214 = true := by decide +kernel
theorem tested75214 : Done 75214 75215 := one at75214
theorem at75215 : job kept 75215 = true := by decide +kernel
theorem tested75215 : Done 75215 75216 := one at75215
theorem at75216 : job kept 75216 = true := by decide +kernel
theorem tested75216 : Done 75216 75217 := one at75216
theorem at75217 : job kept 75217 = true := by decide +kernel
theorem tested75217 : Done 75217 75218 := one at75217
theorem at75218 : batch kept 75218 2 = true := by decide +kernel
theorem tested75218 : Done 75218 75220 := lane at75218
theorem at75220 : job kept 75220 = true := by decide +kernel
theorem tested75220 : Done 75220 75221 := one at75220
theorem at75221 : batch kept 75221 3 = true := by decide +kernel
theorem tested75221 : Done 75221 75224 := lane at75221
theorem at75224 : job kept 75224 = true := by decide +kernel
theorem tested75224 : Done 75224 75225 := one at75224
theorem at75225 : job kept 75225 = true := by decide +kernel
theorem tested75225 : Done 75225 75226 := one at75225
theorem at75226 : job kept 75226 = true := by decide +kernel
theorem tested75226 : Done 75226 75227 := one at75226
theorem at75227 : job kept 75227 = true := by decide +kernel
theorem tested75227 : Done 75227 75228 := one at75227
theorem at75228 : job kept 75228 = true := by decide +kernel
theorem tested75228 : Done 75228 75229 := one at75228
theorem at75229 : batch kept 75229 2 = true := by decide +kernel
theorem tested75229 : Done 75229 75231 := lane at75229
theorem at75231 : job kept 75231 = true := by decide +kernel
theorem tested75231 : Done 75231 75232 := one at75231
theorem at75232 : job kept 75232 = true := by decide +kernel
theorem tested75232 : Done 75232 75233 := one at75232
theorem at75233 : batch kept 75233 2 = true := by decide +kernel
theorem tested75233 : Done 75233 75235 := lane at75233
theorem at75235 : job kept 75235 = true := by decide +kernel
theorem tested75235 : Done 75235 75236 := one at75235
theorem at75236 : batch kept 75236 2 = true := by decide +kernel
theorem tested75236 : Done 75236 75238 := lane at75236
theorem at75238 : job kept 75238 = true := by decide +kernel
theorem tested75238 : Done 75238 75239 := one at75238
theorem at75239 : batch kept 75239 2 = true := by decide +kernel
theorem tested75239 : Done 75239 75241 := lane at75239
theorem at75241p0 : part 75241 0 = true := by decide +kernel
theorem at75241p1 : part 75241 1 = true := by decide +kernel
theorem at75241p2 : part 75241 2 = true := by decide +kernel
theorem at75241p3 : part 75241 3 = true := by decide +kernel
theorem tested75241 : Done 75241 75242 := one (join at75241p0 at75241p1 at75241p2 at75241p3)
theorem at75242 : batch kept 75242 2 = true := by decide +kernel
theorem tested75242 : Done 75242 75244 := lane at75242
theorem at75244p0 : part 75244 0 = true := by decide +kernel
theorem at75244p1 : part 75244 1 = true := by decide +kernel
theorem at75244p2 : part 75244 2 = true := by decide +kernel
theorem at75244p3 : part 75244 3 = true := by decide +kernel
theorem tested75244 : Done 75244 75245 := one (join at75244p0 at75244p1 at75244p2 at75244p3)
theorem at75245 : batch kept 75245 2 = true := by decide +kernel
theorem tested75245 : Done 75245 75247 := lane at75245
theorem at75247 : batch kept 75247 2 = true := by decide +kernel
theorem tested75247 : Done 75247 75249 := lane at75247
theorem at75249 : job kept 75249 = true := by decide +kernel
theorem tested75249 : Done 75249 75250 := one at75249
theorem at75250 : job kept 75250 = true := by decide +kernel
theorem tested75250 : Done 75250 75251 := one at75250
theorem at75251 : batch kept 75251 2 = true := by decide +kernel
theorem tested75251 : Done 75251 75253 := lane at75251
theorem at75253 : batch kept 75253 3 = true := by decide +kernel
theorem tested75253 : Done 75253 75256 := lane at75253
theorem at75256p0 : part 75256 0 = true := by decide +kernel
theorem at75256p1 : part 75256 1 = true := by decide +kernel
theorem at75256p2 : part 75256 2 = true := by decide +kernel
theorem at75256p3 : part 75256 3 = true := by decide +kernel
theorem tested75256 : Done 75256 75257 := one (join at75256p0 at75256p1 at75256p2 at75256p3)
theorem at75257 : batch kept 75257 2 = true := by decide +kernel
theorem tested75257 : Done 75257 75259 := lane at75257
theorem at75259 : job kept 75259 = true := by decide +kernel
theorem tested75259 : Done 75259 75260 := one at75259
theorem at75260 : batch kept 75260 2 = true := by decide +kernel
theorem tested75260 : Done 75260 75262 := lane at75260
theorem at75262 : batch kept 75262 2 = true := by decide +kernel
theorem tested75262 : Done 75262 75264 := lane at75262
theorem at75264 : job kept 75264 = true := by decide +kernel
theorem tested75264 : Done 75264 75265 := one at75264
theorem at75265p0 : part 75265 0 = true := by decide +kernel
theorem at75265p1 : part 75265 1 = true := by decide +kernel
theorem at75265p2 : part 75265 2 = true := by decide +kernel
theorem at75265p3 : part 75265 3 = true := by decide +kernel
theorem tested75265 : Done 75265 75266 := one (join at75265p0 at75265p1 at75265p2 at75265p3)
theorem at75266 : batch kept 75266 2 = true := by decide +kernel
theorem tested75266 : Done 75266 75268 := lane at75266
theorem at75268 : job kept 75268 = true := by decide +kernel
theorem tested75268 : Done 75268 75269 := one at75268
theorem at75269 : batch kept 75269 2 = true := by decide +kernel
theorem tested75269 : Done 75269 75271 := lane at75269
theorem at75271 : batch kept 75271 2 = true := by decide +kernel
theorem tested75271 : Done 75271 75273 := lane at75271
theorem at75273 : job kept 75273 = true := by decide +kernel
theorem tested75273 : Done 75273 75274 := one at75273
theorem at75274 : job kept 75274 = true := by decide +kernel
theorem tested75274 : Done 75274 75275 := one at75274
theorem at75275 : batch kept 75275 2 = true := by decide +kernel
theorem tested75275 : Done 75275 75277 := lane at75275
theorem at75277 : batch kept 75277 2 = true := by decide +kernel
theorem tested75277 : Done 75277 75279 := lane at75277
theorem at75279 : job kept 75279 = true := by decide +kernel
theorem tested75279 : Done 75279 75280 := one at75279
theorem at75280p0 : part 75280 0 = true := by decide +kernel
theorem at75280p1 : part 75280 1 = true := by decide +kernel
theorem at75280p2 : part 75280 2 = true := by decide +kernel
theorem at75280p3 : part 75280 3 = true := by decide +kernel
theorem tested75280 : Done 75280 75281 := one (join at75280p0 at75280p1 at75280p2 at75280p3)
theorem at75281 : batch kept 75281 2 = true := by decide +kernel
theorem tested75281 : Done 75281 75283 := lane at75281
theorem at75283 : batch kept 75283 2 = true := by decide +kernel
theorem tested75283 : Done 75283 75285 := lane at75283
theorem at75285 : job kept 75285 = true := by decide +kernel
theorem tested75285 : Done 75285 75286 := one at75285
theorem at75286 : job kept 75286 = true := by decide +kernel
theorem tested75286 : Done 75286 75287 := one at75286
theorem at75287 : batch kept 75287 2 = true := by decide +kernel
theorem tested75287 : Done 75287 75289 := lane at75287
theorem at75289p0 : part 75289 0 = true := by decide +kernel
theorem at75289p1 : part 75289 1 = true := by decide +kernel
theorem at75289p2 : part 75289 2 = true := by decide +kernel
theorem at75289p3 : part 75289 3 = true := by decide +kernel
theorem tested75289 : Done 75289 75290 := one (join at75289p0 at75289p1 at75289p2 at75289p3)
theorem at75290 : batch kept 75290 2 = true := by decide +kernel
theorem tested75290 : Done 75290 75292 := lane at75290
theorem at75292 : batch kept 75292 2 = true := by decide +kernel
theorem tested75292 : Done 75292 75294 := lane at75292
theorem at75294 : job kept 75294 = true := by decide +kernel
theorem tested75294 : Done 75294 75295 := one at75294
theorem at75295 : batch kept 75295 2 = true := by decide +kernel
theorem tested75295 : Done 75295 75297 := lane at75295
theorem at75297 : job kept 75297 = true := by decide +kernel
theorem tested75297 : Done 75297 75298 := one at75297
theorem at75298 : job kept 75298 = true := by decide +kernel
theorem tested75298 : Done 75298 75299 := one at75298
theorem at75299 : job kept 75299 = true := by decide +kernel
theorem tested75299 : Done 75299 75300 := one at75299
theorem at75300 : job kept 75300 = true := by decide +kernel
theorem tested75300 : Done 75300 75301 := one at75300
theorem at75301 : job kept 75301 = true := by decide +kernel
theorem tested75301 : Done 75301 75302 := one at75301
theorem at75302 : batch kept 75302 2 = true := by decide +kernel
theorem tested75302 : Done 75302 75304 := lane at75302
theorem at75304 : job kept 75304 = true := by decide +kernel
theorem tested75304 : Done 75304 75305 := one at75304
theorem at75305 : job kept 75305 = true := by decide +kernel
theorem tested75305 : Done 75305 75306 := one at75305
theorem at75306 : job kept 75306 = true := by decide +kernel
theorem tested75306 : Done 75306 75307 := one at75306
theorem at75307 : batch kept 75307 2 = true := by decide +kernel
theorem tested75307 : Done 75307 75309 := lane at75307
theorem at75309 : job kept 75309 = true := by decide +kernel
theorem tested75309 : Done 75309 75310 := one at75309
theorem at75310 : batch kept 75310 2 = true := by decide +kernel
theorem tested75310 : Done 75310 75312 := lane at75310
theorem at75312 : job kept 75312 = true := by decide +kernel
theorem tested75312 : Done 75312 75313 := one at75312
theorem at75313 : job kept 75313 = true := by decide +kernel
theorem tested75313 : Done 75313 75314 := one at75313
theorem at75314 : batch kept 75314 2 = true := by decide +kernel
theorem tested75314 : Done 75314 75316 := lane at75314
theorem at75316 : job kept 75316 = true := by decide +kernel
theorem tested75316 : Done 75316 75317 := one at75316
theorem at75317 : batch kept 75317 2 = true := by decide +kernel
theorem tested75317 : Done 75317 75319 := lane at75317
theorem at75319 : job kept 75319 = true := by decide +kernel
theorem tested75319 : Done 75319 75320 := one at75319
theorem at75320 : job kept 75320 = true := by decide +kernel
theorem tested75320 : Done 75320 75321 := one at75320
theorem at75321 : job kept 75321 = true := by decide +kernel
theorem tested75321 : Done 75321 75322 := one at75321
theorem at75322 : job kept 75322 = true := by decide +kernel
theorem tested75322 : Done 75322 75323 := one at75322
theorem at75323 : batch kept 75323 2 = true := by decide +kernel
theorem tested75323 : Done 75323 75325 := lane at75323
theorem at75325 : batch kept 75325 3 = true := by decide +kernel
theorem tested75325 : Done 75325 75328 := lane at75325
theorem at75328 : job kept 75328 = true := by decide +kernel
theorem tested75328 : Done 75328 75329 := one at75328
theorem at75329 : job kept 75329 = true := by decide +kernel
theorem tested75329 : Done 75329 75330 := one at75329
theorem at75330 : job kept 75330 = true := by decide +kernel
theorem tested75330 : Done 75330 75331 := one at75330
theorem at75331 : batch kept 75331 3 = true := by decide +kernel
theorem tested75331 : Done 75331 75334 := lane at75331
theorem at75334 : job kept 75334 = true := by decide +kernel
theorem tested75334 : Done 75334 75335 := one at75334
theorem at75335 : job kept 75335 = true := by decide +kernel
theorem tested75335 : Done 75335 75336 := one at75335
theorem at75336 : job kept 75336 = true := by decide +kernel
theorem tested75336 : Done 75336 75337 := one at75336
theorem at75337 : job kept 75337 = true := by decide +kernel
theorem tested75337 : Done 75337 75338 := one at75337
theorem at75338 : batch kept 75338 2 = true := by decide +kernel
theorem tested75338 : Done 75338 75340 := lane at75338
theorem at75340p0 : part 75340 0 = true := by decide +kernel
theorem at75340p1 : part 75340 1 = true := by decide +kernel
theorem at75340p2 : part 75340 2 = true := by decide +kernel
theorem at75340p3 : part 75340 3 = true := by decide +kernel
theorem tested75340 : Done 75340 75341 := one (join at75340p0 at75340p1 at75340p2 at75340p3)
theorem at75341 : batch kept 75341 2 = true := by decide +kernel
theorem tested75341 : Done 75341 75343 := lane at75341
theorem at75343 : batch kept 75343 2 = true := by decide +kernel
theorem tested75343 : Done 75343 75345 := lane at75343
theorem at75345 : job kept 75345 = true := by decide +kernel
theorem tested75345 : Done 75345 75346 := one at75345
theorem at75346 : job kept 75346 = true := by decide +kernel
theorem tested75346 : Done 75346 75347 := one at75346
theorem at75347 : batch kept 75347 2 = true := by decide +kernel
theorem tested75347 : Done 75347 75349 := lane at75347
theorem at75349 : job kept 75349 = true := by decide +kernel
theorem tested75349 : Done 75349 75350 := one at75349
theorem at75350 : batch kept 75350 2 = true := by decide +kernel
theorem tested75350 : Done 75350 75352 := lane at75350
theorem at75352 : job kept 75352 = true := by decide +kernel
theorem tested75352 : Done 75352 75353 := one at75352
theorem at75353 : job kept 75353 = true := by decide +kernel
theorem tested75353 : Done 75353 75354 := one at75353
theorem at75354 : job kept 75354 = true := by decide +kernel
theorem tested75354 : Done 75354 75355 := one at75354
theorem at75355 : batch kept 75355 2 = true := by decide +kernel
theorem tested75355 : Done 75355 75357 := lane at75355
theorem at75357 : batch kept 75357 3 = true := by decide +kernel
theorem tested75357 : Done 75357 75360 := lane at75357
theorem at75360 : job kept 75360 = true := by decide +kernel
theorem tested75360 : Done 75360 75361 := one at75360
theorem at75361p0 : part 75361 0 = true := by decide +kernel
theorem at75361p1 : part 75361 1 = true := by decide +kernel
theorem at75361p2 : part 75361 2 = true := by decide +kernel
theorem at75361p3 : part 75361 3 = true := by decide +kernel
theorem tested75361 : Done 75361 75362 := one (join at75361p0 at75361p1 at75361p2 at75361p3)
theorem at75362 : batch kept 75362 2 = true := by decide +kernel
theorem tested75362 : Done 75362 75364 := lane at75362
theorem at75364p0 : part 75364 0 = true := by decide +kernel
theorem at75364p1 : part 75364 1 = true := by decide +kernel
theorem at75364p2 : part 75364 2 = true := by decide +kernel
theorem at75364p3 : part 75364 3 = true := by decide +kernel
theorem tested75364 : Done 75364 75365 := one (join at75364p0 at75364p1 at75364p2 at75364p3)
theorem at75365 : batch kept 75365 3 = true := by decide +kernel
theorem tested75365 : Done 75365 75368 := lane at75365
theorem at75368 : job kept 75368 = true := by decide +kernel
theorem tested75368 : Done 75368 75369 := one at75368
theorem at75369 : job kept 75369 = true := by decide +kernel
theorem tested75369 : Done 75369 75370 := one at75369
theorem at75370 : job kept 75370 = true := by decide +kernel
theorem tested75370 : Done 75370 75371 := one at75370
theorem at75371 : batch kept 75371 2 = true := by decide +kernel
theorem tested75371 : Done 75371 75373 := lane at75371
theorem at75373 : batch kept 75373 3 = true := by decide +kernel
theorem tested75373 : Done 75373 75376 := lane at75373
theorem at75376 : job kept 75376 = true := by decide +kernel
theorem tested75376 : Done 75376 75377 := one at75376
theorem at75377 : batch kept 75377 2 = true := by decide +kernel
theorem tested75377 : Done 75377 75379 := lane at75377
theorem at75379 : batch kept 75379 2 = true := by decide +kernel
theorem tested75379 : Done 75379 75381 := lane at75379
theorem at75381 : job kept 75381 = true := by decide +kernel
theorem tested75381 : Done 75381 75382 := one at75381
theorem at75382 : job kept 75382 = true := by decide +kernel
theorem tested75382 : Done 75382 75383 := one at75382
theorem at75383 : job kept 75383 = true := by decide +kernel
theorem tested75383 : Done 75383 75384 := one at75383
theorem at75384 : job kept 75384 = true := by decide +kernel
theorem tested75384 : Done 75384 75385 := one at75384
theorem at75385p0 : part 75385 0 = true := by decide +kernel
theorem at75385p1 : part 75385 1 = true := by decide +kernel
theorem at75385p2 : part 75385 2 = true := by decide +kernel
theorem at75385p3 : part 75385 3 = true := by decide +kernel
theorem tested75385 : Done 75385 75386 := one (join at75385p0 at75385p1 at75385p2 at75385p3)

theorem page75026 : Done 75026 75386 :=
  (pair (pair (pair (pair (pair (pair (pair tested75026 (pair tested75028 tested75029)) (pair (pair tested75031 tested75033) (pair tested75034 tested75035))) (pair (pair (pair tested75037 tested75039) (pair tested75040 tested75041)) (pair (pair tested75042 tested75044) (pair tested75046 tested75047)))) (pair (pair (pair (pair tested75048 tested75049) (pair tested75050 tested75052)) (pair (pair tested75054 tested75055) (pair tested75056 tested75057))) (pair (pair (pair tested75058 tested75060) (pair tested75061 tested75064)) (pair (pair tested75065 tested75066) (pair tested75067 tested75069))))) (pair (pair (pair (pair tested75070 (pair tested75071 tested75073)) (pair (pair tested75074 tested75076) (pair tested75077 tested75080))) (pair (pair (pair tested75081 tested75082) (pair tested75084 tested75085)) (pair (pair tested75088 tested75089) (pair tested75090 tested75091)))) (pair (pair (pair (pair tested75092 tested75094) (pair tested75095 tested75097)) (pair (pair tested75098 tested75100) (pair tested75101 tested75103))) (pair (pair (pair tested75105 tested75106) (pair tested75107 tested75109)) (pair (pair tested75110 tested75112) (pair tested75113 tested75115)))))) (pair (pair (pair (pair (pair tested75117 (pair tested75118 tested75119)) (pair (pair tested75120 tested75121) (pair tested75122 tested75124))) (pair (pair (pair tested75125 tested75126) (pair tested75127 tested75129)) (pair (pair tested75130 tested75131) (pair tested75133 tested75136)))) (pair (pair (pair (pair tested75137 tested75139) (pair tested75140 tested75142)) (pair (pair tested75144 tested75145) (pair tested75146 tested75148))) (pair (pair (pair tested75150 tested75151) (pair tested75152 tested75153)) (pair (pair tested75154 tested75155) (pair tested75156 tested75157))))) (pair (pair (pair (pair (pair tested75160 tested75161) (pair tested75163 tested75165)) (pair (pair tested75166 tested75167) (pair tested75169 tested75170))) (pair (pair (pair tested75172 tested75173) (pair tested75174 tested75175)) (pair (pair tested75176 tested75178) (pair tested75180 tested75181)))) (pair (pair (pair (pair tested75182 tested75184) (pair tested75185 tested75186)) (pair (pair tested75187 tested75189) (pair tested75190 tested75192))) (pair (pair (pair tested75193 tested75194) (pair tested75196 tested75197)) (pair (pair tested75200 tested75201) (pair tested75202 tested75203))))))) (pair (pair (pair (pair (pair (pair tested75204 (pair tested75205 tested75208)) (pair (pair tested75209 tested75210) (pair tested75211 tested75214))) (pair (pair (pair tested75215 tested75216) (pair tested75217 tested75218)) (pair (pair tested75220 tested75221) (pair tested75224 tested75225)))) (pair (pair (pair (pair tested75226 tested75227) (pair tested75228 tested75229)) (pair (pair tested75231 tested75232) (pair tested75233 tested75235))) (pair (pair (pair tested75236 tested75238) (pair tested75239 tested75241)) (pair (pair tested75242 tested75244) (pair tested75245 tested75247))))) (pair (pair (pair (pair tested75249 (pair tested75250 tested75251)) (pair (pair tested75253 tested75256) (pair tested75257 tested75259))) (pair (pair (pair tested75260 tested75262) (pair tested75264 tested75265)) (pair (pair tested75266 tested75268) (pair tested75269 tested75271)))) (pair (pair (pair (pair tested75273 tested75274) (pair tested75275 tested75277)) (pair (pair tested75279 tested75280) (pair tested75281 tested75283))) (pair (pair (pair tested75285 tested75286) (pair tested75287 tested75289)) (pair (pair tested75290 tested75292) (pair tested75294 tested75295)))))) (pair (pair (pair (pair (pair tested75297 (pair tested75298 tested75299)) (pair (pair tested75300 tested75301) (pair tested75302 tested75304))) (pair (pair (pair tested75305 tested75306) (pair tested75307 tested75309)) (pair (pair tested75310 tested75312) (pair tested75313 tested75314)))) (pair (pair (pair (pair tested75316 tested75317) (pair tested75319 tested75320)) (pair (pair tested75321 tested75322) (pair tested75323 tested75325))) (pair (pair (pair tested75328 tested75329) (pair tested75330 tested75331)) (pair (pair tested75334 tested75335) (pair tested75336 tested75337))))) (pair (pair (pair (pair (pair tested75338 tested75340) (pair tested75341 tested75343)) (pair (pair tested75345 tested75346) (pair tested75347 tested75349))) (pair (pair (pair tested75350 tested75352) (pair tested75353 tested75354)) (pair (pair tested75355 tested75357) (pair tested75360 tested75361)))) (pair (pair (pair (pair tested75362 tested75364) (pair tested75365 tested75368)) (pair (pair tested75369 tested75370) (pair tested75371 tested75373))) (pair (pair (pair tested75376 tested75377) (pair tested75379 tested75381)) (pair (pair tested75382 tested75383) (pair tested75384 tested75385))))))))

end A366724.Junco
#print axioms A366724.Junco.page75026
