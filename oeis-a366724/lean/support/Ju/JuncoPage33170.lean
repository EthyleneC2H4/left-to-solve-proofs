import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at33170 : job kept 33170 = true := by decide +kernel
theorem tested33170 : Done 33170 33171 := one at33170
theorem at33171 : job kept 33171 = true := by decide +kernel
theorem tested33171 : Done 33171 33172 := one at33171
theorem at33172p0 : part 33172 0 = true := by decide +kernel
theorem at33172p1 : part 33172 1 = true := by decide +kernel
theorem at33172p2 : part 33172 2 = true := by decide +kernel
theorem at33172p3 : part 33172 3 = true := by decide +kernel
theorem tested33172 : Done 33172 33173 := one (join at33172p0 at33172p1 at33172p2 at33172p3)
theorem at33173 : job kept 33173 = true := by decide +kernel
theorem tested33173 : Done 33173 33174 := one at33173
theorem at33174 : job kept 33174 = true := by decide +kernel
theorem tested33174 : Done 33174 33175 := one at33174
theorem at33175 : job kept 33175 = true := by decide +kernel
theorem tested33175 : Done 33175 33176 := one at33175
theorem at33176 : job kept 33176 = true := by decide +kernel
theorem tested33176 : Done 33176 33177 := one at33176
theorem at33177 : job kept 33177 = true := by decide +kernel
theorem tested33177 : Done 33177 33178 := one at33177
theorem at33178 : job kept 33178 = true := by decide +kernel
theorem tested33178 : Done 33178 33179 := one at33178
theorem at33179 : job kept 33179 = true := by decide +kernel
theorem tested33179 : Done 33179 33180 := one at33179
theorem at33180 : job kept 33180 = true := by decide +kernel
theorem tested33180 : Done 33180 33181 := one at33180
theorem at33181 : job kept 33181 = true := by decide +kernel
theorem tested33181 : Done 33181 33182 := one at33181
theorem at33182 : batch kept 33182 2 = true := by decide +kernel
theorem tested33182 : Done 33182 33184 := lane at33182
theorem at33184p0 : part 33184 0 = true := by decide +kernel
theorem at33184p1 : part 33184 1 = true := by decide +kernel
theorem at33184p2 : part 33184 2 = true := by decide +kernel
theorem at33184p3 : part 33184 3 = true := by decide +kernel
theorem tested33184 : Done 33184 33185 := one (join at33184p0 at33184p1 at33184p2 at33184p3)
theorem at33185 : job kept 33185 = true := by decide +kernel
theorem tested33185 : Done 33185 33186 := one at33185
theorem at33186 : job kept 33186 = true := by decide +kernel
theorem tested33186 : Done 33186 33187 := one at33186
theorem at33187 : job kept 33187 = true := by decide +kernel
theorem tested33187 : Done 33187 33188 := one at33187
theorem at33188 : job kept 33188 = true := by decide +kernel
theorem tested33188 : Done 33188 33189 := one at33188
theorem at33189 : job kept 33189 = true := by decide +kernel
theorem tested33189 : Done 33189 33190 := one at33189
theorem at33190 : job kept 33190 = true := by decide +kernel
theorem tested33190 : Done 33190 33191 := one at33190
theorem at33191 : job kept 33191 = true := by decide +kernel
theorem tested33191 : Done 33191 33192 := one at33191
theorem at33192 : job kept 33192 = true := by decide +kernel
theorem tested33192 : Done 33192 33193 := one at33192
theorem at33193p0 : part 33193 0 = true := by decide +kernel
theorem at33193p1 : part 33193 1 = true := by decide +kernel
theorem at33193p2 : part 33193 2 = true := by decide +kernel
theorem at33193p3 : part 33193 3 = true := by decide +kernel
theorem tested33193 : Done 33193 33194 := one (join at33193p0 at33193p1 at33193p2 at33193p3)
theorem at33194 : job kept 33194 = true := by decide +kernel
theorem tested33194 : Done 33194 33195 := one at33194
theorem at33195 : job kept 33195 = true := by decide +kernel
theorem tested33195 : Done 33195 33196 := one at33195
theorem at33196p0 : part 33196 0 = true := by decide +kernel
theorem at33196p1 : part 33196 1 = true := by decide +kernel
theorem at33196p2 : part 33196 2 = true := by decide +kernel
theorem at33196p3 : part 33196 3 = true := by decide +kernel
theorem tested33196 : Done 33196 33197 := one (join at33196p0 at33196p1 at33196p2 at33196p3)
theorem at33197 : batch kept 33197 2 = true := by decide +kernel
theorem tested33197 : Done 33197 33199 := lane at33197
theorem at33199 : job kept 33199 = true := by decide +kernel
theorem tested33199 : Done 33199 33200 := one at33199
theorem at33200 : job kept 33200 = true := by decide +kernel
theorem tested33200 : Done 33200 33201 := one at33200
theorem at33201p0 : part 33201 0 = true := by decide +kernel
theorem at33201p1 : part 33201 1 = true := by decide +kernel
theorem at33201p2 : part 33201 2 = true := by decide +kernel
theorem at33201p3 : part 33201 3 = true := by decide +kernel
theorem tested33201 : Done 33201 33202 := one (join at33201p0 at33201p1 at33201p2 at33201p3)
theorem at33202 : job kept 33202 = true := by decide +kernel
theorem tested33202 : Done 33202 33203 := one at33202
theorem at33203 : job kept 33203 = true := by decide +kernel
theorem tested33203 : Done 33203 33204 := one at33203
theorem at33204 : job kept 33204 = true := by decide +kernel
theorem tested33204 : Done 33204 33205 := one at33204
theorem at33205 : job kept 33205 = true := by decide +kernel
theorem tested33205 : Done 33205 33206 := one at33205
theorem at33206 : job kept 33206 = true := by decide +kernel
theorem tested33206 : Done 33206 33207 := one at33206
theorem at33207 : job kept 33207 = true := by decide +kernel
theorem tested33207 : Done 33207 33208 := one at33207
theorem at33208 : job kept 33208 = true := by decide +kernel
theorem tested33208 : Done 33208 33209 := one at33208
theorem at33209 : job kept 33209 = true := by decide +kernel
theorem tested33209 : Done 33209 33210 := one at33209
theorem at33210 : job kept 33210 = true := by decide +kernel
theorem tested33210 : Done 33210 33211 := one at33210
theorem at33211 : job kept 33211 = true := by decide +kernel
theorem tested33211 : Done 33211 33212 := one at33211
theorem at33212 : batch kept 33212 2 = true := by decide +kernel
theorem tested33212 : Done 33212 33214 := lane at33212
theorem at33214p0 : part 33214 0 = true := by decide +kernel
theorem at33214p1 : part 33214 1 = true := by decide +kernel
theorem at33214p2 : part 33214 2 = true := by decide +kernel
theorem at33214p3 : part 33214 3 = true := by decide +kernel
theorem tested33214 : Done 33214 33215 := one (join at33214p0 at33214p1 at33214p2 at33214p3)
theorem at33215 : job kept 33215 = true := by decide +kernel
theorem tested33215 : Done 33215 33216 := one at33215
theorem at33216p0 : part 33216 0 = true := by decide +kernel
theorem at33216p1 : part 33216 1 = true := by decide +kernel
theorem at33216p2 : part 33216 2 = true := by decide +kernel
theorem at33216p3 : part 33216 3 = true := by decide +kernel
theorem tested33216 : Done 33216 33217 := one (join at33216p0 at33216p1 at33216p2 at33216p3)
theorem at33217p0 : part 33217 0 = true := by decide +kernel
theorem at33217p1 : part 33217 1 = true := by decide +kernel
theorem at33217p2 : part 33217 2 = true := by decide +kernel
theorem at33217p3 : part 33217 3 = true := by decide +kernel
theorem tested33217 : Done 33217 33218 := one (join at33217p0 at33217p1 at33217p2 at33217p3)
theorem at33218 : batch kept 33218 2 = true := by decide +kernel
theorem tested33218 : Done 33218 33220 := lane at33218
theorem at33220p0 : part 33220 0 = true := by decide +kernel
theorem at33220p1 : part 33220 1 = true := by decide +kernel
theorem at33220p2 : part 33220 2 = true := by decide +kernel
theorem at33220p3 : part 33220 3 = true := by decide +kernel
theorem tested33220 : Done 33220 33221 := one (join at33220p0 at33220p1 at33220p2 at33220p3)
theorem at33221 : batch kept 33221 2 = true := by decide +kernel
theorem tested33221 : Done 33221 33223 := lane at33221
theorem at33223 : job kept 33223 = true := by decide +kernel
theorem tested33223 : Done 33223 33224 := one at33223
theorem at33224 : job kept 33224 = true := by decide +kernel
theorem tested33224 : Done 33224 33225 := one at33224
theorem at33225p0 : part 33225 0 = true := by decide +kernel
theorem at33225p1 : part 33225 1 = true := by decide +kernel
theorem at33225p2 : part 33225 2 = true := by decide +kernel
theorem at33225p3 : part 33225 3 = true := by decide +kernel
theorem tested33225 : Done 33225 33226 := one (join at33225p0 at33225p1 at33225p2 at33225p3)
theorem at33226p0 : part 33226 0 = true := by decide +kernel
theorem at33226p1 : part 33226 1 = true := by decide +kernel
theorem at33226p2 : part 33226 2 = true := by decide +kernel
theorem at33226p3 : part 33226 3 = true := by decide +kernel
theorem tested33226 : Done 33226 33227 := one (join at33226p0 at33226p1 at33226p2 at33226p3)
theorem at33227 : job kept 33227 = true := by decide +kernel
theorem tested33227 : Done 33227 33228 := one at33227
theorem at33228 : job kept 33228 = true := by decide +kernel
theorem tested33228 : Done 33228 33229 := one at33228
theorem at33229 : job kept 33229 = true := by decide +kernel
theorem tested33229 : Done 33229 33230 := one at33229
theorem at33230 : job kept 33230 = true := by decide +kernel
theorem tested33230 : Done 33230 33231 := one at33230
theorem at33231 : job kept 33231 = true := by decide +kernel
theorem tested33231 : Done 33231 33232 := one at33231
theorem at33232 : job kept 33232 = true := by decide +kernel
theorem tested33232 : Done 33232 33233 := one at33232
theorem at33233 : job kept 33233 = true := by decide +kernel
theorem tested33233 : Done 33233 33234 := one at33233
theorem at33234 : job kept 33234 = true := by decide +kernel
theorem tested33234 : Done 33234 33235 := one at33234
theorem at33235 : job kept 33235 = true := by decide +kernel
theorem tested33235 : Done 33235 33236 := one at33235
theorem at33236 : job kept 33236 = true := by decide +kernel
theorem tested33236 : Done 33236 33237 := one at33236
theorem at33237 : job kept 33237 = true := by decide +kernel
theorem tested33237 : Done 33237 33238 := one at33237
theorem at33238 : job kept 33238 = true := by decide +kernel
theorem tested33238 : Done 33238 33239 := one at33238
theorem at33239 : job kept 33239 = true := by decide +kernel
theorem tested33239 : Done 33239 33240 := one at33239
theorem at33240 : job kept 33240 = true := by decide +kernel
theorem tested33240 : Done 33240 33241 := one at33240
theorem at33241p0 : part 33241 0 = true := by decide +kernel
theorem at33241p1 : part 33241 1 = true := by decide +kernel
theorem at33241p2 : part 33241 2 = true := by decide +kernel
theorem at33241p3 : part 33241 3 = true := by decide +kernel
theorem tested33241 : Done 33241 33242 := one (join at33241p0 at33241p1 at33241p2 at33241p3)
theorem at33242 : batch kept 33242 2 = true := by decide +kernel
theorem tested33242 : Done 33242 33244 := lane at33242
theorem at33244p0 : part 33244 0 = true := by decide +kernel
theorem at33244p1 : part 33244 1 = true := by decide +kernel
theorem at33244p2 : part 33244 2 = true := by decide +kernel
theorem at33244p3 : part 33244 3 = true := by decide +kernel
theorem tested33244 : Done 33244 33245 := one (join at33244p0 at33244p1 at33244p2 at33244p3)
theorem at33245 : job kept 33245 = true := by decide +kernel
theorem tested33245 : Done 33245 33246 := one at33245
theorem at33246 : job kept 33246 = true := by decide +kernel
theorem tested33246 : Done 33246 33247 := one at33246
theorem at33247 : batch kept 33247 2 = true := by decide +kernel
theorem tested33247 : Done 33247 33249 := lane at33247
theorem at33249p0 : part 33249 0 = true := by decide +kernel
theorem at33249p1 : part 33249 1 = true := by decide +kernel
theorem at33249p2 : part 33249 2 = true := by decide +kernel
theorem at33249p3 : part 33249 3 = true := by decide +kernel
theorem tested33249 : Done 33249 33250 := one (join at33249p0 at33249p1 at33249p2 at33249p3)
theorem at33250 : job kept 33250 = true := by decide +kernel
theorem tested33250 : Done 33250 33251 := one at33250
theorem at33251 : job kept 33251 = true := by decide +kernel
theorem tested33251 : Done 33251 33252 := one at33251
theorem at33252p0 : part 33252 0 = true := by decide +kernel
theorem at33252p1 : part 33252 1 = true := by decide +kernel
theorem at33252p2 : part 33252 2 = true := by decide +kernel
theorem at33252p3 : part 33252 3 = true := by decide +kernel
theorem tested33252 : Done 33252 33253 := one (join at33252p0 at33252p1 at33252p2 at33252p3)
theorem at33253 : batch kept 33253 2 = true := by decide +kernel
theorem tested33253 : Done 33253 33255 := lane at33253
theorem at33255 : job kept 33255 = true := by decide +kernel
theorem tested33255 : Done 33255 33256 := one at33255
theorem at33256p0 : part 33256 0 = true := by decide +kernel
theorem at33256p1 : part 33256 1 = true := by decide +kernel
theorem at33256p2 : part 33256 2 = true := by decide +kernel
theorem at33256p3 : part 33256 3 = true := by decide +kernel
theorem tested33256 : Done 33256 33257 := one (join at33256p0 at33256p1 at33256p2 at33256p3)
theorem at33257 : job kept 33257 = true := by decide +kernel
theorem tested33257 : Done 33257 33258 := one at33257
theorem at33258 : job kept 33258 = true := by decide +kernel
theorem tested33258 : Done 33258 33259 := one at33258
theorem at33259 : job kept 33259 = true := by decide +kernel
theorem tested33259 : Done 33259 33260 := one at33259
theorem at33260 : job kept 33260 = true := by decide +kernel
theorem tested33260 : Done 33260 33261 := one at33260
theorem at33261 : job kept 33261 = true := by decide +kernel
theorem tested33261 : Done 33261 33262 := one at33261
theorem at33262 : job kept 33262 = true := by decide +kernel
theorem tested33262 : Done 33262 33263 := one at33262
theorem at33263 : job kept 33263 = true := by decide +kernel
theorem tested33263 : Done 33263 33264 := one at33263
theorem at33264 : job kept 33264 = true := by decide +kernel
theorem tested33264 : Done 33264 33265 := one at33264
theorem at33265p0 : part 33265 0 = true := by decide +kernel
theorem at33265p1 : part 33265 1 = true := by decide +kernel
theorem at33265p2 : part 33265 2 = true := by decide +kernel
theorem at33265p3 : part 33265 3 = true := by decide +kernel
theorem tested33265 : Done 33265 33266 := one (join at33265p0 at33265p1 at33265p2 at33265p3)
theorem at33266 : batch kept 33266 2 = true := by decide +kernel
theorem tested33266 : Done 33266 33268 := lane at33266
theorem at33268 : job kept 33268 = true := by decide +kernel
theorem tested33268 : Done 33268 33269 := one at33268
theorem at33269 : job kept 33269 = true := by decide +kernel
theorem tested33269 : Done 33269 33270 := one at33269
theorem at33270 : job kept 33270 = true := by decide +kernel
theorem tested33270 : Done 33270 33271 := one at33270
theorem at33271 : job kept 33271 = true := by decide +kernel
theorem tested33271 : Done 33271 33272 := one at33271
theorem at33272 : job kept 33272 = true := by decide +kernel
theorem tested33272 : Done 33272 33273 := one at33272
theorem at33273 : job kept 33273 = true := by decide +kernel
theorem tested33273 : Done 33273 33274 := one at33273
theorem at33274p0 : part 33274 0 = true := by decide +kernel
theorem at33274p1 : part 33274 1 = true := by decide +kernel
theorem at33274p2 : part 33274 2 = true := by decide +kernel
theorem at33274p3 : part 33274 3 = true := by decide +kernel
theorem tested33274 : Done 33274 33275 := one (join at33274p0 at33274p1 at33274p2 at33274p3)
theorem at33275 : job kept 33275 = true := by decide +kernel
theorem tested33275 : Done 33275 33276 := one at33275
theorem at33276 : job kept 33276 = true := by decide +kernel
theorem tested33276 : Done 33276 33277 := one at33276
theorem at33277 : job kept 33277 = true := by decide +kernel
theorem tested33277 : Done 33277 33278 := one at33277
theorem at33278 : job kept 33278 = true := by decide +kernel
theorem tested33278 : Done 33278 33279 := one at33278
theorem at33279 : job kept 33279 = true := by decide +kernel
theorem tested33279 : Done 33279 33280 := one at33279
theorem at33280p0 : part 33280 0 = true := by decide +kernel
theorem at33280p1 : part 33280 1 = true := by decide +kernel
theorem at33280p2 : part 33280 2 = true := by decide +kernel
theorem at33280p3 : part 33280 3 = true := by decide +kernel
theorem tested33280 : Done 33280 33281 := one (join at33280p0 at33280p1 at33280p2 at33280p3)
theorem at33281 : job kept 33281 = true := by decide +kernel
theorem tested33281 : Done 33281 33282 := one at33281
theorem at33282 : job kept 33282 = true := by decide +kernel
theorem tested33282 : Done 33282 33283 := one at33282
theorem at33283 : job kept 33283 = true := by decide +kernel
theorem tested33283 : Done 33283 33284 := one at33283
theorem at33284 : job kept 33284 = true := by decide +kernel
theorem tested33284 : Done 33284 33285 := one at33284
theorem at33285 : job kept 33285 = true := by decide +kernel
theorem tested33285 : Done 33285 33286 := one at33285
theorem at33286p0 : part 33286 0 = true := by decide +kernel
theorem at33286p1 : part 33286 1 = true := by decide +kernel
theorem at33286p2 : part 33286 2 = true := by decide +kernel
theorem at33286p3 : part 33286 3 = true := by decide +kernel
theorem tested33286 : Done 33286 33287 := one (join at33286p0 at33286p1 at33286p2 at33286p3)
theorem at33287 : job kept 33287 = true := by decide +kernel
theorem tested33287 : Done 33287 33288 := one at33287
theorem at33288 : job kept 33288 = true := by decide +kernel
theorem tested33288 : Done 33288 33289 := one at33288
theorem at33289p0 : part 33289 0 = true := by decide +kernel
theorem at33289p1 : part 33289 1 = true := by decide +kernel
theorem at33289p2 : part 33289 2 = true := by decide +kernel
theorem at33289p3 : part 33289 3 = true := by decide +kernel
theorem tested33289 : Done 33289 33290 := one (join at33289p0 at33289p1 at33289p2 at33289p3)
theorem at33290 : job kept 33290 = true := by decide +kernel
theorem tested33290 : Done 33290 33291 := one at33290
theorem at33291 : job kept 33291 = true := by decide +kernel
theorem tested33291 : Done 33291 33292 := one at33291
theorem at33292 : job kept 33292 = true := by decide +kernel
theorem tested33292 : Done 33292 33293 := one at33292
theorem at33293 : job kept 33293 = true := by decide +kernel
theorem tested33293 : Done 33293 33294 := one at33293
theorem at33294 : job kept 33294 = true := by decide +kernel
theorem tested33294 : Done 33294 33295 := one at33294
theorem at33295 : job kept 33295 = true := by decide +kernel
theorem tested33295 : Done 33295 33296 := one at33295
theorem at33296 : job kept 33296 = true := by decide +kernel
theorem tested33296 : Done 33296 33297 := one at33296
theorem at33297 : job kept 33297 = true := by decide +kernel
theorem tested33297 : Done 33297 33298 := one at33297
theorem at33298 : job kept 33298 = true := by decide +kernel
theorem tested33298 : Done 33298 33299 := one at33298
theorem at33299 : job kept 33299 = true := by decide +kernel
theorem tested33299 : Done 33299 33300 := one at33299
theorem at33300p0 : part 33300 0 = true := by decide +kernel
theorem at33300p1 : part 33300 1 = true := by decide +kernel
theorem at33300p2 : part 33300 2 = true := by decide +kernel
theorem at33300p3 : part 33300 3 = true := by decide +kernel
theorem tested33300 : Done 33300 33301 := one (join at33300p0 at33300p1 at33300p2 at33300p3)
theorem at33301 : job kept 33301 = true := by decide +kernel
theorem tested33301 : Done 33301 33302 := one at33301
theorem at33302 : batch kept 33302 2 = true := by decide +kernel
theorem tested33302 : Done 33302 33304 := lane at33302
theorem at33304p0 : part 33304 0 = true := by decide +kernel
theorem at33304p1 : part 33304 1 = true := by decide +kernel
theorem at33304p2 : part 33304 2 = true := by decide +kernel
theorem at33304p3 : part 33304 3 = true := by decide +kernel
theorem tested33304 : Done 33304 33305 := one (join at33304p0 at33304p1 at33304p2 at33304p3)
theorem at33305 : job kept 33305 = true := by decide +kernel
theorem tested33305 : Done 33305 33306 := one at33305
theorem at33306 : job kept 33306 = true := by decide +kernel
theorem tested33306 : Done 33306 33307 := one at33306
theorem at33307 : job kept 33307 = true := by decide +kernel
theorem tested33307 : Done 33307 33308 := one at33307
theorem at33308 : job kept 33308 = true := by decide +kernel
theorem tested33308 : Done 33308 33309 := one at33308
theorem at33309 : job kept 33309 = true := by decide +kernel
theorem tested33309 : Done 33309 33310 := one at33309
theorem at33310 : job kept 33310 = true := by decide +kernel
theorem tested33310 : Done 33310 33311 := one at33310
theorem at33311 : job kept 33311 = true := by decide +kernel
theorem tested33311 : Done 33311 33312 := one at33311
theorem at33312 : job kept 33312 = true := by decide +kernel
theorem tested33312 : Done 33312 33313 := one at33312
theorem at33313p0 : part 33313 0 = true := by decide +kernel
theorem at33313p1 : part 33313 1 = true := by decide +kernel
theorem at33313p2 : part 33313 2 = true := by decide +kernel
theorem at33313p3 : part 33313 3 = true := by decide +kernel
theorem tested33313 : Done 33313 33314 := one (join at33313p0 at33313p1 at33313p2 at33313p3)
theorem at33314 : job kept 33314 = true := by decide +kernel
theorem tested33314 : Done 33314 33315 := one at33314
theorem at33315 : job kept 33315 = true := by decide +kernel
theorem tested33315 : Done 33315 33316 := one at33315
theorem at33316p0 : part 33316 0 = true := by decide +kernel
theorem at33316p1 : part 33316 1 = true := by decide +kernel
theorem at33316p2 : part 33316 2 = true := by decide +kernel
theorem at33316p3 : part 33316 3 = true := by decide +kernel
theorem tested33316 : Done 33316 33317 := one (join at33316p0 at33316p1 at33316p2 at33316p3)
theorem at33317 : batch kept 33317 2 = true := by decide +kernel
theorem tested33317 : Done 33317 33319 := lane at33317
theorem at33319 : job kept 33319 = true := by decide +kernel
theorem tested33319 : Done 33319 33320 := one at33319
theorem at33320 : job kept 33320 = true := by decide +kernel
theorem tested33320 : Done 33320 33321 := one at33320
theorem at33321p0 : part 33321 0 = true := by decide +kernel
theorem at33321p1 : part 33321 1 = true := by decide +kernel
theorem at33321p2 : part 33321 2 = true := by decide +kernel
theorem at33321p3 : part 33321 3 = true := by decide +kernel
theorem tested33321 : Done 33321 33322 := one (join at33321p0 at33321p1 at33321p2 at33321p3)
theorem at33322 : job kept 33322 = true := by decide +kernel
theorem tested33322 : Done 33322 33323 := one at33322
theorem at33323 : job kept 33323 = true := by decide +kernel
theorem tested33323 : Done 33323 33324 := one at33323
theorem at33324p0 : part 33324 0 = true := by decide +kernel
theorem at33324p1 : part 33324 1 = true := by decide +kernel
theorem at33324p2 : part 33324 2 = true := by decide +kernel
theorem at33324p3 : part 33324 3 = true := by decide +kernel
theorem tested33324 : Done 33324 33325 := one (join at33324p0 at33324p1 at33324p2 at33324p3)
theorem at33325 : job kept 33325 = true := by decide +kernel
theorem tested33325 : Done 33325 33326 := one at33325
theorem at33326 : batch kept 33326 2 = true := by decide +kernel
theorem tested33326 : Done 33326 33328 := lane at33326
theorem at33328p0 : part 33328 0 = true := by decide +kernel
theorem at33328p1 : part 33328 1 = true := by decide +kernel
theorem at33328p2 : part 33328 2 = true := by decide +kernel
theorem at33328p3 : part 33328 3 = true := by decide +kernel
theorem tested33328 : Done 33328 33329 := one (join at33328p0 at33328p1 at33328p2 at33328p3)
theorem at33329 : job kept 33329 = true := by decide +kernel
theorem tested33329 : Done 33329 33330 := one at33329
theorem at33330 : job kept 33330 = true := by decide +kernel
theorem tested33330 : Done 33330 33331 := one at33330
theorem at33331 : job kept 33331 = true := by decide +kernel
theorem tested33331 : Done 33331 33332 := one at33331
theorem at33332 : batch kept 33332 2 = true := by decide +kernel
theorem tested33332 : Done 33332 33334 := lane at33332
theorem at33334p0 : part 33334 0 = true := by decide +kernel
theorem at33334p1 : part 33334 1 = true := by decide +kernel
theorem at33334p2 : part 33334 2 = true := by decide +kernel
theorem at33334p3 : part 33334 3 = true := by decide +kernel
theorem tested33334 : Done 33334 33335 := one (join at33334p0 at33334p1 at33334p2 at33334p3)
theorem at33335 : job kept 33335 = true := by decide +kernel
theorem tested33335 : Done 33335 33336 := one at33335
theorem at33336p0 : part 33336 0 = true := by decide +kernel
theorem at33336p1 : part 33336 1 = true := by decide +kernel
theorem at33336p2 : part 33336 2 = true := by decide +kernel
theorem at33336p3 : part 33336 3 = true := by decide +kernel
theorem tested33336 : Done 33336 33337 := one (join at33336p0 at33336p1 at33336p2 at33336p3)
theorem at33337p0 : part 33337 0 = true := by decide +kernel
theorem at33337p1 : part 33337 1 = true := by decide +kernel
theorem at33337p2 : part 33337 2 = true := by decide +kernel
theorem at33337p3 : part 33337 3 = true := by decide +kernel
theorem tested33337 : Done 33337 33338 := one (join at33337p0 at33337p1 at33337p2 at33337p3)
theorem at33338 : batch kept 33338 2 = true := by decide +kernel
theorem tested33338 : Done 33338 33340 := lane at33338
theorem at33340p0 : part 33340 0 = true := by decide +kernel
theorem at33340p1 : part 33340 1 = true := by decide +kernel
theorem at33340p2 : part 33340 2 = true := by decide +kernel
theorem at33340p3 : part 33340 3 = true := by decide +kernel
theorem tested33340 : Done 33340 33341 := one (join at33340p0 at33340p1 at33340p2 at33340p3)
theorem at33341 : job kept 33341 = true := by decide +kernel
theorem tested33341 : Done 33341 33342 := one at33341
theorem at33342 : job kept 33342 = true := by decide +kernel
theorem tested33342 : Done 33342 33343 := one at33342
theorem at33343 : job kept 33343 = true := by decide +kernel
theorem tested33343 : Done 33343 33344 := one at33343
theorem at33344 : job kept 33344 = true := by decide +kernel
theorem tested33344 : Done 33344 33345 := one at33344
theorem at33345 : job kept 33345 = true := by decide +kernel
theorem tested33345 : Done 33345 33346 := one at33345
theorem at33346p0 : part 33346 0 = true := by decide +kernel
theorem at33346p1 : part 33346 1 = true := by decide +kernel
theorem at33346p2 : part 33346 2 = true := by decide +kernel
theorem at33346p3 : part 33346 3 = true := by decide +kernel
theorem tested33346 : Done 33346 33347 := one (join at33346p0 at33346p1 at33346p2 at33346p3)
theorem at33347 : job kept 33347 = true := by decide +kernel
theorem tested33347 : Done 33347 33348 := one at33347
theorem at33348 : job kept 33348 = true := by decide +kernel
theorem tested33348 : Done 33348 33349 := one at33348
theorem at33349 : job kept 33349 = true := by decide +kernel
theorem tested33349 : Done 33349 33350 := one at33349
theorem at33350 : job kept 33350 = true := by decide +kernel
theorem tested33350 : Done 33350 33351 := one at33350
theorem at33351 : job kept 33351 = true := by decide +kernel
theorem tested33351 : Done 33351 33352 := one at33351
theorem at33352 : job kept 33352 = true := by decide +kernel
theorem tested33352 : Done 33352 33353 := one at33352
theorem at33353 : job kept 33353 = true := by decide +kernel
theorem tested33353 : Done 33353 33354 := one at33353
theorem at33354 : job kept 33354 = true := by decide +kernel
theorem tested33354 : Done 33354 33355 := one at33354
theorem at33355 : job kept 33355 = true := by decide +kernel
theorem tested33355 : Done 33355 33356 := one at33355
theorem at33356 : job kept 33356 = true := by decide +kernel
theorem tested33356 : Done 33356 33357 := one at33356
theorem at33357 : job kept 33357 = true := by decide +kernel
theorem tested33357 : Done 33357 33358 := one at33357
theorem at33358 : job kept 33358 = true := by decide +kernel
theorem tested33358 : Done 33358 33359 := one at33358
theorem at33359 : job kept 33359 = true := by decide +kernel
theorem tested33359 : Done 33359 33360 := one at33359
theorem at33360 : job kept 33360 = true := by decide +kernel
theorem tested33360 : Done 33360 33361 := one at33360

theorem page33170 : Done 33170 33361 :=
  (pair (pair (pair (pair (pair (pair (pair tested33170 tested33171) (pair tested33172 (pair tested33173 tested33174))) (pair (pair tested33175 (pair tested33176 tested33177)) (pair tested33178 (pair tested33179 tested33180)))) (pair (pair (pair tested33181 tested33182) (pair tested33184 (pair tested33185 tested33186))) (pair (pair tested33187 (pair tested33188 tested33189)) (pair tested33190 (pair tested33191 tested33192))))) (pair (pair (pair (pair tested33193 tested33194) (pair tested33195 (pair tested33196 tested33197))) (pair (pair tested33199 (pair tested33200 tested33201)) (pair tested33202 (pair tested33203 tested33204)))) (pair (pair (pair tested33205 tested33206) (pair tested33207 (pair tested33208 tested33209))) (pair (pair tested33210 (pair tested33211 tested33212)) (pair tested33214 (pair tested33215 tested33216)))))) (pair (pair (pair (pair (pair tested33217 tested33218) (pair tested33220 (pair tested33221 tested33223))) (pair (pair tested33224 (pair tested33225 tested33226)) (pair tested33227 (pair tested33228 tested33229)))) (pair (pair (pair tested33230 tested33231) (pair tested33232 (pair tested33233 tested33234))) (pair (pair tested33235 (pair tested33236 tested33237)) (pair tested33238 (pair tested33239 tested33240))))) (pair (pair (pair (pair tested33241 tested33242) (pair tested33244 (pair tested33245 tested33246))) (pair (pair tested33247 (pair tested33249 tested33250)) (pair tested33251 (pair tested33252 tested33253)))) (pair (pair (pair tested33255 tested33256) (pair tested33257 (pair tested33258 tested33259))) (pair (pair tested33260 (pair tested33261 tested33262)) (pair tested33263 (pair tested33264 tested33265))))))) (pair (pair (pair (pair (pair (pair tested33266 tested33268) (pair tested33269 (pair tested33270 tested33271))) (pair (pair tested33272 (pair tested33273 tested33274)) (pair tested33275 (pair tested33276 tested33277)))) (pair (pair (pair tested33278 tested33279) (pair tested33280 (pair tested33281 tested33282))) (pair (pair tested33283 (pair tested33284 tested33285)) (pair tested33286 (pair tested33287 tested33288))))) (pair (pair (pair (pair tested33289 tested33290) (pair tested33291 (pair tested33292 tested33293))) (pair (pair tested33294 (pair tested33295 tested33296)) (pair tested33297 (pair tested33298 tested33299)))) (pair (pair (pair tested33300 tested33301) (pair tested33302 (pair tested33304 tested33305))) (pair (pair tested33306 (pair tested33307 tested33308)) (pair tested33309 (pair tested33310 tested33311)))))) (pair (pair (pair (pair (pair tested33312 tested33313) (pair tested33314 (pair tested33315 tested33316))) (pair (pair tested33317 (pair tested33319 tested33320)) (pair tested33321 (pair tested33322 tested33323)))) (pair (pair (pair tested33324 tested33325) (pair tested33326 (pair tested33328 tested33329))) (pair (pair tested33330 (pair tested33331 tested33332)) (pair tested33334 (pair tested33335 tested33336))))) (pair (pair (pair (pair tested33337 tested33338) (pair tested33340 (pair tested33341 tested33342))) (pair (pair tested33343 (pair tested33344 tested33345)) (pair tested33346 (pair tested33347 tested33348)))) (pair (pair (pair tested33349 (pair tested33350 tested33351)) (pair tested33352 (pair tested33353 tested33354))) (pair (pair tested33355 (pair tested33356 tested33357)) (pair tested33358 (pair tested33359 tested33360))))))))

end A366724.Junco
#print axioms A366724.Junco.page33170
