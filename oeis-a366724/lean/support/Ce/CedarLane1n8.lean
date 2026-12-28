import CedarSieve
namespace A366724.Cedar

def stored1n8 : List Ark.Mod := [
 ⟨5,3,0xbdadeb⟩,
 ⟨7,2,0x1fef779ebe46⟩,
 ⟨11,10,0x17b3deb8bb185757be3cfd06ffb4a44⟩,
 ⟨13,11,0x1d98d2682f027542a3df3ae7b99cf27b6ea49064423⟩,
 ⟨17,8,0x15fcf8be8be8c5e3587ad7fb3bb047a5d3fc5f4d2d04e8e605defec3aa5228adc576aa4aa⟩,
 ⟨19,3,0x569baf7c63985f112ba7f58bfe09ee1b1ad1dcacc09fbe9788d0d9fbee1c7a86c97bffe67582dca4b7297a08e⟩,
 ⟨23,18,0xd32b2aafb2b90d0fd1658c3eb29ea2e542728a381c9a4a9a0629593b45485a3871e9c37f6de48cd1266be165518835aadce61587cb96d233dbe57ee20f89faf79384⟩,
 ⟨29,10,0x83b4ceac1dfdbf267ff2ab8bc40d15b2ae7e8fe0032f29f3798aec1fc85542aa7d353c67bd4c55288951789edbaade99444fea52b4321f23d75482d47cb1bc2edd4437f4fd1a6ce475b1ee8df014c3b078bd61f0485f9142e5df0713aaff6f1b9c7fd23496b5fd479e⟩,
 ⟨31,1,0x4c9015a215aeef17172bb84f396f629e71e37ac71796df2decefc4fbc6c81bc14bc41614aa330987eba8966392a36aee95ccf1dbec3b3f46fd5a4c5554a2eacdc6ac0b12a97e760ea1b5e3a5e1e6fde3641d7959305584d7322f9d7696ca5a50c4352cb142bd7088a22e2b02b763cf677a60bd48777dc48b⟩,
 ⟨37,22,0x1c2ca9a1de43922a7b57afcb1ecd1b371ff5bb3f94e95889d343bdc2b113f94e97feb75b371f963d9a7a4872454f6877b8595370e91ce3153d03a0a4c5889cfeabdf93cd31df4d7ec1ff1cce902e0863dab30ad2240a58fb1bf663398de73a88e9e9fd85e5c2c478595c720d20dfb6d6834837edae3911e1642f2e167f739d4474f78cdfb319c58fb112055ab30ad31dcce902e09fe34d7ec19a63bdf939139fd575b27a0741498c561d239⟩,
 ⟨41,9,0x15ae6e481b626be5fb53e4f1de2d5604219e391bb5be8953f4c508e7e769bacb3d5080a3b7d6334c7a3e2bbab9256a86ea5db7bdf1b668a03f37d9c95a826c02d7e36b5785839814b668a03ef8c595592d8f1be3aeef891417646e218becf0ad41cdcfec6be1b9b0a26fd6fd1f32c33aea75dfad3f81fcc036b5513345d0b14e9928132df62997d8d6410df240024faa1d3a1366187bd1bfb2b27606ebdfdea1124fc5c790d6559bda2dab73d5fdc167d3ee571e0444e5bbc6a2222ba497beee0ad41cf75bae88f1e7724897dc268df699029⟩,
 ⟨43,39,0x1609aa92a07ca2ceb523e260e8d1aa799bc633c85a327c80c4e1c56bd82380df8c51e418121c8f5a523c85734701115c92c9bde780e17d02e9fb77ab2603429e189a622914273b1a4b0de384391315570de212c27539748572229d900507dd79e98078cf7bbfdea6ee0ce511f82ac40c96807bf9272a12afe5cf059f9c0fa632621a529cdf0b095ebcd986e2be57f0618313847a71f4fc66cf39b0838ee72a66672039ee18642053facf33fd16b9a7a495ddd8af6b646bc67620bf58c3443d0491cded6ee9a2d40ee9069e6476ca1ea6802d66e972fb8bd39fffd91a53718106e2263c8571eb4a4⟩,
 ⟨47,25,0x1a57b0bf83452fb8a1fb2280bd911bdddd649b57655ac785043c4cd3daa7e89aaa6e83c27e0ce1dde6bfcaba6619d51cc9f364b84c8ccab1215278f56e7ec3c63a6c1bfa0affaba984c0778053194909757d4f6dfdabb4327a8ad2949e4cf5d5596caf9c678029c0cd6859d739457f16404068dfe1b60f81124eee7a9d04c01d64e19f6c50790f0fe10d46c9d4ee9c2d78ea271ae60e0276b7d4a1177820d35e9531f77a801a3ed594f6591278c1ba4c8c1018b9a6fd3936f9d32fd45793b5ec89b2d747ab8b82dffdb28100e38ca84c18a9560fd747bc2cb203b292f6f06800d5fa09b61000b30046d7558bf648985bcf8270767cc82055e852ce756f648bf909ba09de7dd23dca6fc054c32e758577e07e3e495⟩,
 ⟨53,5,0x1f712bae0df5acc0de5f6f45a39116671df55051988d9d3edbb83edbaca0e5cb4eb5e29213c06d1baf71997086f946259cb668899f7b5c16cfcd4c23e6431acb5c52b3397fc61db84fc4e19b9ec6941b016391ddc93ff916ca6a58b182e7b1913807344d1f082f7d57d5a6893522771f42b655f2e3485565dcfaf6c50bbe8301af340e9113d146aa5add53d1566a22956ddf2636216b774b9617787e7aef4bb373c24141f240c92803c29d2a1824b12b43a6b9244ee3f7e36abf376ef93a2ec1ae2896b48a3f339fef575c6ed5a3c2bf88457c596c243bfb5d01bbd78ce0be9a244b97c37f13e6dd50c5dbc70c7bd755ea06c442d536fc40a51f3ce12534e2051b8b539cdeff205c2ab1f77c92ed471c6b7d92342c61435d8c86131bacafeebb27931e9706f3fff4e2c123d576f9617ce706fab51bee30c6f8dc006337806684e156bb442d6fd7abb5dc56d4dd240faa8b257de467993a197a351d545c19e6f⟩,
 ⟨59,24,0x1d7e21f65197bc00e65badb80ccfb76ca48b2757eef58a4a155c65cc56766f10d4ae56b66af6a2dd49de7c1843b5f7c9c59a76ee576bec25e7de3bcea34cbe5000d8d2d0fd93bbabf8abdbf42282edc7950a40f7d42b38fe7b1d42aebc4de147e44de7edc985bffcf7f7d36a17ec78bdfbd2f66bb41c614db58cf554620d9f327e6a6c521b25f99fac79ddd81866c3fa565247e0de45a3d70a79eea013307509fbe7ceb5f67cbbaa0fe3da53cdd12d053161cee449967ff3d09de7c1846d45baa900c36046ff196c780faaa2c19053d996ec9b7bbd65824803d1cb3b93a6d91d76488f721d3b7d2b55163abe33e64fcd4d8a4365519be4fcbddbcebe6f04170823bbdcbdbc946d08484639989f10991f8df130fa73567a99f2c725d2278b048a6273f7d53c569fe3c90df1174baa36f7ced4d412fdbc5fd8550704dce26e6d87747f53bc050fd344ed5be19e63869e32e134b1bd964b0faad545e54fee51ded7e91f3358b63afdb6f4c589d0ec2ba1caf34a185ddad371f04add5402c8363ab28eb78c2291d7ae3257b0d316d2e69c5cbac86eead51a422dbaf9c82b94bbb6576f25d7db88e85dd50e2391babcf8308daab7527⟩,
 ⟨61,21,0x7b8474c9d84a041f50bbf7382804e8978aa033780be8a400c8bf35e27dff7c60d0508cc2d2fdf4933b721564cba00a22c46beeb56bdcab87a140f6158b7d3542ce47575a2e88dee8e81e45aa8427f615f6fdec1445136018f82d4c829f79cb6f900b571959dbea928c8dfb08e82c1690daa50b58e04919c04b54ca9cd2aee6795825727a61df8e919b15b7c3b0736971ff8c9938a6807014a961bad805ed04d95a79b37def0b9e67540407e4be016a342342bf450cbadd4014b1f49a7ecc0577c3e5695e11ec6f4a321177e005cd4ef30765fc0ca8286d528c23a0b05a6a6df4dbc80f9ddb576528cdde92d8e8151b55bfaa04f86edc7aa02bfb0ce154ec636185fd4c1e04fd7c49bd44c368522644cce28584fa7757d12066d3237d4d2922290ff53faebfaf3238703fdf23d67e89801badc424cf8131d29de0d694a93e367c67048e11c3943e676d9ec3e1022593e8df2320a03d304b83fe6a31a2d59a29437f2cde39b32839afe7e56e4d28133ea4b8ca443698803bc0825ea6a69d8dea58414b64f5d5deba3b3ad2121ddb33949d5aee311e22801a72e645c2af4e61d60aa15e80489ea4c7a19307214ac94300228b6fd7ca2f61ff66a8fd338d3e6e97b51fbc01c4d16f1cf71129ae9df6b9ed3bf0⟩,
 ⟨67,44,0x96d039f41323a3b151558fae71e00edb0cded3c0fa44e34f3d3c13f56413df76e3871b5206396d017f3fba9790ef73094ef7715f2ed50a2f7d5ef1dd85a4ed87b97db60a1cd6ca63d7e55d9ffceb085bf18041c20c0b92235b3f86b0995dbf1d5aeb7a65b776fade3f8c7324e4d6ca63d7e45d8943d6886e40a9eaccc189d8deb9ce38b3e02fd7d0b9c9fda9e3f76636e4ced1d1a6a2897986e87f1774f77e298f5f9176050e6b61270f9cc1eb6f1a9c9238ae696e9f2b82e9a0a6be8bf75db35bd2df592c04ead20761efc5d8d84f00e2b71b24c0d00cdf054f69db1ab3edfa237c559b8c795ae39c4ca973f49f48a379bd51e9b2fa461b953979b2d79845d60c3a570d71e3c0a8b9622142becfc2b1f05772f714c222cf16e1fa1eaceeadc1096060a3ca06d5be81cde37ddc8a0415fc8e7ab8dc965797574417242ae0b241b99d53dff11aeb01df7eab62f154c67250ae57adad596548f6be0d420fc3f832a6111678b70fd0f5fb606db76ea83498e24a589d9c0fc86d137775e8418c1f66f635f76ea7b6b5d3c43d726e671342e0612050d50ac837f2fb4d34a137d2ac7665e1830559a6f88b573287a31e2216b08f704974cc8588446bbb3163faade9298ef0f80aa95840ba25e6aa6cdf29b2a58db579703fa95b7641fbf1b2ab7282b054defde723dbc8513241587d3e963d46a525c580630479f842034a4cb685682ecba2731042f149eed842691184e8f4d93fd7f923a4abee8fd9e64d9d554357973e6c97250b6a13a62a3465e08e4735d0d6⟩,
 ⟨71,20,0xf697c2da1894931e49046848ffa128cd02fc1c9ea14d214d36529b18342d823c4c2f3e249a637611f0d83ba240413303874172a7ad436b4e0065fa0730c885ff24a88135cd5c08fd9679579012717795397f2c1760f749b4fd241787f22b2222bcf59612dd8364de55542715bc750f95e5fcafee0a0dba8cfcb4cb341b35d81f8e3ac51298cb1551aada22f00500add3f4322affcef588960e1b050cb4d7919d8f315d1f1696b437eb0e8b8e56a649fc9b08ec85961a3a48796f79996c241da177b76ccd5b54569128aabf386253bfddcae00960a9ce66181c0bfb42bee7f2c1760f749b4fa7298e6b3b0d799170180c5621d3b4cf1cdce6c0a9bf9215c086b88753c73dda86f291af65cef194f67a5c2d23dc3aa2ac8424b2ac82e22749bb120c705645a9f8f7464f52d629399604bfe9ab4308c3d892c4f8cdebfa5ed9ba862dac167993ea870026df16d5cf781d80239effede1cea4705046b3c6b0e37be970073f629ea6ea146c55229e7740f1e30245ab5de04adac4145029cec89708bbfcb4a955fd5eebf3456b0b02827e75ee4e2daf38483410e87ce4e2459627a5160e960ce9d298fa5acc1f749bb8df6069ee6bf7acef02c4c993028142edd1ba1f51c69a73ed497ac972126845ace964f9a74d9baeaebdeee2805a5c72ba3acd1b2d488a3df3bd16c3a0515c4e3002587c5aed9eabda68a9027a708b5a307deee3944724e0b5ff990b6e058047d7696c56dbc32a701d815d88bb0a61a1888c10538e19a55058d48095a1b81b4dd96c49fc2106f51e50c16efa3e48ec3bdef5894e8af4fe1c04fbdc6ab8f81e014d9397df1f910a8c784800873bebe3a2053a51a49b870cc5a1a2367c1769eebe2af8f553414aea7933dd⟩,
 ⟨73,16,0x81ac21deab83a52acc4a8df153c7559659ca76b52a917e66b5d41428acb044cbf0ffa9596ca08b7b55a6e04985e53d0338656785940a9111aef04df829ad08ba0cffb778505bec6e0a867d595e8bc7572b79733d2db6fe18a16cbba9adc1eeac88b5be7f98a83838e247d98c0364c41b1631be3279f161ccc35d6cfe7498e6d8e7d74f8238dafebaf3f5f75f6a66d21c87d3343705fe7f380d9543dca54984fed0601245e6aca6d7ad53f70b1265c7b58ac9f60054e143ac280639b31b0bc92eb1b4405f9367eb1a6ab3752faa2e28f4d50ebb2a4b64a49f1ea13bc65c7ae46b8cd161ac906792f4c64fd3facd70dd9c98d7df61fa39cfe6d9d2f86ff802e06e297a1fc67adf1c97b9221f61eca156a1c0f462c5ac477800d477833e98da626d06a2de7dc92e2b810135276a8878f79ffc8616011f5585fdb6fa440c39efc4ded8921784f1f10f39c7188ea02543f0f310d9591ab91d2e00d2b94c348a49a35838ac836216e87c332bc0056c846351cf6991144f133d85b948cffd2bf943cafa1dfe32c0ef1b949c1c0a25710e057dceea1ac3338db38c973f9b52f65dbcd4ed80754408513f4c95a8f2243e5373fe865802708a04b1034c40a253569577857a0b090fc1114d0af226ec7303eff50bfcaa8680d7cfda6ff95559d7f1fbeed04448f58b768318bbafa8f5add9edfac6e49e52dbb06bc8aa45f99ad75050ed6b72995575d025aae397f1ba6745e33bf76caee10754a9a7f7702fbb9659bce4838915d7eb416f7f40689ec3ad2f4f742de3c7bf140a5fc6012fd8b61d2db10453a8302f15e19f82ac7df352cb6d2345f8b49bd33f2bd073804eb878e8209813983347ecac8952b7b367ba225091ad61feb758f2cb7b1a91550130f9420c5b8f629985a4f8a97567ba2aca0657883e7390e9eedabd772ba5a53a280a⟩,
 ⟨79,42,0x35144d881826efd574b33fb20843b2abbfa5bd98f08dd38bcee33a674f7cf267fa443a5a1004ee95b66c1bc39556e3e8add07826862c7ca86f1504ab5cbadffcb18e79d0d0316ce79afd979d22e8901a67948bd55e5a7c49aa153b942e1d1fde1f99d900ca2994135b005b5b997e4abc950c3c61301ed1510392e787e55eb903b9fd60e953d4be4b06152e8d042989a4f107e7df966dcf65d8be1e0ef4e3e3970848b02bf8f037d0c743497e9ba0199dbad2bbca6adec0dadfd8a4d97b6003daa96da60bc391d22082783e509dfabb82a4abdcdac2c80ff31a3cf50f836221b005a3eb7c738e72c33d0f71a4ac71d62d81e0d838427f8645ecc520fbc72ee605fdc9fb1768d0d6dc0e6d32c03423e1e0b91643134763b2a3c9126e018566f264bb85790b596bb6f59d5ea5003737828e408e44cd309be6e6b51cef6e12a292efd7408078db2f0c84ed3753b44aca4e1f6e3c1315859d10b47bedfd1cc1aa74d1d91a929fbcb2e2d61b82cefa7d10bcd5af256d7d4ca886ce21ab0d0eb2fbf2552910e9684013bbe7933fc65bd915b36e6f675bb56421e93e56f599c8f481195a49a161dcf6fab20c2305252b93b5a61c022b073e63a81521935208ba686938f74babd60188ae8b2a280898e4b4d52a785f2f3829abaa125b515306c27d8e74935dd31554dfea275ddae509f4e18007da66de36efc66a2a7549e953b206eeb7bd06b62ca7cb7577fd3846e8f20e36b824908e8a5aa7eaf29edf8c81e7497359950fdc4eaafddd6fec37ee5d7d49626fef2c88dee2f52bc789353df4d942f4230b42b2c1f15d942c770d050bca88fe6b734c5aea0332a694f9f264fc47f5e8a512b2b25833fc9b6d624298003f4bc40d999de61a27f5bbe61654f3d052e94718bc9502e7b81e71dc6add647a9bb2b9d3dd35233c47fef99469dfffa03785db8d5bdb7427d65a78c9d0dcf91d41a658fc1640223cf8e61a7e335e8b6120c18ad09782b35653fa3bf6250ed699303f86ebcfac6d7b716ad5b7e950c5b4a96bfc2a51970c71788a47e74d28c940c8ee57020a3d8eb4736e48e8d747a0b7e2acde529d6ebddec84800483ef0f8126⟩,
 ⟨83,13,0x75752edd6d5e135c2d571562c4984b9ac9928bc85be9bc28dfc2f893e8a6885e8f41f58400cd7e7d1a2dc449ca2e10b8ff07a4814bfb4edf3a4fd6cad3932a9688191df808cf53a8fc5931185e63f7ae37f4b1a8754ad41a16437a32d0b1a6ebaa7da63801b169695ac88e57e98e65b9f7c69a8fc27f068552cba17e61f48cc0bc9987ff220bb3290fafeb41f5eda232a3c7aabf1ffe6c2c68a8aa9fed71f9b3d7a0878d12120b83413f0cb2e563450ac1a7db08ea8d2c4a8593257257b6dd39db7af80c4340d0e7b8913e17d57a92910fc6815d122001b9bf074880ab94b02de5a181271efbb3fb6c9b4992f0ba32ca7baabf788cd7b81f489f7f83ca815022d52833feff0d5bab58fe446e502ddcf4cd57d7a536181c15f7aeafd4375dbc0a7aa537ae484fd1bda14cff1bf785bcda696848e7155743473e6d24463240cac82d31fedda1590ea999413c9d1c6686a70fceff5be9e3965625393d873b7d79e34681daed29f94fbf5284f2979cd89b2d6d4d8ab893b5caff4b9989d1f53d09b7333ccbcfa498b735fcdce1f854614d85ed6154629334f6da2ddc3de61f4c1af0a0d01da8fbf01aa6fa01ac91dc2a5d75217b2843f14371a8c64d8259029b05986552c8621d472fbd86bee2fcd422c9855af0aac8eccb71fb4bac32acad05edc2ef81c5ca6c201430a757852af365dea605c51e8ef0ae2e78e6376076a2ce7d0c9eca526003b79dd75217b284035923b8548189b63ec88b16458a814de3f8622846ad175ed38234f9b792adb7469331a7af540e0bca28edae72487b4fa23aec3bf0e8ac9fab41737032b64ce4d1de1827d0d2c748c065300787ba712a7d1b5b136f3bc5ab90a3f139e0861d8f76f7685062812a0a187c0779ecc980e186e9ba191d384373dfa193acdf6352d8fce0dd47b9f3470267d1a1f69a72044afcea47f3e1b76e2ef53eef629c90104509413ef6f8f12f95aff7a05bd847c81eaa537fd1f5194c60300c390ccdf55b6bd618cd3524ef4e0dc3ea46bac593785cc6d1505d1f38d69e3f9b2ad385c028c9bdfc7178dd74f34175f8e72d861dd5c7277e61fda74a558094caa1ad20ba065a974015c5cf29da059ceb306b7f3dc86255b568f7a58559f328f980ec0d6dde3ad9d45398dd984d80e07506a545faf066e905db1e5af88876223443a0e34a978ef967112751e9725d02ac1f771a144a983c⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n8i0 : (stored1n8.take 14).all (genuine 32 (-8))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n8i1 : ((stored1n8.drop 14).take 3).all (genuine 32 (-8))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n8i2 : ((stored1n8.drop 17).take 2).all (genuine 32 (-8))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1n8i3 : (stored1n8.drop 19).all (genuine 32 (-8))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1n8 : Valid 32 (-8) stored1n8 :=
  convert ((combine (n:=14) portion1n8i0 (combine (n:=3) portion1n8i1 (combine (n:=2) portion1n8i2 portion1n8i3))))

def hit1n8 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn652 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-652) 396=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn256 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-256) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn242 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-242) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn228 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-228) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn214 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-214) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn200 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-200) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn186 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-186) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn172 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-172) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn158 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-158) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn144 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-144) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn130 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-130) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn116 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-116) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn102 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-102) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn88 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-88) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn74 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-74) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn60 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-60) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn46 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-46) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn32 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-32) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn18 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-18) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atn4 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) (-4) 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp10 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 10 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp24 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 24 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp38 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 38 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp52 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 52 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp66 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 66 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp80 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 80 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp94 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 94 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp108 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 108 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp122 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 122 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp136 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 136 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp150 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 150 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp164 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 164 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp178 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 178 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp192 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 192 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp206 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 206 14=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp220 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 220 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1n8atp640 : Ark.batch (row 15630000 1 (-8) hit1n8 stored1n8) 640 13=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1n8j0 (X : Verdict) (v : ∀ y ∈ hit1n8, X y.1 y.2.1 y.2.2) : Pane 15630000 1 (-8) (-652) 1305 X :=
  (stitch (l:=(-652)) (n:=634) (r₀:=(-18)) (m:=671) (j:=1305)
      (stitch (l:=(-652)) (n:=508) (r₀:=(-144)) (m:=126) (j:=634)
      (stitch (l:=(-652)) (n:=438) (r₀:=(-214)) (m:=70) (j:=508)
      (stitch (l:=(-652)) (n:=410) (r₀:=(-242)) (m:=28) (j:=438)
      (stitch (l:=(-652)) (n:=396) (r₀:=(-256)) (m:=14) (j:=410)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=396) (b:=(-652)) (by decide) tested1n8 survey1n8atn652 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-256)) (by decide) tested1n8 survey1n8atn256 v) (by decide) (by decide))
      (stitch (l:=(-242)) (n:=14) (r₀:=(-228)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-242)) (by decide) tested1n8 survey1n8atn242 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-228)) (by decide) tested1n8 survey1n8atn228 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-214)) (n:=28) (r₀:=(-186)) (m:=42) (j:=70)
      (stitch (l:=(-214)) (n:=14) (r₀:=(-200)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-214)) (by decide) tested1n8 survey1n8atn214 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-200)) (by decide) tested1n8 survey1n8atn200 v) (by decide) (by decide))
      (stitch (l:=(-186)) (n:=14) (r₀:=(-172)) (m:=28) (j:=42)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-186)) (by decide) tested1n8 survey1n8atn186 v)
      (stitch (l:=(-172)) (n:=14) (r₀:=(-158)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-172)) (by decide) tested1n8 survey1n8atn172 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-158)) (by decide) tested1n8 survey1n8atn158 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-144)) (n:=56) (r₀:=(-88)) (m:=70) (j:=126)
      (stitch (l:=(-144)) (n:=28) (r₀:=(-116)) (m:=28) (j:=56)
      (stitch (l:=(-144)) (n:=14) (r₀:=(-130)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-144)) (by decide) tested1n8 survey1n8atn144 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-130)) (by decide) tested1n8 survey1n8atn130 v) (by decide) (by decide))
      (stitch (l:=(-116)) (n:=14) (r₀:=(-102)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-116)) (by decide) tested1n8 survey1n8atn116 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-102)) (by decide) tested1n8 survey1n8atn102 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-88)) (n:=28) (r₀:=(-60)) (m:=42) (j:=70)
      (stitch (l:=(-88)) (n:=14) (r₀:=(-74)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-88)) (by decide) tested1n8 survey1n8atn88 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-74)) (by decide) tested1n8 survey1n8atn74 v) (by decide) (by decide))
      (stitch (l:=(-60)) (n:=14) (r₀:=(-46)) (m:=28) (j:=42)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-60)) (by decide) tested1n8 survey1n8atn60 v)
      (stitch (l:=(-46)) (n:=14) (r₀:=(-32)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-46)) (by decide) tested1n8 survey1n8atn46 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-32)) (by decide) tested1n8 survey1n8atn32 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-18)) (n:=126) (r₀:=108) (m:=545) (j:=671)
      (stitch (l:=(-18)) (n:=56) (r₀:=38) (m:=70) (j:=126)
      (stitch (l:=(-18)) (n:=28) (r₀:=10) (m:=28) (j:=56)
      (stitch (l:=(-18)) (n:=14) (r₀:=(-4)) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-18)) (by decide) tested1n8 survey1n8atn18 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=(-4)) (by decide) tested1n8 survey1n8atn4 v) (by decide) (by decide))
      (stitch (l:=10) (n:=14) (r₀:=24) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=10) (by decide) tested1n8 survey1n8atp10 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=24) (by decide) tested1n8 survey1n8atp24 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=38) (n:=28) (r₀:=66) (m:=42) (j:=70)
      (stitch (l:=38) (n:=14) (r₀:=52) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=38) (by decide) tested1n8 survey1n8atp38 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=52) (by decide) tested1n8 survey1n8atp52 v) (by decide) (by decide))
      (stitch (l:=66) (n:=14) (r₀:=80) (m:=28) (j:=42)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=66) (by decide) tested1n8 survey1n8atp66 v)
      (stitch (l:=80) (n:=14) (r₀:=94) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=80) (by decide) tested1n8 survey1n8atp80 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=94) (by decide) tested1n8 survey1n8atp94 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=108) (n:=70) (r₀:=178) (m:=475) (j:=545)
      (stitch (l:=108) (n:=28) (r₀:=136) (m:=42) (j:=70)
      (stitch (l:=108) (n:=14) (r₀:=122) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=108) (by decide) tested1n8 survey1n8atp108 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=122) (by decide) tested1n8 survey1n8atp122 v) (by decide) (by decide))
      (stitch (l:=136) (n:=14) (r₀:=150) (m:=28) (j:=42)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=136) (by decide) tested1n8 survey1n8atp136 v)
      (stitch (l:=150) (n:=14) (r₀:=164) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=150) (by decide) tested1n8 survey1n8atp150 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=164) (by decide) tested1n8 survey1n8atp164 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=178) (n:=28) (r₀:=206) (m:=447) (j:=475)
      (stitch (l:=178) (n:=14) (r₀:=192) (m:=14) (j:=28)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=178) (by decide) tested1n8 survey1n8atp178 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=192) (by decide) tested1n8 survey1n8atp192 v) (by decide) (by decide))
      (stitch (l:=206) (n:=14) (r₀:=220) (m:=433) (j:=447)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=14) (b:=206) (by decide) tested1n8 survey1n8atp206 v)
      (stitch (l:=220) (n:=420) (r₀:=640) (m:=13) (j:=433)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=420) (b:=220) (by decide) tested1n8 survey1n8atp220 v)
      (apply_pane (h:=15630000) (g:=1) (k:=(-8)) (n:=13) (b:=640) (by decide) tested1n8 survey1n8atp640 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1n8 (X : Verdict) (v : ∀ y ∈ hit1n8, X y.1 y.2.1 y.2.2) : Strip 15630000 1 (-8) 1 X :=
  of_pane (span1n8j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset1n8
