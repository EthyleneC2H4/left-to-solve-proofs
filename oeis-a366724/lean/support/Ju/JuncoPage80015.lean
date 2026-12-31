import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at80015 : job kept 80015 = true := by decide +kernel
theorem tested80015 : Done 80015 80016 := one at80015
theorem at80016 : job kept 80016 = true := by decide +kernel
theorem tested80016 : Done 80016 80017 := one at80016
theorem at80017 : job kept 80017 = true := by decide +kernel
theorem tested80017 : Done 80017 80018 := one at80017
theorem at80018 : batch kept 80018 2 = true := by decide +kernel
theorem tested80018 : Done 80018 80020 := lane at80018
theorem at80020 : job kept 80020 = true := by decide +kernel
theorem tested80020 : Done 80020 80021 := one at80020
theorem at80021 : batch kept 80021 3 = true := by decide +kernel
theorem tested80021 : Done 80021 80024 := lane at80021
theorem at80024 : job kept 80024 = true := by decide +kernel
theorem tested80024 : Done 80024 80025 := one at80024
theorem at80025 : job kept 80025 = true := by decide +kernel
theorem tested80025 : Done 80025 80026 := one at80025
theorem at80026 : job kept 80026 = true := by decide +kernel
theorem tested80026 : Done 80026 80027 := one at80026
theorem at80027 : batch kept 80027 3 = true := by decide +kernel
theorem tested80027 : Done 80027 80030 := lane at80027
theorem at80030 : batch kept 80030 2 = true := by decide +kernel
theorem tested80030 : Done 80030 80032 := lane at80030
theorem at80032 : job kept 80032 = true := by decide +kernel
theorem tested80032 : Done 80032 80033 := one at80032
theorem at80033 : batch kept 80033 2 = true := by decide +kernel
theorem tested80033 : Done 80033 80035 := lane at80033
theorem at80035 : batch kept 80035 3 = true := by decide +kernel
theorem tested80035 : Done 80035 80038 := lane at80035
theorem at80038 : batch kept 80038 2 = true := by decide +kernel
theorem tested80038 : Done 80038 80040 := lane at80038
theorem at80040 : job kept 80040 = true := by decide +kernel
theorem tested80040 : Done 80040 80041 := one at80040
theorem at80041p0 : part 80041 0 = true := by decide +kernel
theorem at80041p1 : part 80041 1 = true := by decide +kernel
theorem at80041p2 : part 80041 2 = true := by decide +kernel
theorem at80041p3 : part 80041 3 = true := by decide +kernel
theorem tested80041 : Done 80041 80042 := one (join at80041p0 at80041p1 at80041p2 at80041p3)
theorem at80042 : batch kept 80042 2 = true := by decide +kernel
theorem tested80042 : Done 80042 80044 := lane at80042
theorem at80044p0 : part 80044 0 = true := by decide +kernel
theorem at80044p1 : part 80044 1 = true := by decide +kernel
theorem at80044p2 : part 80044 2 = true := by decide +kernel
theorem at80044p3 : part 80044 3 = true := by decide +kernel
theorem tested80044 : Done 80044 80045 := one (join at80044p0 at80044p1 at80044p2 at80044p3)
theorem at80045 : batch kept 80045 2 = true := by decide +kernel
theorem tested80045 : Done 80045 80047 := lane at80045
theorem at80047 : batch kept 80047 2 = true := by decide +kernel
theorem tested80047 : Done 80047 80049 := lane at80047
theorem at80049 : job kept 80049 = true := by decide +kernel
theorem tested80049 : Done 80049 80050 := one at80049
theorem at80050 : batch kept 80050 2 = true := by decide +kernel
theorem tested80050 : Done 80050 80052 := lane at80050
theorem at80052 : batch kept 80052 2 = true := by decide +kernel
theorem tested80052 : Done 80052 80054 := lane at80052
theorem at80054 : batch kept 80054 2 = true := by decide +kernel
theorem tested80054 : Done 80054 80056 := lane at80054
theorem at80056 : job kept 80056 = true := by decide +kernel
theorem tested80056 : Done 80056 80057 := one at80056
theorem at80057 : batch kept 80057 2 = true := by decide +kernel
theorem tested80057 : Done 80057 80059 := lane at80057
theorem at80059 : batch kept 80059 2 = true := by decide +kernel
theorem tested80059 : Done 80059 80061 := lane at80059
theorem at80061 : job kept 80061 = true := by decide +kernel
theorem tested80061 : Done 80061 80062 := one at80061
theorem at80062 : batch kept 80062 2 = true := by decide +kernel
theorem tested80062 : Done 80062 80064 := lane at80062
theorem at80064 : job kept 80064 = true := by decide +kernel
theorem tested80064 : Done 80064 80065 := one at80064
theorem at80065p0 : part 80065 0 = true := by decide +kernel
theorem at80065p1 : part 80065 1 = true := by decide +kernel
theorem at80065p2 : part 80065 2 = true := by decide +kernel
theorem at80065p3 : part 80065 3 = true := by decide +kernel
theorem tested80065 : Done 80065 80066 := one (join at80065p0 at80065p1 at80065p2 at80065p3)
theorem at80066 : batch kept 80066 2 = true := by decide +kernel
theorem tested80066 : Done 80066 80068 := lane at80066
theorem at80068 : job kept 80068 = true := by decide +kernel
theorem tested80068 : Done 80068 80069 := one at80068
theorem at80069 : batch kept 80069 2 = true := by decide +kernel
theorem tested80069 : Done 80069 80071 := lane at80069
theorem at80071 : batch kept 80071 2 = true := by decide +kernel
theorem tested80071 : Done 80071 80073 := lane at80071
theorem at80073 : job kept 80073 = true := by decide +kernel
theorem tested80073 : Done 80073 80074 := one at80073
theorem at80074 : job kept 80074 = true := by decide +kernel
theorem tested80074 : Done 80074 80075 := one at80074
theorem at80075 : batch kept 80075 2 = true := by decide +kernel
theorem tested80075 : Done 80075 80077 := lane at80075
theorem at80077 : batch kept 80077 3 = true := by decide +kernel
theorem tested80077 : Done 80077 80080 := lane at80077
theorem at80080 : job kept 80080 = true := by decide +kernel
theorem tested80080 : Done 80080 80081 := one at80080
theorem at80081 : job kept 80081 = true := by decide +kernel
theorem tested80081 : Done 80081 80082 := one at80081
theorem at80082 : batch kept 80082 3 = true := by decide +kernel
theorem tested80082 : Done 80082 80085 := lane at80082
theorem at80085 : job kept 80085 = true := by decide +kernel
theorem tested80085 : Done 80085 80086 := one at80085
theorem at80086 : job kept 80086 = true := by decide +kernel
theorem tested80086 : Done 80086 80087 := one at80086
theorem at80087 : batch kept 80087 2 = true := by decide +kernel
theorem tested80087 : Done 80087 80089 := lane at80087
theorem at80089p0 : part 80089 0 = true := by decide +kernel
theorem at80089p1 : part 80089 1 = true := by decide +kernel
theorem at80089p2 : part 80089 2 = true := by decide +kernel
theorem at80089p3 : part 80089 3 = true := by decide +kernel
theorem tested80089 : Done 80089 80090 := one (join at80089p0 at80089p1 at80089p2 at80089p3)
theorem at80090 : batch kept 80090 2 = true := by decide +kernel
theorem tested80090 : Done 80090 80092 := lane at80090
theorem at80092 : batch kept 80092 2 = true := by decide +kernel
theorem tested80092 : Done 80092 80094 := lane at80092
theorem at80094 : job kept 80094 = true := by decide +kernel
theorem tested80094 : Done 80094 80095 := one at80094
theorem at80095 : job kept 80095 = true := by decide +kernel
theorem tested80095 : Done 80095 80096 := one at80095
theorem at80096 : job kept 80096 = true := by decide +kernel
theorem tested80096 : Done 80096 80097 := one at80096
theorem at80097 : job kept 80097 = true := by decide +kernel
theorem tested80097 : Done 80097 80098 := one at80097
theorem at80098 : batch kept 80098 2 = true := by decide +kernel
theorem tested80098 : Done 80098 80100 := lane at80098
theorem at80100 : job kept 80100 = true := by decide +kernel
theorem tested80100 : Done 80100 80101 := one at80100
theorem at80101 : batch kept 80101 3 = true := by decide +kernel
theorem tested80101 : Done 80101 80104 := lane at80101
theorem at80104 : job kept 80104 = true := by decide +kernel
theorem tested80104 : Done 80104 80105 := one at80104
theorem at80105 : batch kept 80105 2 = true := by decide +kernel
theorem tested80105 : Done 80105 80107 := lane at80105
theorem at80107 : batch kept 80107 3 = true := by decide +kernel
theorem tested80107 : Done 80107 80110 := lane at80107
theorem at80110 : job kept 80110 = true := by decide +kernel
theorem tested80110 : Done 80110 80111 := one at80110
theorem at80111 : batch kept 80111 2 = true := by decide +kernel
theorem tested80111 : Done 80111 80113 := lane at80111
theorem at80113 : job kept 80113 = true := by decide +kernel
theorem tested80113 : Done 80113 80114 := one at80113
theorem at80114 : batch kept 80114 2 = true := by decide +kernel
theorem tested80114 : Done 80114 80116 := lane at80114
theorem at80116p0 : part 80116 0 = true := by decide +kernel
theorem at80116p1 : part 80116 1 = true := by decide +kernel
theorem at80116p2 : part 80116 2 = true := by decide +kernel
theorem at80116p3 : part 80116 3 = true := by decide +kernel
theorem tested80116 : Done 80116 80117 := one (join at80116p0 at80116p1 at80116p2 at80116p3)
theorem at80117 : batch kept 80117 3 = true := by decide +kernel
theorem tested80117 : Done 80117 80120 := lane at80117
theorem at80120 : job kept 80120 = true := by decide +kernel
theorem tested80120 : Done 80120 80121 := one at80120
theorem at80121 : job kept 80121 = true := by decide +kernel
theorem tested80121 : Done 80121 80122 := one at80121
theorem at80122 : batch kept 80122 2 = true := by decide +kernel
theorem tested80122 : Done 80122 80124 := lane at80122
theorem at80124 : job kept 80124 = true := by decide +kernel
theorem tested80124 : Done 80124 80125 := one at80124
theorem at80125 : batch kept 80125 3 = true := by decide +kernel
theorem tested80125 : Done 80125 80128 := lane at80125
theorem at80128 : job kept 80128 = true := by decide +kernel
theorem tested80128 : Done 80128 80129 := one at80128
theorem at80129 : batch kept 80129 2 = true := by decide +kernel
theorem tested80129 : Done 80129 80131 := lane at80129
theorem at80131 : batch kept 80131 2 = true := by decide +kernel
theorem tested80131 : Done 80131 80133 := lane at80131
theorem at80133 : job kept 80133 = true := by decide +kernel
theorem tested80133 : Done 80133 80134 := one at80133
theorem at80134 : job kept 80134 = true := by decide +kernel
theorem tested80134 : Done 80134 80135 := one at80134
theorem at80135 : batch kept 80135 2 = true := by decide +kernel
theorem tested80135 : Done 80135 80137 := lane at80135
theorem at80137 : job kept 80137 = true := by decide +kernel
theorem tested80137 : Done 80137 80138 := one at80137
theorem at80138 : batch kept 80138 2 = true := by decide +kernel
theorem tested80138 : Done 80138 80140 := lane at80138
theorem at80140 : job kept 80140 = true := by decide +kernel
theorem tested80140 : Done 80140 80141 := one at80140
theorem at80141 : batch kept 80141 3 = true := by decide +kernel
theorem tested80141 : Done 80141 80144 := lane at80141
theorem at80144 : job kept 80144 = true := by decide +kernel
theorem tested80144 : Done 80144 80145 := one at80144
theorem at80145 : job kept 80145 = true := by decide +kernel
theorem tested80145 : Done 80145 80146 := one at80145
theorem at80146 : job kept 80146 = true := by decide +kernel
theorem tested80146 : Done 80146 80147 := one at80146
theorem at80147 : batch kept 80147 2 = true := by decide +kernel
theorem tested80147 : Done 80147 80149 := lane at80147
theorem at80149 : batch kept 80149 2 = true := by decide +kernel
theorem tested80149 : Done 80149 80151 := lane at80149
theorem at80151 : job kept 80151 = true := by decide +kernel
theorem tested80151 : Done 80151 80152 := one at80151
theorem at80152 : job kept 80152 = true := by decide +kernel
theorem tested80152 : Done 80152 80153 := one at80152
theorem at80153 : batch kept 80153 2 = true := by decide +kernel
theorem tested80153 : Done 80153 80155 := lane at80153
theorem at80155 : batch kept 80155 3 = true := by decide +kernel
theorem tested80155 : Done 80155 80158 := lane at80155
theorem at80158 : batch kept 80158 2 = true := by decide +kernel
theorem tested80158 : Done 80158 80160 := lane at80158
theorem at80160 : job kept 80160 = true := by decide +kernel
theorem tested80160 : Done 80160 80161 := one at80160
theorem at80161p0 : part 80161 0 = true := by decide +kernel
theorem at80161p1 : part 80161 1 = true := by decide +kernel
theorem at80161p2 : part 80161 2 = true := by decide +kernel
theorem at80161p3 : part 80161 3 = true := by decide +kernel
theorem tested80161 : Done 80161 80162 := one (join at80161p0 at80161p1 at80161p2 at80161p3)
theorem at80162 : batch kept 80162 2 = true := by decide +kernel
theorem tested80162 : Done 80162 80164 := lane at80162
theorem at80164 : job kept 80164 = true := by decide +kernel
theorem tested80164 : Done 80164 80165 := one at80164
theorem at80165 : batch kept 80165 2 = true := by decide +kernel
theorem tested80165 : Done 80165 80167 := lane at80165
theorem at80167 : batch kept 80167 2 = true := by decide +kernel
theorem tested80167 : Done 80167 80169 := lane at80167
theorem at80169 : job kept 80169 = true := by decide +kernel
theorem tested80169 : Done 80169 80170 := one at80169
theorem at80170 : job kept 80170 = true := by decide +kernel
theorem tested80170 : Done 80170 80171 := one at80170
theorem at80171 : batch kept 80171 2 = true := by decide +kernel
theorem tested80171 : Done 80171 80173 := lane at80171
theorem at80173 : batch kept 80173 3 = true := by decide +kernel
theorem tested80173 : Done 80173 80176 := lane at80173
theorem at80176 : job kept 80176 = true := by decide +kernel
theorem tested80176 : Done 80176 80177 := one at80176
theorem at80177 : batch kept 80177 2 = true := by decide +kernel
theorem tested80177 : Done 80177 80179 := lane at80177
theorem at80179 : job kept 80179 = true := by decide +kernel
theorem tested80179 : Done 80179 80180 := one at80179
theorem at80180 : batch kept 80180 2 = true := by decide +kernel
theorem tested80180 : Done 80180 80182 := lane at80180
theorem at80182 : batch kept 80182 2 = true := by decide +kernel
theorem tested80182 : Done 80182 80184 := lane at80182
theorem at80184 : job kept 80184 = true := by decide +kernel
theorem tested80184 : Done 80184 80185 := one at80184
theorem at80185 : job kept 80185 = true := by decide +kernel
theorem tested80185 : Done 80185 80186 := one at80185
theorem at80186 : batch kept 80186 2 = true := by decide +kernel
theorem tested80186 : Done 80186 80188 := lane at80186
theorem at80188 : batch kept 80188 2 = true := by decide +kernel
theorem tested80188 : Done 80188 80190 := lane at80188
theorem at80190 : job kept 80190 = true := by decide +kernel
theorem tested80190 : Done 80190 80191 := one at80190
theorem at80191 : batch kept 80191 2 = true := by decide +kernel
theorem tested80191 : Done 80191 80193 := lane at80191
theorem at80193 : job kept 80193 = true := by decide +kernel
theorem tested80193 : Done 80193 80194 := one at80193
theorem at80194 : job kept 80194 = true := by decide +kernel
theorem tested80194 : Done 80194 80195 := one at80194
theorem at80195 : job kept 80195 = true := by decide +kernel
theorem tested80195 : Done 80195 80196 := one at80195
theorem at80196 : job kept 80196 = true := by decide +kernel
theorem tested80196 : Done 80196 80197 := one at80196
theorem at80197 : batch kept 80197 3 = true := by decide +kernel
theorem tested80197 : Done 80197 80200 := lane at80197
theorem at80200 : job kept 80200 = true := by decide +kernel
theorem tested80200 : Done 80200 80201 := one at80200
theorem at80201 : batch kept 80201 2 = true := by decide +kernel
theorem tested80201 : Done 80201 80203 := lane at80201
theorem at80203 : batch kept 80203 3 = true := by decide +kernel
theorem tested80203 : Done 80203 80206 := lane at80203
theorem at80206 : job kept 80206 = true := by decide +kernel
theorem tested80206 : Done 80206 80207 := one at80206
theorem at80207 : batch kept 80207 2 = true := by decide +kernel
theorem tested80207 : Done 80207 80209 := lane at80207
theorem at80209p0 : part 80209 0 = true := by decide +kernel
theorem at80209p1 : part 80209 1 = true := by decide +kernel
theorem at80209p2 : part 80209 2 = true := by decide +kernel
theorem at80209p3 : part 80209 3 = true := by decide +kernel
theorem tested80209 : Done 80209 80210 := one (join at80209p0 at80209p1 at80209p2 at80209p3)
theorem at80210 : batch kept 80210 2 = true := by decide +kernel
theorem tested80210 : Done 80210 80212 := lane at80210
theorem at80212 : job kept 80212 = true := by decide +kernel
theorem tested80212 : Done 80212 80213 := one at80212
theorem at80213 : job kept 80213 = true := by decide +kernel
theorem tested80213 : Done 80213 80214 := one at80213
theorem at80214 : job kept 80214 = true := by decide +kernel
theorem tested80214 : Done 80214 80215 := one at80214
theorem at80215 : batch kept 80215 2 = true := by decide +kernel
theorem tested80215 : Done 80215 80217 := lane at80215
theorem at80217 : job kept 80217 = true := by decide +kernel
theorem tested80217 : Done 80217 80218 := one at80217
theorem at80218 : batch kept 80218 2 = true := by decide +kernel
theorem tested80218 : Done 80218 80220 := lane at80218
theorem at80220 : job kept 80220 = true := by decide +kernel
theorem tested80220 : Done 80220 80221 := one at80220
theorem at80221 : batch kept 80221 2 = true := by decide +kernel
theorem tested80221 : Done 80221 80223 := lane at80221
theorem at80223 : job kept 80223 = true := by decide +kernel
theorem tested80223 : Done 80223 80224 := one at80223
theorem at80224 : job kept 80224 = true := by decide +kernel
theorem tested80224 : Done 80224 80225 := one at80224
theorem at80225 : job kept 80225 = true := by decide +kernel
theorem tested80225 : Done 80225 80226 := one at80225
theorem at80226 : job kept 80226 = true := by decide +kernel
theorem tested80226 : Done 80226 80227 := one at80226
theorem at80227 : batch kept 80227 3 = true := by decide +kernel
theorem tested80227 : Done 80227 80230 := lane at80227
theorem at80230 : batch kept 80230 2 = true := by decide +kernel
theorem tested80230 : Done 80230 80232 := lane at80230
theorem at80232 : job kept 80232 = true := by decide +kernel
theorem tested80232 : Done 80232 80233 := one at80232
theorem at80233 : job kept 80233 = true := by decide +kernel
theorem tested80233 : Done 80233 80234 := one at80233
theorem at80234 : batch kept 80234 2 = true := by decide +kernel
theorem tested80234 : Done 80234 80236 := lane at80234
theorem at80236p0 : part 80236 0 = true := by decide +kernel
theorem at80236p1 : part 80236 1 = true := by decide +kernel
theorem at80236p2 : part 80236 2 = true := by decide +kernel
theorem at80236p3 : part 80236 3 = true := by decide +kernel
theorem tested80236 : Done 80236 80237 := one (join at80236p0 at80236p1 at80236p2 at80236p3)
theorem at80237 : batch kept 80237 3 = true := by decide +kernel
theorem tested80237 : Done 80237 80240 := lane at80237
theorem at80240 : job kept 80240 = true := by decide +kernel
theorem tested80240 : Done 80240 80241 := one at80240
theorem at80241 : job kept 80241 = true := by decide +kernel
theorem tested80241 : Done 80241 80242 := one at80241
theorem at80242 : batch kept 80242 2 = true := by decide +kernel
theorem tested80242 : Done 80242 80244 := lane at80242
theorem at80244 : job kept 80244 = true := by decide +kernel
theorem tested80244 : Done 80244 80245 := one at80244
theorem at80245 : batch kept 80245 3 = true := by decide +kernel
theorem tested80245 : Done 80245 80248 := lane at80245
theorem at80248 : job kept 80248 = true := by decide +kernel
theorem tested80248 : Done 80248 80249 := one at80248
theorem at80249 : job kept 80249 = true := by decide +kernel
theorem tested80249 : Done 80249 80250 := one at80249
theorem at80250 : job kept 80250 = true := by decide +kernel
theorem tested80250 : Done 80250 80251 := one at80250
theorem at80251 : batch kept 80251 3 = true := by decide +kernel
theorem tested80251 : Done 80251 80254 := lane at80251
theorem at80254 : job kept 80254 = true := by decide +kernel
theorem tested80254 : Done 80254 80255 := one at80254
theorem at80255 : job kept 80255 = true := by decide +kernel
theorem tested80255 : Done 80255 80256 := one at80255
theorem at80256 : job kept 80256 = true := by decide +kernel
theorem tested80256 : Done 80256 80257 := one at80256
theorem at80257 : job kept 80257 = true := by decide +kernel
theorem tested80257 : Done 80257 80258 := one at80257
theorem at80258 : batch kept 80258 2 = true := by decide +kernel
theorem tested80258 : Done 80258 80260 := lane at80258
theorem at80260 : job kept 80260 = true := by decide +kernel
theorem tested80260 : Done 80260 80261 := one at80260
theorem at80261 : batch kept 80261 3 = true := by decide +kernel
theorem tested80261 : Done 80261 80264 := lane at80261
theorem at80264 : job kept 80264 = true := by decide +kernel
theorem tested80264 : Done 80264 80265 := one at80264
theorem at80265 : job kept 80265 = true := by decide +kernel
theorem tested80265 : Done 80265 80266 := one at80265
theorem at80266 : job kept 80266 = true := by decide +kernel
theorem tested80266 : Done 80266 80267 := one at80266
theorem at80267 : batch kept 80267 2 = true := by decide +kernel
theorem tested80267 : Done 80267 80269 := lane at80267
theorem at80269 : batch kept 80269 2 = true := by decide +kernel
theorem tested80269 : Done 80269 80271 := lane at80269
theorem at80271 : job kept 80271 = true := by decide +kernel
theorem tested80271 : Done 80271 80272 := one at80271
theorem at80272 : batch kept 80272 2 = true := by decide +kernel
theorem tested80272 : Done 80272 80274 := lane at80272
theorem at80274 : job kept 80274 = true := by decide +kernel
theorem tested80274 : Done 80274 80275 := one at80274
theorem at80275 : batch kept 80275 2 = true := by decide +kernel
theorem tested80275 : Done 80275 80277 := lane at80275
theorem at80277 : job kept 80277 = true := by decide +kernel
theorem tested80277 : Done 80277 80278 := one at80277
theorem at80278 : batch kept 80278 2 = true := by decide +kernel
theorem tested80278 : Done 80278 80280 := lane at80278
theorem at80280 : job kept 80280 = true := by decide +kernel
theorem tested80280 : Done 80280 80281 := one at80280
theorem at80281p0 : part 80281 0 = true := by decide +kernel
theorem at80281p1 : part 80281 1 = true := by decide +kernel
theorem at80281p2 : part 80281 2 = true := by decide +kernel
theorem at80281p3 : part 80281 3 = true := by decide +kernel
theorem tested80281 : Done 80281 80282 := one (join at80281p0 at80281p1 at80281p2 at80281p3)
theorem at80282 : batch kept 80282 2 = true := by decide +kernel
theorem tested80282 : Done 80282 80284 := lane at80282
theorem at80284p0 : part 80284 0 = true := by decide +kernel
theorem at80284p1 : part 80284 1 = true := by decide +kernel
theorem at80284p2 : part 80284 2 = true := by decide +kernel
theorem at80284p3 : part 80284 3 = true := by decide +kernel
theorem tested80284 : Done 80284 80285 := one (join at80284p0 at80284p1 at80284p2 at80284p3)
theorem at80285 : batch kept 80285 2 = true := by decide +kernel
theorem tested80285 : Done 80285 80287 := lane at80285
theorem at80287 : batch kept 80287 2 = true := by decide +kernel
theorem tested80287 : Done 80287 80289 := lane at80287
theorem at80289 : job kept 80289 = true := by decide +kernel
theorem tested80289 : Done 80289 80290 := one at80289
theorem at80290 : batch kept 80290 2 = true := by decide +kernel
theorem tested80290 : Done 80290 80292 := lane at80290
theorem at80292 : batch kept 80292 2 = true := by decide +kernel
theorem tested80292 : Done 80292 80294 := lane at80292
theorem at80294 : batch kept 80294 2 = true := by decide +kernel
theorem tested80294 : Done 80294 80296 := lane at80294
theorem at80296p0 : part 80296 0 = true := by decide +kernel
theorem at80296p1 : part 80296 1 = true := by decide +kernel
theorem at80296p2 : part 80296 2 = true := by decide +kernel
theorem at80296p3 : part 80296 3 = true := by decide +kernel
theorem tested80296 : Done 80296 80297 := one (join at80296p0 at80296p1 at80296p2 at80296p3)
theorem at80297 : batch kept 80297 2 = true := by decide +kernel
theorem tested80297 : Done 80297 80299 := lane at80297
theorem at80299 : job kept 80299 = true := by decide +kernel
theorem tested80299 : Done 80299 80300 := one at80299
theorem at80300 : batch kept 80300 4 = true := by decide +kernel
theorem tested80300 : Done 80300 80304 := lane at80300
theorem at80304 : job kept 80304 = true := by decide +kernel
theorem tested80304 : Done 80304 80305 := one at80304
theorem at80305p0 : part 80305 0 = true := by decide +kernel
theorem at80305p1 : part 80305 1 = true := by decide +kernel
theorem at80305p2 : part 80305 2 = true := by decide +kernel
theorem at80305p3 : part 80305 3 = true := by decide +kernel
theorem tested80305 : Done 80305 80306 := one (join at80305p0 at80305p1 at80305p2 at80305p3)
theorem at80306 : batch kept 80306 2 = true := by decide +kernel
theorem tested80306 : Done 80306 80308 := lane at80306
theorem at80308 : batch kept 80308 2 = true := by decide +kernel
theorem tested80308 : Done 80308 80310 := lane at80308
theorem at80310 : job kept 80310 = true := by decide +kernel
theorem tested80310 : Done 80310 80311 := one at80310
theorem at80311 : batch kept 80311 2 = true := by decide +kernel
theorem tested80311 : Done 80311 80313 := lane at80311
theorem at80313 : job kept 80313 = true := by decide +kernel
theorem tested80313 : Done 80313 80314 := one at80313
theorem at80314 : job kept 80314 = true := by decide +kernel
theorem tested80314 : Done 80314 80315 := one at80314
theorem at80315 : batch kept 80315 2 = true := by decide +kernel
theorem tested80315 : Done 80315 80317 := lane at80315
theorem at80317 : batch kept 80317 3 = true := by decide +kernel
theorem tested80317 : Done 80317 80320 := lane at80317
theorem at80320 : job kept 80320 = true := by decide +kernel
theorem tested80320 : Done 80320 80321 := one at80320
theorem at80321 : batch kept 80321 3 = true := by decide +kernel
theorem tested80321 : Done 80321 80324 := lane at80321
theorem at80324 : batch kept 80324 2 = true := by decide +kernel
theorem tested80324 : Done 80324 80326 := lane at80324
theorem at80326 : job kept 80326 = true := by decide +kernel
theorem tested80326 : Done 80326 80327 := one at80326
theorem at80327 : batch kept 80327 2 = true := by decide +kernel
theorem tested80327 : Done 80327 80329 := lane at80327
theorem at80329p0 : part 80329 0 = true := by decide +kernel
theorem at80329p1 : part 80329 1 = true := by decide +kernel
theorem at80329p2 : part 80329 2 = true := by decide +kernel
theorem at80329p3 : part 80329 3 = true := by decide +kernel
theorem tested80329 : Done 80329 80330 := one (join at80329p0 at80329p1 at80329p2 at80329p3)
theorem at80330 : batch kept 80330 2 = true := by decide +kernel
theorem tested80330 : Done 80330 80332 := lane at80330
theorem at80332 : batch kept 80332 2 = true := by decide +kernel
theorem tested80332 : Done 80332 80334 := lane at80332
theorem at80334 : job kept 80334 = true := by decide +kernel
theorem tested80334 : Done 80334 80335 := one at80334
theorem at80335 : batch kept 80335 2 = true := by decide +kernel
theorem tested80335 : Done 80335 80337 := lane at80335
theorem at80337 : job kept 80337 = true := by decide +kernel
theorem tested80337 : Done 80337 80338 := one at80337
theorem at80338 : batch kept 80338 2 = true := by decide +kernel
theorem tested80338 : Done 80338 80340 := lane at80338
theorem at80340 : job kept 80340 = true := by decide +kernel
theorem tested80340 : Done 80340 80341 := one at80340
theorem at80341 : batch kept 80341 2 = true := by decide +kernel
theorem tested80341 : Done 80341 80343 := lane at80341
theorem at80343 : job kept 80343 = true := by decide +kernel
theorem tested80343 : Done 80343 80344 := one at80343
theorem at80344 : job kept 80344 = true := by decide +kernel
theorem tested80344 : Done 80344 80345 := one at80344
theorem at80345 : batch kept 80345 2 = true := by decide +kernel
theorem tested80345 : Done 80345 80347 := lane at80345
theorem at80347 : batch kept 80347 3 = true := by decide +kernel
theorem tested80347 : Done 80347 80350 := lane at80347
theorem at80350 : batch kept 80350 2 = true := by decide +kernel
theorem tested80350 : Done 80350 80352 := lane at80350
theorem at80352 : job kept 80352 = true := by decide +kernel
theorem tested80352 : Done 80352 80353 := one at80352
theorem at80353 : job kept 80353 = true := by decide +kernel
theorem tested80353 : Done 80353 80354 := one at80353
theorem at80354 : batch kept 80354 2 = true := by decide +kernel
theorem tested80354 : Done 80354 80356 := lane at80354
theorem at80356 : job kept 80356 = true := by decide +kernel
theorem tested80356 : Done 80356 80357 := one at80356
theorem at80357 : batch kept 80357 2 = true := by decide +kernel
theorem tested80357 : Done 80357 80359 := lane at80357
theorem at80359 : job kept 80359 = true := by decide +kernel
theorem tested80359 : Done 80359 80360 := one at80359
theorem at80360 : job kept 80360 = true := by decide +kernel
theorem tested80360 : Done 80360 80361 := one at80360
theorem at80361 : job kept 80361 = true := by decide +kernel
theorem tested80361 : Done 80361 80362 := one at80361
theorem at80362 : batch kept 80362 2 = true := by decide +kernel
theorem tested80362 : Done 80362 80364 := lane at80362
theorem at80364 : job kept 80364 = true := by decide +kernel
theorem tested80364 : Done 80364 80365 := one at80364
theorem at80365 : batch kept 80365 3 = true := by decide +kernel
theorem tested80365 : Done 80365 80368 := lane at80365
theorem at80368 : job kept 80368 = true := by decide +kernel
theorem tested80368 : Done 80368 80369 := one at80368
theorem at80369 : batch kept 80369 2 = true := by decide +kernel
theorem tested80369 : Done 80369 80371 := lane at80369
theorem at80371 : batch kept 80371 3 = true := by decide +kernel
theorem tested80371 : Done 80371 80374 := lane at80371
theorem at80374 : job kept 80374 = true := by decide +kernel
theorem tested80374 : Done 80374 80375 := one at80374
theorem at80375 : job kept 80375 = true := by decide +kernel
theorem tested80375 : Done 80375 80376 := one at80375
theorem at80376 : job kept 80376 = true := by decide +kernel
theorem tested80376 : Done 80376 80377 := one at80376
theorem at80377 : job kept 80377 = true := by decide +kernel
theorem tested80377 : Done 80377 80378 := one at80377
theorem at80378 : batch kept 80378 2 = true := by decide +kernel
theorem tested80378 : Done 80378 80380 := lane at80378
theorem at80380 : job kept 80380 = true := by decide +kernel
theorem tested80380 : Done 80380 80381 := one at80380
theorem at80381 : batch kept 80381 3 = true := by decide +kernel
theorem tested80381 : Done 80381 80384 := lane at80381
theorem at80384 : job kept 80384 = true := by decide +kernel
theorem tested80384 : Done 80384 80385 := one at80384
theorem at80385 : job kept 80385 = true := by decide +kernel
theorem tested80385 : Done 80385 80386 := one at80385
theorem at80386 : job kept 80386 = true := by decide +kernel
theorem tested80386 : Done 80386 80387 := one at80386
theorem at80387 : batch kept 80387 2 = true := by decide +kernel
theorem tested80387 : Done 80387 80389 := lane at80387
theorem at80389 : job kept 80389 = true := by decide +kernel
theorem tested80389 : Done 80389 80390 := one at80389
theorem at80390 : batch kept 80390 2 = true := by decide +kernel
theorem tested80390 : Done 80390 80392 := lane at80390
theorem at80392 : batch kept 80392 2 = true := by decide +kernel
theorem tested80392 : Done 80392 80394 := lane at80392
theorem at80394 : job kept 80394 = true := by decide +kernel
theorem tested80394 : Done 80394 80395 := one at80394
theorem at80395 : batch kept 80395 3 = true := by decide +kernel
theorem tested80395 : Done 80395 80398 := lane at80395
theorem at80398 : batch kept 80398 2 = true := by decide +kernel
theorem tested80398 : Done 80398 80400 := lane at80398
theorem at80400 : job kept 80400 = true := by decide +kernel
theorem tested80400 : Done 80400 80401 := one at80400
theorem at80401p0 : part 80401 0 = true := by decide +kernel
theorem at80401p1 : part 80401 1 = true := by decide +kernel
theorem at80401p2 : part 80401 2 = true := by decide +kernel
theorem at80401p3 : part 80401 3 = true := by decide +kernel
theorem tested80401 : Done 80401 80402 := one (join at80401p0 at80401p1 at80401p2 at80401p3)
theorem at80402 : batch kept 80402 2 = true := by decide +kernel
theorem tested80402 : Done 80402 80404 := lane at80402
theorem at80404p0 : part 80404 0 = true := by decide +kernel
theorem at80404p1 : part 80404 1 = true := by decide +kernel
theorem at80404p2 : part 80404 2 = true := by decide +kernel
theorem at80404p3 : part 80404 3 = true := by decide +kernel
theorem tested80404 : Done 80404 80405 := one (join at80404p0 at80404p1 at80404p2 at80404p3)
theorem at80405 : batch kept 80405 3 = true := by decide +kernel
theorem tested80405 : Done 80405 80408 := lane at80405
theorem at80408 : job kept 80408 = true := by decide +kernel
theorem tested80408 : Done 80408 80409 := one at80408
theorem at80409 : job kept 80409 = true := by decide +kernel
theorem tested80409 : Done 80409 80410 := one at80409
theorem at80410 : job kept 80410 = true := by decide +kernel
theorem tested80410 : Done 80410 80411 := one at80410
theorem at80411 : batch kept 80411 3 = true := by decide +kernel
theorem tested80411 : Done 80411 80414 := lane at80411
theorem at80414 : batch kept 80414 2 = true := by decide +kernel
theorem tested80414 : Done 80414 80416 := lane at80414
theorem at80416 : job kept 80416 = true := by decide +kernel
theorem tested80416 : Done 80416 80417 := one at80416
theorem at80417 : batch kept 80417 2 = true := by decide +kernel
theorem tested80417 : Done 80417 80419 := lane at80417
theorem at80419 : batch kept 80419 2 = true := by decide +kernel
theorem tested80419 : Done 80419 80421 := lane at80419
theorem at80421 : job kept 80421 = true := by decide +kernel
theorem tested80421 : Done 80421 80422 := one at80421
theorem at80422 : batch kept 80422 2 = true := by decide +kernel
theorem tested80422 : Done 80422 80424 := lane at80422
theorem at80424 : job kept 80424 = true := by decide +kernel
theorem tested80424 : Done 80424 80425 := one at80424
theorem at80425p0 : part 80425 0 = true := by decide +kernel
theorem at80425p1 : part 80425 1 = true := by decide +kernel
theorem at80425p2 : part 80425 2 = true := by decide +kernel
theorem at80425p3 : part 80425 3 = true := by decide +kernel
theorem tested80425 : Done 80425 80426 := one (join at80425p0 at80425p1 at80425p2 at80425p3)
theorem at80426 : batch kept 80426 2 = true := by decide +kernel
theorem tested80426 : Done 80426 80428 := lane at80426
theorem at80428 : job kept 80428 = true := by decide +kernel
theorem tested80428 : Done 80428 80429 := one at80428

theorem page80015 : Done 80015 80429 :=
  (pair (pair (pair (pair (pair (pair (pair (pair tested80015 tested80016) (pair tested80017 tested80018)) (pair (pair tested80020 tested80021) (pair tested80024 tested80025))) (pair (pair (pair tested80026 tested80027) (pair tested80030 tested80032)) (pair (pair tested80033 tested80035) (pair tested80038 tested80040)))) (pair (pair (pair (pair tested80041 tested80042) (pair tested80044 tested80045)) (pair (pair tested80047 tested80049) (pair tested80050 tested80052))) (pair (pair (pair tested80054 tested80056) (pair tested80057 tested80059)) (pair (pair tested80061 tested80062) (pair tested80064 tested80065))))) (pair (pair (pair (pair (pair tested80066 tested80068) (pair tested80069 tested80071)) (pair (pair tested80073 tested80074) (pair tested80075 tested80077))) (pair (pair (pair tested80080 tested80081) (pair tested80082 tested80085)) (pair (pair tested80086 tested80087) (pair tested80089 tested80090)))) (pair (pair (pair (pair tested80092 tested80094) (pair tested80095 tested80096)) (pair (pair tested80097 tested80098) (pair tested80100 tested80101))) (pair (pair (pair tested80104 tested80105) (pair tested80107 tested80110)) (pair (pair tested80111 tested80113) (pair tested80114 (pair tested80116 tested80117))))))) (pair (pair (pair (pair (pair (pair tested80120 tested80121) (pair tested80122 tested80124)) (pair (pair tested80125 tested80128) (pair tested80129 tested80131))) (pair (pair (pair tested80133 tested80134) (pair tested80135 tested80137)) (pair (pair tested80138 tested80140) (pair tested80141 tested80144)))) (pair (pair (pair (pair tested80145 tested80146) (pair tested80147 tested80149)) (pair (pair tested80151 tested80152) (pair tested80153 tested80155))) (pair (pair (pair tested80158 tested80160) (pair tested80161 tested80162)) (pair (pair tested80164 tested80165) (pair tested80167 (pair tested80169 tested80170)))))) (pair (pair (pair (pair (pair tested80171 tested80173) (pair tested80176 tested80177)) (pair (pair tested80179 tested80180) (pair tested80182 tested80184))) (pair (pair (pair tested80185 tested80186) (pair tested80188 tested80190)) (pair (pair tested80191 tested80193) (pair tested80194 tested80195)))) (pair (pair (pair (pair tested80196 tested80197) (pair tested80200 tested80201)) (pair (pair tested80203 tested80206) (pair tested80207 tested80209))) (pair (pair (pair tested80210 tested80212) (pair tested80213 tested80214)) (pair (pair tested80215 tested80217) (pair tested80218 (pair tested80220 tested80221)))))))) (pair (pair (pair (pair (pair (pair (pair tested80223 tested80224) (pair tested80225 tested80226)) (pair (pair tested80227 tested80230) (pair tested80232 tested80233))) (pair (pair (pair tested80234 tested80236) (pair tested80237 tested80240)) (pair (pair tested80241 tested80242) (pair tested80244 tested80245)))) (pair (pair (pair (pair tested80248 tested80249) (pair tested80250 tested80251)) (pair (pair tested80254 tested80255) (pair tested80256 tested80257))) (pair (pair (pair tested80258 tested80260) (pair tested80261 tested80264)) (pair (pair tested80265 tested80266) (pair tested80267 tested80269))))) (pair (pair (pair (pair (pair tested80271 tested80272) (pair tested80274 tested80275)) (pair (pair tested80277 tested80278) (pair tested80280 tested80281))) (pair (pair (pair tested80282 tested80284) (pair tested80285 tested80287)) (pair (pair tested80289 tested80290) (pair tested80292 tested80294)))) (pair (pair (pair (pair tested80296 tested80297) (pair tested80299 tested80300)) (pair (pair tested80304 tested80305) (pair tested80306 tested80308))) (pair (pair (pair tested80310 tested80311) (pair tested80313 tested80314)) (pair (pair tested80315 tested80317) (pair tested80320 (pair tested80321 tested80324))))))) (pair (pair (pair (pair (pair (pair tested80326 tested80327) (pair tested80329 tested80330)) (pair (pair tested80332 tested80334) (pair tested80335 tested80337))) (pair (pair (pair tested80338 tested80340) (pair tested80341 tested80343)) (pair (pair tested80344 tested80345) (pair tested80347 tested80350)))) (pair (pair (pair (pair tested80352 tested80353) (pair tested80354 tested80356)) (pair (pair tested80357 tested80359) (pair tested80360 tested80361))) (pair (pair (pair tested80362 tested80364) (pair tested80365 tested80368)) (pair (pair tested80369 tested80371) (pair tested80374 (pair tested80375 tested80376)))))) (pair (pair (pair (pair (pair tested80377 tested80378) (pair tested80380 tested80381)) (pair (pair tested80384 tested80385) (pair tested80386 tested80387))) (pair (pair (pair tested80389 tested80390) (pair tested80392 tested80394)) (pair (pair tested80395 tested80398) (pair tested80400 tested80401)))) (pair (pair (pair (pair tested80402 tested80404) (pair tested80405 tested80408)) (pair (pair tested80409 tested80410) (pair tested80411 tested80414))) (pair (pair (pair tested80416 tested80417) (pair tested80419 tested80421)) (pair (pair tested80422 tested80424) (pair tested80425 (pair tested80426 tested80428)))))))))

end A366724.Junco
#print axioms A366724.Junco.page80015
