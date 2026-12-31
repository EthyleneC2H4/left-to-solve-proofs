import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at41202 : job kept 41202 = true := by decide +kernel
theorem tested41202 : Done 41202 41203 := one at41202
theorem at41203 : job kept 41203 = true := by decide +kernel
theorem tested41203 : Done 41203 41204 := one at41203
theorem at41204 : job kept 41204 = true := by decide +kernel
theorem tested41204 : Done 41204 41205 := one at41204
theorem at41205 : job kept 41205 = true := by decide +kernel
theorem tested41205 : Done 41205 41206 := one at41205
theorem at41206p0 : part 41206 0 = true := by decide +kernel
theorem at41206p1 : part 41206 1 = true := by decide +kernel
theorem at41206p2 : part 41206 2 = true := by decide +kernel
theorem at41206p3 : part 41206 3 = true := by decide +kernel
theorem tested41206 : Done 41206 41207 := one (join at41206p0 at41206p1 at41206p2 at41206p3)
theorem at41207 : job kept 41207 = true := by decide +kernel
theorem tested41207 : Done 41207 41208 := one at41207
theorem at41208 : job kept 41208 = true := by decide +kernel
theorem tested41208 : Done 41208 41209 := one at41208
theorem at41209p0 : part 41209 0 = true := by decide +kernel
theorem at41209p1 : part 41209 1 = true := by decide +kernel
theorem at41209p2 : part 41209 2 = true := by decide +kernel
theorem at41209p3 : part 41209 3 = true := by decide +kernel
theorem tested41209 : Done 41209 41210 := one (join at41209p0 at41209p1 at41209p2 at41209p3)
theorem at41210 : job kept 41210 = true := by decide +kernel
theorem tested41210 : Done 41210 41211 := one at41210
theorem at41211 : job kept 41211 = true := by decide +kernel
theorem tested41211 : Done 41211 41212 := one at41211
theorem at41212 : job kept 41212 = true := by decide +kernel
theorem tested41212 : Done 41212 41213 := one at41212
theorem at41213 : job kept 41213 = true := by decide +kernel
theorem tested41213 : Done 41213 41214 := one at41213
theorem at41214 : job kept 41214 = true := by decide +kernel
theorem tested41214 : Done 41214 41215 := one at41214
theorem at41215 : job kept 41215 = true := by decide +kernel
theorem tested41215 : Done 41215 41216 := one at41215
theorem at41216 : job kept 41216 = true := by decide +kernel
theorem tested41216 : Done 41216 41217 := one at41216
theorem at41217p0 : part 41217 0 = true := by decide +kernel
theorem at41217p1 : part 41217 1 = true := by decide +kernel
theorem at41217p2 : part 41217 2 = true := by decide +kernel
theorem at41217p3 : part 41217 3 = true := by decide +kernel
theorem tested41217 : Done 41217 41218 := one (join at41217p0 at41217p1 at41217p2 at41217p3)
theorem at41218 : job kept 41218 = true := by decide +kernel
theorem tested41218 : Done 41218 41219 := one at41218
theorem at41219 : job kept 41219 = true := by decide +kernel
theorem tested41219 : Done 41219 41220 := one at41219
theorem at41220 : job kept 41220 = true := by decide +kernel
theorem tested41220 : Done 41220 41221 := one at41220
theorem at41221 : job kept 41221 = true := by decide +kernel
theorem tested41221 : Done 41221 41222 := one at41221
theorem at41222 : batch kept 41222 2 = true := by decide +kernel
theorem tested41222 : Done 41222 41224 := lane at41222
theorem at41224p0 : part 41224 0 = true := by decide +kernel
theorem at41224p1 : part 41224 1 = true := by decide +kernel
theorem at41224p2 : part 41224 2 = true := by decide +kernel
theorem at41224p3 : part 41224 3 = true := by decide +kernel
theorem tested41224 : Done 41224 41225 := one (join at41224p0 at41224p1 at41224p2 at41224p3)
theorem at41225 : job kept 41225 = true := by decide +kernel
theorem tested41225 : Done 41225 41226 := one at41225
theorem at41226 : job kept 41226 = true := by decide +kernel
theorem tested41226 : Done 41226 41227 := one at41226
theorem at41227 : batch kept 41227 2 = true := by decide +kernel
theorem tested41227 : Done 41227 41229 := lane at41227
theorem at41229 : job kept 41229 = true := by decide +kernel
theorem tested41229 : Done 41229 41230 := one at41229
theorem at41230 : job kept 41230 = true := by decide +kernel
theorem tested41230 : Done 41230 41231 := one at41230
theorem at41231 : job kept 41231 = true := by decide +kernel
theorem tested41231 : Done 41231 41232 := one at41231
theorem at41232 : job kept 41232 = true := by decide +kernel
theorem tested41232 : Done 41232 41233 := one at41232
theorem at41233p0 : part 41233 0 = true := by decide +kernel
theorem at41233p1 : part 41233 1 = true := by decide +kernel
theorem at41233p2 : part 41233 2 = true := by decide +kernel
theorem at41233p3 : part 41233 3 = true := by decide +kernel
theorem tested41233 : Done 41233 41234 := one (join at41233p0 at41233p1 at41233p2 at41233p3)
theorem at41234 : batch kept 41234 2 = true := by decide +kernel
theorem tested41234 : Done 41234 41236 := lane at41234
theorem at41236p0 : part 41236 0 = true := by decide +kernel
theorem at41236p1 : part 41236 1 = true := by decide +kernel
theorem at41236p2 : part 41236 2 = true := by decide +kernel
theorem at41236p3 : part 41236 3 = true := by decide +kernel
theorem tested41236 : Done 41236 41237 := one (join at41236p0 at41236p1 at41236p2 at41236p3)
theorem at41237 : batch kept 41237 2 = true := by decide +kernel
theorem tested41237 : Done 41237 41239 := lane at41237
theorem at41239 : job kept 41239 = true := by decide +kernel
theorem tested41239 : Done 41239 41240 := one at41239
theorem at41240 : job kept 41240 = true := by decide +kernel
theorem tested41240 : Done 41240 41241 := one at41240
theorem at41241p0 : part 41241 0 = true := by decide +kernel
theorem at41241p1 : part 41241 1 = true := by decide +kernel
theorem at41241p2 : part 41241 2 = true := by decide +kernel
theorem at41241p3 : part 41241 3 = true := by decide +kernel
theorem tested41241 : Done 41241 41242 := one (join at41241p0 at41241p1 at41241p2 at41241p3)
theorem at41242 : job kept 41242 = true := by decide +kernel
theorem tested41242 : Done 41242 41243 := one at41242
theorem at41243 : job kept 41243 = true := by decide +kernel
theorem tested41243 : Done 41243 41244 := one at41243
theorem at41244 : job kept 41244 = true := by decide +kernel
theorem tested41244 : Done 41244 41245 := one at41244
theorem at41245 : job kept 41245 = true := by decide +kernel
theorem tested41245 : Done 41245 41246 := one at41245
theorem at41246 : batch kept 41246 2 = true := by decide +kernel
theorem tested41246 : Done 41246 41248 := lane at41246
theorem at41248 : job kept 41248 = true := by decide +kernel
theorem tested41248 : Done 41248 41249 := one at41248
theorem at41249 : job kept 41249 = true := by decide +kernel
theorem tested41249 : Done 41249 41250 := one at41249
theorem at41250 : job kept 41250 = true := by decide +kernel
theorem tested41250 : Done 41250 41251 := one at41250
theorem at41251 : job kept 41251 = true := by decide +kernel
theorem tested41251 : Done 41251 41252 := one at41251
theorem at41252 : job kept 41252 = true := by decide +kernel
theorem tested41252 : Done 41252 41253 := one at41252
theorem at41253 : job kept 41253 = true := by decide +kernel
theorem tested41253 : Done 41253 41254 := one at41253
theorem at41254 : job kept 41254 = true := by decide +kernel
theorem tested41254 : Done 41254 41255 := one at41254
theorem at41255 : job kept 41255 = true := by decide +kernel
theorem tested41255 : Done 41255 41256 := one at41255
theorem at41256 : job kept 41256 = true := by decide +kernel
theorem tested41256 : Done 41256 41257 := one at41256
theorem at41257p0 : part 41257 0 = true := by decide +kernel
theorem at41257p1 : part 41257 1 = true := by decide +kernel
theorem at41257p2 : part 41257 2 = true := by decide +kernel
theorem at41257p3 : part 41257 3 = true := by decide +kernel
theorem tested41257 : Done 41257 41258 := one (join at41257p0 at41257p1 at41257p2 at41257p3)
theorem at41258 : job kept 41258 = true := by decide +kernel
theorem tested41258 : Done 41258 41259 := one at41258
theorem at41259 : job kept 41259 = true := by decide +kernel
theorem tested41259 : Done 41259 41260 := one at41259
theorem at41260p0 : part 41260 0 = true := by decide +kernel
theorem at41260p1 : part 41260 1 = true := by decide +kernel
theorem at41260p2 : part 41260 2 = true := by decide +kernel
theorem at41260p3 : part 41260 3 = true := by decide +kernel
theorem tested41260 : Done 41260 41261 := one (join at41260p0 at41260p1 at41260p2 at41260p3)
theorem at41261 : batch kept 41261 2 = true := by decide +kernel
theorem tested41261 : Done 41261 41263 := lane at41261
theorem at41263 : job kept 41263 = true := by decide +kernel
theorem tested41263 : Done 41263 41264 := one at41263
theorem at41264 : job kept 41264 = true := by decide +kernel
theorem tested41264 : Done 41264 41265 := one at41264
theorem at41265 : job kept 41265 = true := by decide +kernel
theorem tested41265 : Done 41265 41266 := one at41265
theorem at41266p0 : part 41266 0 = true := by decide +kernel
theorem at41266p1 : part 41266 1 = true := by decide +kernel
theorem at41266p2 : part 41266 2 = true := by decide +kernel
theorem at41266p3 : part 41266 3 = true := by decide +kernel
theorem tested41266 : Done 41266 41267 := one (join at41266p0 at41266p1 at41266p2 at41266p3)
theorem at41267 : job kept 41267 = true := by decide +kernel
theorem tested41267 : Done 41267 41268 := one at41267
theorem at41268 : job kept 41268 = true := by decide +kernel
theorem tested41268 : Done 41268 41269 := one at41268
theorem at41269 : job kept 41269 = true := by decide +kernel
theorem tested41269 : Done 41269 41270 := one at41269
theorem at41270 : job kept 41270 = true := by decide +kernel
theorem tested41270 : Done 41270 41271 := one at41270
theorem at41271 : job kept 41271 = true := by decide +kernel
theorem tested41271 : Done 41271 41272 := one at41271
theorem at41272 : job kept 41272 = true := by decide +kernel
theorem tested41272 : Done 41272 41273 := one at41272
theorem at41273 : job kept 41273 = true := by decide +kernel
theorem tested41273 : Done 41273 41274 := one at41273
theorem at41274 : job kept 41274 = true := by decide +kernel
theorem tested41274 : Done 41274 41275 := one at41274
theorem at41275 : job kept 41275 = true := by decide +kernel
theorem tested41275 : Done 41275 41276 := one at41275
theorem at41276 : batch kept 41276 2 = true := by decide +kernel
theorem tested41276 : Done 41276 41278 := lane at41276
theorem at41278 : job kept 41278 = true := by decide +kernel
theorem tested41278 : Done 41278 41279 := one at41278
theorem at41279 : job kept 41279 = true := by decide +kernel
theorem tested41279 : Done 41279 41280 := one at41279
theorem at41280p0 : part 41280 0 = true := by decide +kernel
theorem at41280p1 : part 41280 1 = true := by decide +kernel
theorem at41280p2 : part 41280 2 = true := by decide +kernel
theorem at41280p3 : part 41280 3 = true := by decide +kernel
theorem tested41280 : Done 41280 41281 := one (join at41280p0 at41280p1 at41280p2 at41280p3)
theorem at41281p0 : part 41281 0 = true := by decide +kernel
theorem at41281p1 : part 41281 1 = true := by decide +kernel
theorem at41281p2 : part 41281 2 = true := by decide +kernel
theorem at41281p3 : part 41281 3 = true := by decide +kernel
theorem tested41281 : Done 41281 41282 := one (join at41281p0 at41281p1 at41281p2 at41281p3)
theorem at41282 : batch kept 41282 2 = true := by decide +kernel
theorem tested41282 : Done 41282 41284 := lane at41282
theorem at41284p0 : part 41284 0 = true := by decide +kernel
theorem at41284p1 : part 41284 1 = true := by decide +kernel
theorem at41284p2 : part 41284 2 = true := by decide +kernel
theorem at41284p3 : part 41284 3 = true := by decide +kernel
theorem tested41284 : Done 41284 41285 := one (join at41284p0 at41284p1 at41284p2 at41284p3)
theorem at41285 : job kept 41285 = true := by decide +kernel
theorem tested41285 : Done 41285 41286 := one at41285
theorem at41286 : job kept 41286 = true := by decide +kernel
theorem tested41286 : Done 41286 41287 := one at41286
theorem at41287 : job kept 41287 = true := by decide +kernel
theorem tested41287 : Done 41287 41288 := one at41287
theorem at41288 : job kept 41288 = true := by decide +kernel
theorem tested41288 : Done 41288 41289 := one at41288
theorem at41289p0 : part 41289 0 = true := by decide +kernel
theorem at41289p1 : part 41289 1 = true := by decide +kernel
theorem at41289p2 : part 41289 2 = true := by decide +kernel
theorem at41289p3 : part 41289 3 = true := by decide +kernel
theorem tested41289 : Done 41289 41290 := one (join at41289p0 at41289p1 at41289p2 at41289p3)
theorem at41290 : job kept 41290 = true := by decide +kernel
theorem tested41290 : Done 41290 41291 := one at41290
theorem at41291 : job kept 41291 = true := by decide +kernel
theorem tested41291 : Done 41291 41292 := one at41291
theorem at41292 : job kept 41292 = true := by decide +kernel
theorem tested41292 : Done 41292 41293 := one at41292
theorem at41293 : job kept 41293 = true := by decide +kernel
theorem tested41293 : Done 41293 41294 := one at41293
theorem at41294 : job kept 41294 = true := by decide +kernel
theorem tested41294 : Done 41294 41295 := one at41294
theorem at41295 : job kept 41295 = true := by decide +kernel
theorem tested41295 : Done 41295 41296 := one at41295
theorem at41296p0 : part 41296 0 = true := by decide +kernel
theorem at41296p1 : part 41296 1 = true := by decide +kernel
theorem at41296p2 : part 41296 2 = true := by decide +kernel
theorem at41296p3 : part 41296 3 = true := by decide +kernel
theorem tested41296 : Done 41296 41297 := one (join at41296p0 at41296p1 at41296p2 at41296p3)
theorem at41297 : job kept 41297 = true := by decide +kernel
theorem tested41297 : Done 41297 41298 := one at41297
theorem at41298 : job kept 41298 = true := by decide +kernel
theorem tested41298 : Done 41298 41299 := one at41298
theorem at41299 : job kept 41299 = true := by decide +kernel
theorem tested41299 : Done 41299 41300 := one at41299
theorem at41300 : job kept 41300 = true := by decide +kernel
theorem tested41300 : Done 41300 41301 := one at41300
theorem at41301 : job kept 41301 = true := by decide +kernel
theorem tested41301 : Done 41301 41302 := one at41301
theorem at41302 : job kept 41302 = true := by decide +kernel
theorem tested41302 : Done 41302 41303 := one at41302
theorem at41303 : job kept 41303 = true := by decide +kernel
theorem tested41303 : Done 41303 41304 := one at41303
theorem at41304 : job kept 41304 = true := by decide +kernel
theorem tested41304 : Done 41304 41305 := one at41304
theorem at41305p0 : part 41305 0 = true := by decide +kernel
theorem at41305p1 : part 41305 1 = true := by decide +kernel
theorem at41305p2 : part 41305 2 = true := by decide +kernel
theorem at41305p3 : part 41305 3 = true := by decide +kernel
theorem tested41305 : Done 41305 41306 := one (join at41305p0 at41305p1 at41305p2 at41305p3)
theorem at41306 : batch kept 41306 2 = true := by decide +kernel
theorem tested41306 : Done 41306 41308 := lane at41306
theorem at41308p0 : part 41308 0 = true := by decide +kernel
theorem at41308p1 : part 41308 1 = true := by decide +kernel
theorem at41308p2 : part 41308 2 = true := by decide +kernel
theorem at41308p3 : part 41308 3 = true := by decide +kernel
theorem tested41308 : Done 41308 41309 := one (join at41308p0 at41308p1 at41308p2 at41308p3)
theorem at41309 : job kept 41309 = true := by decide +kernel
theorem tested41309 : Done 41309 41310 := one at41309
theorem at41310 : job kept 41310 = true := by decide +kernel
theorem tested41310 : Done 41310 41311 := one at41310
theorem at41311 : job kept 41311 = true := by decide +kernel
theorem tested41311 : Done 41311 41312 := one at41311
theorem at41312 : job kept 41312 = true := by decide +kernel
theorem tested41312 : Done 41312 41313 := one at41312
theorem at41313 : job kept 41313 = true := by decide +kernel
theorem tested41313 : Done 41313 41314 := one at41313
theorem at41314 : job kept 41314 = true := by decide +kernel
theorem tested41314 : Done 41314 41315 := one at41314
theorem at41315 : job kept 41315 = true := by decide +kernel
theorem tested41315 : Done 41315 41316 := one at41315
theorem at41316p0 : part 41316 0 = true := by decide +kernel
theorem at41316p1 : part 41316 1 = true := by decide +kernel
theorem at41316p2 : part 41316 2 = true := by decide +kernel
theorem at41316p3 : part 41316 3 = true := by decide +kernel
theorem tested41316 : Done 41316 41317 := one (join at41316p0 at41316p1 at41316p2 at41316p3)
theorem at41317 : batch kept 41317 2 = true := by decide +kernel
theorem tested41317 : Done 41317 41319 := lane at41317
theorem at41319 : job kept 41319 = true := by decide +kernel
theorem tested41319 : Done 41319 41320 := one at41319
theorem at41320p0 : part 41320 0 = true := by decide +kernel
theorem at41320p1 : part 41320 1 = true := by decide +kernel
theorem at41320p2 : part 41320 2 = true := by decide +kernel
theorem at41320p3 : part 41320 3 = true := by decide +kernel
theorem tested41320 : Done 41320 41321 := one (join at41320p0 at41320p1 at41320p2 at41320p3)
theorem at41321 : job kept 41321 = true := by decide +kernel
theorem tested41321 : Done 41321 41322 := one at41321
theorem at41322 : job kept 41322 = true := by decide +kernel
theorem tested41322 : Done 41322 41323 := one at41322
theorem at41323 : job kept 41323 = true := by decide +kernel
theorem tested41323 : Done 41323 41324 := one at41323
theorem at41324 : job kept 41324 = true := by decide +kernel
theorem tested41324 : Done 41324 41325 := one at41324
theorem at41325 : job kept 41325 = true := by decide +kernel
theorem tested41325 : Done 41325 41326 := one at41325
theorem at41326 : job kept 41326 = true := by decide +kernel
theorem tested41326 : Done 41326 41327 := one at41326
theorem at41327 : batch kept 41327 2 = true := by decide +kernel
theorem tested41327 : Done 41327 41329 := lane at41327
theorem at41329p0 : part 41329 0 = true := by decide +kernel
theorem at41329p1 : part 41329 1 = true := by decide +kernel
theorem at41329p2 : part 41329 2 = true := by decide +kernel
theorem at41329p3 : part 41329 3 = true := by decide +kernel
theorem tested41329 : Done 41329 41330 := one (join at41329p0 at41329p1 at41329p2 at41329p3)
theorem at41330 : batch kept 41330 2 = true := by decide +kernel
theorem tested41330 : Done 41330 41332 := lane at41330
theorem at41332 : job kept 41332 = true := by decide +kernel
theorem tested41332 : Done 41332 41333 := one at41332
theorem at41333 : job kept 41333 = true := by decide +kernel
theorem tested41333 : Done 41333 41334 := one at41333
theorem at41334p0 : part 41334 0 = true := by decide +kernel
theorem at41334p1 : part 41334 1 = true := by decide +kernel
theorem at41334p2 : part 41334 2 = true := by decide +kernel
theorem at41334p3 : part 41334 3 = true := by decide +kernel
theorem tested41334 : Done 41334 41335 := one (join at41334p0 at41334p1 at41334p2 at41334p3)
theorem at41335 : job kept 41335 = true := by decide +kernel
theorem tested41335 : Done 41335 41336 := one at41335
theorem at41336 : job kept 41336 = true := by decide +kernel
theorem tested41336 : Done 41336 41337 := one at41336
theorem at41337 : job kept 41337 = true := by decide +kernel
theorem tested41337 : Done 41337 41338 := one at41337
theorem at41338 : job kept 41338 = true := by decide +kernel
theorem tested41338 : Done 41338 41339 := one at41338
theorem at41339 : job kept 41339 = true := by decide +kernel
theorem tested41339 : Done 41339 41340 := one at41339
theorem at41340 : job kept 41340 = true := by decide +kernel
theorem tested41340 : Done 41340 41341 := one at41340
theorem at41341 : job kept 41341 = true := by decide +kernel
theorem tested41341 : Done 41341 41342 := one at41341
theorem at41342 : batch kept 41342 2 = true := by decide +kernel
theorem tested41342 : Done 41342 41344 := lane at41342
theorem at41344p0 : part 41344 0 = true := by decide +kernel
theorem at41344p1 : part 41344 1 = true := by decide +kernel
theorem at41344p2 : part 41344 2 = true := by decide +kernel
theorem at41344p3 : part 41344 3 = true := by decide +kernel
theorem tested41344 : Done 41344 41345 := one (join at41344p0 at41344p1 at41344p2 at41344p3)
theorem at41345 : job kept 41345 = true := by decide +kernel
theorem tested41345 : Done 41345 41346 := one at41345
theorem at41346 : job kept 41346 = true := by decide +kernel
theorem tested41346 : Done 41346 41347 := one at41346
theorem at41347 : job kept 41347 = true := by decide +kernel
theorem tested41347 : Done 41347 41348 := one at41347
theorem at41348 : job kept 41348 = true := by decide +kernel
theorem tested41348 : Done 41348 41349 := one at41348
theorem at41349 : job kept 41349 = true := by decide +kernel
theorem tested41349 : Done 41349 41350 := one at41349
theorem at41350p0 : part 41350 0 = true := by decide +kernel
theorem at41350p1 : part 41350 1 = true := by decide +kernel
theorem at41350p2 : part 41350 2 = true := by decide +kernel
theorem at41350p3 : part 41350 3 = true := by decide +kernel
theorem tested41350 : Done 41350 41351 := one (join at41350p0 at41350p1 at41350p2 at41350p3)
theorem at41351 : job kept 41351 = true := by decide +kernel
theorem tested41351 : Done 41351 41352 := one at41351
theorem at41352 : job kept 41352 = true := by decide +kernel
theorem tested41352 : Done 41352 41353 := one at41352
theorem at41353p0 : part 41353 0 = true := by decide +kernel
theorem at41353p1 : part 41353 1 = true := by decide +kernel
theorem at41353p2 : part 41353 2 = true := by decide +kernel
theorem at41353p3 : part 41353 3 = true := by decide +kernel
theorem tested41353 : Done 41353 41354 := one (join at41353p0 at41353p1 at41353p2 at41353p3)
theorem at41354 : batch kept 41354 2 = true := by decide +kernel
theorem tested41354 : Done 41354 41356 := lane at41354
theorem at41356p0 : part 41356 0 = true := by decide +kernel
theorem at41356p1 : part 41356 1 = true := by decide +kernel
theorem at41356p2 : part 41356 2 = true := by decide +kernel
theorem at41356p3 : part 41356 3 = true := by decide +kernel
theorem tested41356 : Done 41356 41357 := one (join at41356p0 at41356p1 at41356p2 at41356p3)
theorem at41357 : job kept 41357 = true := by decide +kernel
theorem tested41357 : Done 41357 41358 := one at41357
theorem at41358 : job kept 41358 = true := by decide +kernel
theorem tested41358 : Done 41358 41359 := one at41358
theorem at41359 : job kept 41359 = true := by decide +kernel
theorem tested41359 : Done 41359 41360 := one at41359
theorem at41360 : job kept 41360 = true := by decide +kernel
theorem tested41360 : Done 41360 41361 := one at41360
theorem at41361p0 : part 41361 0 = true := by decide +kernel
theorem at41361p1 : part 41361 1 = true := by decide +kernel
theorem at41361p2 : part 41361 2 = true := by decide +kernel
theorem at41361p3 : part 41361 3 = true := by decide +kernel
theorem tested41361 : Done 41361 41362 := one (join at41361p0 at41361p1 at41361p2 at41361p3)
theorem at41362 : job kept 41362 = true := by decide +kernel
theorem tested41362 : Done 41362 41363 := one at41362
theorem at41363 : job kept 41363 = true := by decide +kernel
theorem tested41363 : Done 41363 41364 := one at41363
theorem at41364p0 : part 41364 0 = true := by decide +kernel
theorem at41364p1 : part 41364 1 = true := by decide +kernel
theorem at41364p2 : part 41364 2 = true := by decide +kernel
theorem at41364p3 : part 41364 3 = true := by decide +kernel
theorem tested41364 : Done 41364 41365 := one (join at41364p0 at41364p1 at41364p2 at41364p3)
theorem at41365 : job kept 41365 = true := by decide +kernel
theorem tested41365 : Done 41365 41366 := one at41365
theorem at41366 : batch kept 41366 2 = true := by decide +kernel
theorem tested41366 : Done 41366 41368 := lane at41366
theorem at41368 : job kept 41368 = true := by decide +kernel
theorem tested41368 : Done 41368 41369 := one at41368
theorem at41369 : job kept 41369 = true := by decide +kernel
theorem tested41369 : Done 41369 41370 := one at41369
theorem at41370 : job kept 41370 = true := by decide +kernel
theorem tested41370 : Done 41370 41371 := one at41370
theorem at41371 : job kept 41371 = true := by decide +kernel
theorem tested41371 : Done 41371 41372 := one at41371
theorem at41372 : batch kept 41372 2 = true := by decide +kernel
theorem tested41372 : Done 41372 41374 := lane at41372
theorem at41374 : job kept 41374 = true := by decide +kernel
theorem tested41374 : Done 41374 41375 := one at41374
theorem at41375 : job kept 41375 = true := by decide +kernel
theorem tested41375 : Done 41375 41376 := one at41375
theorem at41376p0 : part 41376 0 = true := by decide +kernel
theorem at41376p1 : part 41376 1 = true := by decide +kernel
theorem at41376p2 : part 41376 2 = true := by decide +kernel
theorem at41376p3 : part 41376 3 = true := by decide +kernel
theorem tested41376 : Done 41376 41377 := one (join at41376p0 at41376p1 at41376p2 at41376p3)
theorem at41377p0 : part 41377 0 = true := by decide +kernel
theorem at41377p1 : part 41377 1 = true := by decide +kernel
theorem at41377p2 : part 41377 2 = true := by decide +kernel
theorem at41377p3 : part 41377 3 = true := by decide +kernel
theorem tested41377 : Done 41377 41378 := one (join at41377p0 at41377p1 at41377p2 at41377p3)
theorem at41378 : job kept 41378 = true := by decide +kernel
theorem tested41378 : Done 41378 41379 := one at41378
theorem at41379 : job kept 41379 = true := by decide +kernel
theorem tested41379 : Done 41379 41380 := one at41379
theorem at41380p0 : part 41380 0 = true := by decide +kernel
theorem at41380p1 : part 41380 1 = true := by decide +kernel
theorem at41380p2 : part 41380 2 = true := by decide +kernel
theorem at41380p3 : part 41380 3 = true := by decide +kernel
theorem tested41380 : Done 41380 41381 := one (join at41380p0 at41380p1 at41380p2 at41380p3)
theorem at41381 : batch kept 41381 2 = true := by decide +kernel
theorem tested41381 : Done 41381 41383 := lane at41381
theorem at41383 : job kept 41383 = true := by decide +kernel
theorem tested41383 : Done 41383 41384 := one at41383
theorem at41384 : job kept 41384 = true := by decide +kernel
theorem tested41384 : Done 41384 41385 := one at41384
theorem at41385p0 : part 41385 0 = true := by decide +kernel
theorem at41385p1 : part 41385 1 = true := by decide +kernel
theorem at41385p2 : part 41385 2 = true := by decide +kernel
theorem at41385p3 : part 41385 3 = true := by decide +kernel
theorem tested41385 : Done 41385 41386 := one (join at41385p0 at41385p1 at41385p2 at41385p3)
theorem at41386p0 : part 41386 0 = true := by decide +kernel
theorem at41386p1 : part 41386 1 = true := by decide +kernel
theorem at41386p2 : part 41386 2 = true := by decide +kernel
theorem at41386p3 : part 41386 3 = true := by decide +kernel
theorem tested41386 : Done 41386 41387 := one (join at41386p0 at41386p1 at41386p2 at41386p3)
theorem at41387 : job kept 41387 = true := by decide +kernel
theorem tested41387 : Done 41387 41388 := one at41387
theorem at41388 : job kept 41388 = true := by decide +kernel
theorem tested41388 : Done 41388 41389 := one at41388
theorem at41389 : job kept 41389 = true := by decide +kernel
theorem tested41389 : Done 41389 41390 := one at41389
theorem at41390 : batch kept 41390 2 = true := by decide +kernel
theorem tested41390 : Done 41390 41392 := lane at41390
theorem at41392p0 : part 41392 0 = true := by decide +kernel
theorem at41392p1 : part 41392 1 = true := by decide +kernel
theorem at41392p2 : part 41392 2 = true := by decide +kernel
theorem at41392p3 : part 41392 3 = true := by decide +kernel
theorem tested41392 : Done 41392 41393 := one (join at41392p0 at41392p1 at41392p2 at41392p3)
theorem at41393 : job kept 41393 = true := by decide +kernel
theorem tested41393 : Done 41393 41394 := one at41393
theorem at41394 : job kept 41394 = true := by decide +kernel
theorem tested41394 : Done 41394 41395 := one at41394
theorem at41395 : job kept 41395 = true := by decide +kernel
theorem tested41395 : Done 41395 41396 := one at41395
theorem at41396 : job kept 41396 = true := by decide +kernel
theorem tested41396 : Done 41396 41397 := one at41396
theorem at41397 : job kept 41397 = true := by decide +kernel
theorem tested41397 : Done 41397 41398 := one at41397
theorem at41398 : job kept 41398 = true := by decide +kernel
theorem tested41398 : Done 41398 41399 := one at41398
theorem at41399 : job kept 41399 = true := by decide +kernel
theorem tested41399 : Done 41399 41400 := one at41399
theorem at41400 : job kept 41400 = true := by decide +kernel
theorem tested41400 : Done 41400 41401 := one at41400
theorem at41401p0 : part 41401 0 = true := by decide +kernel
theorem at41401p1 : part 41401 1 = true := by decide +kernel
theorem at41401p2 : part 41401 2 = true := by decide +kernel
theorem at41401p3 : part 41401 3 = true := by decide +kernel
theorem tested41401 : Done 41401 41402 := one (join at41401p0 at41401p1 at41401p2 at41401p3)

theorem page41202 : Done 41202 41402 :=
  (pair (pair (pair (pair (pair (pair (pair tested41202 tested41203) (pair tested41204 (pair tested41205 tested41206))) (pair (pair tested41207 (pair tested41208 tested41209)) (pair tested41210 (pair tested41211 tested41212)))) (pair (pair (pair tested41213 tested41214) (pair tested41215 (pair tested41216 tested41217))) (pair (pair tested41218 (pair tested41219 tested41220)) (pair tested41221 (pair tested41222 tested41224))))) (pair (pair (pair (pair tested41225 tested41226) (pair tested41227 (pair tested41229 tested41230))) (pair (pair tested41231 (pair tested41232 tested41233)) (pair tested41234 (pair tested41236 tested41237)))) (pair (pair (pair tested41239 (pair tested41240 tested41241)) (pair tested41242 (pair tested41243 tested41244))) (pair (pair tested41245 (pair tested41246 tested41248)) (pair tested41249 (pair tested41250 tested41251)))))) (pair (pair (pair (pair (pair tested41252 tested41253) (pair tested41254 (pair tested41255 tested41256))) (pair (pair tested41257 (pair tested41258 tested41259)) (pair tested41260 (pair tested41261 tested41263)))) (pair (pair (pair tested41264 (pair tested41265 tested41266)) (pair tested41267 (pair tested41268 tested41269))) (pair (pair tested41270 (pair tested41271 tested41272)) (pair tested41273 (pair tested41274 tested41275))))) (pair (pair (pair (pair tested41276 tested41278) (pair tested41279 (pair tested41280 tested41281))) (pair (pair tested41282 (pair tested41284 tested41285)) (pair tested41286 (pair tested41287 tested41288)))) (pair (pair (pair tested41289 (pair tested41290 tested41291)) (pair tested41292 (pair tested41293 tested41294))) (pair (pair tested41295 (pair tested41296 tested41297)) (pair tested41298 (pair tested41299 tested41300))))))) (pair (pair (pair (pair (pair (pair tested41301 tested41302) (pair tested41303 (pair tested41304 tested41305))) (pair (pair tested41306 (pair tested41308 tested41309)) (pair tested41310 (pair tested41311 tested41312)))) (pair (pair (pair tested41313 tested41314) (pair tested41315 (pair tested41316 tested41317))) (pair (pair tested41319 (pair tested41320 tested41321)) (pair tested41322 (pair tested41323 tested41324))))) (pair (pair (pair (pair tested41325 tested41326) (pair tested41327 (pair tested41329 tested41330))) (pair (pair tested41332 (pair tested41333 tested41334)) (pair tested41335 (pair tested41336 tested41337)))) (pair (pair (pair tested41338 (pair tested41339 tested41340)) (pair tested41341 (pair tested41342 tested41344))) (pair (pair tested41345 (pair tested41346 tested41347)) (pair tested41348 (pair tested41349 tested41350)))))) (pair (pair (pair (pair (pair tested41351 tested41352) (pair tested41353 (pair tested41354 tested41356))) (pair (pair tested41357 (pair tested41358 tested41359)) (pair tested41360 (pair tested41361 tested41362)))) (pair (pair (pair tested41363 (pair tested41364 tested41365)) (pair tested41366 (pair tested41368 tested41369))) (pair (pair tested41370 (pair tested41371 tested41372)) (pair tested41374 (pair tested41375 tested41376))))) (pair (pair (pair (pair tested41377 tested41378) (pair tested41379 (pair tested41380 tested41381))) (pair (pair tested41383 (pair tested41384 tested41385)) (pair tested41386 (pair tested41387 tested41388)))) (pair (pair (pair tested41389 (pair tested41390 tested41392)) (pair tested41393 (pair tested41394 tested41395))) (pair (pair tested41396 (pair tested41397 tested41398)) (pair tested41399 (pair tested41400 tested41401))))))))

end A366724.Junco
#print axioms A366724.Junco.page41202
