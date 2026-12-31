import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at50232 : job kept 50232 = true := by decide +kernel
theorem tested50232 : Done 50232 50233 := one at50232
theorem at50233p0 : part 50233 0 = true := by decide +kernel
theorem at50233p1 : part 50233 1 = true := by decide +kernel
theorem at50233p2 : part 50233 2 = true := by decide +kernel
theorem at50233p3 : part 50233 3 = true := by decide +kernel
theorem tested50233 : Done 50233 50234 := one (join at50233p0 at50233p1 at50233p2 at50233p3)
theorem at50234 : batch kept 50234 2 = true := by decide +kernel
theorem tested50234 : Done 50234 50236 := lane at50234
theorem at50236p0 : part 50236 0 = true := by decide +kernel
theorem at50236p1 : part 50236 1 = true := by decide +kernel
theorem at50236p2 : part 50236 2 = true := by decide +kernel
theorem at50236p3 : part 50236 3 = true := by decide +kernel
theorem tested50236 : Done 50236 50237 := one (join at50236p0 at50236p1 at50236p2 at50236p3)
theorem at50237 : batch kept 50237 2 = true := by decide +kernel
theorem tested50237 : Done 50237 50239 := lane at50237
theorem at50239 : job kept 50239 = true := by decide +kernel
theorem tested50239 : Done 50239 50240 := one at50239
theorem at50240 : job kept 50240 = true := by decide +kernel
theorem tested50240 : Done 50240 50241 := one at50240
theorem at50241p0 : part 50241 0 = true := by decide +kernel
theorem at50241p1 : part 50241 1 = true := by decide +kernel
theorem at50241p2 : part 50241 2 = true := by decide +kernel
theorem at50241p3 : part 50241 3 = true := by decide +kernel
theorem tested50241 : Done 50241 50242 := one (join at50241p0 at50241p1 at50241p2 at50241p3)
theorem at50242 : job kept 50242 = true := by decide +kernel
theorem tested50242 : Done 50242 50243 := one at50242
theorem at50243 : job kept 50243 = true := by decide +kernel
theorem tested50243 : Done 50243 50244 := one at50243
theorem at50244p0 : part 50244 0 = true := by decide +kernel
theorem at50244p1 : part 50244 1 = true := by decide +kernel
theorem at50244p2 : part 50244 2 = true := by decide +kernel
theorem at50244p3 : part 50244 3 = true := by decide +kernel
theorem tested50244 : Done 50244 50245 := one (join at50244p0 at50244p1 at50244p2 at50244p3)
theorem at50245 : job kept 50245 = true := by decide +kernel
theorem tested50245 : Done 50245 50246 := one at50245
theorem at50246 : batch kept 50246 2 = true := by decide +kernel
theorem tested50246 : Done 50246 50248 := lane at50246
theorem at50248p0 : part 50248 0 = true := by decide +kernel
theorem at50248p1 : part 50248 1 = true := by decide +kernel
theorem at50248p2 : part 50248 2 = true := by decide +kernel
theorem at50248p3 : part 50248 3 = true := by decide +kernel
theorem tested50248 : Done 50248 50249 := one (join at50248p0 at50248p1 at50248p2 at50248p3)
theorem at50249 : job kept 50249 = true := by decide +kernel
theorem tested50249 : Done 50249 50250 := one at50249
theorem at50250 : job kept 50250 = true := by decide +kernel
theorem tested50250 : Done 50250 50251 := one at50250
theorem at50251 : job kept 50251 = true := by decide +kernel
theorem tested50251 : Done 50251 50252 := one at50251
theorem at50252 : batch kept 50252 2 = true := by decide +kernel
theorem tested50252 : Done 50252 50254 := lane at50252
theorem at50254p0 : part 50254 0 = true := by decide +kernel
theorem at50254p1 : part 50254 1 = true := by decide +kernel
theorem at50254p2 : part 50254 2 = true := by decide +kernel
theorem at50254p3 : part 50254 3 = true := by decide +kernel
theorem tested50254 : Done 50254 50255 := one (join at50254p0 at50254p1 at50254p2 at50254p3)
theorem at50255 : job kept 50255 = true := by decide +kernel
theorem tested50255 : Done 50255 50256 := one at50255
theorem at50256 : job kept 50256 = true := by decide +kernel
theorem tested50256 : Done 50256 50257 := one at50256
theorem at50257 : job kept 50257 = true := by decide +kernel
theorem tested50257 : Done 50257 50258 := one at50257
theorem at50258 : batch kept 50258 2 = true := by decide +kernel
theorem tested50258 : Done 50258 50260 := lane at50258
theorem at50260p0 : part 50260 0 = true := by decide +kernel
theorem at50260p1 : part 50260 1 = true := by decide +kernel
theorem at50260p2 : part 50260 2 = true := by decide +kernel
theorem at50260p3 : part 50260 3 = true := by decide +kernel
theorem tested50260 : Done 50260 50261 := one (join at50260p0 at50260p1 at50260p2 at50260p3)
theorem at50261 : job kept 50261 = true := by decide +kernel
theorem tested50261 : Done 50261 50262 := one at50261
theorem at50262 : job kept 50262 = true := by decide +kernel
theorem tested50262 : Done 50262 50263 := one at50262
theorem at50263 : batch kept 50263 2 = true := by decide +kernel
theorem tested50263 : Done 50263 50265 := lane at50263
theorem at50265 : job kept 50265 = true := by decide +kernel
theorem tested50265 : Done 50265 50266 := one at50265
theorem at50266p0 : part 50266 0 = true := by decide +kernel
theorem at50266p1 : part 50266 1 = true := by decide +kernel
theorem at50266p2 : part 50266 2 = true := by decide +kernel
theorem at50266p3 : part 50266 3 = true := by decide +kernel
theorem tested50266 : Done 50266 50267 := one (join at50266p0 at50266p1 at50266p2 at50266p3)
theorem at50267 : job kept 50267 = true := by decide +kernel
theorem tested50267 : Done 50267 50268 := one at50267
theorem at50268 : job kept 50268 = true := by decide +kernel
theorem tested50268 : Done 50268 50269 := one at50268
theorem at50269 : job kept 50269 = true := by decide +kernel
theorem tested50269 : Done 50269 50270 := one at50269
theorem at50270 : batch kept 50270 2 = true := by decide +kernel
theorem tested50270 : Done 50270 50272 := lane at50270
theorem at50272 : job kept 50272 = true := by decide +kernel
theorem tested50272 : Done 50272 50273 := one at50272
theorem at50273 : job kept 50273 = true := by decide +kernel
theorem tested50273 : Done 50273 50274 := one at50273
theorem at50274 : job kept 50274 = true := by decide +kernel
theorem tested50274 : Done 50274 50275 := one at50274
theorem at50275 : job kept 50275 = true := by decide +kernel
theorem tested50275 : Done 50275 50276 := one at50275
theorem at50276 : job kept 50276 = true := by decide +kernel
theorem tested50276 : Done 50276 50277 := one at50276
theorem at50277 : job kept 50277 = true := by decide +kernel
theorem tested50277 : Done 50277 50278 := one at50277
theorem at50278 : job kept 50278 = true := by decide +kernel
theorem tested50278 : Done 50278 50279 := one at50278
theorem at50279 : job kept 50279 = true := by decide +kernel
theorem tested50279 : Done 50279 50280 := one at50279
theorem at50280p0 : part 50280 0 = true := by decide +kernel
theorem at50280p1 : part 50280 1 = true := by decide +kernel
theorem at50280p2 : part 50280 2 = true := by decide +kernel
theorem at50280p3 : part 50280 3 = true := by decide +kernel
theorem tested50280 : Done 50280 50281 := one (join at50280p0 at50280p1 at50280p2 at50280p3)
theorem at50281p0 : part 50281 0 = true := by decide +kernel
theorem at50281p1 : part 50281 1 = true := by decide +kernel
theorem at50281p2 : part 50281 2 = true := by decide +kernel
theorem at50281p3 : part 50281 3 = true := by decide +kernel
theorem tested50281 : Done 50281 50282 := one (join at50281p0 at50281p1 at50281p2 at50281p3)
theorem at50282 : batch kept 50282 2 = true := by decide +kernel
theorem tested50282 : Done 50282 50284 := lane at50282
theorem at50284p0 : part 50284 0 = true := by decide +kernel
theorem at50284p1 : part 50284 1 = true := by decide +kernel
theorem at50284p2 : part 50284 2 = true := by decide +kernel
theorem at50284p3 : part 50284 3 = true := by decide +kernel
theorem tested50284 : Done 50284 50285 := one (join at50284p0 at50284p1 at50284p2 at50284p3)
theorem at50285 : job kept 50285 = true := by decide +kernel
theorem tested50285 : Done 50285 50286 := one at50285
theorem at50286 : job kept 50286 = true := by decide +kernel
theorem tested50286 : Done 50286 50287 := one at50286
theorem at50287 : job kept 50287 = true := by decide +kernel
theorem tested50287 : Done 50287 50288 := one at50287
theorem at50288 : job kept 50288 = true := by decide +kernel
theorem tested50288 : Done 50288 50289 := one at50288
theorem at50289p0 : part 50289 0 = true := by decide +kernel
theorem at50289p1 : part 50289 1 = true := by decide +kernel
theorem at50289p2 : part 50289 2 = true := by decide +kernel
theorem at50289p3 : part 50289 3 = true := by decide +kernel
theorem tested50289 : Done 50289 50290 := one (join at50289p0 at50289p1 at50289p2 at50289p3)
theorem at50290p0 : part 50290 0 = true := by decide +kernel
theorem at50290p1 : part 50290 1 = true := by decide +kernel
theorem at50290p2 : part 50290 2 = true := by decide +kernel
theorem at50290p3 : part 50290 3 = true := by decide +kernel
theorem tested50290 : Done 50290 50291 := one (join at50290p0 at50290p1 at50290p2 at50290p3)
theorem at50291 : batch kept 50291 2 = true := by decide +kernel
theorem tested50291 : Done 50291 50293 := lane at50291
theorem at50293 : batch kept 50293 2 = true := by decide +kernel
theorem tested50293 : Done 50293 50295 := lane at50293
theorem at50295 : job kept 50295 = true := by decide +kernel
theorem tested50295 : Done 50295 50296 := one at50295
theorem at50296p0 : part 50296 0 = true := by decide +kernel
theorem at50296p1 : part 50296 1 = true := by decide +kernel
theorem at50296p2 : part 50296 2 = true := by decide +kernel
theorem at50296p3 : part 50296 3 = true := by decide +kernel
theorem tested50296 : Done 50296 50297 := one (join at50296p0 at50296p1 at50296p2 at50296p3)
theorem at50297 : job kept 50297 = true := by decide +kernel
theorem tested50297 : Done 50297 50298 := one at50297
theorem at50298 : job kept 50298 = true := by decide +kernel
theorem tested50298 : Done 50298 50299 := one at50298
theorem at50299 : job kept 50299 = true := by decide +kernel
theorem tested50299 : Done 50299 50300 := one at50299
theorem at50300 : job kept 50300 = true := by decide +kernel
theorem tested50300 : Done 50300 50301 := one at50300
theorem at50301 : job kept 50301 = true := by decide +kernel
theorem tested50301 : Done 50301 50302 := one at50301
theorem at50302 : job kept 50302 = true := by decide +kernel
theorem tested50302 : Done 50302 50303 := one at50302
theorem at50303 : job kept 50303 = true := by decide +kernel
theorem tested50303 : Done 50303 50304 := one at50303
theorem at50304p0 : part 50304 0 = true := by decide +kernel
theorem at50304p1 : part 50304 1 = true := by decide +kernel
theorem at50304p2 : part 50304 2 = true := by decide +kernel
theorem at50304p3 : part 50304 3 = true := by decide +kernel
theorem tested50304 : Done 50304 50305 := one (join at50304p0 at50304p1 at50304p2 at50304p3)
theorem at50305p0 : part 50305 0 = true := by decide +kernel
theorem at50305p1 : part 50305 1 = true := by decide +kernel
theorem at50305p2 : part 50305 2 = true := by decide +kernel
theorem at50305p3 : part 50305 3 = true := by decide +kernel
theorem tested50305 : Done 50305 50306 := one (join at50305p0 at50305p1 at50305p2 at50305p3)
theorem at50306 : batch kept 50306 2 = true := by decide +kernel
theorem tested50306 : Done 50306 50308 := lane at50306
theorem at50308p0 : part 50308 0 = true := by decide +kernel
theorem at50308p1 : part 50308 1 = true := by decide +kernel
theorem at50308p2 : part 50308 2 = true := by decide +kernel
theorem at50308p3 : part 50308 3 = true := by decide +kernel
theorem tested50308 : Done 50308 50309 := one (join at50308p0 at50308p1 at50308p2 at50308p3)
theorem at50309 : job kept 50309 = true := by decide +kernel
theorem tested50309 : Done 50309 50310 := one at50309
theorem at50310 : job kept 50310 = true := by decide +kernel
theorem tested50310 : Done 50310 50311 := one at50310
theorem at50311 : job kept 50311 = true := by decide +kernel
theorem tested50311 : Done 50311 50312 := one at50311
theorem at50312 : job kept 50312 = true := by decide +kernel
theorem tested50312 : Done 50312 50313 := one at50312
theorem at50313 : job kept 50313 = true := by decide +kernel
theorem tested50313 : Done 50313 50314 := one at50313
theorem at50314 : job kept 50314 = true := by decide +kernel
theorem tested50314 : Done 50314 50315 := one at50314
theorem at50315 : job kept 50315 = true := by decide +kernel
theorem tested50315 : Done 50315 50316 := one at50315
theorem at50316 : job kept 50316 = true := by decide +kernel
theorem tested50316 : Done 50316 50317 := one at50316
theorem at50317 : job kept 50317 = true := by decide +kernel
theorem tested50317 : Done 50317 50318 := one at50317
theorem at50318 : batch kept 50318 2 = true := by decide +kernel
theorem tested50318 : Done 50318 50320 := lane at50318
theorem at50320p0 : part 50320 0 = true := by decide +kernel
theorem at50320p1 : part 50320 1 = true := by decide +kernel
theorem at50320p2 : part 50320 2 = true := by decide +kernel
theorem at50320p3 : part 50320 3 = true := by decide +kernel
theorem tested50320 : Done 50320 50321 := one (join at50320p0 at50320p1 at50320p2 at50320p3)
theorem at50321 : job kept 50321 = true := by decide +kernel
theorem tested50321 : Done 50321 50322 := one at50321
theorem at50322 : job kept 50322 = true := by decide +kernel
theorem tested50322 : Done 50322 50323 := one at50322
theorem at50323 : job kept 50323 = true := by decide +kernel
theorem tested50323 : Done 50323 50324 := one at50323
theorem at50324 : job kept 50324 = true := by decide +kernel
theorem tested50324 : Done 50324 50325 := one at50324
theorem at50325 : job kept 50325 = true := by decide +kernel
theorem tested50325 : Done 50325 50326 := one at50325
theorem at50326 : job kept 50326 = true := by decide +kernel
theorem tested50326 : Done 50326 50327 := one at50326
theorem at50327 : batch kept 50327 2 = true := by decide +kernel
theorem tested50327 : Done 50327 50329 := lane at50327
theorem at50329p0 : part 50329 0 = true := by decide +kernel
theorem at50329p1 : part 50329 1 = true := by decide +kernel
theorem at50329p2 : part 50329 2 = true := by decide +kernel
theorem at50329p3 : part 50329 3 = true := by decide +kernel
theorem tested50329 : Done 50329 50330 := one (join at50329p0 at50329p1 at50329p2 at50329p3)
theorem at50330 : job kept 50330 = true := by decide +kernel
theorem tested50330 : Done 50330 50331 := one at50330
theorem at50331 : job kept 50331 = true := by decide +kernel
theorem tested50331 : Done 50331 50332 := one at50331
theorem at50332p0 : part 50332 0 = true := by decide +kernel
theorem at50332p1 : part 50332 1 = true := by decide +kernel
theorem at50332p2 : part 50332 2 = true := by decide +kernel
theorem at50332p3 : part 50332 3 = true := by decide +kernel
theorem tested50332 : Done 50332 50333 := one (join at50332p0 at50332p1 at50332p2 at50332p3)
theorem at50333 : job kept 50333 = true := by decide +kernel
theorem tested50333 : Done 50333 50334 := one at50333
theorem at50334 : job kept 50334 = true := by decide +kernel
theorem tested50334 : Done 50334 50335 := one at50334
theorem at50335 : job kept 50335 = true := by decide +kernel
theorem tested50335 : Done 50335 50336 := one at50335
theorem at50336 : job kept 50336 = true := by decide +kernel
theorem tested50336 : Done 50336 50337 := one at50336
theorem at50337 : job kept 50337 = true := by decide +kernel
theorem tested50337 : Done 50337 50338 := one at50337
theorem at50338 : job kept 50338 = true := by decide +kernel
theorem tested50338 : Done 50338 50339 := one at50338
theorem at50339 : job kept 50339 = true := by decide +kernel
theorem tested50339 : Done 50339 50340 := one at50339
theorem at50340 : job kept 50340 = true := by decide +kernel
theorem tested50340 : Done 50340 50341 := one at50340
theorem at50341 : job kept 50341 = true := by decide +kernel
theorem tested50341 : Done 50341 50342 := one at50341
theorem at50342 : batch kept 50342 2 = true := by decide +kernel
theorem tested50342 : Done 50342 50344 := lane at50342
theorem at50344p0 : part 50344 0 = true := by decide +kernel
theorem at50344p1 : part 50344 1 = true := by decide +kernel
theorem at50344p2 : part 50344 2 = true := by decide +kernel
theorem at50344p3 : part 50344 3 = true := by decide +kernel
theorem tested50344 : Done 50344 50345 := one (join at50344p0 at50344p1 at50344p2 at50344p3)
theorem at50345 : job kept 50345 = true := by decide +kernel
theorem tested50345 : Done 50345 50346 := one at50345
theorem at50346 : job kept 50346 = true := by decide +kernel
theorem tested50346 : Done 50346 50347 := one at50346
theorem at50347 : batch kept 50347 2 = true := by decide +kernel
theorem tested50347 : Done 50347 50349 := lane at50347
theorem at50349 : job kept 50349 = true := by decide +kernel
theorem tested50349 : Done 50349 50350 := one at50349
theorem at50350p0 : part 50350 0 = true := by decide +kernel
theorem at50350p1 : part 50350 1 = true := by decide +kernel
theorem at50350p2 : part 50350 2 = true := by decide +kernel
theorem at50350p3 : part 50350 3 = true := by decide +kernel
theorem tested50350 : Done 50350 50351 := one (join at50350p0 at50350p1 at50350p2 at50350p3)
theorem at50351 : job kept 50351 = true := by decide +kernel
theorem tested50351 : Done 50351 50352 := one at50351
theorem at50352 : job kept 50352 = true := by decide +kernel
theorem tested50352 : Done 50352 50353 := one at50352
theorem at50353p0 : part 50353 0 = true := by decide +kernel
theorem at50353p1 : part 50353 1 = true := by decide +kernel
theorem at50353p2 : part 50353 2 = true := by decide +kernel
theorem at50353p3 : part 50353 3 = true := by decide +kernel
theorem tested50353 : Done 50353 50354 := one (join at50353p0 at50353p1 at50353p2 at50353p3)
theorem at50354 : batch kept 50354 2 = true := by decide +kernel
theorem tested50354 : Done 50354 50356 := lane at50354
theorem at50356p0 : part 50356 0 = true := by decide +kernel
theorem at50356p1 : part 50356 1 = true := by decide +kernel
theorem at50356p2 : part 50356 2 = true := by decide +kernel
theorem at50356p3 : part 50356 3 = true := by decide +kernel
theorem tested50356 : Done 50356 50357 := one (join at50356p0 at50356p1 at50356p2 at50356p3)
theorem at50357 : batch kept 50357 2 = true := by decide +kernel
theorem tested50357 : Done 50357 50359 := lane at50357
theorem at50359 : job kept 50359 = true := by decide +kernel
theorem tested50359 : Done 50359 50360 := one at50359
theorem at50360 : job kept 50360 = true := by decide +kernel
theorem tested50360 : Done 50360 50361 := one at50360
theorem at50361p0 : part 50361 0 = true := by decide +kernel
theorem at50361p1 : part 50361 1 = true := by decide +kernel
theorem at50361p2 : part 50361 2 = true := by decide +kernel
theorem at50361p3 : part 50361 3 = true := by decide +kernel
theorem tested50361 : Done 50361 50362 := one (join at50361p0 at50361p1 at50361p2 at50361p3)
theorem at50362 : job kept 50362 = true := by decide +kernel
theorem tested50362 : Done 50362 50363 := one at50362
theorem at50363 : job kept 50363 = true := by decide +kernel
theorem tested50363 : Done 50363 50364 := one at50363
theorem at50364p0 : part 50364 0 = true := by decide +kernel
theorem at50364p1 : part 50364 1 = true := by decide +kernel
theorem at50364p2 : part 50364 2 = true := by decide +kernel
theorem at50364p3 : part 50364 3 = true := by decide +kernel
theorem tested50364 : Done 50364 50365 := one (join at50364p0 at50364p1 at50364p2 at50364p3)
theorem at50365 : job kept 50365 = true := by decide +kernel
theorem tested50365 : Done 50365 50366 := one at50365
theorem at50366 : batch kept 50366 2 = true := by decide +kernel
theorem tested50366 : Done 50366 50368 := lane at50366
theorem at50368 : job kept 50368 = true := by decide +kernel
theorem tested50368 : Done 50368 50369 := one at50368
theorem at50369 : job kept 50369 = true := by decide +kernel
theorem tested50369 : Done 50369 50370 := one at50369
theorem at50370 : job kept 50370 = true := by decide +kernel
theorem tested50370 : Done 50370 50371 := one at50370
theorem at50371 : job kept 50371 = true := by decide +kernel
theorem tested50371 : Done 50371 50372 := one at50371
theorem at50372 : batch kept 50372 2 = true := by decide +kernel
theorem tested50372 : Done 50372 50374 := lane at50372
theorem at50374p0 : part 50374 0 = true := by decide +kernel
theorem at50374p1 : part 50374 1 = true := by decide +kernel
theorem at50374p2 : part 50374 2 = true := by decide +kernel
theorem at50374p3 : part 50374 3 = true := by decide +kernel
theorem tested50374 : Done 50374 50375 := one (join at50374p0 at50374p1 at50374p2 at50374p3)
theorem at50375 : job kept 50375 = true := by decide +kernel
theorem tested50375 : Done 50375 50376 := one at50375
theorem at50376 : job kept 50376 = true := by decide +kernel
theorem tested50376 : Done 50376 50377 := one at50376
theorem at50377 : job kept 50377 = true := by decide +kernel
theorem tested50377 : Done 50377 50378 := one at50377
theorem at50378 : batch kept 50378 2 = true := by decide +kernel
theorem tested50378 : Done 50378 50380 := lane at50378
theorem at50380p0 : part 50380 0 = true := by decide +kernel
theorem at50380p1 : part 50380 1 = true := by decide +kernel
theorem at50380p2 : part 50380 2 = true := by decide +kernel
theorem at50380p3 : part 50380 3 = true := by decide +kernel
theorem tested50380 : Done 50380 50381 := one (join at50380p0 at50380p1 at50380p2 at50380p3)
theorem at50381 : batch kept 50381 2 = true := by decide +kernel
theorem tested50381 : Done 50381 50383 := lane at50381
theorem at50383 : batch kept 50383 2 = true := by decide +kernel
theorem tested50383 : Done 50383 50385 := lane at50383
theorem at50385p0 : part 50385 0 = true := by decide +kernel
theorem at50385p1 : part 50385 1 = true := by decide +kernel
theorem at50385p2 : part 50385 2 = true := by decide +kernel
theorem at50385p3 : part 50385 3 = true := by decide +kernel
theorem tested50385 : Done 50385 50386 := one (join at50385p0 at50385p1 at50385p2 at50385p3)
theorem at50386 : job kept 50386 = true := by decide +kernel
theorem tested50386 : Done 50386 50387 := one at50386
theorem at50387 : job kept 50387 = true := by decide +kernel
theorem tested50387 : Done 50387 50388 := one at50387
theorem at50388 : job kept 50388 = true := by decide +kernel
theorem tested50388 : Done 50388 50389 := one at50388
theorem at50389 : job kept 50389 = true := by decide +kernel
theorem tested50389 : Done 50389 50390 := one at50389
theorem at50390 : batch kept 50390 2 = true := by decide +kernel
theorem tested50390 : Done 50390 50392 := lane at50390
theorem at50392p0 : part 50392 0 = true := by decide +kernel
theorem at50392p1 : part 50392 1 = true := by decide +kernel
theorem at50392p2 : part 50392 2 = true := by decide +kernel
theorem at50392p3 : part 50392 3 = true := by decide +kernel
theorem tested50392 : Done 50392 50393 := one (join at50392p0 at50392p1 at50392p2 at50392p3)
theorem at50393 : job kept 50393 = true := by decide +kernel
theorem tested50393 : Done 50393 50394 := one at50393
theorem at50394 : job kept 50394 = true := by decide +kernel
theorem tested50394 : Done 50394 50395 := one at50394
theorem at50395 : job kept 50395 = true := by decide +kernel
theorem tested50395 : Done 50395 50396 := one at50395
theorem at50396 : batch kept 50396 2 = true := by decide +kernel
theorem tested50396 : Done 50396 50398 := lane at50396
theorem at50398 : job kept 50398 = true := by decide +kernel
theorem tested50398 : Done 50398 50399 := one at50398
theorem at50399 : job kept 50399 = true := by decide +kernel
theorem tested50399 : Done 50399 50400 := one at50399
theorem at50400 : job kept 50400 = true := by decide +kernel
theorem tested50400 : Done 50400 50401 := one at50400
theorem at50401p0 : part 50401 0 = true := by decide +kernel
theorem at50401p1 : part 50401 1 = true := by decide +kernel
theorem at50401p2 : part 50401 2 = true := by decide +kernel
theorem at50401p3 : part 50401 3 = true := by decide +kernel
theorem tested50401 : Done 50401 50402 := one (join at50401p0 at50401p1 at50401p2 at50401p3)
theorem at50402 : batch kept 50402 2 = true := by decide +kernel
theorem tested50402 : Done 50402 50404 := lane at50402
theorem at50404p0 : part 50404 0 = true := by decide +kernel
theorem at50404p1 : part 50404 1 = true := by decide +kernel
theorem at50404p2 : part 50404 2 = true := by decide +kernel
theorem at50404p3 : part 50404 3 = true := by decide +kernel
theorem tested50404 : Done 50404 50405 := one (join at50404p0 at50404p1 at50404p2 at50404p3)
theorem at50405 : job kept 50405 = true := by decide +kernel
theorem tested50405 : Done 50405 50406 := one at50405
theorem at50406 : job kept 50406 = true := by decide +kernel
theorem tested50406 : Done 50406 50407 := one at50406
theorem at50407 : batch kept 50407 2 = true := by decide +kernel
theorem tested50407 : Done 50407 50409 := lane at50407
theorem at50409p0 : part 50409 0 = true := by decide +kernel
theorem at50409p1 : part 50409 1 = true := by decide +kernel
theorem at50409p2 : part 50409 2 = true := by decide +kernel
theorem at50409p3 : part 50409 3 = true := by decide +kernel
theorem tested50409 : Done 50409 50410 := one (join at50409p0 at50409p1 at50409p2 at50409p3)
theorem at50410 : job kept 50410 = true := by decide +kernel
theorem tested50410 : Done 50410 50411 := one at50410
theorem at50411 : batch kept 50411 2 = true := by decide +kernel
theorem tested50411 : Done 50411 50413 := lane at50411
theorem at50413 : job kept 50413 = true := by decide +kernel
theorem tested50413 : Done 50413 50414 := one at50413
theorem at50414 : job kept 50414 = true := by decide +kernel
theorem tested50414 : Done 50414 50415 := one at50414
theorem at50415 : job kept 50415 = true := by decide +kernel
theorem tested50415 : Done 50415 50416 := one at50415
theorem at50416p0 : part 50416 0 = true := by decide +kernel
theorem at50416p1 : part 50416 1 = true := by decide +kernel
theorem at50416p2 : part 50416 2 = true := by decide +kernel
theorem at50416p3 : part 50416 3 = true := by decide +kernel
theorem tested50416 : Done 50416 50417 := one (join at50416p0 at50416p1 at50416p2 at50416p3)
theorem at50417 : batch kept 50417 2 = true := by decide +kernel
theorem tested50417 : Done 50417 50419 := lane at50417
theorem at50419 : job kept 50419 = true := by decide +kernel
theorem tested50419 : Done 50419 50420 := one at50419
theorem at50420 : job kept 50420 = true := by decide +kernel
theorem tested50420 : Done 50420 50421 := one at50420
theorem at50421 : job kept 50421 = true := by decide +kernel
theorem tested50421 : Done 50421 50422 := one at50421
theorem at50422 : job kept 50422 = true := by decide +kernel
theorem tested50422 : Done 50422 50423 := one at50422
theorem at50423 : job kept 50423 = true := by decide +kernel
theorem tested50423 : Done 50423 50424 := one at50423
theorem at50424 : job kept 50424 = true := by decide +kernel
theorem tested50424 : Done 50424 50425 := one at50424
theorem at50425p0 : part 50425 0 = true := by decide +kernel
theorem at50425p1 : part 50425 1 = true := by decide +kernel
theorem at50425p2 : part 50425 2 = true := by decide +kernel
theorem at50425p3 : part 50425 3 = true := by decide +kernel
theorem tested50425 : Done 50425 50426 := one (join at50425p0 at50425p1 at50425p2 at50425p3)
theorem at50426 : batch kept 50426 2 = true := by decide +kernel
theorem tested50426 : Done 50426 50428 := lane at50426
theorem at50428 : job kept 50428 = true := by decide +kernel
theorem tested50428 : Done 50428 50429 := one at50428
theorem at50429 : job kept 50429 = true := by decide +kernel
theorem tested50429 : Done 50429 50430 := one at50429
theorem at50430 : job kept 50430 = true := by decide +kernel
theorem tested50430 : Done 50430 50431 := one at50430
theorem at50431 : job kept 50431 = true := by decide +kernel
theorem tested50431 : Done 50431 50432 := one at50431
theorem at50432 : job kept 50432 = true := by decide +kernel
theorem tested50432 : Done 50432 50433 := one at50432
theorem at50433 : job kept 50433 = true := by decide +kernel
theorem tested50433 : Done 50433 50434 := one at50433
theorem at50434p0 : part 50434 0 = true := by decide +kernel
theorem at50434p1 : part 50434 1 = true := by decide +kernel
theorem at50434p2 : part 50434 2 = true := by decide +kernel
theorem at50434p3 : part 50434 3 = true := by decide +kernel
theorem tested50434 : Done 50434 50435 := one (join at50434p0 at50434p1 at50434p2 at50434p3)
theorem at50435 : job kept 50435 = true := by decide +kernel
theorem tested50435 : Done 50435 50436 := one at50435
theorem at50436p0 : part 50436 0 = true := by decide +kernel
theorem at50436p1 : part 50436 1 = true := by decide +kernel
theorem at50436p2 : part 50436 2 = true := by decide +kernel
theorem at50436p3 : part 50436 3 = true := by decide +kernel
theorem tested50436 : Done 50436 50437 := one (join at50436p0 at50436p1 at50436p2 at50436p3)
theorem at50437 : batch kept 50437 2 = true := by decide +kernel
theorem tested50437 : Done 50437 50439 := lane at50437
theorem at50439 : job kept 50439 = true := by decide +kernel
theorem tested50439 : Done 50439 50440 := one at50439
theorem at50440p0 : part 50440 0 = true := by decide +kernel
theorem at50440p1 : part 50440 1 = true := by decide +kernel
theorem at50440p2 : part 50440 2 = true := by decide +kernel
theorem at50440p3 : part 50440 3 = true := by decide +kernel
theorem tested50440 : Done 50440 50441 := one (join at50440p0 at50440p1 at50440p2 at50440p3)
theorem at50441 : job kept 50441 = true := by decide +kernel
theorem tested50441 : Done 50441 50442 := one at50441
theorem at50442 : job kept 50442 = true := by decide +kernel
theorem tested50442 : Done 50442 50443 := one at50442
theorem at50443 : job kept 50443 = true := by decide +kernel
theorem tested50443 : Done 50443 50444 := one at50443
theorem at50444 : job kept 50444 = true := by decide +kernel
theorem tested50444 : Done 50444 50445 := one at50444
theorem at50445 : job kept 50445 = true := by decide +kernel
theorem tested50445 : Done 50445 50446 := one at50445
theorem at50446 : job kept 50446 = true := by decide +kernel
theorem tested50446 : Done 50446 50447 := one at50446
theorem at50447 : job kept 50447 = true := by decide +kernel
theorem tested50447 : Done 50447 50448 := one at50447
theorem at50448 : job kept 50448 = true := by decide +kernel
theorem tested50448 : Done 50448 50449 := one at50448
theorem at50449p0 : part 50449 0 = true := by decide +kernel
theorem at50449p1 : part 50449 1 = true := by decide +kernel
theorem at50449p2 : part 50449 2 = true := by decide +kernel
theorem at50449p3 : part 50449 3 = true := by decide +kernel
theorem tested50449 : Done 50449 50450 := one (join at50449p0 at50449p1 at50449p2 at50449p3)
theorem at50450 : job kept 50450 = true := by decide +kernel
theorem tested50450 : Done 50450 50451 := one at50450
theorem at50451 : job kept 50451 = true := by decide +kernel
theorem tested50451 : Done 50451 50452 := one at50451
theorem at50452 : job kept 50452 = true := by decide +kernel
theorem tested50452 : Done 50452 50453 := one at50452

theorem page50232 : Done 50232 50453 :=
  (pair (pair (pair (pair (pair (pair (pair tested50232 tested50233) (pair tested50234 (pair tested50236 tested50237))) (pair (pair tested50239 (pair tested50240 tested50241)) (pair tested50242 (pair tested50243 tested50244)))) (pair (pair (pair tested50245 (pair tested50246 tested50248)) (pair tested50249 (pair tested50250 tested50251))) (pair (pair tested50252 (pair tested50254 tested50255)) (pair tested50256 (pair tested50257 tested50258))))) (pair (pair (pair (pair tested50260 (pair tested50261 tested50262)) (pair tested50263 (pair tested50265 tested50266))) (pair (pair tested50267 (pair tested50268 tested50269)) (pair tested50270 (pair tested50272 tested50273)))) (pair (pair (pair tested50274 (pair tested50275 tested50276)) (pair tested50277 (pair tested50278 tested50279))) (pair (pair tested50280 (pair tested50281 tested50282)) (pair tested50284 (pair tested50285 tested50286)))))) (pair (pair (pair (pair (pair tested50287 (pair tested50288 tested50289)) (pair tested50290 (pair tested50291 tested50293))) (pair (pair tested50295 (pair tested50296 tested50297)) (pair tested50298 (pair tested50299 tested50300)))) (pair (pair (pair tested50301 (pair tested50302 tested50303)) (pair tested50304 (pair tested50305 tested50306))) (pair (pair tested50308 (pair tested50309 tested50310)) (pair tested50311 (pair tested50312 tested50313))))) (pair (pair (pair (pair tested50314 (pair tested50315 tested50316)) (pair tested50317 (pair tested50318 tested50320))) (pair (pair tested50321 (pair tested50322 tested50323)) (pair tested50324 (pair tested50325 tested50326)))) (pair (pair (pair tested50327 (pair tested50329 tested50330)) (pair tested50331 (pair tested50332 tested50333))) (pair (pair tested50334 (pair tested50335 tested50336)) (pair tested50337 (pair tested50338 tested50339))))))) (pair (pair (pair (pair (pair (pair tested50340 (pair tested50341 tested50342)) (pair tested50344 (pair tested50345 tested50346))) (pair (pair tested50347 (pair tested50349 tested50350)) (pair tested50351 (pair tested50352 tested50353)))) (pair (pair (pair tested50354 (pair tested50356 tested50357)) (pair tested50359 (pair tested50360 tested50361))) (pair (pair tested50362 (pair tested50363 tested50364)) (pair tested50365 (pair tested50366 tested50368))))) (pair (pair (pair (pair tested50369 (pair tested50370 tested50371)) (pair tested50372 (pair tested50374 tested50375))) (pair (pair tested50376 (pair tested50377 tested50378)) (pair tested50380 (pair tested50381 tested50383)))) (pair (pair (pair tested50385 (pair tested50386 tested50387)) (pair tested50388 (pair tested50389 tested50390))) (pair (pair tested50392 (pair tested50393 tested50394)) (pair tested50395 (pair tested50396 tested50398)))))) (pair (pair (pair (pair (pair tested50399 (pair tested50400 tested50401)) (pair tested50402 (pair tested50404 tested50405))) (pair (pair tested50406 (pair tested50407 tested50409)) (pair tested50410 (pair tested50411 tested50413)))) (pair (pair (pair tested50414 (pair tested50415 tested50416)) (pair tested50417 (pair tested50419 tested50420))) (pair (pair tested50421 (pair tested50422 tested50423)) (pair tested50424 (pair tested50425 tested50426))))) (pair (pair (pair (pair tested50428 (pair tested50429 tested50430)) (pair tested50431 (pair tested50432 tested50433))) (pair (pair tested50434 (pair tested50435 tested50436)) (pair tested50437 (pair tested50439 tested50440)))) (pair (pair (pair tested50441 (pair tested50442 tested50443)) (pair tested50444 (pair tested50445 tested50446))) (pair (pair tested50447 (pair tested50448 tested50449)) (pair tested50450 (pair tested50451 tested50452))))))))

end A366724.Junco
#print axioms A366724.Junco.page50232
