import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at51127 : batch kept 51127 2 = true := by decide +kernel
theorem tested51127 : Done 51127 51129 := lane at51127
theorem at51129p0 : part 51129 0 = true := by decide +kernel
theorem at51129p1 : part 51129 1 = true := by decide +kernel
theorem at51129p2 : part 51129 2 = true := by decide +kernel
theorem at51129p3 : part 51129 3 = true := by decide +kernel
theorem tested51129 : Done 51129 51130 := one (join at51129p0 at51129p1 at51129p2 at51129p3)
theorem at51130p0 : part 51130 0 = true := by decide +kernel
theorem at51130p1 : part 51130 1 = true := by decide +kernel
theorem at51130p2 : part 51130 2 = true := by decide +kernel
theorem at51130p3 : part 51130 3 = true := by decide +kernel
theorem tested51130 : Done 51130 51131 := one (join at51130p0 at51130p1 at51130p2 at51130p3)
theorem at51131 : batch kept 51131 2 = true := by decide +kernel
theorem tested51131 : Done 51131 51133 := lane at51131
theorem at51133 : batch kept 51133 2 = true := by decide +kernel
theorem tested51133 : Done 51133 51135 := lane at51133
theorem at51135 : job kept 51135 = true := by decide +kernel
theorem tested51135 : Done 51135 51136 := one at51135
theorem at51136p0 : part 51136 0 = true := by decide +kernel
theorem at51136p1 : part 51136 1 = true := by decide +kernel
theorem at51136p2 : part 51136 2 = true := by decide +kernel
theorem at51136p3 : part 51136 3 = true := by decide +kernel
theorem tested51136 : Done 51136 51137 := one (join at51136p0 at51136p1 at51136p2 at51136p3)
theorem at51137 : job kept 51137 = true := by decide +kernel
theorem tested51137 : Done 51137 51138 := one at51137
theorem at51138 : job kept 51138 = true := by decide +kernel
theorem tested51138 : Done 51138 51139 := one at51138
theorem at51139 : job kept 51139 = true := by decide +kernel
theorem tested51139 : Done 51139 51140 := one at51139
theorem at51140 : job kept 51140 = true := by decide +kernel
theorem tested51140 : Done 51140 51141 := one at51140
theorem at51141 : job kept 51141 = true := by decide +kernel
theorem tested51141 : Done 51141 51142 := one at51141
theorem at51142 : job kept 51142 = true := by decide +kernel
theorem tested51142 : Done 51142 51143 := one at51142
theorem at51143 : job kept 51143 = true := by decide +kernel
theorem tested51143 : Done 51143 51144 := one at51143
theorem at51144p0 : part 51144 0 = true := by decide +kernel
theorem at51144p1 : part 51144 1 = true := by decide +kernel
theorem at51144p2 : part 51144 2 = true := by decide +kernel
theorem at51144p3 : part 51144 3 = true := by decide +kernel
theorem tested51144 : Done 51144 51145 := one (join at51144p0 at51144p1 at51144p2 at51144p3)
theorem at51145p0 : part 51145 0 = true := by decide +kernel
theorem at51145p1 : part 51145 1 = true := by decide +kernel
theorem at51145p2 : part 51145 2 = true := by decide +kernel
theorem at51145p3 : part 51145 3 = true := by decide +kernel
theorem tested51145 : Done 51145 51146 := one (join at51145p0 at51145p1 at51145p2 at51145p3)
theorem at51146 : batch kept 51146 2 = true := by decide +kernel
theorem tested51146 : Done 51146 51148 := lane at51146
theorem at51148p0 : part 51148 0 = true := by decide +kernel
theorem at51148p1 : part 51148 1 = true := by decide +kernel
theorem at51148p2 : part 51148 2 = true := by decide +kernel
theorem at51148p3 : part 51148 3 = true := by decide +kernel
theorem tested51148 : Done 51148 51149 := one (join at51148p0 at51148p1 at51148p2 at51148p3)
theorem at51149 : job kept 51149 = true := by decide +kernel
theorem tested51149 : Done 51149 51150 := one at51149
theorem at51150 : job kept 51150 = true := by decide +kernel
theorem tested51150 : Done 51150 51151 := one at51150
theorem at51151 : job kept 51151 = true := by decide +kernel
theorem tested51151 : Done 51151 51152 := one at51151
theorem at51152 : job kept 51152 = true := by decide +kernel
theorem tested51152 : Done 51152 51153 := one at51152
theorem at51153 : job kept 51153 = true := by decide +kernel
theorem tested51153 : Done 51153 51154 := one at51153
theorem at51154 : job kept 51154 = true := by decide +kernel
theorem tested51154 : Done 51154 51155 := one at51154
theorem at51155 : job kept 51155 = true := by decide +kernel
theorem tested51155 : Done 51155 51156 := one at51155
theorem at51156 : job kept 51156 = true := by decide +kernel
theorem tested51156 : Done 51156 51157 := one at51156
theorem at51157 : job kept 51157 = true := by decide +kernel
theorem tested51157 : Done 51157 51158 := one at51157
theorem at51158 : batch kept 51158 2 = true := by decide +kernel
theorem tested51158 : Done 51158 51160 := lane at51158
theorem at51160 : job kept 51160 = true := by decide +kernel
theorem tested51160 : Done 51160 51161 := one at51160
theorem at51161 : job kept 51161 = true := by decide +kernel
theorem tested51161 : Done 51161 51162 := one at51161
theorem at51162 : job kept 51162 = true := by decide +kernel
theorem tested51162 : Done 51162 51163 := one at51162
theorem at51163 : job kept 51163 = true := by decide +kernel
theorem tested51163 : Done 51163 51164 := one at51163
theorem at51164 : job kept 51164 = true := by decide +kernel
theorem tested51164 : Done 51164 51165 := one at51164
theorem at51165 : job kept 51165 = true := by decide +kernel
theorem tested51165 : Done 51165 51166 := one at51165
theorem at51166 : job kept 51166 = true := by decide +kernel
theorem tested51166 : Done 51166 51167 := one at51166
theorem at51167 : batch kept 51167 2 = true := by decide +kernel
theorem tested51167 : Done 51167 51169 := lane at51167
theorem at51169p0 : part 51169 0 = true := by decide +kernel
theorem at51169p1 : part 51169 1 = true := by decide +kernel
theorem at51169p2 : part 51169 2 = true := by decide +kernel
theorem at51169p3 : part 51169 3 = true := by decide +kernel
theorem tested51169 : Done 51169 51170 := one (join at51169p0 at51169p1 at51169p2 at51169p3)
theorem at51170 : job kept 51170 = true := by decide +kernel
theorem tested51170 : Done 51170 51171 := one at51170
theorem at51171 : job kept 51171 = true := by decide +kernel
theorem tested51171 : Done 51171 51172 := one at51171
theorem at51172p0 : part 51172 0 = true := by decide +kernel
theorem at51172p1 : part 51172 1 = true := by decide +kernel
theorem at51172p2 : part 51172 2 = true := by decide +kernel
theorem at51172p3 : part 51172 3 = true := by decide +kernel
theorem tested51172 : Done 51172 51173 := one (join at51172p0 at51172p1 at51172p2 at51172p3)
theorem at51173 : batch kept 51173 2 = true := by decide +kernel
theorem tested51173 : Done 51173 51175 := lane at51173
theorem at51175 : job kept 51175 = true := by decide +kernel
theorem tested51175 : Done 51175 51176 := one at51175
theorem at51176 : job kept 51176 = true := by decide +kernel
theorem tested51176 : Done 51176 51177 := one at51176
theorem at51177 : job kept 51177 = true := by decide +kernel
theorem tested51177 : Done 51177 51178 := one at51177
theorem at51178 : job kept 51178 = true := by decide +kernel
theorem tested51178 : Done 51178 51179 := one at51178
theorem at51179 : job kept 51179 = true := by decide +kernel
theorem tested51179 : Done 51179 51180 := one at51179
theorem at51180 : job kept 51180 = true := by decide +kernel
theorem tested51180 : Done 51180 51181 := one at51180
theorem at51181 : job kept 51181 = true := by decide +kernel
theorem tested51181 : Done 51181 51182 := one at51181
theorem at51182 : batch kept 51182 2 = true := by decide +kernel
theorem tested51182 : Done 51182 51184 := lane at51182
theorem at51184p0 : part 51184 0 = true := by decide +kernel
theorem at51184p1 : part 51184 1 = true := by decide +kernel
theorem at51184p2 : part 51184 2 = true := by decide +kernel
theorem at51184p3 : part 51184 3 = true := by decide +kernel
theorem tested51184 : Done 51184 51185 := one (join at51184p0 at51184p1 at51184p2 at51184p3)
theorem at51185 : job kept 51185 = true := by decide +kernel
theorem tested51185 : Done 51185 51186 := one at51185
theorem at51186 : job kept 51186 = true := by decide +kernel
theorem tested51186 : Done 51186 51187 := one at51186
theorem at51187 : batch kept 51187 2 = true := by decide +kernel
theorem tested51187 : Done 51187 51189 := lane at51187
theorem at51189 : job kept 51189 = true := by decide +kernel
theorem tested51189 : Done 51189 51190 := one at51189
theorem at51190p0 : part 51190 0 = true := by decide +kernel
theorem at51190p1 : part 51190 1 = true := by decide +kernel
theorem at51190p2 : part 51190 2 = true := by decide +kernel
theorem at51190p3 : part 51190 3 = true := by decide +kernel
theorem tested51190 : Done 51190 51191 := one (join at51190p0 at51190p1 at51190p2 at51190p3)
theorem at51191 : job kept 51191 = true := by decide +kernel
theorem tested51191 : Done 51191 51192 := one at51191
theorem at51192 : job kept 51192 = true := by decide +kernel
theorem tested51192 : Done 51192 51193 := one at51192
theorem at51193p0 : part 51193 0 = true := by decide +kernel
theorem at51193p1 : part 51193 1 = true := by decide +kernel
theorem at51193p2 : part 51193 2 = true := by decide +kernel
theorem at51193p3 : part 51193 3 = true := by decide +kernel
theorem tested51193 : Done 51193 51194 := one (join at51193p0 at51193p1 at51193p2 at51193p3)
theorem at51194 : batch kept 51194 2 = true := by decide +kernel
theorem tested51194 : Done 51194 51196 := lane at51194
theorem at51196p0 : part 51196 0 = true := by decide +kernel
theorem at51196p1 : part 51196 1 = true := by decide +kernel
theorem at51196p2 : part 51196 2 = true := by decide +kernel
theorem at51196p3 : part 51196 3 = true := by decide +kernel
theorem tested51196 : Done 51196 51197 := one (join at51196p0 at51196p1 at51196p2 at51196p3)
theorem at51197 : batch kept 51197 2 = true := by decide +kernel
theorem tested51197 : Done 51197 51199 := lane at51197
theorem at51199 : job kept 51199 = true := by decide +kernel
theorem tested51199 : Done 51199 51200 := one at51199
theorem at51200 : job kept 51200 = true := by decide +kernel
theorem tested51200 : Done 51200 51201 := one at51200
theorem at51201 : job kept 51201 = true := by decide +kernel
theorem tested51201 : Done 51201 51202 := one at51201
theorem at51202 : batch kept 51202 2 = true := by decide +kernel
theorem tested51202 : Done 51202 51204 := lane at51202
theorem at51204p0 : part 51204 0 = true := by decide +kernel
theorem at51204p1 : part 51204 1 = true := by decide +kernel
theorem at51204p2 : part 51204 2 = true := by decide +kernel
theorem at51204p3 : part 51204 3 = true := by decide +kernel
theorem tested51204 : Done 51204 51205 := one (join at51204p0 at51204p1 at51204p2 at51204p3)
theorem at51205 : job kept 51205 = true := by decide +kernel
theorem tested51205 : Done 51205 51206 := one at51205
theorem at51206 : job kept 51206 = true := by decide +kernel
theorem tested51206 : Done 51206 51207 := one at51206
theorem at51207 : job kept 51207 = true := by decide +kernel
theorem tested51207 : Done 51207 51208 := one at51207
theorem at51208 : job kept 51208 = true := by decide +kernel
theorem tested51208 : Done 51208 51209 := one at51208
theorem at51209 : job kept 51209 = true := by decide +kernel
theorem tested51209 : Done 51209 51210 := one at51209
theorem at51210 : job kept 51210 = true := by decide +kernel
theorem tested51210 : Done 51210 51211 := one at51210
theorem at51211 : job kept 51211 = true := by decide +kernel
theorem tested51211 : Done 51211 51212 := one at51211
theorem at51212 : batch kept 51212 2 = true := by decide +kernel
theorem tested51212 : Done 51212 51214 := lane at51212
theorem at51214p0 : part 51214 0 = true := by decide +kernel
theorem at51214p1 : part 51214 1 = true := by decide +kernel
theorem at51214p2 : part 51214 2 = true := by decide +kernel
theorem at51214p3 : part 51214 3 = true := by decide +kernel
theorem tested51214 : Done 51214 51215 := one (join at51214p0 at51214p1 at51214p2 at51214p3)
theorem at51215 : job kept 51215 = true := by decide +kernel
theorem tested51215 : Done 51215 51216 := one at51215
theorem at51216 : job kept 51216 = true := by decide +kernel
theorem tested51216 : Done 51216 51217 := one at51216
theorem at51217 : job kept 51217 = true := by decide +kernel
theorem tested51217 : Done 51217 51218 := one at51217
theorem at51218 : batch kept 51218 2 = true := by decide +kernel
theorem tested51218 : Done 51218 51220 := lane at51218
theorem at51220p0 : part 51220 0 = true := by decide +kernel
theorem at51220p1 : part 51220 1 = true := by decide +kernel
theorem at51220p2 : part 51220 2 = true := by decide +kernel
theorem at51220p3 : part 51220 3 = true := by decide +kernel
theorem tested51220 : Done 51220 51221 := one (join at51220p0 at51220p1 at51220p2 at51220p3)
theorem at51221 : batch kept 51221 2 = true := by decide +kernel
theorem tested51221 : Done 51221 51223 := lane at51221
theorem at51223 : batch kept 51223 2 = true := by decide +kernel
theorem tested51223 : Done 51223 51225 := lane at51223
theorem at51225p0 : part 51225 0 = true := by decide +kernel
theorem at51225p1 : part 51225 1 = true := by decide +kernel
theorem at51225p2 : part 51225 2 = true := by decide +kernel
theorem at51225p3 : part 51225 3 = true := by decide +kernel
theorem tested51225 : Done 51225 51226 := one (join at51225p0 at51225p1 at51225p2 at51225p3)
theorem at51226 : job kept 51226 = true := by decide +kernel
theorem tested51226 : Done 51226 51227 := one at51226
theorem at51227 : job kept 51227 = true := by decide +kernel
theorem tested51227 : Done 51227 51228 := one at51227
theorem at51228 : job kept 51228 = true := by decide +kernel
theorem tested51228 : Done 51228 51229 := one at51228
theorem at51229 : job kept 51229 = true := by decide +kernel
theorem tested51229 : Done 51229 51230 := one at51229
theorem at51230 : batch kept 51230 2 = true := by decide +kernel
theorem tested51230 : Done 51230 51232 := lane at51230
theorem at51232p0 : part 51232 0 = true := by decide +kernel
theorem at51232p1 : part 51232 1 = true := by decide +kernel
theorem at51232p2 : part 51232 2 = true := by decide +kernel
theorem at51232p3 : part 51232 3 = true := by decide +kernel
theorem tested51232 : Done 51232 51233 := one (join at51232p0 at51232p1 at51232p2 at51232p3)
theorem at51233 : job kept 51233 = true := by decide +kernel
theorem tested51233 : Done 51233 51234 := one at51233
theorem at51234 : job kept 51234 = true := by decide +kernel
theorem tested51234 : Done 51234 51235 := one at51234
theorem at51235 : job kept 51235 = true := by decide +kernel
theorem tested51235 : Done 51235 51236 := one at51235
theorem at51236 : batch kept 51236 2 = true := by decide +kernel
theorem tested51236 : Done 51236 51238 := lane at51236
theorem at51238 : job kept 51238 = true := by decide +kernel
theorem tested51238 : Done 51238 51239 := one at51238
theorem at51239 : job kept 51239 = true := by decide +kernel
theorem tested51239 : Done 51239 51240 := one at51239
theorem at51240 : job kept 51240 = true := by decide +kernel
theorem tested51240 : Done 51240 51241 := one at51240
theorem at51241p0 : part 51241 0 = true := by decide +kernel
theorem at51241p1 : part 51241 1 = true := by decide +kernel
theorem at51241p2 : part 51241 2 = true := by decide +kernel
theorem at51241p3 : part 51241 3 = true := by decide +kernel
theorem tested51241 : Done 51241 51242 := one (join at51241p0 at51241p1 at51241p2 at51241p3)
theorem at51242 : batch kept 51242 2 = true := by decide +kernel
theorem tested51242 : Done 51242 51244 := lane at51242
theorem at51244p0 : part 51244 0 = true := by decide +kernel
theorem at51244p1 : part 51244 1 = true := by decide +kernel
theorem at51244p2 : part 51244 2 = true := by decide +kernel
theorem at51244p3 : part 51244 3 = true := by decide +kernel
theorem tested51244 : Done 51244 51245 := one (join at51244p0 at51244p1 at51244p2 at51244p3)
theorem at51245 : job kept 51245 = true := by decide +kernel
theorem tested51245 : Done 51245 51246 := one at51245
theorem at51246 : job kept 51246 = true := by decide +kernel
theorem tested51246 : Done 51246 51247 := one at51246
theorem at51247 : batch kept 51247 2 = true := by decide +kernel
theorem tested51247 : Done 51247 51249 := lane at51247
theorem at51249p0 : part 51249 0 = true := by decide +kernel
theorem at51249p1 : part 51249 1 = true := by decide +kernel
theorem at51249p2 : part 51249 2 = true := by decide +kernel
theorem at51249p3 : part 51249 3 = true := by decide +kernel
theorem tested51249 : Done 51249 51250 := one (join at51249p0 at51249p1 at51249p2 at51249p3)
theorem at51250 : job kept 51250 = true := by decide +kernel
theorem tested51250 : Done 51250 51251 := one at51250
theorem at51251 : job kept 51251 = true := by decide +kernel
theorem tested51251 : Done 51251 51252 := one at51251
theorem at51252 : job kept 51252 = true := by decide +kernel
theorem tested51252 : Done 51252 51253 := one at51252
theorem at51253 : job kept 51253 = true := by decide +kernel
theorem tested51253 : Done 51253 51254 := one at51253
theorem at51254 : batch kept 51254 2 = true := by decide +kernel
theorem tested51254 : Done 51254 51256 := lane at51254
theorem at51256p0 : part 51256 0 = true := by decide +kernel
theorem at51256p1 : part 51256 1 = true := by decide +kernel
theorem at51256p2 : part 51256 2 = true := by decide +kernel
theorem at51256p3 : part 51256 3 = true := by decide +kernel
theorem tested51256 : Done 51256 51257 := one (join at51256p0 at51256p1 at51256p2 at51256p3)
theorem at51257 : batch kept 51257 2 = true := by decide +kernel
theorem tested51257 : Done 51257 51259 := lane at51257
theorem at51259 : job kept 51259 = true := by decide +kernel
theorem tested51259 : Done 51259 51260 := one at51259
theorem at51260 : job kept 51260 = true := by decide +kernel
theorem tested51260 : Done 51260 51261 := one at51260
theorem at51261 : job kept 51261 = true := by decide +kernel
theorem tested51261 : Done 51261 51262 := one at51261
theorem at51262 : job kept 51262 = true := by decide +kernel
theorem tested51262 : Done 51262 51263 := one at51262
theorem at51263 : job kept 51263 = true := by decide +kernel
theorem tested51263 : Done 51263 51264 := one at51263
theorem at51264 : job kept 51264 = true := by decide +kernel
theorem tested51264 : Done 51264 51265 := one at51264
theorem at51265p0 : part 51265 0 = true := by decide +kernel
theorem at51265p1 : part 51265 1 = true := by decide +kernel
theorem at51265p2 : part 51265 2 = true := by decide +kernel
theorem at51265p3 : part 51265 3 = true := by decide +kernel
theorem tested51265 : Done 51265 51266 := one (join at51265p0 at51265p1 at51265p2 at51265p3)
theorem at51266 : batch kept 51266 2 = true := by decide +kernel
theorem tested51266 : Done 51266 51268 := lane at51266
theorem at51268 : job kept 51268 = true := by decide +kernel
theorem tested51268 : Done 51268 51269 := one at51268
theorem at51269 : job kept 51269 = true := by decide +kernel
theorem tested51269 : Done 51269 51270 := one at51269
theorem at51270 : job kept 51270 = true := by decide +kernel
theorem tested51270 : Done 51270 51271 := one at51270
theorem at51271 : job kept 51271 = true := by decide +kernel
theorem tested51271 : Done 51271 51272 := one at51271
theorem at51272 : job kept 51272 = true := by decide +kernel
theorem tested51272 : Done 51272 51273 := one at51272
theorem at51273 : job kept 51273 = true := by decide +kernel
theorem tested51273 : Done 51273 51274 := one at51273
theorem at51274p0 : part 51274 0 = true := by decide +kernel
theorem at51274p1 : part 51274 1 = true := by decide +kernel
theorem at51274p2 : part 51274 2 = true := by decide +kernel
theorem at51274p3 : part 51274 3 = true := by decide +kernel
theorem tested51274 : Done 51274 51275 := one (join at51274p0 at51274p1 at51274p2 at51274p3)
theorem at51275 : job kept 51275 = true := by decide +kernel
theorem tested51275 : Done 51275 51276 := one at51275
theorem at51276p0 : part 51276 0 = true := by decide +kernel
theorem at51276p1 : part 51276 1 = true := by decide +kernel
theorem at51276p2 : part 51276 2 = true := by decide +kernel
theorem at51276p3 : part 51276 3 = true := by decide +kernel
theorem tested51276 : Done 51276 51277 := one (join at51276p0 at51276p1 at51276p2 at51276p3)
theorem at51277 : batch kept 51277 2 = true := by decide +kernel
theorem tested51277 : Done 51277 51279 := lane at51277
theorem at51279 : job kept 51279 = true := by decide +kernel
theorem tested51279 : Done 51279 51280 := one at51279
theorem at51280 : job kept 51280 = true := by decide +kernel
theorem tested51280 : Done 51280 51281 := one at51280
theorem at51281 : job kept 51281 = true := by decide +kernel
theorem tested51281 : Done 51281 51282 := one at51281
theorem at51282 : job kept 51282 = true := by decide +kernel
theorem tested51282 : Done 51282 51283 := one at51282
theorem at51283 : job kept 51283 = true := by decide +kernel
theorem tested51283 : Done 51283 51284 := one at51283
theorem at51284 : job kept 51284 = true := by decide +kernel
theorem tested51284 : Done 51284 51285 := one at51284
theorem at51285 : job kept 51285 = true := by decide +kernel
theorem tested51285 : Done 51285 51286 := one at51285
theorem at51286 : job kept 51286 = true := by decide +kernel
theorem tested51286 : Done 51286 51287 := one at51286
theorem at51287 : job kept 51287 = true := by decide +kernel
theorem tested51287 : Done 51287 51288 := one at51287
theorem at51288 : job kept 51288 = true := by decide +kernel
theorem tested51288 : Done 51288 51289 := one at51288
theorem at51289p0 : part 51289 0 = true := by decide +kernel
theorem at51289p1 : part 51289 1 = true := by decide +kernel
theorem at51289p2 : part 51289 2 = true := by decide +kernel
theorem at51289p3 : part 51289 3 = true := by decide +kernel
theorem tested51289 : Done 51289 51290 := one (join at51289p0 at51289p1 at51289p2 at51289p3)
theorem at51290 : job kept 51290 = true := by decide +kernel
theorem tested51290 : Done 51290 51291 := one at51290
theorem at51291 : job kept 51291 = true := by decide +kernel
theorem tested51291 : Done 51291 51292 := one at51291
theorem at51292 : job kept 51292 = true := by decide +kernel
theorem tested51292 : Done 51292 51293 := one at51292
theorem at51293 : batch kept 51293 2 = true := by decide +kernel
theorem tested51293 : Done 51293 51295 := lane at51293
theorem at51295 : job kept 51295 = true := by decide +kernel
theorem tested51295 : Done 51295 51296 := one at51295
theorem at51296 : job kept 51296 = true := by decide +kernel
theorem tested51296 : Done 51296 51297 := one at51296
theorem at51297p0 : part 51297 0 = true := by decide +kernel
theorem at51297p1 : part 51297 1 = true := by decide +kernel
theorem at51297p2 : part 51297 2 = true := by decide +kernel
theorem at51297p3 : part 51297 3 = true := by decide +kernel
theorem tested51297 : Done 51297 51298 := one (join at51297p0 at51297p1 at51297p2 at51297p3)
theorem at51298 : job kept 51298 = true := by decide +kernel
theorem tested51298 : Done 51298 51299 := one at51298
theorem at51299 : job kept 51299 = true := by decide +kernel
theorem tested51299 : Done 51299 51300 := one at51299
theorem at51300 : job kept 51300 = true := by decide +kernel
theorem tested51300 : Done 51300 51301 := one at51300
theorem at51301 : job kept 51301 = true := by decide +kernel
theorem tested51301 : Done 51301 51302 := one at51301
theorem at51302 : batch kept 51302 2 = true := by decide +kernel
theorem tested51302 : Done 51302 51304 := lane at51302
theorem at51304p0 : part 51304 0 = true := by decide +kernel
theorem at51304p1 : part 51304 1 = true := by decide +kernel
theorem at51304p2 : part 51304 2 = true := by decide +kernel
theorem at51304p3 : part 51304 3 = true := by decide +kernel
theorem tested51304 : Done 51304 51305 := one (join at51304p0 at51304p1 at51304p2 at51304p3)
theorem at51305 : job kept 51305 = true := by decide +kernel
theorem tested51305 : Done 51305 51306 := one at51305
theorem at51306 : job kept 51306 = true := by decide +kernel
theorem tested51306 : Done 51306 51307 := one at51306
theorem at51307 : batch kept 51307 2 = true := by decide +kernel
theorem tested51307 : Done 51307 51309 := lane at51307
theorem at51309 : job kept 51309 = true := by decide +kernel
theorem tested51309 : Done 51309 51310 := one at51309
theorem at51310 : job kept 51310 = true := by decide +kernel
theorem tested51310 : Done 51310 51311 := one at51310
theorem at51311 : job kept 51311 = true := by decide +kernel
theorem tested51311 : Done 51311 51312 := one at51311
theorem at51312 : job kept 51312 = true := by decide +kernel
theorem tested51312 : Done 51312 51313 := one at51312
theorem at51313 : job kept 51313 = true := by decide +kernel
theorem tested51313 : Done 51313 51314 := one at51313
theorem at51314 : batch kept 51314 2 = true := by decide +kernel
theorem tested51314 : Done 51314 51316 := lane at51314
theorem at51316p0 : part 51316 0 = true := by decide +kernel
theorem at51316p1 : part 51316 1 = true := by decide +kernel
theorem at51316p2 : part 51316 2 = true := by decide +kernel
theorem at51316p3 : part 51316 3 = true := by decide +kernel
theorem tested51316 : Done 51316 51317 := one (join at51316p0 at51316p1 at51316p2 at51316p3)
theorem at51317 : batch kept 51317 2 = true := by decide +kernel
theorem tested51317 : Done 51317 51319 := lane at51317
theorem at51319 : job kept 51319 = true := by decide +kernel
theorem tested51319 : Done 51319 51320 := one at51319
theorem at51320 : job kept 51320 = true := by decide +kernel
theorem tested51320 : Done 51320 51321 := one at51320
theorem at51321 : job kept 51321 = true := by decide +kernel
theorem tested51321 : Done 51321 51322 := one at51321
theorem at51322 : job kept 51322 = true := by decide +kernel
theorem tested51322 : Done 51322 51323 := one at51322
theorem at51323 : job kept 51323 = true := by decide +kernel
theorem tested51323 : Done 51323 51324 := one at51323
theorem at51324 : job kept 51324 = true := by decide +kernel
theorem tested51324 : Done 51324 51325 := one at51324
theorem at51325 : job kept 51325 = true := by decide +kernel
theorem tested51325 : Done 51325 51326 := one at51325
theorem at51326 : batch kept 51326 2 = true := by decide +kernel
theorem tested51326 : Done 51326 51328 := lane at51326
theorem at51328 : job kept 51328 = true := by decide +kernel
theorem tested51328 : Done 51328 51329 := one at51328
theorem at51329 : job kept 51329 = true := by decide +kernel
theorem tested51329 : Done 51329 51330 := one at51329
theorem at51330 : job kept 51330 = true := by decide +kernel
theorem tested51330 : Done 51330 51331 := one at51330
theorem at51331 : job kept 51331 = true := by decide +kernel
theorem tested51331 : Done 51331 51332 := one at51331
theorem at51332 : batch kept 51332 2 = true := by decide +kernel
theorem tested51332 : Done 51332 51334 := lane at51332
theorem at51334 : job kept 51334 = true := by decide +kernel
theorem tested51334 : Done 51334 51335 := one at51334
theorem at51335 : job kept 51335 = true := by decide +kernel
theorem tested51335 : Done 51335 51336 := one at51335
theorem at51336 : job kept 51336 = true := by decide +kernel
theorem tested51336 : Done 51336 51337 := one at51336
theorem at51337p0 : part 51337 0 = true := by decide +kernel
theorem at51337p1 : part 51337 1 = true := by decide +kernel
theorem at51337p2 : part 51337 2 = true := by decide +kernel
theorem at51337p3 : part 51337 3 = true := by decide +kernel
theorem tested51337 : Done 51337 51338 := one (join at51337p0 at51337p1 at51337p2 at51337p3)
theorem at51338 : batch kept 51338 2 = true := by decide +kernel
theorem tested51338 : Done 51338 51340 := lane at51338
theorem at51340p0 : part 51340 0 = true := by decide +kernel
theorem at51340p1 : part 51340 1 = true := by decide +kernel
theorem at51340p2 : part 51340 2 = true := by decide +kernel
theorem at51340p3 : part 51340 3 = true := by decide +kernel
theorem tested51340 : Done 51340 51341 := one (join at51340p0 at51340p1 at51340p2 at51340p3)
theorem at51341 : batch kept 51341 2 = true := by decide +kernel
theorem tested51341 : Done 51341 51343 := lane at51341
theorem at51343 : job kept 51343 = true := by decide +kernel
theorem tested51343 : Done 51343 51344 := one at51343
theorem at51344 : job kept 51344 = true := by decide +kernel
theorem tested51344 : Done 51344 51345 := one at51344
theorem at51345 : job kept 51345 = true := by decide +kernel
theorem tested51345 : Done 51345 51346 := one at51345
theorem at51346p0 : part 51346 0 = true := by decide +kernel
theorem at51346p1 : part 51346 1 = true := by decide +kernel
theorem at51346p2 : part 51346 2 = true := by decide +kernel
theorem at51346p3 : part 51346 3 = true := by decide +kernel
theorem tested51346 : Done 51346 51347 := one (join at51346p0 at51346p1 at51346p2 at51346p3)
theorem at51347 : batch kept 51347 2 = true := by decide +kernel
theorem tested51347 : Done 51347 51349 := lane at51347
theorem at51349 : job kept 51349 = true := by decide +kernel
theorem tested51349 : Done 51349 51350 := one at51349
theorem at51350 : job kept 51350 = true := by decide +kernel
theorem tested51350 : Done 51350 51351 := one at51350
theorem at51351 : job kept 51351 = true := by decide +kernel
theorem tested51351 : Done 51351 51352 := one at51351
theorem at51352 : job kept 51352 = true := by decide +kernel
theorem tested51352 : Done 51352 51353 := one at51352

theorem page51127 : Done 51127 51353 :=
  (pair (pair (pair (pair (pair (pair (pair tested51127 (pair tested51129 tested51130)) (pair tested51131 (pair tested51133 tested51135))) (pair (pair tested51136 (pair tested51137 tested51138)) (pair tested51139 (pair tested51140 tested51141)))) (pair (pair (pair tested51142 (pair tested51143 tested51144)) (pair tested51145 (pair tested51146 tested51148))) (pair (pair tested51149 (pair tested51150 tested51151)) (pair tested51152 (pair tested51153 tested51154))))) (pair (pair (pair (pair tested51155 (pair tested51156 tested51157)) (pair tested51158 (pair tested51160 tested51161))) (pair (pair tested51162 (pair tested51163 tested51164)) (pair tested51165 (pair tested51166 tested51167)))) (pair (pair (pair tested51169 (pair tested51170 tested51171)) (pair tested51172 (pair tested51173 tested51175))) (pair (pair tested51176 (pair tested51177 tested51178)) (pair tested51179 (pair tested51180 tested51181)))))) (pair (pair (pair (pair (pair tested51182 (pair tested51184 tested51185)) (pair tested51186 (pair tested51187 tested51189))) (pair (pair tested51190 (pair tested51191 tested51192)) (pair tested51193 (pair tested51194 tested51196)))) (pair (pair (pair tested51197 (pair tested51199 tested51200)) (pair tested51201 (pair tested51202 tested51204))) (pair (pair tested51205 (pair tested51206 tested51207)) (pair tested51208 (pair tested51209 tested51210))))) (pair (pair (pair (pair tested51211 (pair tested51212 tested51214)) (pair tested51215 (pair tested51216 tested51217))) (pair (pair tested51218 (pair tested51220 tested51221)) (pair tested51223 (pair tested51225 tested51226)))) (pair (pair (pair tested51227 (pair tested51228 tested51229)) (pair tested51230 (pair tested51232 tested51233))) (pair (pair tested51234 (pair tested51235 tested51236)) (pair tested51238 (pair tested51239 tested51240))))))) (pair (pair (pair (pair (pair (pair tested51241 (pair tested51242 tested51244)) (pair tested51245 (pair tested51246 tested51247))) (pair (pair tested51249 (pair tested51250 tested51251)) (pair tested51252 (pair tested51253 tested51254)))) (pair (pair (pair tested51256 (pair tested51257 tested51259)) (pair tested51260 (pair tested51261 tested51262))) (pair (pair tested51263 (pair tested51264 tested51265)) (pair tested51266 (pair tested51268 tested51269))))) (pair (pair (pair (pair tested51270 (pair tested51271 tested51272)) (pair tested51273 (pair tested51274 tested51275))) (pair (pair tested51276 (pair tested51277 tested51279)) (pair tested51280 (pair tested51281 tested51282)))) (pair (pair (pair tested51283 (pair tested51284 tested51285)) (pair tested51286 (pair tested51287 tested51288))) (pair (pair tested51289 (pair tested51290 tested51291)) (pair tested51292 (pair tested51293 tested51295)))))) (pair (pair (pair (pair (pair tested51296 (pair tested51297 tested51298)) (pair tested51299 (pair tested51300 tested51301))) (pair (pair tested51302 (pair tested51304 tested51305)) (pair tested51306 (pair tested51307 tested51309)))) (pair (pair (pair tested51310 (pair tested51311 tested51312)) (pair tested51313 (pair tested51314 tested51316))) (pair (pair tested51317 (pair tested51319 tested51320)) (pair tested51321 (pair tested51322 tested51323))))) (pair (pair (pair (pair tested51324 (pair tested51325 tested51326)) (pair tested51328 (pair tested51329 tested51330))) (pair (pair tested51331 (pair tested51332 tested51334)) (pair tested51335 (pair tested51336 tested51337)))) (pair (pair (pair tested51338 (pair tested51340 tested51341)) (pair tested51343 (pair tested51344 tested51345))) (pair (pair tested51346 (pair tested51347 tested51349)) (pair tested51350 (pair tested51351 tested51352))))))))

end A366724.Junco
#print axioms A366724.Junco.page51127
