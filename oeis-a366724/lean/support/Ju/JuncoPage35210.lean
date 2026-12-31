import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at35210 : job kept 35210 = true := by decide +kernel
theorem tested35210 : Done 35210 35211 := one at35210
theorem at35211 : job kept 35211 = true := by decide +kernel
theorem tested35211 : Done 35211 35212 := one at35211
theorem at35212p0 : part 35212 0 = true := by decide +kernel
theorem at35212p1 : part 35212 1 = true := by decide +kernel
theorem at35212p2 : part 35212 2 = true := by decide +kernel
theorem at35212p3 : part 35212 3 = true := by decide +kernel
theorem tested35212 : Done 35212 35213 := one (join at35212p0 at35212p1 at35212p2 at35212p3)
theorem at35213 : job kept 35213 = true := by decide +kernel
theorem tested35213 : Done 35213 35214 := one at35213
theorem at35214 : job kept 35214 = true := by decide +kernel
theorem tested35214 : Done 35214 35215 := one at35214
theorem at35215 : job kept 35215 = true := by decide +kernel
theorem tested35215 : Done 35215 35216 := one at35215
theorem at35216 : job kept 35216 = true := by decide +kernel
theorem tested35216 : Done 35216 35217 := one at35216
theorem at35217 : job kept 35217 = true := by decide +kernel
theorem tested35217 : Done 35217 35218 := one at35217
theorem at35218 : job kept 35218 = true := by decide +kernel
theorem tested35218 : Done 35218 35219 := one at35218
theorem at35219 : job kept 35219 = true := by decide +kernel
theorem tested35219 : Done 35219 35220 := one at35219
theorem at35220 : job kept 35220 = true := by decide +kernel
theorem tested35220 : Done 35220 35221 := one at35220
theorem at35221 : job kept 35221 = true := by decide +kernel
theorem tested35221 : Done 35221 35222 := one at35221
theorem at35222 : batch kept 35222 2 = true := by decide +kernel
theorem tested35222 : Done 35222 35224 := lane at35222
theorem at35224p0 : part 35224 0 = true := by decide +kernel
theorem at35224p1 : part 35224 1 = true := by decide +kernel
theorem at35224p2 : part 35224 2 = true := by decide +kernel
theorem at35224p3 : part 35224 3 = true := by decide +kernel
theorem tested35224 : Done 35224 35225 := one (join at35224p0 at35224p1 at35224p2 at35224p3)
theorem at35225 : job kept 35225 = true := by decide +kernel
theorem tested35225 : Done 35225 35226 := one at35225
theorem at35226 : job kept 35226 = true := by decide +kernel
theorem tested35226 : Done 35226 35227 := one at35226
theorem at35227 : batch kept 35227 2 = true := by decide +kernel
theorem tested35227 : Done 35227 35229 := lane at35227
theorem at35229 : job kept 35229 = true := by decide +kernel
theorem tested35229 : Done 35229 35230 := one at35229
theorem at35230p0 : part 35230 0 = true := by decide +kernel
theorem at35230p1 : part 35230 1 = true := by decide +kernel
theorem at35230p2 : part 35230 2 = true := by decide +kernel
theorem at35230p3 : part 35230 3 = true := by decide +kernel
theorem tested35230 : Done 35230 35231 := one (join at35230p0 at35230p1 at35230p2 at35230p3)
theorem at35231 : job kept 35231 = true := by decide +kernel
theorem tested35231 : Done 35231 35232 := one at35231
theorem at35232 : job kept 35232 = true := by decide +kernel
theorem tested35232 : Done 35232 35233 := one at35232
theorem at35233p0 : part 35233 0 = true := by decide +kernel
theorem at35233p1 : part 35233 1 = true := by decide +kernel
theorem at35233p2 : part 35233 2 = true := by decide +kernel
theorem at35233p3 : part 35233 3 = true := by decide +kernel
theorem tested35233 : Done 35233 35234 := one (join at35233p0 at35233p1 at35233p2 at35233p3)
theorem at35234 : batch kept 35234 2 = true := by decide +kernel
theorem tested35234 : Done 35234 35236 := lane at35234
theorem at35236p0 : part 35236 0 = true := by decide +kernel
theorem at35236p1 : part 35236 1 = true := by decide +kernel
theorem at35236p2 : part 35236 2 = true := by decide +kernel
theorem at35236p3 : part 35236 3 = true := by decide +kernel
theorem tested35236 : Done 35236 35237 := one (join at35236p0 at35236p1 at35236p2 at35236p3)
theorem at35237 : batch kept 35237 2 = true := by decide +kernel
theorem tested35237 : Done 35237 35239 := lane at35237
theorem at35239 : job kept 35239 = true := by decide +kernel
theorem tested35239 : Done 35239 35240 := one at35239
theorem at35240 : job kept 35240 = true := by decide +kernel
theorem tested35240 : Done 35240 35241 := one at35240
theorem at35241p0 : part 35241 0 = true := by decide +kernel
theorem at35241p1 : part 35241 1 = true := by decide +kernel
theorem at35241p2 : part 35241 2 = true := by decide +kernel
theorem at35241p3 : part 35241 3 = true := by decide +kernel
theorem tested35241 : Done 35241 35242 := one (join at35241p0 at35241p1 at35241p2 at35241p3)
theorem at35242 : job kept 35242 = true := by decide +kernel
theorem tested35242 : Done 35242 35243 := one at35242
theorem at35243 : job kept 35243 = true := by decide +kernel
theorem tested35243 : Done 35243 35244 := one at35243
theorem at35244p0 : part 35244 0 = true := by decide +kernel
theorem at35244p1 : part 35244 1 = true := by decide +kernel
theorem at35244p2 : part 35244 2 = true := by decide +kernel
theorem at35244p3 : part 35244 3 = true := by decide +kernel
theorem tested35244 : Done 35244 35245 := one (join at35244p0 at35244p1 at35244p2 at35244p3)
theorem at35245 : job kept 35245 = true := by decide +kernel
theorem tested35245 : Done 35245 35246 := one at35245
theorem at35246 : job kept 35246 = true := by decide +kernel
theorem tested35246 : Done 35246 35247 := one at35246
theorem at35247 : job kept 35247 = true := by decide +kernel
theorem tested35247 : Done 35247 35248 := one at35247
theorem at35248 : job kept 35248 = true := by decide +kernel
theorem tested35248 : Done 35248 35249 := one at35248
theorem at35249 : job kept 35249 = true := by decide +kernel
theorem tested35249 : Done 35249 35250 := one at35249
theorem at35250 : job kept 35250 = true := by decide +kernel
theorem tested35250 : Done 35250 35251 := one at35250
theorem at35251 : job kept 35251 = true := by decide +kernel
theorem tested35251 : Done 35251 35252 := one at35251
theorem at35252 : batch kept 35252 2 = true := by decide +kernel
theorem tested35252 : Done 35252 35254 := lane at35252
theorem at35254p0 : part 35254 0 = true := by decide +kernel
theorem at35254p1 : part 35254 1 = true := by decide +kernel
theorem at35254p2 : part 35254 2 = true := by decide +kernel
theorem at35254p3 : part 35254 3 = true := by decide +kernel
theorem tested35254 : Done 35254 35255 := one (join at35254p0 at35254p1 at35254p2 at35254p3)
theorem at35255 : job kept 35255 = true := by decide +kernel
theorem tested35255 : Done 35255 35256 := one at35255
theorem at35256 : job kept 35256 = true := by decide +kernel
theorem tested35256 : Done 35256 35257 := one at35256
theorem at35257p0 : part 35257 0 = true := by decide +kernel
theorem at35257p1 : part 35257 1 = true := by decide +kernel
theorem at35257p2 : part 35257 2 = true := by decide +kernel
theorem at35257p3 : part 35257 3 = true := by decide +kernel
theorem tested35257 : Done 35257 35258 := one (join at35257p0 at35257p1 at35257p2 at35257p3)
theorem at35258 : job kept 35258 = true := by decide +kernel
theorem tested35258 : Done 35258 35259 := one at35258
theorem at35259 : job kept 35259 = true := by decide +kernel
theorem tested35259 : Done 35259 35260 := one at35259
theorem at35260p0 : part 35260 0 = true := by decide +kernel
theorem at35260p1 : part 35260 1 = true := by decide +kernel
theorem at35260p2 : part 35260 2 = true := by decide +kernel
theorem at35260p3 : part 35260 3 = true := by decide +kernel
theorem tested35260 : Done 35260 35261 := one (join at35260p0 at35260p1 at35260p2 at35260p3)
theorem at35261 : batch kept 35261 2 = true := by decide +kernel
theorem tested35261 : Done 35261 35263 := lane at35261
theorem at35263 : job kept 35263 = true := by decide +kernel
theorem tested35263 : Done 35263 35264 := one at35263
theorem at35264 : job kept 35264 = true := by decide +kernel
theorem tested35264 : Done 35264 35265 := one at35264
theorem at35265p0 : part 35265 0 = true := by decide +kernel
theorem at35265p1 : part 35265 1 = true := by decide +kernel
theorem at35265p2 : part 35265 2 = true := by decide +kernel
theorem at35265p3 : part 35265 3 = true := by decide +kernel
theorem tested35265 : Done 35265 35266 := one (join at35265p0 at35265p1 at35265p2 at35265p3)
theorem at35266p0 : part 35266 0 = true := by decide +kernel
theorem at35266p1 : part 35266 1 = true := by decide +kernel
theorem at35266p2 : part 35266 2 = true := by decide +kernel
theorem at35266p3 : part 35266 3 = true := by decide +kernel
theorem tested35266 : Done 35266 35267 := one (join at35266p0 at35266p1 at35266p2 at35266p3)
theorem at35267 : job kept 35267 = true := by decide +kernel
theorem tested35267 : Done 35267 35268 := one at35267
theorem at35268p0 : part 35268 0 = true := by decide +kernel
theorem at35268p1 : part 35268 1 = true := by decide +kernel
theorem at35268p2 : part 35268 2 = true := by decide +kernel
theorem at35268p3 : part 35268 3 = true := by decide +kernel
theorem tested35268 : Done 35268 35269 := one (join at35268p0 at35268p1 at35268p2 at35268p3)
theorem at35269 : job kept 35269 = true := by decide +kernel
theorem tested35269 : Done 35269 35270 := one at35269
theorem at35270 : batch kept 35270 2 = true := by decide +kernel
theorem tested35270 : Done 35270 35272 := lane at35270
theorem at35272p0 : part 35272 0 = true := by decide +kernel
theorem at35272p1 : part 35272 1 = true := by decide +kernel
theorem at35272p2 : part 35272 2 = true := by decide +kernel
theorem at35272p3 : part 35272 3 = true := by decide +kernel
theorem tested35272 : Done 35272 35273 := one (join at35272p0 at35272p1 at35272p2 at35272p3)
theorem at35273 : job kept 35273 = true := by decide +kernel
theorem tested35273 : Done 35273 35274 := one at35273
theorem at35274 : job kept 35274 = true := by decide +kernel
theorem tested35274 : Done 35274 35275 := one at35274
theorem at35275 : job kept 35275 = true := by decide +kernel
theorem tested35275 : Done 35275 35276 := one at35275
theorem at35276 : batch kept 35276 2 = true := by decide +kernel
theorem tested35276 : Done 35276 35278 := lane at35276
theorem at35278 : job kept 35278 = true := by decide +kernel
theorem tested35278 : Done 35278 35279 := one at35278
theorem at35279 : job kept 35279 = true := by decide +kernel
theorem tested35279 : Done 35279 35280 := one at35279
theorem at35280 : job kept 35280 = true := by decide +kernel
theorem tested35280 : Done 35280 35281 := one at35280
theorem at35281p0 : part 35281 0 = true := by decide +kernel
theorem at35281p1 : part 35281 1 = true := by decide +kernel
theorem at35281p2 : part 35281 2 = true := by decide +kernel
theorem at35281p3 : part 35281 3 = true := by decide +kernel
theorem tested35281 : Done 35281 35282 := one (join at35281p0 at35281p1 at35281p2 at35281p3)
theorem at35282 : batch kept 35282 2 = true := by decide +kernel
theorem tested35282 : Done 35282 35284 := lane at35282
theorem at35284p0 : part 35284 0 = true := by decide +kernel
theorem at35284p1 : part 35284 1 = true := by decide +kernel
theorem at35284p2 : part 35284 2 = true := by decide +kernel
theorem at35284p3 : part 35284 3 = true := by decide +kernel
theorem tested35284 : Done 35284 35285 := one (join at35284p0 at35284p1 at35284p2 at35284p3)
theorem at35285 : job kept 35285 = true := by decide +kernel
theorem tested35285 : Done 35285 35286 := one at35285
theorem at35286p0 : part 35286 0 = true := by decide +kernel
theorem at35286p1 : part 35286 1 = true := by decide +kernel
theorem at35286p2 : part 35286 2 = true := by decide +kernel
theorem at35286p3 : part 35286 3 = true := by decide +kernel
theorem tested35286 : Done 35286 35287 := one (join at35286p0 at35286p1 at35286p2 at35286p3)
theorem at35287 : job kept 35287 = true := by decide +kernel
theorem tested35287 : Done 35287 35288 := one at35287
theorem at35288 : job kept 35288 = true := by decide +kernel
theorem tested35288 : Done 35288 35289 := one at35288
theorem at35289p0 : part 35289 0 = true := by decide +kernel
theorem at35289p1 : part 35289 1 = true := by decide +kernel
theorem at35289p2 : part 35289 2 = true := by decide +kernel
theorem at35289p3 : part 35289 3 = true := by decide +kernel
theorem tested35289 : Done 35289 35290 := one (join at35289p0 at35289p1 at35289p2 at35289p3)
theorem at35290 : job kept 35290 = true := by decide +kernel
theorem tested35290 : Done 35290 35291 := one at35290
theorem at35291 : job kept 35291 = true := by decide +kernel
theorem tested35291 : Done 35291 35292 := one at35291
theorem at35292 : job kept 35292 = true := by decide +kernel
theorem tested35292 : Done 35292 35293 := one at35292
theorem at35293 : job kept 35293 = true := by decide +kernel
theorem tested35293 : Done 35293 35294 := one at35293
theorem at35294 : job kept 35294 = true := by decide +kernel
theorem tested35294 : Done 35294 35295 := one at35294
theorem at35295 : job kept 35295 = true := by decide +kernel
theorem tested35295 : Done 35295 35296 := one at35295
theorem at35296p0 : part 35296 0 = true := by decide +kernel
theorem at35296p1 : part 35296 1 = true := by decide +kernel
theorem at35296p2 : part 35296 2 = true := by decide +kernel
theorem at35296p3 : part 35296 3 = true := by decide +kernel
theorem tested35296 : Done 35296 35297 := one (join at35296p0 at35296p1 at35296p2 at35296p3)
theorem at35297 : batch kept 35297 2 = true := by decide +kernel
theorem tested35297 : Done 35297 35299 := lane at35297
theorem at35299 : job kept 35299 = true := by decide +kernel
theorem tested35299 : Done 35299 35300 := one at35299
theorem at35300 : job kept 35300 = true := by decide +kernel
theorem tested35300 : Done 35300 35301 := one at35300
theorem at35301 : job kept 35301 = true := by decide +kernel
theorem tested35301 : Done 35301 35302 := one at35301
theorem at35302 : job kept 35302 = true := by decide +kernel
theorem tested35302 : Done 35302 35303 := one at35302
theorem at35303 : job kept 35303 = true := by decide +kernel
theorem tested35303 : Done 35303 35304 := one at35303
theorem at35304p0 : part 35304 0 = true := by decide +kernel
theorem at35304p1 : part 35304 1 = true := by decide +kernel
theorem at35304p2 : part 35304 2 = true := by decide +kernel
theorem at35304p3 : part 35304 3 = true := by decide +kernel
theorem tested35304 : Done 35304 35305 := one (join at35304p0 at35304p1 at35304p2 at35304p3)
theorem at35305p0 : part 35305 0 = true := by decide +kernel
theorem at35305p1 : part 35305 1 = true := by decide +kernel
theorem at35305p2 : part 35305 2 = true := by decide +kernel
theorem at35305p3 : part 35305 3 = true := by decide +kernel
theorem tested35305 : Done 35305 35306 := one (join at35305p0 at35305p1 at35305p2 at35305p3)
theorem at35306 : batch kept 35306 2 = true := by decide +kernel
theorem tested35306 : Done 35306 35308 := lane at35306
theorem at35308 : job kept 35308 = true := by decide +kernel
theorem tested35308 : Done 35308 35309 := one at35308
theorem at35309 : job kept 35309 = true := by decide +kernel
theorem tested35309 : Done 35309 35310 := one at35309
theorem at35310 : job kept 35310 = true := by decide +kernel
theorem tested35310 : Done 35310 35311 := one at35310
theorem at35311 : job kept 35311 = true := by decide +kernel
theorem tested35311 : Done 35311 35312 := one at35311
theorem at35312 : job kept 35312 = true := by decide +kernel
theorem tested35312 : Done 35312 35313 := one at35312
theorem at35313 : job kept 35313 = true := by decide +kernel
theorem tested35313 : Done 35313 35314 := one at35313
theorem at35314p0 : part 35314 0 = true := by decide +kernel
theorem at35314p1 : part 35314 1 = true := by decide +kernel
theorem at35314p2 : part 35314 2 = true := by decide +kernel
theorem at35314p3 : part 35314 3 = true := by decide +kernel
theorem tested35314 : Done 35314 35315 := one (join at35314p0 at35314p1 at35314p2 at35314p3)
theorem at35315 : job kept 35315 = true := by decide +kernel
theorem tested35315 : Done 35315 35316 := one at35315
theorem at35316p0 : part 35316 0 = true := by decide +kernel
theorem at35316p1 : part 35316 1 = true := by decide +kernel
theorem at35316p2 : part 35316 2 = true := by decide +kernel
theorem at35316p3 : part 35316 3 = true := by decide +kernel
theorem tested35316 : Done 35316 35317 := one (join at35316p0 at35316p1 at35316p2 at35316p3)
theorem at35317 : job kept 35317 = true := by decide +kernel
theorem tested35317 : Done 35317 35318 := one at35317
theorem at35318 : batch kept 35318 2 = true := by decide +kernel
theorem tested35318 : Done 35318 35320 := lane at35318
theorem at35320p0 : part 35320 0 = true := by decide +kernel
theorem at35320p1 : part 35320 1 = true := by decide +kernel
theorem at35320p2 : part 35320 2 = true := by decide +kernel
theorem at35320p3 : part 35320 3 = true := by decide +kernel
theorem tested35320 : Done 35320 35321 := one (join at35320p0 at35320p1 at35320p2 at35320p3)
theorem at35321 : job kept 35321 = true := by decide +kernel
theorem tested35321 : Done 35321 35322 := one at35321
theorem at35322 : job kept 35322 = true := by decide +kernel
theorem tested35322 : Done 35322 35323 := one at35322
theorem at35323 : job kept 35323 = true := by decide +kernel
theorem tested35323 : Done 35323 35324 := one at35323
theorem at35324 : job kept 35324 = true := by decide +kernel
theorem tested35324 : Done 35324 35325 := one at35324
theorem at35325 : job kept 35325 = true := by decide +kernel
theorem tested35325 : Done 35325 35326 := one at35325
theorem at35326p0 : part 35326 0 = true := by decide +kernel
theorem at35326p1 : part 35326 1 = true := by decide +kernel
theorem at35326p2 : part 35326 2 = true := by decide +kernel
theorem at35326p3 : part 35326 3 = true := by decide +kernel
theorem tested35326 : Done 35326 35327 := one (join at35326p0 at35326p1 at35326p2 at35326p3)
theorem at35327 : job kept 35327 = true := by decide +kernel
theorem tested35327 : Done 35327 35328 := one at35327
theorem at35328 : job kept 35328 = true := by decide +kernel
theorem tested35328 : Done 35328 35329 := one at35328
theorem at35329p0 : part 35329 0 = true := by decide +kernel
theorem at35329p1 : part 35329 1 = true := by decide +kernel
theorem at35329p2 : part 35329 2 = true := by decide +kernel
theorem at35329p3 : part 35329 3 = true := by decide +kernel
theorem tested35329 : Done 35329 35330 := one (join at35329p0 at35329p1 at35329p2 at35329p3)
theorem at35330 : job kept 35330 = true := by decide +kernel
theorem tested35330 : Done 35330 35331 := one at35330
theorem at35331 : job kept 35331 = true := by decide +kernel
theorem tested35331 : Done 35331 35332 := one at35331
theorem at35332 : job kept 35332 = true := by decide +kernel
theorem tested35332 : Done 35332 35333 := one at35332
theorem at35333 : job kept 35333 = true := by decide +kernel
theorem tested35333 : Done 35333 35334 := one at35333
theorem at35334 : job kept 35334 = true := by decide +kernel
theorem tested35334 : Done 35334 35335 := one at35334
theorem at35335 : job kept 35335 = true := by decide +kernel
theorem tested35335 : Done 35335 35336 := one at35335
theorem at35336 : job kept 35336 = true := by decide +kernel
theorem tested35336 : Done 35336 35337 := one at35336
theorem at35337 : job kept 35337 = true := by decide +kernel
theorem tested35337 : Done 35337 35338 := one at35337
theorem at35338 : job kept 35338 = true := by decide +kernel
theorem tested35338 : Done 35338 35339 := one at35338
theorem at35339 : job kept 35339 = true := by decide +kernel
theorem tested35339 : Done 35339 35340 := one at35339
theorem at35340 : job kept 35340 = true := by decide +kernel
theorem tested35340 : Done 35340 35341 := one at35340
theorem at35341 : job kept 35341 = true := by decide +kernel
theorem tested35341 : Done 35341 35342 := one at35341
theorem at35342 : batch kept 35342 2 = true := by decide +kernel
theorem tested35342 : Done 35342 35344 := lane at35342
theorem at35344p0 : part 35344 0 = true := by decide +kernel
theorem at35344p1 : part 35344 1 = true := by decide +kernel
theorem at35344p2 : part 35344 2 = true := by decide +kernel
theorem at35344p3 : part 35344 3 = true := by decide +kernel
theorem tested35344 : Done 35344 35345 := one (join at35344p0 at35344p1 at35344p2 at35344p3)
theorem at35345 : job kept 35345 = true := by decide +kernel
theorem tested35345 : Done 35345 35346 := one at35345
theorem at35346 : job kept 35346 = true := by decide +kernel
theorem tested35346 : Done 35346 35347 := one at35346
theorem at35347 : batch kept 35347 2 = true := by decide +kernel
theorem tested35347 : Done 35347 35349 := lane at35347
theorem at35349 : job kept 35349 = true := by decide +kernel
theorem tested35349 : Done 35349 35350 := one at35349
theorem at35350 : job kept 35350 = true := by decide +kernel
theorem tested35350 : Done 35350 35351 := one at35350
theorem at35351 : job kept 35351 = true := by decide +kernel
theorem tested35351 : Done 35351 35352 := one at35351
theorem at35352 : job kept 35352 = true := by decide +kernel
theorem tested35352 : Done 35352 35353 := one at35352
theorem at35353p0 : part 35353 0 = true := by decide +kernel
theorem at35353p1 : part 35353 1 = true := by decide +kernel
theorem at35353p2 : part 35353 2 = true := by decide +kernel
theorem at35353p3 : part 35353 3 = true := by decide +kernel
theorem tested35353 : Done 35353 35354 := one (join at35353p0 at35353p1 at35353p2 at35353p3)
theorem at35354 : batch kept 35354 2 = true := by decide +kernel
theorem tested35354 : Done 35354 35356 := lane at35354
theorem at35356p0 : part 35356 0 = true := by decide +kernel
theorem at35356p1 : part 35356 1 = true := by decide +kernel
theorem at35356p2 : part 35356 2 = true := by decide +kernel
theorem at35356p3 : part 35356 3 = true := by decide +kernel
theorem tested35356 : Done 35356 35357 := one (join at35356p0 at35356p1 at35356p2 at35356p3)
theorem at35357 : job kept 35357 = true := by decide +kernel
theorem tested35357 : Done 35357 35358 := one at35357
theorem at35358 : job kept 35358 = true := by decide +kernel
theorem tested35358 : Done 35358 35359 := one at35358
theorem at35359 : job kept 35359 = true := by decide +kernel
theorem tested35359 : Done 35359 35360 := one at35359
theorem at35360 : job kept 35360 = true := by decide +kernel
theorem tested35360 : Done 35360 35361 := one at35360
theorem at35361p0 : part 35361 0 = true := by decide +kernel
theorem at35361p1 : part 35361 1 = true := by decide +kernel
theorem at35361p2 : part 35361 2 = true := by decide +kernel
theorem at35361p3 : part 35361 3 = true := by decide +kernel
theorem tested35361 : Done 35361 35362 := one (join at35361p0 at35361p1 at35361p2 at35361p3)
theorem at35362 : job kept 35362 = true := by decide +kernel
theorem tested35362 : Done 35362 35363 := one at35362
theorem at35363 : job kept 35363 = true := by decide +kernel
theorem tested35363 : Done 35363 35364 := one at35363
theorem at35364 : job kept 35364 = true := by decide +kernel
theorem tested35364 : Done 35364 35365 := one at35364
theorem at35365 : job kept 35365 = true := by decide +kernel
theorem tested35365 : Done 35365 35366 := one at35365
theorem at35366 : batch kept 35366 2 = true := by decide +kernel
theorem tested35366 : Done 35366 35368 := lane at35366
theorem at35368 : job kept 35368 = true := by decide +kernel
theorem tested35368 : Done 35368 35369 := one at35368
theorem at35369 : job kept 35369 = true := by decide +kernel
theorem tested35369 : Done 35369 35370 := one at35369
theorem at35370 : job kept 35370 = true := by decide +kernel
theorem tested35370 : Done 35370 35371 := one at35370
theorem at35371 : job kept 35371 = true := by decide +kernel
theorem tested35371 : Done 35371 35372 := one at35371
theorem at35372 : batch kept 35372 2 = true := by decide +kernel
theorem tested35372 : Done 35372 35374 := lane at35372
theorem at35374p0 : part 35374 0 = true := by decide +kernel
theorem at35374p1 : part 35374 1 = true := by decide +kernel
theorem at35374p2 : part 35374 2 = true := by decide +kernel
theorem at35374p3 : part 35374 3 = true := by decide +kernel
theorem tested35374 : Done 35374 35375 := one (join at35374p0 at35374p1 at35374p2 at35374p3)
theorem at35375 : job kept 35375 = true := by decide +kernel
theorem tested35375 : Done 35375 35376 := one at35375
theorem at35376p0 : part 35376 0 = true := by decide +kernel
theorem at35376p1 : part 35376 1 = true := by decide +kernel
theorem at35376p2 : part 35376 2 = true := by decide +kernel
theorem at35376p3 : part 35376 3 = true := by decide +kernel
theorem tested35376 : Done 35376 35377 := one (join at35376p0 at35376p1 at35376p2 at35376p3)
theorem at35377p0 : part 35377 0 = true := by decide +kernel
theorem at35377p1 : part 35377 1 = true := by decide +kernel
theorem at35377p2 : part 35377 2 = true := by decide +kernel
theorem at35377p3 : part 35377 3 = true := by decide +kernel
theorem tested35377 : Done 35377 35378 := one (join at35377p0 at35377p1 at35377p2 at35377p3)
theorem at35378 : job kept 35378 = true := by decide +kernel
theorem tested35378 : Done 35378 35379 := one at35378
theorem at35379 : job kept 35379 = true := by decide +kernel
theorem tested35379 : Done 35379 35380 := one at35379
theorem at35380p0 : part 35380 0 = true := by decide +kernel
theorem at35380p1 : part 35380 1 = true := by decide +kernel
theorem at35380p2 : part 35380 2 = true := by decide +kernel
theorem at35380p3 : part 35380 3 = true := by decide +kernel
theorem tested35380 : Done 35380 35381 := one (join at35380p0 at35380p1 at35380p2 at35380p3)
theorem at35381 : batch kept 35381 2 = true := by decide +kernel
theorem tested35381 : Done 35381 35383 := lane at35381
theorem at35383 : job kept 35383 = true := by decide +kernel
theorem tested35383 : Done 35383 35384 := one at35383
theorem at35384 : job kept 35384 = true := by decide +kernel
theorem tested35384 : Done 35384 35385 := one at35384
theorem at35385p0 : part 35385 0 = true := by decide +kernel
theorem at35385p1 : part 35385 1 = true := by decide +kernel
theorem at35385p2 : part 35385 2 = true := by decide +kernel
theorem at35385p3 : part 35385 3 = true := by decide +kernel
theorem tested35385 : Done 35385 35386 := one (join at35385p0 at35385p1 at35385p2 at35385p3)
theorem at35386p0 : part 35386 0 = true := by decide +kernel
theorem at35386p1 : part 35386 1 = true := by decide +kernel
theorem at35386p2 : part 35386 2 = true := by decide +kernel
theorem at35386p3 : part 35386 3 = true := by decide +kernel
theorem tested35386 : Done 35386 35387 := one (join at35386p0 at35386p1 at35386p2 at35386p3)
theorem at35387 : batch kept 35387 2 = true := by decide +kernel
theorem tested35387 : Done 35387 35389 := lane at35387
theorem at35389 : job kept 35389 = true := by decide +kernel
theorem tested35389 : Done 35389 35390 := one at35389
theorem at35390 : job kept 35390 = true := by decide +kernel
theorem tested35390 : Done 35390 35391 := one at35390
theorem at35391 : job kept 35391 = true := by decide +kernel
theorem tested35391 : Done 35391 35392 := one at35391
theorem at35392 : job kept 35392 = true := by decide +kernel
theorem tested35392 : Done 35392 35393 := one at35392
theorem at35393 : job kept 35393 = true := by decide +kernel
theorem tested35393 : Done 35393 35394 := one at35393
theorem at35394p0 : part 35394 0 = true := by decide +kernel
theorem at35394p1 : part 35394 1 = true := by decide +kernel
theorem at35394p2 : part 35394 2 = true := by decide +kernel
theorem at35394p3 : part 35394 3 = true := by decide +kernel
theorem tested35394 : Done 35394 35395 := one (join at35394p0 at35394p1 at35394p2 at35394p3)
theorem at35395 : job kept 35395 = true := by decide +kernel
theorem tested35395 : Done 35395 35396 := one at35395
theorem at35396 : batch kept 35396 2 = true := by decide +kernel
theorem tested35396 : Done 35396 35398 := lane at35396
theorem at35398 : job kept 35398 = true := by decide +kernel
theorem tested35398 : Done 35398 35399 := one at35398
theorem at35399 : job kept 35399 = true := by decide +kernel
theorem tested35399 : Done 35399 35400 := one at35399
theorem at35400 : job kept 35400 = true := by decide +kernel
theorem tested35400 : Done 35400 35401 := one at35400
theorem at35401p0 : part 35401 0 = true := by decide +kernel
theorem at35401p1 : part 35401 1 = true := by decide +kernel
theorem at35401p2 : part 35401 2 = true := by decide +kernel
theorem at35401p3 : part 35401 3 = true := by decide +kernel
theorem tested35401 : Done 35401 35402 := one (join at35401p0 at35401p1 at35401p2 at35401p3)

theorem page35210 : Done 35210 35402 :=
  (pair (pair (pair (pair (pair (pair (pair tested35210 tested35211) (pair tested35212 (pair tested35213 tested35214))) (pair (pair tested35215 tested35216) (pair tested35217 (pair tested35218 tested35219)))) (pair (pair (pair tested35220 tested35221) (pair tested35222 (pair tested35224 tested35225))) (pair (pair tested35226 (pair tested35227 tested35229)) (pair tested35230 (pair tested35231 tested35232))))) (pair (pair (pair (pair tested35233 tested35234) (pair tested35236 (pair tested35237 tested35239))) (pair (pair tested35240 (pair tested35241 tested35242)) (pair tested35243 (pair tested35244 tested35245)))) (pair (pair (pair tested35246 tested35247) (pair tested35248 (pair tested35249 tested35250))) (pair (pair tested35251 (pair tested35252 tested35254)) (pair tested35255 (pair tested35256 tested35257)))))) (pair (pair (pair (pair (pair tested35258 tested35259) (pair tested35260 (pair tested35261 tested35263))) (pair (pair tested35264 tested35265) (pair tested35266 (pair tested35267 tested35268)))) (pair (pair (pair tested35269 tested35270) (pair tested35272 (pair tested35273 tested35274))) (pair (pair tested35275 (pair tested35276 tested35278)) (pair tested35279 (pair tested35280 tested35281))))) (pair (pair (pair (pair tested35282 tested35284) (pair tested35285 (pair tested35286 tested35287))) (pair (pair tested35288 (pair tested35289 tested35290)) (pair tested35291 (pair tested35292 tested35293)))) (pair (pair (pair tested35294 tested35295) (pair tested35296 (pair tested35297 tested35299))) (pair (pair tested35300 (pair tested35301 tested35302)) (pair tested35303 (pair tested35304 tested35305))))))) (pair (pair (pair (pair (pair (pair tested35306 tested35308) (pair tested35309 (pair tested35310 tested35311))) (pair (pair tested35312 tested35313) (pair tested35314 (pair tested35315 tested35316)))) (pair (pair (pair tested35317 tested35318) (pair tested35320 (pair tested35321 tested35322))) (pair (pair tested35323 (pair tested35324 tested35325)) (pair tested35326 (pair tested35327 tested35328))))) (pair (pair (pair (pair tested35329 tested35330) (pair tested35331 (pair tested35332 tested35333))) (pair (pair tested35334 (pair tested35335 tested35336)) (pair tested35337 (pair tested35338 tested35339)))) (pair (pair (pair tested35340 tested35341) (pair tested35342 (pair tested35344 tested35345))) (pair (pair tested35346 (pair tested35347 tested35349)) (pair tested35350 (pair tested35351 tested35352)))))) (pair (pair (pair (pair (pair tested35353 tested35354) (pair tested35356 (pair tested35357 tested35358))) (pair (pair tested35359 tested35360) (pair tested35361 (pair tested35362 tested35363)))) (pair (pair (pair tested35364 tested35365) (pair tested35366 (pair tested35368 tested35369))) (pair (pair tested35370 (pair tested35371 tested35372)) (pair tested35374 (pair tested35375 tested35376))))) (pair (pair (pair (pair tested35377 tested35378) (pair tested35379 (pair tested35380 tested35381))) (pair (pair tested35383 (pair tested35384 tested35385)) (pair tested35386 (pair tested35387 tested35389)))) (pair (pair (pair tested35390 tested35391) (pair tested35392 (pair tested35393 tested35394))) (pair (pair tested35395 (pair tested35396 tested35398)) (pair tested35399 (pair tested35400 tested35401))))))))

end A366724.Junco
#print axioms A366724.Junco.page35210
