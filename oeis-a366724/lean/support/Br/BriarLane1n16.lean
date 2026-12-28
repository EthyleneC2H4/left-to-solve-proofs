import BriarSieve
namespace A366724.Briar

def stored1n16 : List Ark.Mod := [
 ⟨5,3,0xff6aeb⟩,
 ⟨7,2,0x74dd97f6ea22⟩,
 ⟨11,10,0x1b4ddff2653fb9c077585dae8b2fc5b⟩,
 ⟨13,11,0x4a506d80754cd8ec8d57de125b4f2bf75b5d01e0b9⟩,
 ⟨17,8,0xc34f4a6c19ad4b3c8ebc3b981461a118bf4461302bdd78721666b53129b27b0debd6debd⟩,
 ⟨19,3,0x819dea1b476bd924388dfff73420cfb50047fa69107cca239d69abbe9357f43d74782c4d888a3d967863e092e⟩,
 ⟨23,18,0x16671268dd0b203e71474708281f14482aae684ded0d287b4d44153cff8fc79fbdadaa8294c1b0b4829b761ac9f6289c32fd48c2d9e37401a4c5b0a9b50b2370f76d2⟩,
 ⟨29,10,0xf4807e5c06a7d6704ae65b8592febfb4f95329a7f6f539189c9d23a3f0caedd0d5a4537b7fe41b6d362b8b8e2755fe2efee62d6f565e0f1c2292a3b619b044701fe9ea4eefe258414b5798c3916f11267d13689fc2f5eee3b71af2d9ea0c310a09b9f3dafb50fc76da⟩,
 ⟨31,1,0x64cec2474b216177680b429d0cd3fc78614aa339f73651c12585c7ba63e2355528a62b16b2698e7f5f1da3585cef480bbe9d6d372a42509f9f19fc0527fcf89bfce082f18838be68f6ada616d1bec367a7ad98c65814c5554a4ee0e68bfd3ec15d2a6737bb838199ae7de0b6bf5de13ce479048e5a7f3c1f⟩,
 ⟨37,22,0x8d51f47434dddad029d791f3684db028987158850fccd6cf061ff9bab29be2bc88ce853cc7291827313986ac19c6d22b6d9e011f5108f166f017c0211e6e48f1411ac541732d83bfa6f2e5b789bbddeef7a995e8f1bf3bea3184ff1be953a9b0e52925fedcdd343bdc2c9d0119c9531c216afe4f5f82da622c04b65d0ca85bd0b085733baff2c1845754ccc4842ef9e18c9c808f82aff4d45ec1f4be9a0cf990ac56f2f5363831b8418e35⟩,
 ⟨41,9,0x1025f7e11a77cfdbd784e1751cc0739bf1816cc170d76c7041ba4d8c175fd41fa50eff96b9c57bbff21f70015bff0f5e12f0ba357d57fb1077f3f9fa0f04bd1f031a3ce2f741462d81ad445740551244f8ae3013334b4e741cdf67056d59e182116bc9357c1f8f4ab03052de2b0acc46a68448b113f2e86d1f79e3ae2ae19e12863441a61309d254a3144257157370116e155cf46898097e9ddc5cb9ba07a347e17329c9662b2abeb43f8059f707c81c91950b357c875d176071e20de11307c8efebcfafa10a7639b9398bab83f69547b1239⟩,
 ⟨43,39,0x176b2ca4a8814110d8e58782c6a3796f7a0b52361b737934195d0f2a944850925ff79d22aca9d70457b8dec8616174d68b2896f4f8d75ba00893cb958a7c48bf9268bf41422431e7f43b42116a1f65e8728382622dd95c7f70204bd45cc026ff2cb9f2d26cd84c3358d1f4c9dacb292a20a9fde5f490bf9fc0b1fd36907f491b0143f56d54df219e236fa1203b11ef3158a10d398adcd7fb3770d0d3ce54201efe4d043f1250ff8d10f412473c67a70d7bfaa666721dce496179439da1d0198b29918b30e2eb3a4f5a4dfd2e5165d2d0dc96f23b75677ba50e46941e052281ab58d00bdb416101a⟩,
 ⟨47,25,0x38decff37ea73e4321ea2262b5206774014e53e9711a2d94363a380e8cbd5218e478a14762d6064c8c4c07780535306d84006afd06b7c9288b6e3969339598efa302407e99c2943ce83dfad364d908dd1dab5dfa941c252f08dfc52ef2e64371b2753df2187a0883f316e8f3285e1d8a8a2e390584ee4ef532babfc716581b7c8a5a3abb1b6c74fa902fda83380e49afe5fddfb21c7ee2761e47d93baf38852c7d544f6a4cebdd4d9d3a3c024d117e548c3be013deff389bddb8540111e33e4694c1ec397d464a94417faec81ebf456e65983e9080f8e16389f8fab1ee34e6043cb37a8b6cfcb077f2614fcf8cdd64485c8cd271ccaa1e978c09198cce8c7e14614569a0ab249188eddae79b857b529faf0f73e1⟩,
 ⟨53,5,0x19d21ca09196d339c4c5c6ed29cc665505a31399d9d54d7f9729500edea835105fa5b92e033f6888c5bddc5f1da0bc57341addca87defc256aced23d472e97ab5755e7c7bca95e53d6d5a2681664d1102272595904671c20315fa96d00c088be945ca83b9cb1443fcf7f492e08c09ee0b31b977c296fee66a4d0ae0d2fd439a67781d26a50ade1f01fe91bf454398a998cd0f5f25a06f5d56dfb2e7555a01a196d3c648db1769c34fd01f614a45f928b66fbdcc271639339b2f5f9be37b5d89e1cb437133e0c477d72ec8392cdfd2dde99e5658512e4d8c8a0e161e9f1b5cc384ccb5db17b94d05592b9351b281232f1bdcc7cf3b21126f9dd3a9f1b4ce94df75b4a63f371db2bf911c36d75d7157e1769fa03ec2949c58eb493902f4218eba7d671ceaf65853d5a2e1d40a91a6c9c4673f69bdc44a21c8c3af8247072075fa583a8592b0a34344546f7b33b5098ac8d3c573d705cd9db19ba9d7fc599b2603⟩,
 ⟨59,24,0xfe253d2626edaba64788b727a86b4b2ad7a2bc8f46f6925677765ac822b2ab7f5252fd2bfee66389c3ecdee8c713fee5a10baf00dd6f0fc3c85973c6ccc0b1ac93d1fae65f73b76acc6b7fee2b9347ac5f0ffa98b13dd74967165186bb623dc4bf8ac5eebbb6a7b154cf7babd17f76ea4ef3e0c236a7bc70d3c65c269604a7adb61dd40b37a7ae8201c9fd0564e785d30178206fd461b4df9be6a5e3f82c49f3a4581bb3a9bd6c921e7d9cebd468c64e7188538af4f9c556324357dcd33d617a2090fa2b34a58e420dfd6af58216dfa34fb8b3ef6d928b752779f0611b6df97c537c1abebdae864ec5fdf38690e073b5ea087ef450964f376e1be15e26dfbb727a21c02e89841fcbea507bc198b4c8498a14eecff01de0797928da10908f2f6bd900e37a97ee569b6b19eaa8c4187a083cb151805fa38e1f53244a71ad57f334c4b9f23e2546cbb6b27f8441205a5ed636f3ab382a3abe26073fb8bc2f0eca70230337f004fc1bfe2257f9d5eb0fbf8d2337c9f97bb79d549bfbf98fc19275ffbd1d80527892d0bbb5a6e3e092862db3ebc8f84f79cfac293d7bbfc966d45ba93bcf8308cb279bb70df3450ef97adda2d8e5be⟩,
 ⟨61,21,0x51a3d088e0d787b58cad8e44fa2ac49a18d7c48f86c9db2cb096927182c145727a9cc8bfd764d05c4314ab612d05c1e781c9e7da4ed828427f615f6fdf937a74bbd1044e1f2bda05e2374e1c2735ad74fdd404db4ef827d29a247471eb17ce93aa8cde92e2a5db475a05d6f4d3fe96711691f5f9858733f27f071ef8d8040bb066e00f2b6460783191dd3f69da9c20af1e5d6ed08d0afd142a83368355c12223e84055e41d1a661118173f0a1eb23c5bb611ecd051f3f9c36a33b5ab71f2478326a9f6aa94e3eb1d18a5883bfe15d5ae1038f432aa7fe5bb06ce9533729ce0416c327c47b9d733db937bf4ce8a00a58fa4d3f661bc8698c2a6800477977678d8eac8b304847f120b9b16ae5a1294acbc9de02fee40f0e566e543b9e0533e20e82ff11903c3be71668a475cd9c02a1a89ba3cde52d7317affd6e35e44873638c0fba3e079c4151e52c26a9f7299ba60ae0e07c9f3d08c9241bc50f1155b484138a6a74bfcf95389038d68ab480e62f66816dfd7fa6dc787130f642936f7363f9973d69a31980749f7f02b09dac9a1c9ea96025c246882ce1609cf551e0c9b768e8088520a9d049f2089345c9870fe5f78e63ac14c1d9e569ec65de49c956c432d2c988570be96b2aec4dc903ac801ce18a7⟩,
 ⟨67,44,0x1d61c4774c262cedfb89d71d079c465a2ecafd868c8b97b808d93d4cd35422f1490656805bada3b163095987b160359886a2f87a8d6a606a2fa2352ee8e05cd93d06d460a868fa91536c6fcb705f4324f3340c15ef506a6391f8b57f628c3448b652fc88a51ad374f3f194c7c609f481e8056f34ddb66b0e9278f161891490fce772028bbdd9915501932be6884189ea16119c7ccd515b256b8b83818396ab2aea8e6b4741d07edd826bd02bed801d870d6ca63d7e45d8143fbce9f0be1798fe9396f162935452af0d2228d430b91468c9391621b6ca8905911a8f22d59746cd9bbd9d07fa804c3cd07412be5efcfc946e19b92a9507df39026b5fc0acb578caa526b0bb4a85c3e91effa7095d5978c93535c0d393eb598477d038d347c711cd126fda84628f5c2ad4b408a17cf9d72446d3bb62885795e8d53f5be3733671e5e0dc588eb51124451dcf8f2ffcac860fb0d3b85c96b2686f1fb82bc1a0218dbb77f59b871c4182c29fe30070c8644531ad426cb651afa8e01bc7d9863d49fd79f0b4bf7b42287aa37d9db27e102279fdcce5daabadecd3d7d14cf477f8ea44f6e371ae4fabf932e07987d76025c1c76fb34d4f96e87838202a14b66c6ccf0d784c20ceba91ba1912288cb9db01e8374d4c4849ab3e76ea9969fc70f5ba9d887498eec3081772ffade71084d75cbd37e1f6fe1bacef55187fa76c658da677db87e460cb2d8b80912c0015e21c08afbbda155cc34fa01efbb88c73e35e56fe8de1940a0adf6c0a62ba4b20a24ee85933fd517⟩,
 ⟨71,20,0xb39c54dbe5fa5b6b578c7f08c8b4bf0a466b25e7125fe1f644b7f24edb95b7af0a125620d549058b3ef1b4640235ea626849d02649bf6752ca983cf883e2f2d9609f77e9dd4cb6e99995ba9abe562b1ce0293622618d31976c51df052e14eacc2ecd2002dac9a67a9938088a6aa0f908d45af04402efbce594b3e4cb10c8032b8ceb6f2d3eaf77d70aef1d033107d669189cfd5f5a6abc47d6a73de8536c887740377270a1261fa8c7c220a7236175d44e3592c781344fcf42c1c4f0f71bf7345043da7ffea83852e9eeb0b0088415b8edab120c4c4a2f75a14922b975106f8dafb5d50c10678703b8799e588a304cd0bc84fe936e7b41408f1baa73fdd85d8c14630243e6030ef19e02e40e186452589ec31b83cb2bea61d75937ca39dfdc6995d3a24ddd177bf69984b4474a884bab324fe6b3405af42db49a3564913041f1328dba447a6a7ee657dfb50fdd19f3dad04430f8dd09b94e3f03dba2f16562fb794d256bd4b8431062c8f0907c250b7ec7339dea3e7548dd92b9f2f9e6d4773bd59a55d781d179fb6e7853ce30509de616023b1e8e94330b620fb361eaf373d95ee19989ea1ba3a8234108117596123a6cd7cd3ec367e04ceda0875387c96ab025dc36304ddbff9e77206338f250c744630d3b09eb87a97832842c032ba807be3a7471a857e3edf95377acf09f466f8c2dfa0efeb493d14f43a0fa4c9d23fecac8b3cb75b6bef24d4205ed0588d21ea938c8f2a33213632f0bfa578adbc495cd970c8d85310bdac765dfc08b2394b8c4f4e7321060d55c6149a273792438185ec7b85ccbb723cff260c116686d57d8ac2423c1cfe7f93e4f564ce495f5a514a13a33df61961df8743ac07b782b34477a5015b4352ee5⟩,
 ⟨73,16,0x6543e80bbacdcb5f22db168fc83f827392b3ea24e8a3233a5381804ca8ec858a9555a7f07f34643f64237e65e575b453cfaddc8237ffd1bf3d6fcbe674d7384b0f887a900f6b2f59b49299e3c55042d2bf578d655968cf2f885da4522ad34a0ab6a954fe6dd2d42134993dca8b428546deb9f9476f916dd8c164ecc6cbec3da68611624386f28ea188732d2b4f902098d083cd5bb05f661d27ba9db8fd70dff4b374986b93830b3c1996d618d9d0a33dcd799481303e1e8bc41c0a060525f7887f47d6b3cdd3e747889e42e354d7fd6458e8fa963ee3418a0e587c107956ef822e3e6b6f8f4da154f9e30abce0c2bf4daaf90d3f58bcecc71af36ad659c2e2db65ec06d3e281a8f41af92fead16724dc17551baa0cc9cd469cb414a1eb86381363a49926ad93715f6539d8e1aff91ca1a59231b1cafa46d640c7033683b94dee444f46061a7fabdbfc36af3a7546ccdfd92ece9f29ecf11072fd8b1fa282943e29ee858595b1a43bf207c22f00dfad9dde6128a6d83edec6cbc7bd48b3afa79af046af13e7e0a4ca6cba1a318fe81a7b7f2c6eceb16be33733d7b5d8de871a97e3ba67eed97048934ed29af1ca79d8351226e639f906c9dbc255c15a5a7431f84e9f9fc0842b6a0625c210dc95298059398446f1e06b5eec7396f342cf8bf3baaee7e8f36224738c0ab5e67dfc7bd43163f0244a747a8358c67121e3756a66e6988a6e1a00e6b1d0b6591a80ed59e4e0a559c5d32f46bbb66e6bcffb92909d55391b47a8d5f3299bd836f199a4fb9ad8daedd240fcf42e6b384544e3f5bd66eeef283fb8e5936f41405464fe83641091bad3bb108f87bd275c7703772c98621c9eb9d3cc5ff13ac79224826e7347dd999edfd2341f12c03da50a68fca18fe83ac74f6f9ed2603d7f726c4000ec43a8ba976f0e1715d2e84bbe64⟩,
 ⟨79,42,0x5df8e8fde5a6b95dafa79e7fd45958ec1732f34ce6dd6ca24c6353f1353d904b9d2d7791e15be4e113d0b02a2f22f747b39057bc49e5c67e60261c4acf952ef3e1acce3fa8457e146bab1e8f10ff78d432f1caf4a8533ccf1ec616bad5bc53c9b451d2aff7d4dc37143fb0cf6b63010ed1f4f3579aae54bd841c27ae36fff6a4cbeeee1613beddd66c621386e440827ef6cae1093655da2ce8df154e35bb05d2a7578325ced7f6a73ce3891d472b1cc452366f4c2d0279d5461bf4bab87391f131fb0c6280bbec779f9f74738b584bc365a240bbea7a51548ee137a3392b479d20b91862c05529a298e757f81c9df673618e8687dfb0396d5325fb939a478827e3cf864740180492ebdaa1d596c2f63a60dcc7d6430b53f3a02da47b497f5844df7fec4f1b6f78aca9fe19ccf5dcbac1b1fd6c2e085c0b1da9e2c0c55186fd2f372617813ce9cb556b6572a3bcbfc2ad40a134a7c533a55211c5f4c5a47b245ac4d7f3a3bddcb5b9ac626c8641fb3e65f9181994baa332e7ceab0be8380f0813a9a5bd6f8f13edbb9ba7c3df5b9efc2758c365f375a7e0707f3b0f6be69167b72766b8b7534f14eccb96a3d454873945fb7bee7cfa4a9376a96dce91e6456b31d8fa2eee1e834a9cc8efdf662c60cf63215b9eb969d159229d63bb1178eab9e69dd7f7a8a0e8a18e31666338b84aea41f52f5398c7e2bdc10e60b2c4f12005ea75d0f50871cb661d467a6447ff0aee2e7396ec02faa178763f1573eabd4e9bf44939b6645e281edf4bf4bcdc987a04f3aa8c37fe8b96c4a938637494d113809545eeecbb27dd06d5ed2721bc2d203e3ffa5fc7e709b33f472cf13b18485a2785ec9be29860bfe47368ac2edfff5dc91f594a712db232e40a8fa93719a98de1dcb9d823dc9edadec0fe7d2ba468a4afe389d9cbd50bcae9e20a548ec29a3c63dfaee5f2d302eca77c3c105fa7ed99ade31447bf7c21037691914935eea9871cf674130c557c197c29b1fd3ed9b158fdf5de21053e4ed2a361bb4569d72061caef2e874d9d696d2b18f395acb6ae8a8c8d1b570e5f634d1285360bd79440e40ce00f22e7cfa4a9376a96dce91d⟩,
 ⟨83,13,0x4ed29fdc29385ffb6e831708b3346a74c965ab110ff0b5fae171bd99685e51502bbad03d9d889c1a2a27d35c8eb2089546f1e6c5b21a9bab2c146c51815d418ca8d679d8b82aae177ac3d18a1ab645bfe2de75e796baf10926ee54477a497eab5319f8a37c68a6861cacfc59c3f602e5ee5b29a58a23db21618e3bd28c5d048fd723928b1ac721858c835f5e373c69256152775dfa0e7c07652a3b1f79bcd637e026ff98267c995435a417569d295602770526147912f8a85cf0d26480ae57bf7dee7bb0d5c35bd178c76552b3f7a80241b5babafbea387eb6f8e7963a00c3c4eda0be0c6ceb4657ebf9624fc5d0a442c2331d312884bd3fb81df7fb1a37a75eb70a34fb7828b6cf8b3e2e16d850a203bd627cdc068ae8a9f3015966b936fd809975a324fcc6df4c06fc95a4ea233d6d712ca40ef06121085bba6dca99b93c3bbfa5a17251dddbffe867cf1b0724dcfd5fab9765cbbb27528eff9a0c78b62abd7a8258fbe29db34fb2dcfa8efeaa5188d3e62e23edc0fc32a1a68eb26d73f881621ac74f3044b7864aa2fce9c5eb8574abcdde794e7be18dc0ebd88848872200571e6e2f238a5a71a4537898e2014ba7c44e0f41998295b016fcbdc16e7244a708ef7306c729ba25c9fd8d4ac4b9abc49b4e85981162ff372386e1d0d1b2121de7a4ab351e19d1bd754a30317137b7b1a49d46c6652799e050407ebc5ade0fb0ad967aeb8275b3e0193a10000695b69caf1c7ba1ad7d347072fae740ece6596060ca649d62ccad80b7e5ee0b73919982d422e051fe20fd2856d4d8b5e79128f280b71bbdecb96d5ff0f9fd803119ba51ed410e7e52437c901cc1452687ed2e6ad13cd9a51089488eb08b39e126e69772b54bc231a72a8f541a379d0ad53c4bb2d3e84bff3655a70b8053ce35a785bbf069e219df47dafcf5a9a2555a7c7559e7c77ee8499bbf62e5e8be3cc9d54dbc941a902869f12366dfea5d2de4b48cedfaa34ed651e8fa32fee49ae04477a323deed68c3e2b4ab5f4978c1d8b34e58f7f727f8b41fe6caeef160f6b778a0481ffca0d3934419d9280869b1e5bd4fad1e7a9af6976c82968e78ca12c6952e11849b9293a0d5acb185e4d739a7dd798054f221884102158afed9aaad13351c5d851195a6d11c76cc4261373f4d5e2052a8242ffceea3950084954b8ff07a481b8893945c2385d946f2824e884ed7d0⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n16i0 : (stored1n16.take 14).all (genuine 32 (-16))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n16i1 : ((stored1n16.drop 14).take 3).all (genuine 32 (-16))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n16i2 : ((stored1n16.drop 17).take 2).all (genuine 32 (-16))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n16i3 : (stored1n16.drop 19).all (genuine 32 (-16))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n16 : Valid 32 (-16) stored1n16 :=
  convert ((combine (n:=14) portion1n16i0 (combine (n:=3) portion1n16i1 (combine (n:=2) portion1n16i2 portion1n16i3))))

def hit1n16 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn1517 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn1097 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn677 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-677) 412=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn265 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-265) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn254 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-254) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn242 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-242) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn231 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-231) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn219 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-219) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn208 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-208) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn196 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-196) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn185 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-185) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn174 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-174) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn162 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-162) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn151 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-151) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn139 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-139) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn128 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-128) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn116 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-116) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn105 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-105) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn94 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-94) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn82 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-82) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn71 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-71) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn59 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-59) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn48 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-48) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn36 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-36) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn25 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-25) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn14 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-14) 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atn2 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) (-2) 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp9 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 9 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp21 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 21 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp32 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 32 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp44 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 44 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp55 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 55 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp66 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 66 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp78 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 78 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp89 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 89 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp101 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 101 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp112 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 112 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp124 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 124 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp135 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 135 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp146 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 146 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp158 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 158 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp169 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 169 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp181 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 181 11=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp192 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 192 12=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp204 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 204 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp624 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 624 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp1044 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 1044 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n16atp1464 : Ark.batch (row 8340000 1 (-16) hit1n16 stored1n16) 1464 54=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n16j0 (X : Verdict) (v : ∀ y ∈ hit1n16, X y.1 y.2.1 y.2.2) : Pane 8340000 1 (-16) (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1492) (r₀:=(-25)) (m:=1543) (j:=3035)
      (stitch (l:=(-1517)) (n:=1355) (r₀:=(-162)) (m:=137) (j:=1492)
      (stitch (l:=(-1517)) (n:=1286) (r₀:=(-231)) (m:=69) (j:=1355)
      (stitch (l:=(-1517)) (n:=1252) (r₀:=(-265)) (m:=34) (j:=1286)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=832) (j:=1252)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=420) (b:=(-1517)) (by decide) tested1n16 survey1n16atn1517 v)
      (stitch (l:=(-1097)) (n:=420) (r₀:=(-677)) (m:=412) (j:=832)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=420) (b:=(-1097)) (by decide) tested1n16 survey1n16atn1097 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=412) (b:=(-677)) (by decide) tested1n16 survey1n16atn677 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-265)) (n:=11) (r₀:=(-254)) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-265)) (by decide) tested1n16 survey1n16atn265 v)
      (stitch (l:=(-254)) (n:=12) (r₀:=(-242)) (m:=11) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-254)) (by decide) tested1n16 survey1n16atn254 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-242)) (by decide) tested1n16 survey1n16atn242 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-231)) (n:=35) (r₀:=(-196)) (m:=34) (j:=69)
      (stitch (l:=(-231)) (n:=12) (r₀:=(-219)) (m:=23) (j:=35)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-231)) (by decide) tested1n16 survey1n16atn231 v)
      (stitch (l:=(-219)) (n:=11) (r₀:=(-208)) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-219)) (by decide) tested1n16 survey1n16atn219 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-208)) (by decide) tested1n16 survey1n16atn208 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-196)) (n:=11) (r₀:=(-185)) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-196)) (by decide) tested1n16 survey1n16atn196 v)
      (stitch (l:=(-185)) (n:=11) (r₀:=(-174)) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-185)) (by decide) tested1n16 survey1n16atn185 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-174)) (by decide) tested1n16 survey1n16atn174 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-162)) (n:=68) (r₀:=(-94)) (m:=69) (j:=137)
      (stitch (l:=(-162)) (n:=34) (r₀:=(-128)) (m:=34) (j:=68)
      (stitch (l:=(-162)) (n:=11) (r₀:=(-151)) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-162)) (by decide) tested1n16 survey1n16atn162 v)
      (stitch (l:=(-151)) (n:=12) (r₀:=(-139)) (m:=11) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-151)) (by decide) tested1n16 survey1n16atn151 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-139)) (by decide) tested1n16 survey1n16atn139 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-128)) (n:=12) (r₀:=(-116)) (m:=22) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-128)) (by decide) tested1n16 survey1n16atn128 v)
      (stitch (l:=(-116)) (n:=11) (r₀:=(-105)) (m:=11) (j:=22)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-116)) (by decide) tested1n16 survey1n16atn116 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-105)) (by decide) tested1n16 survey1n16atn105 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-94)) (n:=35) (r₀:=(-59)) (m:=34) (j:=69)
      (stitch (l:=(-94)) (n:=12) (r₀:=(-82)) (m:=23) (j:=35)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-94)) (by decide) tested1n16 survey1n16atn94 v)
      (stitch (l:=(-82)) (n:=11) (r₀:=(-71)) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-82)) (by decide) tested1n16 survey1n16atn82 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-71)) (by decide) tested1n16 survey1n16atn71 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-59)) (n:=11) (r₀:=(-48)) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-59)) (by decide) tested1n16 survey1n16atn59 v)
      (stitch (l:=(-48)) (n:=12) (r₀:=(-36)) (m:=11) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-48)) (by decide) tested1n16 survey1n16atn48 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-36)) (by decide) tested1n16 survey1n16atn36 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-25)) (n:=137) (r₀:=112) (m:=1406) (j:=1543)
      (stitch (l:=(-25)) (n:=69) (r₀:=44) (m:=68) (j:=137)
      (stitch (l:=(-25)) (n:=34) (r₀:=9) (m:=35) (j:=69)
      (stitch (l:=(-25)) (n:=11) (r₀:=(-14)) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-25)) (by decide) tested1n16 survey1n16atn25 v)
      (stitch (l:=(-14)) (n:=12) (r₀:=(-2)) (m:=11) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=(-14)) (by decide) tested1n16 survey1n16atn14 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=(-2)) (by decide) tested1n16 survey1n16atn2 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=9) (n:=12) (r₀:=21) (m:=23) (j:=35)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=9) (by decide) tested1n16 survey1n16atp9 v)
      (stitch (l:=21) (n:=11) (r₀:=32) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=21) (by decide) tested1n16 survey1n16atp21 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=32) (by decide) tested1n16 survey1n16atp32 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=44) (n:=34) (r₀:=78) (m:=34) (j:=68)
      (stitch (l:=44) (n:=11) (r₀:=55) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=44) (by decide) tested1n16 survey1n16atp44 v)
      (stitch (l:=55) (n:=11) (r₀:=66) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=55) (by decide) tested1n16 survey1n16atp55 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=66) (by decide) tested1n16 survey1n16atp66 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=78) (n:=11) (r₀:=89) (m:=23) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=78) (by decide) tested1n16 survey1n16atp78 v)
      (stitch (l:=89) (n:=12) (r₀:=101) (m:=11) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=89) (by decide) tested1n16 survey1n16atp89 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=101) (by decide) tested1n16 survey1n16atp101 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=112) (n:=69) (r₀:=181) (m:=1337) (j:=1406)
      (stitch (l:=112) (n:=34) (r₀:=146) (m:=35) (j:=69)
      (stitch (l:=112) (n:=12) (r₀:=124) (m:=22) (j:=34)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=112) (by decide) tested1n16 survey1n16atp112 v)
      (stitch (l:=124) (n:=11) (r₀:=135) (m:=11) (j:=22)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=124) (by decide) tested1n16 survey1n16atp124 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=135) (by decide) tested1n16 survey1n16atp135 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=146) (n:=12) (r₀:=158) (m:=23) (j:=35)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=146) (by decide) tested1n16 survey1n16atp146 v)
      (stitch (l:=158) (n:=11) (r₀:=169) (m:=12) (j:=23)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=158) (by decide) tested1n16 survey1n16atp158 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=169) (by decide) tested1n16 survey1n16atp169 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=181) (n:=443) (r₀:=624) (m:=894) (j:=1337)
      (stitch (l:=181) (n:=11) (r₀:=192) (m:=432) (j:=443)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=11) (b:=181) (by decide) tested1n16 survey1n16atp181 v)
      (stitch (l:=192) (n:=12) (r₀:=204) (m:=420) (j:=432)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=12) (b:=192) (by decide) tested1n16 survey1n16atp192 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=420) (b:=204) (by decide) tested1n16 survey1n16atp204 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=624) (n:=420) (r₀:=1044) (m:=474) (j:=894)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=420) (b:=624) (by decide) tested1n16 survey1n16atp624 v)
      (stitch (l:=1044) (n:=420) (r₀:=1464) (m:=54) (j:=474)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=420) (b:=1044) (by decide) tested1n16 survey1n16atp1044 v)
      (apply_pane (h:=8340000) (g:=1) (k:=(-16)) (n:=54) (b:=1464) (by decide) tested1n16 survey1n16atp1464 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n16 (X : Verdict) (v : ∀ y ∈ hit1n16, X y.1 y.2.1 y.2.2) : Strip 8340000 1 (-16) 1 X :=
  of_pane (span1n16j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1n16
