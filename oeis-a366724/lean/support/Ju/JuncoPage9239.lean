import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at9239 : job kept 9239 = true := by decide +kernel
theorem tested9239 : Done 9239 9240 := one at9239
theorem at9240 : job kept 9240 = true := by decide +kernel
theorem tested9240 : Done 9240 9241 := one at9240
theorem at9241p0 : part 9241 0 = true := by decide +kernel
theorem at9241p1 : part 9241 1 = true := by decide +kernel
theorem at9241p2 : part 9241 2 = true := by decide +kernel
theorem at9241p3 : part 9241 3 = true := by decide +kernel
theorem tested9241 : Done 9241 9242 := one (join at9241p0 at9241p1 at9241p2 at9241p3)
theorem at9242 : batch kept 9242 2 = true := by decide +kernel
theorem tested9242 : Done 9242 9244 := lane at9242
theorem at9244p0 : part 9244 0 = true := by decide +kernel
theorem at9244p1 : part 9244 1 = true := by decide +kernel
theorem at9244p2 : part 9244 2 = true := by decide +kernel
theorem at9244p3 : part 9244 3 = true := by decide +kernel
theorem tested9244 : Done 9244 9245 := one (join at9244p0 at9244p1 at9244p2 at9244p3)
theorem at9245 : job kept 9245 = true := by decide +kernel
theorem tested9245 : Done 9245 9246 := one at9245
theorem at9246 : job kept 9246 = true := by decide +kernel
theorem tested9246 : Done 9246 9247 := one at9246
theorem at9247 : job kept 9247 = true := by decide +kernel
theorem tested9247 : Done 9247 9248 := one at9247
theorem at9248 : job kept 9248 = true := by decide +kernel
theorem tested9248 : Done 9248 9249 := one at9248
theorem at9249p0 : part 9249 0 = true := by decide +kernel
theorem at9249p1 : part 9249 1 = true := by decide +kernel
theorem at9249p2 : part 9249 2 = true := by decide +kernel
theorem at9249p3 : part 9249 3 = true := by decide +kernel
theorem tested9249 : Done 9249 9250 := one (join at9249p0 at9249p1 at9249p2 at9249p3)
theorem at9250 : job kept 9250 = true := by decide +kernel
theorem tested9250 : Done 9250 9251 := one at9250
theorem at9251 : job kept 9251 = true := by decide +kernel
theorem tested9251 : Done 9251 9252 := one at9251
theorem at9252 : job kept 9252 = true := by decide +kernel
theorem tested9252 : Done 9252 9253 := one at9252
theorem at9253 : job kept 9253 = true := by decide +kernel
theorem tested9253 : Done 9253 9254 := one at9253
theorem at9254 : job kept 9254 = true := by decide +kernel
theorem tested9254 : Done 9254 9255 := one at9254
theorem at9255 : job kept 9255 = true := by decide +kernel
theorem tested9255 : Done 9255 9256 := one at9255
theorem at9256p0 : part 9256 0 = true := by decide +kernel
theorem at9256p1 : part 9256 1 = true := by decide +kernel
theorem at9256p2 : part 9256 2 = true := by decide +kernel
theorem at9256p3 : part 9256 3 = true := by decide +kernel
theorem tested9256 : Done 9256 9257 := one (join at9256p0 at9256p1 at9256p2 at9256p3)
theorem at9257 : job kept 9257 = true := by decide +kernel
theorem tested9257 : Done 9257 9258 := one at9257
theorem at9258 : job kept 9258 = true := by decide +kernel
theorem tested9258 : Done 9258 9259 := one at9258
theorem at9259 : job kept 9259 = true := by decide +kernel
theorem tested9259 : Done 9259 9260 := one at9259
theorem at9260 : job kept 9260 = true := by decide +kernel
theorem tested9260 : Done 9260 9261 := one at9260
theorem at9261 : job kept 9261 = true := by decide +kernel
theorem tested9261 : Done 9261 9262 := one at9261
theorem at9262 : job kept 9262 = true := by decide +kernel
theorem tested9262 : Done 9262 9263 := one at9262
theorem at9263 : job kept 9263 = true := by decide +kernel
theorem tested9263 : Done 9263 9264 := one at9263
theorem at9264 : job kept 9264 = true := by decide +kernel
theorem tested9264 : Done 9264 9265 := one at9264
theorem at9265p0 : part 9265 0 = true := by decide +kernel
theorem at9265p1 : part 9265 1 = true := by decide +kernel
theorem at9265p2 : part 9265 2 = true := by decide +kernel
theorem at9265p3 : part 9265 3 = true := by decide +kernel
theorem tested9265 : Done 9265 9266 := one (join at9265p0 at9265p1 at9265p2 at9265p3)
theorem at9266 : job kept 9266 = true := by decide +kernel
theorem tested9266 : Done 9266 9267 := one at9266
theorem at9267 : job kept 9267 = true := by decide +kernel
theorem tested9267 : Done 9267 9268 := one at9267
theorem at9268p0 : part 9268 0 = true := by decide +kernel
theorem at9268p1 : part 9268 1 = true := by decide +kernel
theorem at9268p2 : part 9268 2 = true := by decide +kernel
theorem at9268p3 : part 9268 3 = true := by decide +kernel
theorem tested9268 : Done 9268 9269 := one (join at9268p0 at9268p1 at9268p2 at9268p3)
theorem at9269 : job kept 9269 = true := by decide +kernel
theorem tested9269 : Done 9269 9270 := one at9269
theorem at9270 : job kept 9270 = true := by decide +kernel
theorem tested9270 : Done 9270 9271 := one at9270
theorem at9271 : job kept 9271 = true := by decide +kernel
theorem tested9271 : Done 9271 9272 := one at9271
theorem at9272 : job kept 9272 = true := by decide +kernel
theorem tested9272 : Done 9272 9273 := one at9272
theorem at9273 : job kept 9273 = true := by decide +kernel
theorem tested9273 : Done 9273 9274 := one at9273
theorem at9274p0 : part 9274 0 = true := by decide +kernel
theorem at9274p1 : part 9274 1 = true := by decide +kernel
theorem at9274p2 : part 9274 2 = true := by decide +kernel
theorem at9274p3 : part 9274 3 = true := by decide +kernel
theorem tested9274 : Done 9274 9275 := one (join at9274p0 at9274p1 at9274p2 at9274p3)
theorem at9275 : job kept 9275 = true := by decide +kernel
theorem tested9275 : Done 9275 9276 := one at9275
theorem at9276p0 : part 9276 0 = true := by decide +kernel
theorem at9276p1 : part 9276 1 = true := by decide +kernel
theorem at9276p2 : part 9276 2 = true := by decide +kernel
theorem at9276p3 : part 9276 3 = true := by decide +kernel
theorem tested9276 : Done 9276 9277 := one (join at9276p0 at9276p1 at9276p2 at9276p3)
theorem at9277 : job kept 9277 = true := by decide +kernel
theorem tested9277 : Done 9277 9278 := one at9277
theorem at9278 : batch kept 9278 2 = true := by decide +kernel
theorem tested9278 : Done 9278 9280 := lane at9278
theorem at9280p0 : part 9280 0 = true := by decide +kernel
theorem at9280p1 : part 9280 1 = true := by decide +kernel
theorem at9280p2 : part 9280 2 = true := by decide +kernel
theorem at9280p3 : part 9280 3 = true := by decide +kernel
theorem tested9280 : Done 9280 9281 := one (join at9280p0 at9280p1 at9280p2 at9280p3)
theorem at9281 : job kept 9281 = true := by decide +kernel
theorem tested9281 : Done 9281 9282 := one at9281
theorem at9282 : job kept 9282 = true := by decide +kernel
theorem tested9282 : Done 9282 9283 := one at9282
theorem at9283 : job kept 9283 = true := by decide +kernel
theorem tested9283 : Done 9283 9284 := one at9283
theorem at9284 : job kept 9284 = true := by decide +kernel
theorem tested9284 : Done 9284 9285 := one at9284
theorem at9285 : job kept 9285 = true := by decide +kernel
theorem tested9285 : Done 9285 9286 := one at9285
theorem at9286p0 : part 9286 0 = true := by decide +kernel
theorem at9286p1 : part 9286 1 = true := by decide +kernel
theorem at9286p2 : part 9286 2 = true := by decide +kernel
theorem at9286p3 : part 9286 3 = true := by decide +kernel
theorem tested9286 : Done 9286 9287 := one (join at9286p0 at9286p1 at9286p2 at9286p3)
theorem at9287 : job kept 9287 = true := by decide +kernel
theorem tested9287 : Done 9287 9288 := one at9287
theorem at9288 : job kept 9288 = true := by decide +kernel
theorem tested9288 : Done 9288 9289 := one at9288
theorem at9289p0 : part 9289 0 = true := by decide +kernel
theorem at9289p1 : part 9289 1 = true := by decide +kernel
theorem at9289p2 : part 9289 2 = true := by decide +kernel
theorem at9289p3 : part 9289 3 = true := by decide +kernel
theorem tested9289 : Done 9289 9290 := one (join at9289p0 at9289p1 at9289p2 at9289p3)
theorem at9290 : job kept 9290 = true := by decide +kernel
theorem tested9290 : Done 9290 9291 := one at9290
theorem at9291 : job kept 9291 = true := by decide +kernel
theorem tested9291 : Done 9291 9292 := one at9291
theorem at9292 : job kept 9292 = true := by decide +kernel
theorem tested9292 : Done 9292 9293 := one at9292
theorem at9293 : job kept 9293 = true := by decide +kernel
theorem tested9293 : Done 9293 9294 := one at9293
theorem at9294 : job kept 9294 = true := by decide +kernel
theorem tested9294 : Done 9294 9295 := one at9294
theorem at9295 : job kept 9295 = true := by decide +kernel
theorem tested9295 : Done 9295 9296 := one at9295
theorem at9296 : job kept 9296 = true := by decide +kernel
theorem tested9296 : Done 9296 9297 := one at9296
theorem at9297p0 : part 9297 0 = true := by decide +kernel
theorem at9297p1 : part 9297 1 = true := by decide +kernel
theorem at9297p2 : part 9297 2 = true := by decide +kernel
theorem at9297p3 : part 9297 3 = true := by decide +kernel
theorem tested9297 : Done 9297 9298 := one (join at9297p0 at9297p1 at9297p2 at9297p3)
theorem at9298 : job kept 9298 = true := by decide +kernel
theorem tested9298 : Done 9298 9299 := one at9298
theorem at9299 : job kept 9299 = true := by decide +kernel
theorem tested9299 : Done 9299 9300 := one at9299
theorem at9300 : job kept 9300 = true := by decide +kernel
theorem tested9300 : Done 9300 9301 := one at9300
theorem at9301 : job kept 9301 = true := by decide +kernel
theorem tested9301 : Done 9301 9302 := one at9301
theorem at9302 : batch kept 9302 2 = true := by decide +kernel
theorem tested9302 : Done 9302 9304 := lane at9302
theorem at9304p0 : part 9304 0 = true := by decide +kernel
theorem at9304p1 : part 9304 1 = true := by decide +kernel
theorem at9304p2 : part 9304 2 = true := by decide +kernel
theorem at9304p3 : part 9304 3 = true := by decide +kernel
theorem tested9304 : Done 9304 9305 := one (join at9304p0 at9304p1 at9304p2 at9304p3)
theorem at9305 : job kept 9305 = true := by decide +kernel
theorem tested9305 : Done 9305 9306 := one at9305
theorem at9306 : job kept 9306 = true := by decide +kernel
theorem tested9306 : Done 9306 9307 := one at9306
theorem at9307 : batch kept 9307 2 = true := by decide +kernel
theorem tested9307 : Done 9307 9309 := lane at9307
theorem at9309 : job kept 9309 = true := by decide +kernel
theorem tested9309 : Done 9309 9310 := one at9309
theorem at9310 : job kept 9310 = true := by decide +kernel
theorem tested9310 : Done 9310 9311 := one at9310
theorem at9311 : job kept 9311 = true := by decide +kernel
theorem tested9311 : Done 9311 9312 := one at9311
theorem at9312 : job kept 9312 = true := by decide +kernel
theorem tested9312 : Done 9312 9313 := one at9312
theorem at9313p0 : part 9313 0 = true := by decide +kernel
theorem at9313p1 : part 9313 1 = true := by decide +kernel
theorem at9313p2 : part 9313 2 = true := by decide +kernel
theorem at9313p3 : part 9313 3 = true := by decide +kernel
theorem tested9313 : Done 9313 9314 := one (join at9313p0 at9313p1 at9313p2 at9313p3)
theorem at9314 : batch kept 9314 2 = true := by decide +kernel
theorem tested9314 : Done 9314 9316 := lane at9314
theorem at9316p0 : part 9316 0 = true := by decide +kernel
theorem at9316p1 : part 9316 1 = true := by decide +kernel
theorem at9316p2 : part 9316 2 = true := by decide +kernel
theorem at9316p3 : part 9316 3 = true := by decide +kernel
theorem tested9316 : Done 9316 9317 := one (join at9316p0 at9316p1 at9316p2 at9316p3)
theorem at9317 : job kept 9317 = true := by decide +kernel
theorem tested9317 : Done 9317 9318 := one at9317
theorem at9318 : job kept 9318 = true := by decide +kernel
theorem tested9318 : Done 9318 9319 := one at9318
theorem at9319 : job kept 9319 = true := by decide +kernel
theorem tested9319 : Done 9319 9320 := one at9319
theorem at9320 : job kept 9320 = true := by decide +kernel
theorem tested9320 : Done 9320 9321 := one at9320
theorem at9321p0 : part 9321 0 = true := by decide +kernel
theorem at9321p1 : part 9321 1 = true := by decide +kernel
theorem at9321p2 : part 9321 2 = true := by decide +kernel
theorem at9321p3 : part 9321 3 = true := by decide +kernel
theorem tested9321 : Done 9321 9322 := one (join at9321p0 at9321p1 at9321p2 at9321p3)
theorem at9322 : job kept 9322 = true := by decide +kernel
theorem tested9322 : Done 9322 9323 := one at9322
theorem at9323 : job kept 9323 = true := by decide +kernel
theorem tested9323 : Done 9323 9324 := one at9323
theorem at9324 : job kept 9324 = true := by decide +kernel
theorem tested9324 : Done 9324 9325 := one at9324
theorem at9325 : job kept 9325 = true := by decide +kernel
theorem tested9325 : Done 9325 9326 := one at9325
theorem at9326 : batch kept 9326 2 = true := by decide +kernel
theorem tested9326 : Done 9326 9328 := lane at9326
theorem at9328 : job kept 9328 = true := by decide +kernel
theorem tested9328 : Done 9328 9329 := one at9328
theorem at9329 : job kept 9329 = true := by decide +kernel
theorem tested9329 : Done 9329 9330 := one at9329
theorem at9330 : job kept 9330 = true := by decide +kernel
theorem tested9330 : Done 9330 9331 := one at9330
theorem at9331 : job kept 9331 = true := by decide +kernel
theorem tested9331 : Done 9331 9332 := one at9331
theorem at9332 : job kept 9332 = true := by decide +kernel
theorem tested9332 : Done 9332 9333 := one at9332
theorem at9333 : job kept 9333 = true := by decide +kernel
theorem tested9333 : Done 9333 9334 := one at9333
theorem at9334p0 : part 9334 0 = true := by decide +kernel
theorem at9334p1 : part 9334 1 = true := by decide +kernel
theorem at9334p2 : part 9334 2 = true := by decide +kernel
theorem at9334p3 : part 9334 3 = true := by decide +kernel
theorem tested9334 : Done 9334 9335 := one (join at9334p0 at9334p1 at9334p2 at9334p3)
theorem at9335 : job kept 9335 = true := by decide +kernel
theorem tested9335 : Done 9335 9336 := one at9335
theorem at9336 : job kept 9336 = true := by decide +kernel
theorem tested9336 : Done 9336 9337 := one at9336
theorem at9337p0 : part 9337 0 = true := by decide +kernel
theorem at9337p1 : part 9337 1 = true := by decide +kernel
theorem at9337p2 : part 9337 2 = true := by decide +kernel
theorem at9337p3 : part 9337 3 = true := by decide +kernel
theorem tested9337 : Done 9337 9338 := one (join at9337p0 at9337p1 at9337p2 at9337p3)
theorem at9338 : job kept 9338 = true := by decide +kernel
theorem tested9338 : Done 9338 9339 := one at9338
theorem at9339 : job kept 9339 = true := by decide +kernel
theorem tested9339 : Done 9339 9340 := one at9339
theorem at9340p0 : part 9340 0 = true := by decide +kernel
theorem at9340p1 : part 9340 1 = true := by decide +kernel
theorem at9340p2 : part 9340 2 = true := by decide +kernel
theorem at9340p3 : part 9340 3 = true := by decide +kernel
theorem tested9340 : Done 9340 9341 := one (join at9340p0 at9340p1 at9340p2 at9340p3)
theorem at9341 : batch kept 9341 2 = true := by decide +kernel
theorem tested9341 : Done 9341 9343 := lane at9341
theorem at9343 : job kept 9343 = true := by decide +kernel
theorem tested9343 : Done 9343 9344 := one at9343
theorem at9344 : job kept 9344 = true := by decide +kernel
theorem tested9344 : Done 9344 9345 := one at9344
theorem at9345 : job kept 9345 = true := by decide +kernel
theorem tested9345 : Done 9345 9346 := one at9345
theorem at9346p0 : part 9346 0 = true := by decide +kernel
theorem at9346p1 : part 9346 1 = true := by decide +kernel
theorem at9346p2 : part 9346 2 = true := by decide +kernel
theorem at9346p3 : part 9346 3 = true := by decide +kernel
theorem tested9346 : Done 9346 9347 := one (join at9346p0 at9346p1 at9346p2 at9346p3)
theorem at9347 : job kept 9347 = true := by decide +kernel
theorem tested9347 : Done 9347 9348 := one at9347
theorem at9348 : job kept 9348 = true := by decide +kernel
theorem tested9348 : Done 9348 9349 := one at9348
theorem at9349 : job kept 9349 = true := by decide +kernel
theorem tested9349 : Done 9349 9350 := one at9349
theorem at9350 : job kept 9350 = true := by decide +kernel
theorem tested9350 : Done 9350 9351 := one at9350
theorem at9351 : job kept 9351 = true := by decide +kernel
theorem tested9351 : Done 9351 9352 := one at9351
theorem at9352 : job kept 9352 = true := by decide +kernel
theorem tested9352 : Done 9352 9353 := one at9352
theorem at9353 : job kept 9353 = true := by decide +kernel
theorem tested9353 : Done 9353 9354 := one at9353
theorem at9354 : job kept 9354 = true := by decide +kernel
theorem tested9354 : Done 9354 9355 := one at9354
theorem at9355 : job kept 9355 = true := by decide +kernel
theorem tested9355 : Done 9355 9356 := one at9355
theorem at9356 : batch kept 9356 2 = true := by decide +kernel
theorem tested9356 : Done 9356 9358 := lane at9356
theorem at9358 : job kept 9358 = true := by decide +kernel
theorem tested9358 : Done 9358 9359 := one at9358
theorem at9359 : job kept 9359 = true := by decide +kernel
theorem tested9359 : Done 9359 9360 := one at9359
theorem at9360p0 : part 9360 0 = true := by decide +kernel
theorem at9360p1 : part 9360 1 = true := by decide +kernel
theorem at9360p2 : part 9360 2 = true := by decide +kernel
theorem at9360p3 : part 9360 3 = true := by decide +kernel
theorem tested9360 : Done 9360 9361 := one (join at9360p0 at9360p1 at9360p2 at9360p3)
theorem at9361p0 : part 9361 0 = true := by decide +kernel
theorem at9361p1 : part 9361 1 = true := by decide +kernel
theorem at9361p2 : part 9361 2 = true := by decide +kernel
theorem at9361p3 : part 9361 3 = true := by decide +kernel
theorem tested9361 : Done 9361 9362 := one (join at9361p0 at9361p1 at9361p2 at9361p3)
theorem at9362 : batch kept 9362 2 = true := by decide +kernel
theorem tested9362 : Done 9362 9364 := lane at9362
theorem at9364p0 : part 9364 0 = true := by decide +kernel
theorem at9364p1 : part 9364 1 = true := by decide +kernel
theorem at9364p2 : part 9364 2 = true := by decide +kernel
theorem at9364p3 : part 9364 3 = true := by decide +kernel
theorem tested9364 : Done 9364 9365 := one (join at9364p0 at9364p1 at9364p2 at9364p3)
theorem at9365 : job kept 9365 = true := by decide +kernel
theorem tested9365 : Done 9365 9366 := one at9365
theorem at9366 : job kept 9366 = true := by decide +kernel
theorem tested9366 : Done 9366 9367 := one at9366
theorem at9367 : job kept 9367 = true := by decide +kernel
theorem tested9367 : Done 9367 9368 := one at9367
theorem at9368 : job kept 9368 = true := by decide +kernel
theorem tested9368 : Done 9368 9369 := one at9368
theorem at9369p0 : part 9369 0 = true := by decide +kernel
theorem at9369p1 : part 9369 1 = true := by decide +kernel
theorem at9369p2 : part 9369 2 = true := by decide +kernel
theorem at9369p3 : part 9369 3 = true := by decide +kernel
theorem tested9369 : Done 9369 9370 := one (join at9369p0 at9369p1 at9369p2 at9369p3)
theorem at9370 : job kept 9370 = true := by decide +kernel
theorem tested9370 : Done 9370 9371 := one at9370
theorem at9371 : job kept 9371 = true := by decide +kernel
theorem tested9371 : Done 9371 9372 := one at9371
theorem at9372 : job kept 9372 = true := by decide +kernel
theorem tested9372 : Done 9372 9373 := one at9372
theorem at9373 : job kept 9373 = true := by decide +kernel
theorem tested9373 : Done 9373 9374 := one at9373
theorem at9374 : job kept 9374 = true := by decide +kernel
theorem tested9374 : Done 9374 9375 := one at9374
theorem at9375 : job kept 9375 = true := by decide +kernel
theorem tested9375 : Done 9375 9376 := one at9375
theorem at9376p0 : part 9376 0 = true := by decide +kernel
theorem at9376p1 : part 9376 1 = true := by decide +kernel
theorem at9376p2 : part 9376 2 = true := by decide +kernel
theorem at9376p3 : part 9376 3 = true := by decide +kernel
theorem tested9376 : Done 9376 9377 := one (join at9376p0 at9376p1 at9376p2 at9376p3)
theorem at9377 : job kept 9377 = true := by decide +kernel
theorem tested9377 : Done 9377 9378 := one at9377
theorem at9378 : job kept 9378 = true := by decide +kernel
theorem tested9378 : Done 9378 9379 := one at9378
theorem at9379 : job kept 9379 = true := by decide +kernel
theorem tested9379 : Done 9379 9380 := one at9379
theorem at9380 : job kept 9380 = true := by decide +kernel
theorem tested9380 : Done 9380 9381 := one at9380
theorem at9381 : job kept 9381 = true := by decide +kernel
theorem tested9381 : Done 9381 9382 := one at9381
theorem at9382 : job kept 9382 = true := by decide +kernel
theorem tested9382 : Done 9382 9383 := one at9382
theorem at9383 : job kept 9383 = true := by decide +kernel
theorem tested9383 : Done 9383 9384 := one at9383
theorem at9384p0 : part 9384 0 = true := by decide +kernel
theorem at9384p1 : part 9384 1 = true := by decide +kernel
theorem at9384p2 : part 9384 2 = true := by decide +kernel
theorem at9384p3 : part 9384 3 = true := by decide +kernel
theorem tested9384 : Done 9384 9385 := one (join at9384p0 at9384p1 at9384p2 at9384p3)
theorem at9385p0 : part 9385 0 = true := by decide +kernel
theorem at9385p1 : part 9385 1 = true := by decide +kernel
theorem at9385p2 : part 9385 2 = true := by decide +kernel
theorem at9385p3 : part 9385 3 = true := by decide +kernel
theorem tested9385 : Done 9385 9386 := one (join at9385p0 at9385p1 at9385p2 at9385p3)
theorem at9386 : batch kept 9386 2 = true := by decide +kernel
theorem tested9386 : Done 9386 9388 := lane at9386
theorem at9388p0 : part 9388 0 = true := by decide +kernel
theorem at9388p1 : part 9388 1 = true := by decide +kernel
theorem at9388p2 : part 9388 2 = true := by decide +kernel
theorem at9388p3 : part 9388 3 = true := by decide +kernel
theorem tested9388 : Done 9388 9389 := one (join at9388p0 at9388p1 at9388p2 at9388p3)
theorem at9389 : job kept 9389 = true := by decide +kernel
theorem tested9389 : Done 9389 9390 := one at9389
theorem at9390 : job kept 9390 = true := by decide +kernel
theorem tested9390 : Done 9390 9391 := one at9390
theorem at9391 : job kept 9391 = true := by decide +kernel
theorem tested9391 : Done 9391 9392 := one at9391
theorem at9392 : job kept 9392 = true := by decide +kernel
theorem tested9392 : Done 9392 9393 := one at9392
theorem at9393p0 : part 9393 0 = true := by decide +kernel
theorem at9393p1 : part 9393 1 = true := by decide +kernel
theorem at9393p2 : part 9393 2 = true := by decide +kernel
theorem at9393p3 : part 9393 3 = true := by decide +kernel
theorem tested9393 : Done 9393 9394 := one (join at9393p0 at9393p1 at9393p2 at9393p3)
theorem at9394p0 : part 9394 0 = true := by decide +kernel
theorem at9394p1 : part 9394 1 = true := by decide +kernel
theorem at9394p2 : part 9394 2 = true := by decide +kernel
theorem at9394p3 : part 9394 3 = true := by decide +kernel
theorem tested9394 : Done 9394 9395 := one (join at9394p0 at9394p1 at9394p2 at9394p3)
theorem at9395 : job kept 9395 = true := by decide +kernel
theorem tested9395 : Done 9395 9396 := one at9395
theorem at9396p0 : part 9396 0 = true := by decide +kernel
theorem at9396p1 : part 9396 1 = true := by decide +kernel
theorem at9396p2 : part 9396 2 = true := by decide +kernel
theorem at9396p3 : part 9396 3 = true := by decide +kernel
theorem tested9396 : Done 9396 9397 := one (join at9396p0 at9396p1 at9396p2 at9396p3)
theorem at9397 : batch kept 9397 2 = true := by decide +kernel
theorem tested9397 : Done 9397 9399 := lane at9397
theorem at9399 : job kept 9399 = true := by decide +kernel
theorem tested9399 : Done 9399 9400 := one at9399
theorem at9400p0 : part 9400 0 = true := by decide +kernel
theorem at9400p1 : part 9400 1 = true := by decide +kernel
theorem at9400p2 : part 9400 2 = true := by decide +kernel
theorem at9400p3 : part 9400 3 = true := by decide +kernel
theorem tested9400 : Done 9400 9401 := one (join at9400p0 at9400p1 at9400p2 at9400p3)
theorem at9401 : job kept 9401 = true := by decide +kernel
theorem tested9401 : Done 9401 9402 := one at9401
theorem at9402 : job kept 9402 = true := by decide +kernel
theorem tested9402 : Done 9402 9403 := one at9402
theorem at9403 : job kept 9403 = true := by decide +kernel
theorem tested9403 : Done 9403 9404 := one at9403
theorem at9404 : job kept 9404 = true := by decide +kernel
theorem tested9404 : Done 9404 9405 := one at9404
theorem at9405 : job kept 9405 = true := by decide +kernel
theorem tested9405 : Done 9405 9406 := one at9405
theorem at9406p0 : part 9406 0 = true := by decide +kernel
theorem at9406p1 : part 9406 1 = true := by decide +kernel
theorem at9406p2 : part 9406 2 = true := by decide +kernel
theorem at9406p3 : part 9406 3 = true := by decide +kernel
theorem tested9406 : Done 9406 9407 := one (join at9406p0 at9406p1 at9406p2 at9406p3)
theorem at9407 : job kept 9407 = true := by decide +kernel
theorem tested9407 : Done 9407 9408 := one at9407
theorem at9408 : job kept 9408 = true := by decide +kernel
theorem tested9408 : Done 9408 9409 := one at9408
theorem at9409p0 : part 9409 0 = true := by decide +kernel
theorem at9409p1 : part 9409 1 = true := by decide +kernel
theorem at9409p2 : part 9409 2 = true := by decide +kernel
theorem at9409p3 : part 9409 3 = true := by decide +kernel
theorem tested9409 : Done 9409 9410 := one (join at9409p0 at9409p1 at9409p2 at9409p3)

theorem page9239 : Done 9239 9410 :=
  (pair (pair (pair (pair (pair (pair (pair tested9239 tested9240) (pair tested9241 (pair tested9242 tested9244))) (pair (pair tested9245 tested9246) (pair tested9247 (pair tested9248 tested9249)))) (pair (pair (pair tested9250 tested9251) (pair tested9252 (pair tested9253 tested9254))) (pair (pair tested9255 tested9256) (pair tested9257 (pair tested9258 tested9259))))) (pair (pair (pair (pair tested9260 tested9261) (pair tested9262 (pair tested9263 tested9264))) (pair (pair tested9265 tested9266) (pair tested9267 (pair tested9268 tested9269)))) (pair (pair (pair tested9270 tested9271) (pair tested9272 (pair tested9273 tested9274))) (pair (pair tested9275 tested9276) (pair tested9277 (pair tested9278 tested9280)))))) (pair (pair (pair (pair (pair tested9281 tested9282) (pair tested9283 (pair tested9284 tested9285))) (pair (pair tested9286 tested9287) (pair tested9288 (pair tested9289 tested9290)))) (pair (pair (pair tested9291 tested9292) (pair tested9293 (pair tested9294 tested9295))) (pair (pair tested9296 tested9297) (pair tested9298 (pair tested9299 tested9300))))) (pair (pair (pair (pair tested9301 tested9302) (pair tested9304 (pair tested9305 tested9306))) (pair (pair tested9307 tested9309) (pair tested9310 (pair tested9311 tested9312)))) (pair (pair (pair tested9313 tested9314) (pair tested9316 (pair tested9317 tested9318))) (pair (pair tested9319 tested9320) (pair tested9321 (pair tested9322 tested9323))))))) (pair (pair (pair (pair (pair (pair tested9324 tested9325) (pair tested9326 (pair tested9328 tested9329))) (pair (pair tested9330 tested9331) (pair tested9332 (pair tested9333 tested9334)))) (pair (pair (pair tested9335 tested9336) (pair tested9337 (pair tested9338 tested9339))) (pair (pair tested9340 tested9341) (pair tested9343 (pair tested9344 tested9345))))) (pair (pair (pair (pair tested9346 tested9347) (pair tested9348 (pair tested9349 tested9350))) (pair (pair tested9351 tested9352) (pair tested9353 (pair tested9354 tested9355)))) (pair (pair (pair tested9356 tested9358) (pair tested9359 (pair tested9360 tested9361))) (pair (pair tested9362 tested9364) (pair tested9365 (pair tested9366 tested9367)))))) (pair (pair (pair (pair (pair tested9368 tested9369) (pair tested9370 (pair tested9371 tested9372))) (pair (pair tested9373 tested9374) (pair tested9375 (pair tested9376 tested9377)))) (pair (pair (pair tested9378 tested9379) (pair tested9380 (pair tested9381 tested9382))) (pair (pair tested9383 tested9384) (pair tested9385 (pair tested9386 tested9388))))) (pair (pair (pair (pair tested9389 tested9390) (pair tested9391 (pair tested9392 tested9393))) (pair (pair tested9394 tested9395) (pair tested9396 (pair tested9397 tested9399)))) (pair (pair (pair tested9400 tested9401) (pair tested9402 (pair tested9403 tested9404))) (pair (pair tested9405 tested9406) (pair tested9407 (pair tested9408 tested9409))))))))

end A366724.Junco
#print axioms A366724.Junco.page9239
