import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at20170 : job kept 20170 = true := by decide +kernel
theorem tested20170 : Done 20170 20171 := one at20170
theorem at20171 : job kept 20171 = true := by decide +kernel
theorem tested20171 : Done 20171 20172 := one at20171
theorem at20172 : job kept 20172 = true := by decide +kernel
theorem tested20172 : Done 20172 20173 := one at20172
theorem at20173 : job kept 20173 = true := by decide +kernel
theorem tested20173 : Done 20173 20174 := one at20173
theorem at20174 : job kept 20174 = true := by decide +kernel
theorem tested20174 : Done 20174 20175 := one at20174
theorem at20175 : job kept 20175 = true := by decide +kernel
theorem tested20175 : Done 20175 20176 := one at20175
theorem at20176p0 : part 20176 0 = true := by decide +kernel
theorem at20176p1 : part 20176 1 = true := by decide +kernel
theorem at20176p2 : part 20176 2 = true := by decide +kernel
theorem at20176p3 : part 20176 3 = true := by decide +kernel
theorem tested20176 : Done 20176 20177 := one (join at20176p0 at20176p1 at20176p2 at20176p3)
theorem at20177 : job kept 20177 = true := by decide +kernel
theorem tested20177 : Done 20177 20178 := one at20177
theorem at20178 : job kept 20178 = true := by decide +kernel
theorem tested20178 : Done 20178 20179 := one at20178
theorem at20179 : job kept 20179 = true := by decide +kernel
theorem tested20179 : Done 20179 20180 := one at20179
theorem at20180 : job kept 20180 = true := by decide +kernel
theorem tested20180 : Done 20180 20181 := one at20180
theorem at20181 : job kept 20181 = true := by decide +kernel
theorem tested20181 : Done 20181 20182 := one at20181
theorem at20182 : job kept 20182 = true := by decide +kernel
theorem tested20182 : Done 20182 20183 := one at20182
theorem at20183 : job kept 20183 = true := by decide +kernel
theorem tested20183 : Done 20183 20184 := one at20183
theorem at20184p0 : part 20184 0 = true := by decide +kernel
theorem at20184p1 : part 20184 1 = true := by decide +kernel
theorem at20184p2 : part 20184 2 = true := by decide +kernel
theorem at20184p3 : part 20184 3 = true := by decide +kernel
theorem tested20184 : Done 20184 20185 := one (join at20184p0 at20184p1 at20184p2 at20184p3)
theorem at20185p0 : part 20185 0 = true := by decide +kernel
theorem at20185p1 : part 20185 1 = true := by decide +kernel
theorem at20185p2 : part 20185 2 = true := by decide +kernel
theorem at20185p3 : part 20185 3 = true := by decide +kernel
theorem tested20185 : Done 20185 20186 := one (join at20185p0 at20185p1 at20185p2 at20185p3)
theorem at20186 : batch kept 20186 2 = true := by decide +kernel
theorem tested20186 : Done 20186 20188 := lane at20186
theorem at20188 : job kept 20188 = true := by decide +kernel
theorem tested20188 : Done 20188 20189 := one at20188
theorem at20189 : job kept 20189 = true := by decide +kernel
theorem tested20189 : Done 20189 20190 := one at20189
theorem at20190 : job kept 20190 = true := by decide +kernel
theorem tested20190 : Done 20190 20191 := one at20190
theorem at20191 : job kept 20191 = true := by decide +kernel
theorem tested20191 : Done 20191 20192 := one at20191
theorem at20192 : job kept 20192 = true := by decide +kernel
theorem tested20192 : Done 20192 20193 := one at20192
theorem at20193 : job kept 20193 = true := by decide +kernel
theorem tested20193 : Done 20193 20194 := one at20193
theorem at20194p0 : part 20194 0 = true := by decide +kernel
theorem at20194p1 : part 20194 1 = true := by decide +kernel
theorem at20194p2 : part 20194 2 = true := by decide +kernel
theorem at20194p3 : part 20194 3 = true := by decide +kernel
theorem tested20194 : Done 20194 20195 := one (join at20194p0 at20194p1 at20194p2 at20194p3)
theorem at20195 : job kept 20195 = true := by decide +kernel
theorem tested20195 : Done 20195 20196 := one at20195
theorem at20196p0 : part 20196 0 = true := by decide +kernel
theorem at20196p1 : part 20196 1 = true := by decide +kernel
theorem at20196p2 : part 20196 2 = true := by decide +kernel
theorem at20196p3 : part 20196 3 = true := by decide +kernel
theorem tested20196 : Done 20196 20197 := one (join at20196p0 at20196p1 at20196p2 at20196p3)
theorem at20197 : job kept 20197 = true := by decide +kernel
theorem tested20197 : Done 20197 20198 := one at20197
theorem at20198 : batch kept 20198 2 = true := by decide +kernel
theorem tested20198 : Done 20198 20200 := lane at20198
theorem at20200p0 : part 20200 0 = true := by decide +kernel
theorem at20200p1 : part 20200 1 = true := by decide +kernel
theorem at20200p2 : part 20200 2 = true := by decide +kernel
theorem at20200p3 : part 20200 3 = true := by decide +kernel
theorem tested20200 : Done 20200 20201 := one (join at20200p0 at20200p1 at20200p2 at20200p3)
theorem at20201 : job kept 20201 = true := by decide +kernel
theorem tested20201 : Done 20201 20202 := one at20201
theorem at20202 : job kept 20202 = true := by decide +kernel
theorem tested20202 : Done 20202 20203 := one at20202
theorem at20203 : job kept 20203 = true := by decide +kernel
theorem tested20203 : Done 20203 20204 := one at20203
theorem at20204 : job kept 20204 = true := by decide +kernel
theorem tested20204 : Done 20204 20205 := one at20204
theorem at20205 : job kept 20205 = true := by decide +kernel
theorem tested20205 : Done 20205 20206 := one at20205
theorem at20206p0 : part 20206 0 = true := by decide +kernel
theorem at20206p1 : part 20206 1 = true := by decide +kernel
theorem at20206p2 : part 20206 2 = true := by decide +kernel
theorem at20206p3 : part 20206 3 = true := by decide +kernel
theorem tested20206 : Done 20206 20207 := one (join at20206p0 at20206p1 at20206p2 at20206p3)
theorem at20207 : job kept 20207 = true := by decide +kernel
theorem tested20207 : Done 20207 20208 := one at20207
theorem at20208 : job kept 20208 = true := by decide +kernel
theorem tested20208 : Done 20208 20209 := one at20208
theorem at20209p0 : part 20209 0 = true := by decide +kernel
theorem at20209p1 : part 20209 1 = true := by decide +kernel
theorem at20209p2 : part 20209 2 = true := by decide +kernel
theorem at20209p3 : part 20209 3 = true := by decide +kernel
theorem tested20209 : Done 20209 20210 := one (join at20209p0 at20209p1 at20209p2 at20209p3)
theorem at20210 : job kept 20210 = true := by decide +kernel
theorem tested20210 : Done 20210 20211 := one at20210
theorem at20211 : job kept 20211 = true := by decide +kernel
theorem tested20211 : Done 20211 20212 := one at20211
theorem at20212p0 : part 20212 0 = true := by decide +kernel
theorem at20212p1 : part 20212 1 = true := by decide +kernel
theorem at20212p2 : part 20212 2 = true := by decide +kernel
theorem at20212p3 : part 20212 3 = true := by decide +kernel
theorem tested20212 : Done 20212 20213 := one (join at20212p0 at20212p1 at20212p2 at20212p3)
theorem at20213 : job kept 20213 = true := by decide +kernel
theorem tested20213 : Done 20213 20214 := one at20213
theorem at20214 : job kept 20214 = true := by decide +kernel
theorem tested20214 : Done 20214 20215 := one at20214
theorem at20215 : job kept 20215 = true := by decide +kernel
theorem tested20215 : Done 20215 20216 := one at20215
theorem at20216 : job kept 20216 = true := by decide +kernel
theorem tested20216 : Done 20216 20217 := one at20216
theorem at20217p0 : part 20217 0 = true := by decide +kernel
theorem at20217p1 : part 20217 1 = true := by decide +kernel
theorem at20217p2 : part 20217 2 = true := by decide +kernel
theorem at20217p3 : part 20217 3 = true := by decide +kernel
theorem tested20217 : Done 20217 20218 := one (join at20217p0 at20217p1 at20217p2 at20217p3)
theorem at20218 : job kept 20218 = true := by decide +kernel
theorem tested20218 : Done 20218 20219 := one at20218
theorem at20219 : job kept 20219 = true := by decide +kernel
theorem tested20219 : Done 20219 20220 := one at20219
theorem at20220 : job kept 20220 = true := by decide +kernel
theorem tested20220 : Done 20220 20221 := one at20220
theorem at20221 : job kept 20221 = true := by decide +kernel
theorem tested20221 : Done 20221 20222 := one at20221
theorem at20222 : batch kept 20222 2 = true := by decide +kernel
theorem tested20222 : Done 20222 20224 := lane at20222
theorem at20224p0 : part 20224 0 = true := by decide +kernel
theorem at20224p1 : part 20224 1 = true := by decide +kernel
theorem at20224p2 : part 20224 2 = true := by decide +kernel
theorem at20224p3 : part 20224 3 = true := by decide +kernel
theorem tested20224 : Done 20224 20225 := one (join at20224p0 at20224p1 at20224p2 at20224p3)
theorem at20225 : job kept 20225 = true := by decide +kernel
theorem tested20225 : Done 20225 20226 := one at20225
theorem at20226 : job kept 20226 = true := by decide +kernel
theorem tested20226 : Done 20226 20227 := one at20226
theorem at20227 : batch kept 20227 2 = true := by decide +kernel
theorem tested20227 : Done 20227 20229 := lane at20227
theorem at20229 : job kept 20229 = true := by decide +kernel
theorem tested20229 : Done 20229 20230 := one at20229
theorem at20230 : job kept 20230 = true := by decide +kernel
theorem tested20230 : Done 20230 20231 := one at20230
theorem at20231 : job kept 20231 = true := by decide +kernel
theorem tested20231 : Done 20231 20232 := one at20231
theorem at20232 : job kept 20232 = true := by decide +kernel
theorem tested20232 : Done 20232 20233 := one at20232
theorem at20233p0 : part 20233 0 = true := by decide +kernel
theorem at20233p1 : part 20233 1 = true := by decide +kernel
theorem at20233p2 : part 20233 2 = true := by decide +kernel
theorem at20233p3 : part 20233 3 = true := by decide +kernel
theorem tested20233 : Done 20233 20234 := one (join at20233p0 at20233p1 at20233p2 at20233p3)
theorem at20234 : batch kept 20234 2 = true := by decide +kernel
theorem tested20234 : Done 20234 20236 := lane at20234
theorem at20236p0 : part 20236 0 = true := by decide +kernel
theorem at20236p1 : part 20236 1 = true := by decide +kernel
theorem at20236p2 : part 20236 2 = true := by decide +kernel
theorem at20236p3 : part 20236 3 = true := by decide +kernel
theorem tested20236 : Done 20236 20237 := one (join at20236p0 at20236p1 at20236p2 at20236p3)
theorem at20237 : job kept 20237 = true := by decide +kernel
theorem tested20237 : Done 20237 20238 := one at20237
theorem at20238 : job kept 20238 = true := by decide +kernel
theorem tested20238 : Done 20238 20239 := one at20238
theorem at20239 : job kept 20239 = true := by decide +kernel
theorem tested20239 : Done 20239 20240 := one at20239
theorem at20240 : job kept 20240 = true := by decide +kernel
theorem tested20240 : Done 20240 20241 := one at20240
theorem at20241p0 : part 20241 0 = true := by decide +kernel
theorem at20241p1 : part 20241 1 = true := by decide +kernel
theorem at20241p2 : part 20241 2 = true := by decide +kernel
theorem at20241p3 : part 20241 3 = true := by decide +kernel
theorem tested20241 : Done 20241 20242 := one (join at20241p0 at20241p1 at20241p2 at20241p3)
theorem at20242 : job kept 20242 = true := by decide +kernel
theorem tested20242 : Done 20242 20243 := one at20242
theorem at20243 : job kept 20243 = true := by decide +kernel
theorem tested20243 : Done 20243 20244 := one at20243
theorem at20244p0 : part 20244 0 = true := by decide +kernel
theorem at20244p1 : part 20244 1 = true := by decide +kernel
theorem at20244p2 : part 20244 2 = true := by decide +kernel
theorem at20244p3 : part 20244 3 = true := by decide +kernel
theorem tested20244 : Done 20244 20245 := one (join at20244p0 at20244p1 at20244p2 at20244p3)
theorem at20245 : job kept 20245 = true := by decide +kernel
theorem tested20245 : Done 20245 20246 := one at20245
theorem at20246 : job kept 20246 = true := by decide +kernel
theorem tested20246 : Done 20246 20247 := one at20246
theorem at20247 : job kept 20247 = true := by decide +kernel
theorem tested20247 : Done 20247 20248 := one at20247
theorem at20248 : job kept 20248 = true := by decide +kernel
theorem tested20248 : Done 20248 20249 := one at20248
theorem at20249 : job kept 20249 = true := by decide +kernel
theorem tested20249 : Done 20249 20250 := one at20249
theorem at20250 : job kept 20250 = true := by decide +kernel
theorem tested20250 : Done 20250 20251 := one at20250
theorem at20251 : job kept 20251 = true := by decide +kernel
theorem tested20251 : Done 20251 20252 := one at20251
theorem at20252 : job kept 20252 = true := by decide +kernel
theorem tested20252 : Done 20252 20253 := one at20252
theorem at20253 : job kept 20253 = true := by decide +kernel
theorem tested20253 : Done 20253 20254 := one at20253
theorem at20254p0 : part 20254 0 = true := by decide +kernel
theorem at20254p1 : part 20254 1 = true := by decide +kernel
theorem at20254p2 : part 20254 2 = true := by decide +kernel
theorem at20254p3 : part 20254 3 = true := by decide +kernel
theorem tested20254 : Done 20254 20255 := one (join at20254p0 at20254p1 at20254p2 at20254p3)
theorem at20255 : job kept 20255 = true := by decide +kernel
theorem tested20255 : Done 20255 20256 := one at20255
theorem at20256p0 : part 20256 0 = true := by decide +kernel
theorem at20256p1 : part 20256 1 = true := by decide +kernel
theorem at20256p2 : part 20256 2 = true := by decide +kernel
theorem at20256p3 : part 20256 3 = true := by decide +kernel
theorem tested20256 : Done 20256 20257 := one (join at20256p0 at20256p1 at20256p2 at20256p3)
theorem at20257p0 : part 20257 0 = true := by decide +kernel
theorem at20257p1 : part 20257 1 = true := by decide +kernel
theorem at20257p2 : part 20257 2 = true := by decide +kernel
theorem at20257p3 : part 20257 3 = true := by decide +kernel
theorem tested20257 : Done 20257 20258 := one (join at20257p0 at20257p1 at20257p2 at20257p3)
theorem at20258 : job kept 20258 = true := by decide +kernel
theorem tested20258 : Done 20258 20259 := one at20258
theorem at20259 : job kept 20259 = true := by decide +kernel
theorem tested20259 : Done 20259 20260 := one at20259
theorem at20260p0 : part 20260 0 = true := by decide +kernel
theorem at20260p1 : part 20260 1 = true := by decide +kernel
theorem at20260p2 : part 20260 2 = true := by decide +kernel
theorem at20260p3 : part 20260 3 = true := by decide +kernel
theorem tested20260 : Done 20260 20261 := one (join at20260p0 at20260p1 at20260p2 at20260p3)
theorem at20261 : batch kept 20261 2 = true := by decide +kernel
theorem tested20261 : Done 20261 20263 := lane at20261
theorem at20263 : job kept 20263 = true := by decide +kernel
theorem tested20263 : Done 20263 20264 := one at20263
theorem at20264 : job kept 20264 = true := by decide +kernel
theorem tested20264 : Done 20264 20265 := one at20264
theorem at20265p0 : part 20265 0 = true := by decide +kernel
theorem at20265p1 : part 20265 1 = true := by decide +kernel
theorem at20265p2 : part 20265 2 = true := by decide +kernel
theorem at20265p3 : part 20265 3 = true := by decide +kernel
theorem tested20265 : Done 20265 20266 := one (join at20265p0 at20265p1 at20265p2 at20265p3)
theorem at20266p0 : part 20266 0 = true := by decide +kernel
theorem at20266p1 : part 20266 1 = true := by decide +kernel
theorem at20266p2 : part 20266 2 = true := by decide +kernel
theorem at20266p3 : part 20266 3 = true := by decide +kernel
theorem tested20266 : Done 20266 20267 := one (join at20266p0 at20266p1 at20266p2 at20266p3)
theorem at20267 : job kept 20267 = true := by decide +kernel
theorem tested20267 : Done 20267 20268 := one at20267
theorem at20268 : job kept 20268 = true := by decide +kernel
theorem tested20268 : Done 20268 20269 := one at20268
theorem at20269 : job kept 20269 = true := by decide +kernel
theorem tested20269 : Done 20269 20270 := one at20269
theorem at20270 : job kept 20270 = true := by decide +kernel
theorem tested20270 : Done 20270 20271 := one at20270
theorem at20271 : job kept 20271 = true := by decide +kernel
theorem tested20271 : Done 20271 20272 := one at20271
theorem at20272 : job kept 20272 = true := by decide +kernel
theorem tested20272 : Done 20272 20273 := one at20272
theorem at20273 : job kept 20273 = true := by decide +kernel
theorem tested20273 : Done 20273 20274 := one at20273
theorem at20274p0 : part 20274 0 = true := by decide +kernel
theorem at20274p1 : part 20274 1 = true := by decide +kernel
theorem at20274p2 : part 20274 2 = true := by decide +kernel
theorem at20274p3 : part 20274 3 = true := by decide +kernel
theorem tested20274 : Done 20274 20275 := one (join at20274p0 at20274p1 at20274p2 at20274p3)
theorem at20275 : job kept 20275 = true := by decide +kernel
theorem tested20275 : Done 20275 20276 := one at20275
theorem at20276 : job kept 20276 = true := by decide +kernel
theorem tested20276 : Done 20276 20277 := one at20276
theorem at20277 : job kept 20277 = true := by decide +kernel
theorem tested20277 : Done 20277 20278 := one at20277
theorem at20278 : job kept 20278 = true := by decide +kernel
theorem tested20278 : Done 20278 20279 := one at20278
theorem at20279 : job kept 20279 = true := by decide +kernel
theorem tested20279 : Done 20279 20280 := one at20279
theorem at20280p0 : part 20280 0 = true := by decide +kernel
theorem at20280p1 : part 20280 1 = true := by decide +kernel
theorem at20280p2 : part 20280 2 = true := by decide +kernel
theorem at20280p3 : part 20280 3 = true := by decide +kernel
theorem tested20280 : Done 20280 20281 := one (join at20280p0 at20280p1 at20280p2 at20280p3)
theorem at20281p0 : part 20281 0 = true := by decide +kernel
theorem at20281p1 : part 20281 1 = true := by decide +kernel
theorem at20281p2 : part 20281 2 = true := by decide +kernel
theorem at20281p3 : part 20281 3 = true := by decide +kernel
theorem tested20281 : Done 20281 20282 := one (join at20281p0 at20281p1 at20281p2 at20281p3)
theorem at20282 : batch kept 20282 2 = true := by decide +kernel
theorem tested20282 : Done 20282 20284 := lane at20282
theorem at20284p0 : part 20284 0 = true := by decide +kernel
theorem at20284p1 : part 20284 1 = true := by decide +kernel
theorem at20284p2 : part 20284 2 = true := by decide +kernel
theorem at20284p3 : part 20284 3 = true := by decide +kernel
theorem tested20284 : Done 20284 20285 := one (join at20284p0 at20284p1 at20284p2 at20284p3)
theorem at20285 : job kept 20285 = true := by decide +kernel
theorem tested20285 : Done 20285 20286 := one at20285
theorem at20286 : job kept 20286 = true := by decide +kernel
theorem tested20286 : Done 20286 20287 := one at20286
theorem at20287 : job kept 20287 = true := by decide +kernel
theorem tested20287 : Done 20287 20288 := one at20287
theorem at20288 : job kept 20288 = true := by decide +kernel
theorem tested20288 : Done 20288 20289 := one at20288
theorem at20289p0 : part 20289 0 = true := by decide +kernel
theorem at20289p1 : part 20289 1 = true := by decide +kernel
theorem at20289p2 : part 20289 2 = true := by decide +kernel
theorem at20289p3 : part 20289 3 = true := by decide +kernel
theorem tested20289 : Done 20289 20290 := one (join at20289p0 at20289p1 at20289p2 at20289p3)
theorem at20290 : job kept 20290 = true := by decide +kernel
theorem tested20290 : Done 20290 20291 := one at20290
theorem at20291 : job kept 20291 = true := by decide +kernel
theorem tested20291 : Done 20291 20292 := one at20291
theorem at20292p0 : part 20292 0 = true := by decide +kernel
theorem at20292p1 : part 20292 1 = true := by decide +kernel
theorem at20292p2 : part 20292 2 = true := by decide +kernel
theorem at20292p3 : part 20292 3 = true := by decide +kernel
theorem tested20292 : Done 20292 20293 := one (join at20292p0 at20292p1 at20292p2 at20292p3)
theorem at20293 : job kept 20293 = true := by decide +kernel
theorem tested20293 : Done 20293 20294 := one at20293
theorem at20294 : job kept 20294 = true := by decide +kernel
theorem tested20294 : Done 20294 20295 := one at20294
theorem at20295 : job kept 20295 = true := by decide +kernel
theorem tested20295 : Done 20295 20296 := one at20295
theorem at20296p0 : part 20296 0 = true := by decide +kernel
theorem at20296p1 : part 20296 1 = true := by decide +kernel
theorem at20296p2 : part 20296 2 = true := by decide +kernel
theorem at20296p3 : part 20296 3 = true := by decide +kernel
theorem tested20296 : Done 20296 20297 := one (join at20296p0 at20296p1 at20296p2 at20296p3)
theorem at20297 : job kept 20297 = true := by decide +kernel
theorem tested20297 : Done 20297 20298 := one at20297
theorem at20298 : job kept 20298 = true := by decide +kernel
theorem tested20298 : Done 20298 20299 := one at20298
theorem at20299 : job kept 20299 = true := by decide +kernel
theorem tested20299 : Done 20299 20300 := one at20299
theorem at20300 : job kept 20300 = true := by decide +kernel
theorem tested20300 : Done 20300 20301 := one at20300
theorem at20301 : job kept 20301 = true := by decide +kernel
theorem tested20301 : Done 20301 20302 := one at20301
theorem at20302 : job kept 20302 = true := by decide +kernel
theorem tested20302 : Done 20302 20303 := one at20302
theorem at20303 : job kept 20303 = true := by decide +kernel
theorem tested20303 : Done 20303 20304 := one at20303
theorem at20304 : job kept 20304 = true := by decide +kernel
theorem tested20304 : Done 20304 20305 := one at20304
theorem at20305p0 : part 20305 0 = true := by decide +kernel
theorem at20305p1 : part 20305 1 = true := by decide +kernel
theorem at20305p2 : part 20305 2 = true := by decide +kernel
theorem at20305p3 : part 20305 3 = true := by decide +kernel
theorem tested20305 : Done 20305 20306 := one (join at20305p0 at20305p1 at20305p2 at20305p3)
theorem at20306 : batch kept 20306 2 = true := by decide +kernel
theorem tested20306 : Done 20306 20308 := lane at20306
theorem at20308p0 : part 20308 0 = true := by decide +kernel
theorem at20308p1 : part 20308 1 = true := by decide +kernel
theorem at20308p2 : part 20308 2 = true := by decide +kernel
theorem at20308p3 : part 20308 3 = true := by decide +kernel
theorem tested20308 : Done 20308 20309 := one (join at20308p0 at20308p1 at20308p2 at20308p3)
theorem at20309 : job kept 20309 = true := by decide +kernel
theorem tested20309 : Done 20309 20310 := one at20309
theorem at20310 : job kept 20310 = true := by decide +kernel
theorem tested20310 : Done 20310 20311 := one at20310
theorem at20311 : job kept 20311 = true := by decide +kernel
theorem tested20311 : Done 20311 20312 := one at20311
theorem at20312 : job kept 20312 = true := by decide +kernel
theorem tested20312 : Done 20312 20313 := one at20312
theorem at20313p0 : part 20313 0 = true := by decide +kernel
theorem at20313p1 : part 20313 1 = true := by decide +kernel
theorem at20313p2 : part 20313 2 = true := by decide +kernel
theorem at20313p3 : part 20313 3 = true := by decide +kernel
theorem tested20313 : Done 20313 20314 := one (join at20313p0 at20313p1 at20313p2 at20313p3)
theorem at20314p0 : part 20314 0 = true := by decide +kernel
theorem at20314p1 : part 20314 1 = true := by decide +kernel
theorem at20314p2 : part 20314 2 = true := by decide +kernel
theorem at20314p3 : part 20314 3 = true := by decide +kernel
theorem tested20314 : Done 20314 20315 := one (join at20314p0 at20314p1 at20314p2 at20314p3)
theorem at20315 : job kept 20315 = true := by decide +kernel
theorem tested20315 : Done 20315 20316 := one at20315
theorem at20316p0 : part 20316 0 = true := by decide +kernel
theorem at20316p1 : part 20316 1 = true := by decide +kernel
theorem at20316p2 : part 20316 2 = true := by decide +kernel
theorem at20316p3 : part 20316 3 = true := by decide +kernel
theorem tested20316 : Done 20316 20317 := one (join at20316p0 at20316p1 at20316p2 at20316p3)
theorem at20317 : batch kept 20317 2 = true := by decide +kernel
theorem tested20317 : Done 20317 20319 := lane at20317
theorem at20319 : job kept 20319 = true := by decide +kernel
theorem tested20319 : Done 20319 20320 := one at20319
theorem at20320p0 : part 20320 0 = true := by decide +kernel
theorem at20320p1 : part 20320 1 = true := by decide +kernel
theorem at20320p2 : part 20320 2 = true := by decide +kernel
theorem at20320p3 : part 20320 3 = true := by decide +kernel
theorem tested20320 : Done 20320 20321 := one (join at20320p0 at20320p1 at20320p2 at20320p3)
theorem at20321 : job kept 20321 = true := by decide +kernel
theorem tested20321 : Done 20321 20322 := one at20321
theorem at20322 : job kept 20322 = true := by decide +kernel
theorem tested20322 : Done 20322 20323 := one at20322
theorem at20323 : job kept 20323 = true := by decide +kernel
theorem tested20323 : Done 20323 20324 := one at20323
theorem at20324 : job kept 20324 = true := by decide +kernel
theorem tested20324 : Done 20324 20325 := one at20324
theorem at20325 : job kept 20325 = true := by decide +kernel
theorem tested20325 : Done 20325 20326 := one at20325
theorem at20326p0 : part 20326 0 = true := by decide +kernel
theorem at20326p1 : part 20326 1 = true := by decide +kernel
theorem at20326p2 : part 20326 2 = true := by decide +kernel
theorem at20326p3 : part 20326 3 = true := by decide +kernel
theorem tested20326 : Done 20326 20327 := one (join at20326p0 at20326p1 at20326p2 at20326p3)
theorem at20327 : job kept 20327 = true := by decide +kernel
theorem tested20327 : Done 20327 20328 := one at20327
theorem at20328 : job kept 20328 = true := by decide +kernel
theorem tested20328 : Done 20328 20329 := one at20328
theorem at20329p0 : part 20329 0 = true := by decide +kernel
theorem at20329p1 : part 20329 1 = true := by decide +kernel
theorem at20329p2 : part 20329 2 = true := by decide +kernel
theorem at20329p3 : part 20329 3 = true := by decide +kernel
theorem tested20329 : Done 20329 20330 := one (join at20329p0 at20329p1 at20329p2 at20329p3)
theorem at20330 : job kept 20330 = true := by decide +kernel
theorem tested20330 : Done 20330 20331 := one at20330
theorem at20331 : job kept 20331 = true := by decide +kernel
theorem tested20331 : Done 20331 20332 := one at20331
theorem at20332 : job kept 20332 = true := by decide +kernel
theorem tested20332 : Done 20332 20333 := one at20332
theorem at20333 : job kept 20333 = true := by decide +kernel
theorem tested20333 : Done 20333 20334 := one at20333
theorem at20334 : job kept 20334 = true := by decide +kernel
theorem tested20334 : Done 20334 20335 := one at20334
theorem at20335 : job kept 20335 = true := by decide +kernel
theorem tested20335 : Done 20335 20336 := one at20335
theorem at20336 : job kept 20336 = true := by decide +kernel
theorem tested20336 : Done 20336 20337 := one at20336
theorem at20337p0 : part 20337 0 = true := by decide +kernel
theorem at20337p1 : part 20337 1 = true := by decide +kernel
theorem at20337p2 : part 20337 2 = true := by decide +kernel
theorem at20337p3 : part 20337 3 = true := by decide +kernel
theorem tested20337 : Done 20337 20338 := one (join at20337p0 at20337p1 at20337p2 at20337p3)
theorem at20338 : job kept 20338 = true := by decide +kernel
theorem tested20338 : Done 20338 20339 := one at20338
theorem at20339 : job kept 20339 = true := by decide +kernel
theorem tested20339 : Done 20339 20340 := one at20339
theorem at20340 : job kept 20340 = true := by decide +kernel
theorem tested20340 : Done 20340 20341 := one at20340

theorem page20170 : Done 20170 20341 :=
  (pair (pair (pair (pair (pair (pair (pair tested20170 tested20171) (pair tested20172 (pair tested20173 tested20174))) (pair (pair tested20175 tested20176) (pair tested20177 (pair tested20178 tested20179)))) (pair (pair (pair tested20180 tested20181) (pair tested20182 (pair tested20183 tested20184))) (pair (pair tested20185 tested20186) (pair tested20188 (pair tested20189 tested20190))))) (pair (pair (pair (pair tested20191 tested20192) (pair tested20193 (pair tested20194 tested20195))) (pair (pair tested20196 tested20197) (pair tested20198 (pair tested20200 tested20201)))) (pair (pair (pair tested20202 tested20203) (pair tested20204 (pair tested20205 tested20206))) (pair (pair tested20207 tested20208) (pair tested20209 (pair tested20210 tested20211)))))) (pair (pair (pair (pair (pair tested20212 tested20213) (pair tested20214 (pair tested20215 tested20216))) (pair (pair tested20217 tested20218) (pair tested20219 (pair tested20220 tested20221)))) (pair (pair (pair tested20222 tested20224) (pair tested20225 (pair tested20226 tested20227))) (pair (pair tested20229 tested20230) (pair tested20231 (pair tested20232 tested20233))))) (pair (pair (pair (pair tested20234 tested20236) (pair tested20237 (pair tested20238 tested20239))) (pair (pair tested20240 tested20241) (pair tested20242 (pair tested20243 tested20244)))) (pair (pair (pair tested20245 tested20246) (pair tested20247 (pair tested20248 tested20249))) (pair (pair tested20250 (pair tested20251 tested20252)) (pair tested20253 (pair tested20254 tested20255))))))) (pair (pair (pair (pair (pair (pair tested20256 tested20257) (pair tested20258 (pair tested20259 tested20260))) (pair (pair tested20261 tested20263) (pair tested20264 (pair tested20265 tested20266)))) (pair (pair (pair tested20267 tested20268) (pair tested20269 (pair tested20270 tested20271))) (pair (pair tested20272 tested20273) (pair tested20274 (pair tested20275 tested20276))))) (pair (pair (pair (pair tested20277 tested20278) (pair tested20279 (pair tested20280 tested20281))) (pair (pair tested20282 tested20284) (pair tested20285 (pair tested20286 tested20287)))) (pair (pair (pair tested20288 tested20289) (pair tested20290 (pair tested20291 tested20292))) (pair (pair tested20293 tested20294) (pair tested20295 (pair tested20296 tested20297)))))) (pair (pair (pair (pair (pair tested20298 tested20299) (pair tested20300 (pair tested20301 tested20302))) (pair (pair tested20303 tested20304) (pair tested20305 (pair tested20306 tested20308)))) (pair (pair (pair tested20309 tested20310) (pair tested20311 (pair tested20312 tested20313))) (pair (pair tested20314 tested20315) (pair tested20316 (pair tested20317 tested20319))))) (pair (pair (pair (pair tested20320 tested20321) (pair tested20322 (pair tested20323 tested20324))) (pair (pair tested20325 tested20326) (pair tested20327 (pair tested20328 tested20329)))) (pair (pair (pair tested20330 tested20331) (pair tested20332 (pair tested20333 tested20334))) (pair (pair tested20335 (pair tested20336 tested20337)) (pair tested20338 (pair tested20339 tested20340))))))))

end A366724.Junco
#print axioms A366724.Junco.page20170
