import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at3239 : job kept 3239 = true := by decide +kernel
theorem tested3239 : Done 3239 3240 := one at3239
theorem at3240 : job kept 3240 = true := by decide +kernel
theorem tested3240 : Done 3240 3241 := one at3240
theorem at3241p0 : part 3241 0 = true := by decide +kernel
theorem at3241p1 : part 3241 1 = true := by decide +kernel
theorem at3241p2 : part 3241 2 = true := by decide +kernel
theorem at3241p3 : part 3241 3 = true := by decide +kernel
theorem tested3241 : Done 3241 3242 := one (join at3241p0 at3241p1 at3241p2 at3241p3)
theorem at3242 : batch kept 3242 2 = true := by decide +kernel
theorem tested3242 : Done 3242 3244 := lane at3242
theorem at3244p0 : part 3244 0 = true := by decide +kernel
theorem at3244p1 : part 3244 1 = true := by decide +kernel
theorem at3244p2 : part 3244 2 = true := by decide +kernel
theorem at3244p3 : part 3244 3 = true := by decide +kernel
theorem tested3244 : Done 3244 3245 := one (join at3244p0 at3244p1 at3244p2 at3244p3)
theorem at3245 : job kept 3245 = true := by decide +kernel
theorem tested3245 : Done 3245 3246 := one at3245
theorem at3246 : job kept 3246 = true := by decide +kernel
theorem tested3246 : Done 3246 3247 := one at3246
theorem at3247 : batch kept 3247 2 = true := by decide +kernel
theorem tested3247 : Done 3247 3249 := lane at3247
theorem at3249p0 : part 3249 0 = true := by decide +kernel
theorem at3249p1 : part 3249 1 = true := by decide +kernel
theorem at3249p2 : part 3249 2 = true := by decide +kernel
theorem at3249p3 : part 3249 3 = true := by decide +kernel
theorem tested3249 : Done 3249 3250 := one (join at3249p0 at3249p1 at3249p2 at3249p3)
theorem at3250 : job kept 3250 = true := by decide +kernel
theorem tested3250 : Done 3250 3251 := one at3250
theorem at3251 : batch kept 3251 2 = true := by decide +kernel
theorem tested3251 : Done 3251 3253 := lane at3251
theorem at3253 : batch kept 3253 2 = true := by decide +kernel
theorem tested3253 : Done 3253 3255 := lane at3253
theorem at3255 : job kept 3255 = true := by decide +kernel
theorem tested3255 : Done 3255 3256 := one at3255
theorem at3256p0 : part 3256 0 = true := by decide +kernel
theorem at3256p1 : part 3256 1 = true := by decide +kernel
theorem at3256p2 : part 3256 2 = true := by decide +kernel
theorem at3256p3 : part 3256 3 = true := by decide +kernel
theorem tested3256 : Done 3256 3257 := one (join at3256p0 at3256p1 at3256p2 at3256p3)
theorem at3257 : batch kept 3257 2 = true := by decide +kernel
theorem tested3257 : Done 3257 3259 := lane at3257
theorem at3259 : batch kept 3259 2 = true := by decide +kernel
theorem tested3259 : Done 3259 3261 := lane at3259
theorem at3261 : job kept 3261 = true := by decide +kernel
theorem tested3261 : Done 3261 3262 := one at3261
theorem at3262 : batch kept 3262 2 = true := by decide +kernel
theorem tested3262 : Done 3262 3264 := lane at3262
theorem at3264p0 : part 3264 0 = true := by decide +kernel
theorem at3264p1 : part 3264 1 = true := by decide +kernel
theorem at3264p2 : part 3264 2 = true := by decide +kernel
theorem at3264p3 : part 3264 3 = true := by decide +kernel
theorem tested3264 : Done 3264 3265 := one (join at3264p0 at3264p1 at3264p2 at3264p3)
theorem at3265p0 : part 3265 0 = true := by decide +kernel
theorem at3265p1 : part 3265 1 = true := by decide +kernel
theorem at3265p2 : part 3265 2 = true := by decide +kernel
theorem at3265p3 : part 3265 3 = true := by decide +kernel
theorem tested3265 : Done 3265 3266 := one (join at3265p0 at3265p1 at3265p2 at3265p3)
theorem at3266 : batch kept 3266 2 = true := by decide +kernel
theorem tested3266 : Done 3266 3268 := lane at3266
theorem at3268 : job kept 3268 = true := by decide +kernel
theorem tested3268 : Done 3268 3269 := one at3268
theorem at3269 : batch kept 3269 2 = true := by decide +kernel
theorem tested3269 : Done 3269 3271 := lane at3269
theorem at3271 : job kept 3271 = true := by decide +kernel
theorem tested3271 : Done 3271 3272 := one at3271
theorem at3272 : job kept 3272 = true := by decide +kernel
theorem tested3272 : Done 3272 3273 := one at3272
theorem at3273 : job kept 3273 = true := by decide +kernel
theorem tested3273 : Done 3273 3274 := one at3273
theorem at3274 : job kept 3274 = true := by decide +kernel
theorem tested3274 : Done 3274 3275 := one at3274
theorem at3275 : job kept 3275 = true := by decide +kernel
theorem tested3275 : Done 3275 3276 := one at3275
theorem at3276 : job kept 3276 = true := by decide +kernel
theorem tested3276 : Done 3276 3277 := one at3276
theorem at3277 : batch kept 3277 2 = true := by decide +kernel
theorem tested3277 : Done 3277 3279 := lane at3277
theorem at3279 : job kept 3279 = true := by decide +kernel
theorem tested3279 : Done 3279 3280 := one at3279
theorem at3280 : job kept 3280 = true := by decide +kernel
theorem tested3280 : Done 3280 3281 := one at3280
theorem at3281 : job kept 3281 = true := by decide +kernel
theorem tested3281 : Done 3281 3282 := one at3281
theorem at3282 : job kept 3282 = true := by decide +kernel
theorem tested3282 : Done 3282 3283 := one at3282
theorem at3283 : job kept 3283 = true := by decide +kernel
theorem tested3283 : Done 3283 3284 := one at3283
theorem at3284 : job kept 3284 = true := by decide +kernel
theorem tested3284 : Done 3284 3285 := one at3284
theorem at3285 : job kept 3285 = true := by decide +kernel
theorem tested3285 : Done 3285 3286 := one at3285
theorem at3286 : job kept 3286 = true := by decide +kernel
theorem tested3286 : Done 3286 3287 := one at3286
theorem at3287 : batch kept 3287 2 = true := by decide +kernel
theorem tested3287 : Done 3287 3289 := lane at3287
theorem at3289p0 : part 3289 0 = true := by decide +kernel
theorem at3289p1 : part 3289 1 = true := by decide +kernel
theorem at3289p2 : part 3289 2 = true := by decide +kernel
theorem at3289p3 : part 3289 3 = true := by decide +kernel
theorem tested3289 : Done 3289 3290 := one (join at3289p0 at3289p1 at3289p2 at3289p3)
theorem at3290 : batch kept 3290 2 = true := by decide +kernel
theorem tested3290 : Done 3290 3292 := lane at3290
theorem at3292 : job kept 3292 = true := by decide +kernel
theorem tested3292 : Done 3292 3293 := one at3292
theorem at3293 : batch kept 3293 2 = true := by decide +kernel
theorem tested3293 : Done 3293 3295 := lane at3293
theorem at3295 : job kept 3295 = true := by decide +kernel
theorem tested3295 : Done 3295 3296 := one at3295
theorem at3296 : job kept 3296 = true := by decide +kernel
theorem tested3296 : Done 3296 3297 := one at3296
theorem at3297 : job kept 3297 = true := by decide +kernel
theorem tested3297 : Done 3297 3298 := one at3297
theorem at3298 : job kept 3298 = true := by decide +kernel
theorem tested3298 : Done 3298 3299 := one at3298
theorem at3299 : job kept 3299 = true := by decide +kernel
theorem tested3299 : Done 3299 3300 := one at3299
theorem at3300 : job kept 3300 = true := by decide +kernel
theorem tested3300 : Done 3300 3301 := one at3300
theorem at3301 : batch kept 3301 2 = true := by decide +kernel
theorem tested3301 : Done 3301 3303 := lane at3301
theorem at3303 : job kept 3303 = true := by decide +kernel
theorem tested3303 : Done 3303 3304 := one at3303
theorem at3304p0 : part 3304 0 = true := by decide +kernel
theorem at3304p1 : part 3304 1 = true := by decide +kernel
theorem at3304p2 : part 3304 2 = true := by decide +kernel
theorem at3304p3 : part 3304 3 = true := by decide +kernel
theorem tested3304 : Done 3304 3305 := one (join at3304p0 at3304p1 at3304p2 at3304p3)
theorem at3305 : job kept 3305 = true := by decide +kernel
theorem tested3305 : Done 3305 3306 := one at3305
theorem at3306 : job kept 3306 = true := by decide +kernel
theorem tested3306 : Done 3306 3307 := one at3306
theorem at3307 : batch kept 3307 2 = true := by decide +kernel
theorem tested3307 : Done 3307 3309 := lane at3307
theorem at3309 : job kept 3309 = true := by decide +kernel
theorem tested3309 : Done 3309 3310 := one at3309
theorem at3310 : job kept 3310 = true := by decide +kernel
theorem tested3310 : Done 3310 3311 := one at3310
theorem at3311 : job kept 3311 = true := by decide +kernel
theorem tested3311 : Done 3311 3312 := one at3311
theorem at3312 : job kept 3312 = true := by decide +kernel
theorem tested3312 : Done 3312 3313 := one at3312
theorem at3313p0 : part 3313 0 = true := by decide +kernel
theorem at3313p1 : part 3313 1 = true := by decide +kernel
theorem at3313p2 : part 3313 2 = true := by decide +kernel
theorem at3313p3 : part 3313 3 = true := by decide +kernel
theorem tested3313 : Done 3313 3314 := one (join at3313p0 at3313p1 at3313p2 at3313p3)
theorem at3314 : batch kept 3314 2 = true := by decide +kernel
theorem tested3314 : Done 3314 3316 := lane at3314
theorem at3316p0 : part 3316 0 = true := by decide +kernel
theorem at3316p1 : part 3316 1 = true := by decide +kernel
theorem at3316p2 : part 3316 2 = true := by decide +kernel
theorem at3316p3 : part 3316 3 = true := by decide +kernel
theorem tested3316 : Done 3316 3317 := one (join at3316p0 at3316p1 at3316p2 at3316p3)
theorem at3317 : batch kept 3317 2 = true := by decide +kernel
theorem tested3317 : Done 3317 3319 := lane at3317
theorem at3319 : job kept 3319 = true := by decide +kernel
theorem tested3319 : Done 3319 3320 := one at3319
theorem at3320 : job kept 3320 = true := by decide +kernel
theorem tested3320 : Done 3320 3321 := one at3320
theorem at3321 : job kept 3321 = true := by decide +kernel
theorem tested3321 : Done 3321 3322 := one at3321
theorem at3322 : batch kept 3322 2 = true := by decide +kernel
theorem tested3322 : Done 3322 3324 := lane at3322
theorem at3324 : job kept 3324 = true := by decide +kernel
theorem tested3324 : Done 3324 3325 := one at3324
theorem at3325 : batch kept 3325 2 = true := by decide +kernel
theorem tested3325 : Done 3325 3327 := lane at3325
theorem at3327 : job kept 3327 = true := by decide +kernel
theorem tested3327 : Done 3327 3328 := one at3327
theorem at3328 : job kept 3328 = true := by decide +kernel
theorem tested3328 : Done 3328 3329 := one at3328
theorem at3329 : job kept 3329 = true := by decide +kernel
theorem tested3329 : Done 3329 3330 := one at3329
theorem at3330 : job kept 3330 = true := by decide +kernel
theorem tested3330 : Done 3330 3331 := one at3330
theorem at3331 : job kept 3331 = true := by decide +kernel
theorem tested3331 : Done 3331 3332 := one at3331
theorem at3332 : batch kept 3332 2 = true := by decide +kernel
theorem tested3332 : Done 3332 3334 := lane at3332
theorem at3334p0 : part 3334 0 = true := by decide +kernel
theorem at3334p1 : part 3334 1 = true := by decide +kernel
theorem at3334p2 : part 3334 2 = true := by decide +kernel
theorem at3334p3 : part 3334 3 = true := by decide +kernel
theorem tested3334 : Done 3334 3335 := one (join at3334p0 at3334p1 at3334p2 at3334p3)
theorem at3335 : job kept 3335 = true := by decide +kernel
theorem tested3335 : Done 3335 3336 := one at3335
theorem at3336 : job kept 3336 = true := by decide +kernel
theorem tested3336 : Done 3336 3337 := one at3336
theorem at3337 : job kept 3337 = true := by decide +kernel
theorem tested3337 : Done 3337 3338 := one at3337
theorem at3338 : batch kept 3338 2 = true := by decide +kernel
theorem tested3338 : Done 3338 3340 := lane at3338
theorem at3340p0 : part 3340 0 = true := by decide +kernel
theorem at3340p1 : part 3340 1 = true := by decide +kernel
theorem at3340p2 : part 3340 2 = true := by decide +kernel
theorem at3340p3 : part 3340 3 = true := by decide +kernel
theorem tested3340 : Done 3340 3341 := one (join at3340p0 at3340p1 at3340p2 at3340p3)
theorem at3341 : batch kept 3341 3 = true := by decide +kernel
theorem tested3341 : Done 3341 3344 := lane at3341
theorem at3344 : job kept 3344 = true := by decide +kernel
theorem tested3344 : Done 3344 3345 := one at3344
theorem at3345p0 : part 3345 0 = true := by decide +kernel
theorem at3345p1 : part 3345 1 = true := by decide +kernel
theorem at3345p2 : part 3345 2 = true := by decide +kernel
theorem at3345p3 : part 3345 3 = true := by decide +kernel
theorem tested3345 : Done 3345 3346 := one (join at3345p0 at3345p1 at3345p2 at3345p3)
theorem at3346 : job kept 3346 = true := by decide +kernel
theorem tested3346 : Done 3346 3347 := one at3346
theorem at3347 : job kept 3347 = true := by decide +kernel
theorem tested3347 : Done 3347 3348 := one at3347
theorem at3348 : job kept 3348 = true := by decide +kernel
theorem tested3348 : Done 3348 3349 := one at3348
theorem at3349 : batch kept 3349 2 = true := by decide +kernel
theorem tested3349 : Done 3349 3351 := lane at3349
theorem at3351 : job kept 3351 = true := by decide +kernel
theorem tested3351 : Done 3351 3352 := one at3351
theorem at3352 : job kept 3352 = true := by decide +kernel
theorem tested3352 : Done 3352 3353 := one at3352
theorem at3353 : job kept 3353 = true := by decide +kernel
theorem tested3353 : Done 3353 3354 := one at3353
theorem at3354 : job kept 3354 = true := by decide +kernel
theorem tested3354 : Done 3354 3355 := one at3354
theorem at3355 : job kept 3355 = true := by decide +kernel
theorem tested3355 : Done 3355 3356 := one at3355
theorem at3356 : batch kept 3356 2 = true := by decide +kernel
theorem tested3356 : Done 3356 3358 := lane at3356
theorem at3358 : batch kept 3358 2 = true := by decide +kernel
theorem tested3358 : Done 3358 3360 := lane at3358
theorem at3360 : job kept 3360 = true := by decide +kernel
theorem tested3360 : Done 3360 3361 := one at3360
theorem at3361p0 : part 3361 0 = true := by decide +kernel
theorem at3361p1 : part 3361 1 = true := by decide +kernel
theorem at3361p2 : part 3361 2 = true := by decide +kernel
theorem at3361p3 : part 3361 3 = true := by decide +kernel
theorem tested3361 : Done 3361 3362 := one (join at3361p0 at3361p1 at3361p2 at3361p3)
theorem at3362 : batch kept 3362 2 = true := by decide +kernel
theorem tested3362 : Done 3362 3364 := lane at3362
theorem at3364p0 : part 3364 0 = true := by decide +kernel
theorem at3364p1 : part 3364 1 = true := by decide +kernel
theorem at3364p2 : part 3364 2 = true := by decide +kernel
theorem at3364p3 : part 3364 3 = true := by decide +kernel
theorem tested3364 : Done 3364 3365 := one (join at3364p0 at3364p1 at3364p2 at3364p3)
theorem at3365 : job kept 3365 = true := by decide +kernel
theorem tested3365 : Done 3365 3366 := one at3365
theorem at3366 : job kept 3366 = true := by decide +kernel
theorem tested3366 : Done 3366 3367 := one at3366
theorem at3367 : batch kept 3367 2 = true := by decide +kernel
theorem tested3367 : Done 3367 3369 := lane at3367
theorem at3369p0 : part 3369 0 = true := by decide +kernel
theorem at3369p1 : part 3369 1 = true := by decide +kernel
theorem at3369p2 : part 3369 2 = true := by decide +kernel
theorem at3369p3 : part 3369 3 = true := by decide +kernel
theorem tested3369 : Done 3369 3370 := one (join at3369p0 at3369p1 at3369p2 at3369p3)
theorem at3370 : job kept 3370 = true := by decide +kernel
theorem tested3370 : Done 3370 3371 := one at3370
theorem at3371 : batch kept 3371 2 = true := by decide +kernel
theorem tested3371 : Done 3371 3373 := lane at3371
theorem at3373 : batch kept 3373 2 = true := by decide +kernel
theorem tested3373 : Done 3373 3375 := lane at3373
theorem at3375 : job kept 3375 = true := by decide +kernel
theorem tested3375 : Done 3375 3376 := one at3375
theorem at3376p0 : part 3376 0 = true := by decide +kernel
theorem at3376p1 : part 3376 1 = true := by decide +kernel
theorem at3376p2 : part 3376 2 = true := by decide +kernel
theorem at3376p3 : part 3376 3 = true := by decide +kernel
theorem tested3376 : Done 3376 3377 := one (join at3376p0 at3376p1 at3376p2 at3376p3)
theorem at3377 : batch kept 3377 2 = true := by decide +kernel
theorem tested3377 : Done 3377 3379 := lane at3377
theorem at3379 : job kept 3379 = true := by decide +kernel
theorem tested3379 : Done 3379 3380 := one at3379
theorem at3380 : job kept 3380 = true := by decide +kernel
theorem tested3380 : Done 3380 3381 := one at3380
theorem at3381 : job kept 3381 = true := by decide +kernel
theorem tested3381 : Done 3381 3382 := one at3381
theorem at3382 : job kept 3382 = true := by decide +kernel
theorem tested3382 : Done 3382 3383 := one at3382
theorem at3383 : job kept 3383 = true := by decide +kernel
theorem tested3383 : Done 3383 3384 := one at3383
theorem at3384 : job kept 3384 = true := by decide +kernel
theorem tested3384 : Done 3384 3385 := one at3384
theorem at3385p0 : part 3385 0 = true := by decide +kernel
theorem at3385p1 : part 3385 1 = true := by decide +kernel
theorem at3385p2 : part 3385 2 = true := by decide +kernel
theorem at3385p3 : part 3385 3 = true := by decide +kernel
theorem tested3385 : Done 3385 3386 := one (join at3385p0 at3385p1 at3385p2 at3385p3)
theorem at3386 : batch kept 3386 2 = true := by decide +kernel
theorem tested3386 : Done 3386 3388 := lane at3386
theorem at3388 : job kept 3388 = true := by decide +kernel
theorem tested3388 : Done 3388 3389 := one at3388
theorem at3389 : job kept 3389 = true := by decide +kernel
theorem tested3389 : Done 3389 3390 := one at3389
theorem at3390 : job kept 3390 = true := by decide +kernel
theorem tested3390 : Done 3390 3391 := one at3390
theorem at3391 : batch kept 3391 2 = true := by decide +kernel
theorem tested3391 : Done 3391 3393 := lane at3391
theorem at3393 : job kept 3393 = true := by decide +kernel
theorem tested3393 : Done 3393 3394 := one at3393
theorem at3394p0 : part 3394 0 = true := by decide +kernel
theorem at3394p1 : part 3394 1 = true := by decide +kernel
theorem at3394p2 : part 3394 2 = true := by decide +kernel
theorem at3394p3 : part 3394 3 = true := by decide +kernel
theorem tested3394 : Done 3394 3395 := one (join at3394p0 at3394p1 at3394p2 at3394p3)
theorem at3395 : job kept 3395 = true := by decide +kernel
theorem tested3395 : Done 3395 3396 := one at3395
theorem at3396p0 : part 3396 0 = true := by decide +kernel
theorem at3396p1 : part 3396 1 = true := by decide +kernel
theorem at3396p2 : part 3396 2 = true := by decide +kernel
theorem at3396p3 : part 3396 3 = true := by decide +kernel
theorem tested3396 : Done 3396 3397 := one (join at3396p0 at3396p1 at3396p2 at3396p3)
theorem at3397 : batch kept 3397 2 = true := by decide +kernel
theorem tested3397 : Done 3397 3399 := lane at3397
theorem at3399 : job kept 3399 = true := by decide +kernel
theorem tested3399 : Done 3399 3400 := one at3399
theorem at3400 : job kept 3400 = true := by decide +kernel
theorem tested3400 : Done 3400 3401 := one at3400
theorem at3401 : job kept 3401 = true := by decide +kernel
theorem tested3401 : Done 3401 3402 := one at3401
theorem at3402 : batch kept 3402 2 = true := by decide +kernel
theorem tested3402 : Done 3402 3404 := lane at3402
theorem at3404 : batch kept 3404 2 = true := by decide +kernel
theorem tested3404 : Done 3404 3406 := lane at3404
theorem at3406 : job kept 3406 = true := by decide +kernel
theorem tested3406 : Done 3406 3407 := one at3406
theorem at3407 : job kept 3407 = true := by decide +kernel
theorem tested3407 : Done 3407 3408 := one at3407
theorem at3408 : job kept 3408 = true := by decide +kernel
theorem tested3408 : Done 3408 3409 := one at3408
theorem at3409p0 : part 3409 0 = true := by decide +kernel
theorem at3409p1 : part 3409 1 = true := by decide +kernel
theorem at3409p2 : part 3409 2 = true := by decide +kernel
theorem at3409p3 : part 3409 3 = true := by decide +kernel
theorem tested3409 : Done 3409 3410 := one (join at3409p0 at3409p1 at3409p2 at3409p3)
theorem at3410 : batch kept 3410 2 = true := by decide +kernel
theorem tested3410 : Done 3410 3412 := lane at3410
theorem at3412 : job kept 3412 = true := by decide +kernel
theorem tested3412 : Done 3412 3413 := one at3412
theorem at3413 : batch kept 3413 2 = true := by decide +kernel
theorem tested3413 : Done 3413 3415 := lane at3413
theorem at3415 : job kept 3415 = true := by decide +kernel
theorem tested3415 : Done 3415 3416 := one at3415
theorem at3416 : job kept 3416 = true := by decide +kernel
theorem tested3416 : Done 3416 3417 := one at3416
theorem at3417 : job kept 3417 = true := by decide +kernel
theorem tested3417 : Done 3417 3418 := one at3417
theorem at3418 : job kept 3418 = true := by decide +kernel
theorem tested3418 : Done 3418 3419 := one at3418
theorem at3419 : batch kept 3419 2 = true := by decide +kernel
theorem tested3419 : Done 3419 3421 := lane at3419
theorem at3421 : batch kept 3421 2 = true := by decide +kernel
theorem tested3421 : Done 3421 3423 := lane at3421
theorem at3423 : job kept 3423 = true := by decide +kernel
theorem tested3423 : Done 3423 3424 := one at3423
theorem at3424p0 : part 3424 0 = true := by decide +kernel
theorem at3424p1 : part 3424 1 = true := by decide +kernel
theorem at3424p2 : part 3424 2 = true := by decide +kernel
theorem at3424p3 : part 3424 3 = true := by decide +kernel
theorem tested3424 : Done 3424 3425 := one (join at3424p0 at3424p1 at3424p2 at3424p3)
theorem at3425 : job kept 3425 = true := by decide +kernel
theorem tested3425 : Done 3425 3426 := one at3425
theorem at3426 : job kept 3426 = true := by decide +kernel
theorem tested3426 : Done 3426 3427 := one at3426
theorem at3427 : batch kept 3427 2 = true := by decide +kernel
theorem tested3427 : Done 3427 3429 := lane at3427
theorem at3429 : job kept 3429 = true := by decide +kernel
theorem tested3429 : Done 3429 3430 := one at3429
theorem at3430 : job kept 3430 = true := by decide +kernel
theorem tested3430 : Done 3430 3431 := one at3430
theorem at3431 : job kept 3431 = true := by decide +kernel
theorem tested3431 : Done 3431 3432 := one at3431
theorem at3432 : job kept 3432 = true := by decide +kernel
theorem tested3432 : Done 3432 3433 := one at3432
theorem at3433 : job kept 3433 = true := by decide +kernel
theorem tested3433 : Done 3433 3434 := one at3433
theorem at3434 : batch kept 3434 2 = true := by decide +kernel
theorem tested3434 : Done 3434 3436 := lane at3434
theorem at3436p0 : part 3436 0 = true := by decide +kernel
theorem at3436p1 : part 3436 1 = true := by decide +kernel
theorem at3436p2 : part 3436 2 = true := by decide +kernel
theorem at3436p3 : part 3436 3 = true := by decide +kernel
theorem tested3436 : Done 3436 3437 := one (join at3436p0 at3436p1 at3436p2 at3436p3)
theorem at3437 : batch kept 3437 2 = true := by decide +kernel
theorem tested3437 : Done 3437 3439 := lane at3437
theorem at3439 : job kept 3439 = true := by decide +kernel
theorem tested3439 : Done 3439 3440 := one at3439
theorem at3440 : job kept 3440 = true := by decide +kernel
theorem tested3440 : Done 3440 3441 := one at3440
theorem at3441 : job kept 3441 = true := by decide +kernel
theorem tested3441 : Done 3441 3442 := one at3441
theorem at3442 : batch kept 3442 2 = true := by decide +kernel
theorem tested3442 : Done 3442 3444 := lane at3442
theorem at3444 : job kept 3444 = true := by decide +kernel
theorem tested3444 : Done 3444 3445 := one at3444
theorem at3445 : job kept 3445 = true := by decide +kernel
theorem tested3445 : Done 3445 3446 := one at3445
theorem at3446 : batch kept 3446 2 = true := by decide +kernel
theorem tested3446 : Done 3446 3448 := lane at3446
theorem at3448 : job kept 3448 = true := by decide +kernel
theorem tested3448 : Done 3448 3449 := one at3448
theorem at3449 : job kept 3449 = true := by decide +kernel
theorem tested3449 : Done 3449 3450 := one at3449
theorem at3450 : job kept 3450 = true := by decide +kernel
theorem tested3450 : Done 3450 3451 := one at3450
theorem at3451 : job kept 3451 = true := by decide +kernel
theorem tested3451 : Done 3451 3452 := one at3451
theorem at3452 : batch kept 3452 2 = true := by decide +kernel
theorem tested3452 : Done 3452 3454 := lane at3452
theorem at3454 : job kept 3454 = true := by decide +kernel
theorem tested3454 : Done 3454 3455 := one at3454
theorem at3455 : job kept 3455 = true := by decide +kernel
theorem tested3455 : Done 3455 3456 := one at3455
theorem at3456 : job kept 3456 = true := by decide +kernel
theorem tested3456 : Done 3456 3457 := one at3456
theorem at3457p0 : part 3457 0 = true := by decide +kernel
theorem at3457p1 : part 3457 1 = true := by decide +kernel
theorem at3457p2 : part 3457 2 = true := by decide +kernel
theorem at3457p3 : part 3457 3 = true := by decide +kernel
theorem tested3457 : Done 3457 3458 := one (join at3457p0 at3457p1 at3457p2 at3457p3)
theorem at3458 : batch kept 3458 2 = true := by decide +kernel
theorem tested3458 : Done 3458 3460 := lane at3458
theorem at3460p0 : part 3460 0 = true := by decide +kernel
theorem at3460p1 : part 3460 1 = true := by decide +kernel
theorem at3460p2 : part 3460 2 = true := by decide +kernel
theorem at3460p3 : part 3460 3 = true := by decide +kernel
theorem tested3460 : Done 3460 3461 := one (join at3460p0 at3460p1 at3460p2 at3460p3)
theorem at3461 : batch kept 3461 3 = true := by decide +kernel
theorem tested3461 : Done 3461 3464 := lane at3461
theorem at3464 : job kept 3464 = true := by decide +kernel
theorem tested3464 : Done 3464 3465 := one at3464
theorem at3465 : job kept 3465 = true := by decide +kernel
theorem tested3465 : Done 3465 3466 := one at3465
theorem at3466p0 : part 3466 0 = true := by decide +kernel
theorem at3466p1 : part 3466 1 = true := by decide +kernel
theorem at3466p2 : part 3466 2 = true := by decide +kernel
theorem at3466p3 : part 3466 3 = true := by decide +kernel
theorem tested3466 : Done 3466 3467 := one (join at3466p0 at3466p1 at3466p2 at3466p3)
theorem at3467 : batch kept 3467 2 = true := by decide +kernel
theorem tested3467 : Done 3467 3469 := lane at3467
theorem at3469 : batch kept 3469 2 = true := by decide +kernel
theorem tested3469 : Done 3469 3471 := lane at3469
theorem at3471 : job kept 3471 = true := by decide +kernel
theorem tested3471 : Done 3471 3472 := one at3471
theorem at3472 : job kept 3472 = true := by decide +kernel
theorem tested3472 : Done 3472 3473 := one at3472
theorem at3473 : job kept 3473 = true := by decide +kernel
theorem tested3473 : Done 3473 3474 := one at3473
theorem at3474 : job kept 3474 = true := by decide +kernel
theorem tested3474 : Done 3474 3475 := one at3474
theorem at3475 : batch kept 3475 2 = true := by decide +kernel
theorem tested3475 : Done 3475 3477 := lane at3475
theorem at3477 : job kept 3477 = true := by decide +kernel
theorem tested3477 : Done 3477 3478 := one at3477
theorem at3478 : job kept 3478 = true := by decide +kernel
theorem tested3478 : Done 3478 3479 := one at3478
theorem at3479 : job kept 3479 = true := by decide +kernel
theorem tested3479 : Done 3479 3480 := one at3479
theorem at3480 : job kept 3480 = true := by decide +kernel
theorem tested3480 : Done 3480 3481 := one at3480
theorem at3481p0 : part 3481 0 = true := by decide +kernel
theorem at3481p1 : part 3481 1 = true := by decide +kernel
theorem at3481p2 : part 3481 2 = true := by decide +kernel
theorem at3481p3 : part 3481 3 = true := by decide +kernel
theorem tested3481 : Done 3481 3482 := one (join at3481p0 at3481p1 at3481p2 at3481p3)
theorem at3482 : batch kept 3482 2 = true := by decide +kernel
theorem tested3482 : Done 3482 3484 := lane at3482
theorem at3484p0 : part 3484 0 = true := by decide +kernel
theorem at3484p1 : part 3484 1 = true := by decide +kernel
theorem at3484p2 : part 3484 2 = true := by decide +kernel
theorem at3484p3 : part 3484 3 = true := by decide +kernel
theorem tested3484 : Done 3484 3485 := one (join at3484p0 at3484p1 at3484p2 at3484p3)
theorem at3485 : batch kept 3485 2 = true := by decide +kernel
theorem tested3485 : Done 3485 3487 := lane at3485
theorem at3487 : batch kept 3487 2 = true := by decide +kernel
theorem tested3487 : Done 3487 3489 := lane at3487
theorem at3489 : job kept 3489 = true := by decide +kernel
theorem tested3489 : Done 3489 3490 := one at3489
theorem at3490 : job kept 3490 = true := by decide +kernel
theorem tested3490 : Done 3490 3491 := one at3490
theorem at3491 : job kept 3491 = true := by decide +kernel
theorem tested3491 : Done 3491 3492 := one at3491
theorem at3492 : job kept 3492 = true := by decide +kernel
theorem tested3492 : Done 3492 3493 := one at3492
theorem at3493 : batch kept 3493 2 = true := by decide +kernel
theorem tested3493 : Done 3493 3495 := lane at3493
theorem at3495 : job kept 3495 = true := by decide +kernel
theorem tested3495 : Done 3495 3496 := one at3495
theorem at3496p0 : part 3496 0 = true := by decide +kernel
theorem at3496p1 : part 3496 1 = true := by decide +kernel
theorem at3496p2 : part 3496 2 = true := by decide +kernel
theorem at3496p3 : part 3496 3 = true := by decide +kernel
theorem tested3496 : Done 3496 3497 := one (join at3496p0 at3496p1 at3496p2 at3496p3)
theorem at3497 : batch kept 3497 2 = true := by decide +kernel
theorem tested3497 : Done 3497 3499 := lane at3497
theorem at3499 : job kept 3499 = true := by decide +kernel
theorem tested3499 : Done 3499 3500 := one at3499
theorem at3500 : batch kept 3500 2 = true := by decide +kernel
theorem tested3500 : Done 3500 3502 := lane at3500
theorem at3502 : job kept 3502 = true := by decide +kernel
theorem tested3502 : Done 3502 3503 := one at3502
theorem at3503 : job kept 3503 = true := by decide +kernel
theorem tested3503 : Done 3503 3504 := one at3503
theorem at3504 : job kept 3504 = true := by decide +kernel
theorem tested3504 : Done 3504 3505 := one at3504
theorem at3505p0 : part 3505 0 = true := by decide +kernel
theorem at3505p1 : part 3505 1 = true := by decide +kernel
theorem at3505p2 : part 3505 2 = true := by decide +kernel
theorem at3505p3 : part 3505 3 = true := by decide +kernel
theorem tested3505 : Done 3505 3506 := one (join at3505p0 at3505p1 at3505p2 at3505p3)
theorem at3506 : batch kept 3506 2 = true := by decide +kernel
theorem tested3506 : Done 3506 3508 := lane at3506
theorem at3508p0 : part 3508 0 = true := by decide +kernel
theorem at3508p1 : part 3508 1 = true := by decide +kernel
theorem at3508p2 : part 3508 2 = true := by decide +kernel
theorem at3508p3 : part 3508 3 = true := by decide +kernel
theorem tested3508 : Done 3508 3509 := one (join at3508p0 at3508p1 at3508p2 at3508p3)
theorem at3509 : batch kept 3509 2 = true := by decide +kernel
theorem tested3509 : Done 3509 3511 := lane at3509
theorem at3511 : batch kept 3511 2 = true := by decide +kernel
theorem tested3511 : Done 3511 3513 := lane at3511
theorem at3513 : job kept 3513 = true := by decide +kernel
theorem tested3513 : Done 3513 3514 := one at3513
theorem at3514 : job kept 3514 = true := by decide +kernel
theorem tested3514 : Done 3514 3515 := one at3514
theorem at3515 : job kept 3515 = true := by decide +kernel
theorem tested3515 : Done 3515 3516 := one at3515
theorem at3516p0 : part 3516 0 = true := by decide +kernel
theorem at3516p1 : part 3516 1 = true := by decide +kernel
theorem at3516p2 : part 3516 2 = true := by decide +kernel
theorem at3516p3 : part 3516 3 = true := by decide +kernel
theorem tested3516 : Done 3516 3517 := one (join at3516p0 at3516p1 at3516p2 at3516p3)
theorem at3517 : batch kept 3517 3 = true := by decide +kernel
theorem tested3517 : Done 3517 3520 := lane at3517
theorem at3520p0 : part 3520 0 = true := by decide +kernel
theorem at3520p1 : part 3520 1 = true := by decide +kernel
theorem at3520p2 : part 3520 2 = true := by decide +kernel
theorem at3520p3 : part 3520 3 = true := by decide +kernel
theorem tested3520 : Done 3520 3521 := one (join at3520p0 at3520p1 at3520p2 at3520p3)
theorem at3521 : job kept 3521 = true := by decide +kernel
theorem tested3521 : Done 3521 3522 := one at3521
theorem at3522 : job kept 3522 = true := by decide +kernel
theorem tested3522 : Done 3522 3523 := one at3522
theorem at3523 : job kept 3523 = true := by decide +kernel
theorem tested3523 : Done 3523 3524 := one at3523
theorem at3524 : batch kept 3524 2 = true := by decide +kernel
theorem tested3524 : Done 3524 3526 := lane at3524
theorem at3526 : job kept 3526 = true := by decide +kernel
theorem tested3526 : Done 3526 3527 := one at3526

theorem page3239 : Done 3239 3527 :=
  (pair (pair (pair (pair (pair (pair (pair tested3239 (pair tested3240 tested3241)) (pair (pair tested3242 tested3244) (pair tested3245 tested3246))) (pair (pair tested3247 (pair tested3249 tested3250)) (pair (pair tested3251 tested3253) (pair tested3255 tested3256)))) (pair (pair (pair tested3257 (pair tested3259 tested3261)) (pair (pair tested3262 tested3264) (pair tested3265 tested3266))) (pair (pair tested3268 (pair tested3269 tested3271)) (pair (pair tested3272 tested3273) (pair tested3274 tested3275))))) (pair (pair (pair (pair tested3276 (pair tested3277 tested3279)) (pair (pair tested3280 tested3281) (pair tested3282 tested3283))) (pair (pair tested3284 (pair tested3285 tested3286)) (pair (pair tested3287 tested3289) (pair tested3290 tested3292)))) (pair (pair (pair tested3293 (pair tested3295 tested3296)) (pair (pair tested3297 tested3298) (pair tested3299 tested3300))) (pair (pair tested3301 (pair tested3303 tested3304)) (pair (pair tested3305 tested3306) (pair tested3307 tested3309)))))) (pair (pair (pair (pair (pair tested3310 (pair tested3311 tested3312)) (pair (pair tested3313 tested3314) (pair tested3316 tested3317))) (pair (pair tested3319 (pair tested3320 tested3321)) (pair (pair tested3322 tested3324) (pair tested3325 tested3327)))) (pair (pair (pair tested3328 (pair tested3329 tested3330)) (pair (pair tested3331 tested3332) (pair tested3334 tested3335))) (pair (pair tested3336 (pair tested3337 tested3338)) (pair (pair tested3340 tested3341) (pair tested3344 tested3345))))) (pair (pair (pair (pair tested3346 (pair tested3347 tested3348)) (pair (pair tested3349 tested3351) (pair tested3352 tested3353))) (pair (pair tested3354 (pair tested3355 tested3356)) (pair (pair tested3358 tested3360) (pair tested3361 tested3362)))) (pair (pair (pair tested3364 (pair tested3365 tested3366)) (pair (pair tested3367 tested3369) (pair tested3370 tested3371))) (pair (pair tested3373 (pair tested3375 tested3376)) (pair (pair tested3377 tested3379) (pair tested3380 tested3381))))))) (pair (pair (pair (pair (pair (pair tested3382 (pair tested3383 tested3384)) (pair (pair tested3385 tested3386) (pair tested3388 tested3389))) (pair (pair tested3390 (pair tested3391 tested3393)) (pair (pair tested3394 tested3395) (pair tested3396 tested3397)))) (pair (pair (pair tested3399 (pair tested3400 tested3401)) (pair (pair tested3402 tested3404) (pair tested3406 tested3407))) (pair (pair tested3408 (pair tested3409 tested3410)) (pair (pair tested3412 tested3413) (pair tested3415 tested3416))))) (pair (pair (pair (pair tested3417 (pair tested3418 tested3419)) (pair (pair tested3421 tested3423) (pair tested3424 tested3425))) (pair (pair tested3426 (pair tested3427 tested3429)) (pair (pair tested3430 tested3431) (pair tested3432 tested3433)))) (pair (pair (pair tested3434 (pair tested3436 tested3437)) (pair (pair tested3439 tested3440) (pair tested3441 tested3442))) (pair (pair tested3444 (pair tested3445 tested3446)) (pair (pair tested3448 tested3449) (pair tested3450 tested3451)))))) (pair (pair (pair (pair (pair tested3452 (pair tested3454 tested3455)) (pair (pair tested3456 tested3457) (pair tested3458 tested3460))) (pair (pair tested3461 (pair tested3464 tested3465)) (pair (pair tested3466 tested3467) (pair tested3469 tested3471)))) (pair (pair (pair tested3472 (pair tested3473 tested3474)) (pair (pair tested3475 tested3477) (pair tested3478 tested3479))) (pair (pair tested3480 (pair tested3481 tested3482)) (pair (pair tested3484 tested3485) (pair tested3487 tested3489))))) (pair (pair (pair (pair tested3490 (pair tested3491 tested3492)) (pair (pair tested3493 tested3495) (pair tested3496 tested3497))) (pair (pair tested3499 (pair tested3500 tested3502)) (pair (pair tested3503 tested3504) (pair tested3505 tested3506)))) (pair (pair (pair tested3508 (pair tested3509 tested3511)) (pair (pair tested3513 tested3514) (pair tested3515 tested3516))) (pair (pair tested3517 (pair tested3520 tested3521)) (pair (pair tested3522 tested3523) (pair tested3524 tested3526))))))))

end A366724.Junco
#print axioms A366724.Junco.page3239
