import CedarSieve
namespace A366724.Cedar

def stored3p11 : List Ark.Mod := [
 ⟨5,1,0x1bcf739⟩,
 ⟨7,3,0x19a4beefdbdd8⟩,
 ⟨11,7,0x19d0b69f2759d296ace3e0f27accdc5⟩,
 ⟨13,8,0x1bd5d39b0584fd46a1fe38623b2c427b57ad9164e01⟩,
 ⟨17,14,0x1dc3b26ada13b09b577fad8b831b8fed56ec7c65e9192e75b6333a4ba8e16f9de6b9dc1a2⟩,
 ⟨19,1,0x3be3b0af37eef915e6fdadcf5183ec510db99e79fe8e6b9ec0cedeed5f63db6bf91623df63dbe6c2b483f95f77⟩,
 ⟨23,6,0x1bae5ef68564d04ba8c0187c7c7ee68bc084e52df03fc5c92bf7fc299abb6ee4d411a8ab40e728cdb48bc91e2556938d08856191ea217f3299c916abbcde983545c9e⟩,
 ⟨29,13,0x18a388981bcba61d8c79ae3a680cab091ac5652cc9bf1576eeedc0e12224fa3a3bc9b2fd369c5890596c099301caae172e5d31fc9ba1304d260d6bbb92d7773b4e1fae368b289179cfc280f656a1f2e33d5d3eccc8b6724d7256a34eb7bc72e78eeacd210687850341d⟩,
 ⟨31,21,0x1494a97ec6d5c933da38cb26201055ced856b8e2c46938092a5ce1b75fb80c6b4fad4dd14a3b1f846bff8e0764031fb7d855bb2a454c8ada205ab2a9b01a086dacbfaa43505da340f4aa0385e658ca977b3a005827d4d6e3ebf3defd11c58a099d2ca056aa73bc6b34324575f941775218966e026d8329ca0⟩,
 ⟨37,32,0x17fbe42e5505aa0bc725343bdc2c9505e390170b956ff7cc69faf2cde6c27c3ba2dd4cd041b56f70e5c53168c9becaed135d23b8e3ff290659fb3fc8b2af93e43c5c7cd6b7be7b3d54fdfd0a8ebc12e4eaeb6bff1654d0ef43a4738c56aba75b5c3d70d574eb2c3a4738c4b2a6877bcbadaffc9d7825d0a8edf3d9eaa7f1f35adefb27c8782affc8b2cfd983e38ffca5da26ba4728c9bec98b72e2d5bdc06dba99a0a6c27c3ba2fd7966f1a⟩,
 ⟨41,3,0x1b87961dce0ffd94e43672ed3b6c54442982a7aecc871f2f3b352db8b84bbeac87e8514295e9f2b721b2a1dd8ebbc891cdfeb9eefa78515c0df1924c7dcb8f666c406f61132615a9fa78515c0f5534efd040cab8ef5baf11c908d5730fcc9263ea56ea2f9b59ec233d7bb0ff5dab03ceaa5f66b19fbe6191c1a53d6122e9b1717204f37807edd01f2113d7c0a81f601ae702ce920ab3bbbf1ce262fa37bcf790d73ed0194f4ea3f45303b773bdb5d7f946ed52d44fd0c6916a22145fe8a1ea57c64b31ff96955da35815bce30fb9025f807b3⟩,
 ⟨43,13,0x1733b2e2461bffb051cf52e4414082d8f3de23728d461f94cdba6c07d4d5cc8b3ad35c940a0549db7ae05bd1e0da1bc08b0dfda282d30d2a097723caf62f79594863b3223b04093085a1d9e86e77df4ab5d720cd2a4f3b39d550ebd95842e9711100b81329a33e2cd1b25bd8f4d02c07aa1156bb7af6dbf31122bb5c158d077b4f6d8c25ec275d6f92aea3149b7cf36c69f5337f462bfe539b989df42a559887defa75d6558ef74d0f543f97e9e2b556315dbc004f9dd1dcd3228c8c5c09db71c2edc1cd8daa73ebbe894d35b0737e04f9d1101c5924ea2c26fde9bb7e83c26c8db7ed14169b0df⟩,
 ⟨47,24,0x1c7f0146b8535cedf7a840791a024bc0a8b6b5b521baa8b94a13ab917711364237476ad059fbb4ba90e2d065c3c8305ba2adbae66738a2d3a78298184d621da20c181233199a5f97e1dcdca8abf30b2bdaa8530a9065c0f54303929142c6ff35cb8873aebd4526df3a65ac9a1c4fc15907df257f7b968d743b5dde6f8feae408f09ddac05220bc2fdc8bda7112e6ae95a582f1087c5035a7832e966139446fa01fb3d62d0625571c54456592ba2689b4c77e3d28f347620d6cfe8cec8266b8986c12a972d556e255106d1b85a1e5deeb6528b696bf5b95b249827a9e9bdcf2da11d97d47baacf7eb0131dcfda20a090f5a77e21a8d93a9ae57c4b88472fb5b0216a3128277d8bdfae1795fced2aa1b58ac3bd5767⟩,
 ⟨53,37,0x1bf6f861e1ea4f2fa56b55a366858996b8dceea0d2dfbbea3cb752a38d21e3b67f6b177e383c53d8e628daeafb7d9d49dff175f4d725eff33bc65e6417d7c529bea6d8f96223995646744f350d02124a22d1a0f6c817d894c4c2aa2ae6a786bc41d4d0672e82f9b892c41a3ebbf6725f25640fe2479c01655ee1befb56be09c63458edf6c3e2b45277efb6ed703303aed396a77df3d1ab6622e1043eedf5736332b48bf543aa04af55abdf2c9b3c3378f254794d56388adb511ce85e3a54bbf9e1683ad14f2d2cfe0ff26806d387b84a3e93232b2a6a5a4ef69b9ec73396d8c483c6358b7680825551132b04309adc46c4236d7fe6d8acec4f761d68dca740b427f3dce256c7d3afd1a748a6009ee4f0bda8005c6cf764648a6df01cb446a71b1cda887e75a75eb4421da07de49a7f2da70f3aa90fcd2dbcc2656a95833ba2e119de1fb19b3e18070436921e53e07be69fbf101311fe8b70b4861b5f61c6679⟩,
 ⟨59,8,0x180809a29db3e172c8db5f872ee55a6c89482601f0baeb8726cc94f235cff9daa6ad67035b1636524593abf77e21fd571d7da705a5e61cb52c09303acf1d37635e1bfddec12f563c4cbeae1ea9bfb9c5f2a1df12da450111d9a235ff2d80ee97bbf29cbbaca475f9e237283bfd8fa590516d645648974ed779ca59fe2851c00e9eeadb9a2ebd60bf5e390ba3e5b9d1897b1ad3949733297f9964d6c1339e8b57904705852b5509761681a54d33a38b0e56a06cb071e57f68353221533418695df054757c4c0e7f65be66d1999d36615cf70e4d9929e45dbe95aa8b1d5f1672e07fb959912abe6fefe63f0649d2129c57cdfb71ae62d32126283de0f1567dca40a8b87ced7a821fb487029f6dc2c28173d8436bd464224f829511dcb9ac03cb6c564e1e71cee9ead6e257063a56bfb9aefb64d8696c3e229f70f3a18b4ccf7679ef4cae83dabbaa1c4723753a22b53de3654cb4a9641b1d59add5401199b8a9864e89f0611b516ea4efbcae201fa643c542a5fb78bdf3b5350093728c06ac633619dcc4f6f7bfe340c2b1baccbdb3896ea4ef3e0d236a0b1df202529fa993235d776867e2456d9f5e47c27bce36a2dd49de7c184⟩,
 ⟨61,7,0x1bdef09b8c31662c03b0d684bb7de9f43db84e048565a7c101f92f805a8ea85d090c6247450eda14a41405c82af3f5b9406a2f12af2674c7751e1c5e8f782119c04907ae55acc88325906745264536718a98e33d1746ead7d1c74224d25c2eaaf02310450fcb63abc5d27585726de2cf6a972ff5df5ed6a8c8b4c3b67242f89f959d1b4fc2b5c9747abf933c6519202b991cece3f91e7feb054cf883a0bfd73c05906745256644194c7070d517fd0f41bb611ecd051f3f8bea611f02ef12fc213765cd14cac5eb2af43b1838b048db00bda09b2961ba9df518b6c2c6d526f7413e13964cfe5fb996432dad450383459ab458c567f1beec3cc23eda32a3590181e981671869cbc223fda4b66670d0cfd783f93e38cd573901e0db7f794304dfa914f2c49f6d018441fff4e146d40537894e7269a30c4cc94c3730025dc5a448678362196964d927255e7e6f99748f826fe6dd562ad509fb62f0ca23eebe73aaa30c391ea8256ac54029c499e0add2fd3ded9ea34b4849c563212c60f898600ab2eb8f8a61f6a8d821bacb2ac41f334d0c516b11c577ef6fd28e13dee2ba547495d02d716f1a8c0cf58825845f8905a958a223e2da081ce7bc47c987791cab40b9209152f218f91a3fd9b98e6f7e2b7a5d9f2⟩,
 ⟨67,37,0x195304a7cf5f4b27cd3877d45c15031521812229194339fb9663f6995fa50bae97f70ec134ff7d3b67dd744de4608feae6e3f3851486a46c9ef540ef2504c8ae64a516050b974a25cb92f95a991d1cefe5904020da5445804a916fffa8b1523c9ff35b47d28edfbb96ab0ddc775eef0d967482fbeb2e69bb612e2af271f698d6e0d848279e473396578b0cedefc52a70a06e89faf194dada0d7b77cc744c65e9283adae0416a51c7eabee3104303178a4ffb9f730ae56bf8ef8b2224f7f2fdcf62a8f23d49f7233ac11f78b79496dba9186a536b38503745fd78de273dfbd9506a0a7af3ec1bb385c0daf4a39188187f41226de765911a6286415ad497bd4d0f7bf96b66e98766f996c16802fb228ba604c669bb2bd62707f2ad9d87ec83b08eab3c750ade3de0199bfc0bb36b8f963912f81e5bd9bccf0c32f52f0196b5cce6deaa498c185bcf99fe307149b17e01756b6319426af09029f0f2dabc73010e13b788c1fc3f042b07dd9be65b05a00bf4c38e3a60fe8667e14601b7be242d2c9259ec78c5d241de21ad0844670f8f07fa0143dcbba3f85d867a3f766dde4260835c661cff555bbdfc073ca63d90cb3d99c693b4e2559afd31d16516ebc8248f85db1014e43c0dd13f5e329b59caf3e0c8328c9d167ac9ac2fee8f6405e5345d7985ff6578eb0ba133bd6794267d7fed93b2922dcc06c4f74ce0e5a4a196a24f53974b4e2fdef3089bb55d3889f8346f3b5de9bacdfa76dd3906c51853440fc2ea59575d7d0212ada07982863be74d206e2f2⟩,
 ⟨71,54,0x1eaeedc58d49c38f481c4727f918e97ff3e3f88ada3f321135dba9b22506add414cc5744c2856111cee30d260a5724c626386691a3df09ae91f6dafaa08ae46add0b78de11cf620bf90421050214c3f4f99d22916621d818828875cb416c6712d85f7c9afc3866cdb58d6757831b9359d2735e65b515ee9970a4ec21411646e0f7f1615d29b984051acf046d27d35c3866cdb58d66f935efc6232b84e3e5b30402728aa384d8ce3cadc0fa12ee02bf99c0fb990db7b4cf8dee77356ea0de146fb0b4c877b7e2a629bf756d80233dc0cef38f36c4ca0bec587da72916e8c5e0fd120d88e1a44bd01a0afdb4a0aab3f14cda4e5e3f8320935d21fcea36909333dfdd6ab2ef8c080ebe99eaab0a68b63599b8d7274adaceea10921c0132f19188b81582f116ee493dcadd740a78c20e9b8802de661a46afad410bffdadf185eb56228d829effdeec6e098fb04ce054cbf047293f340785f552e8a111955e83a7478d9dcda0c3ea758863c608a8a8bef8aeadd182d004c9be955350ae85cb06aeacc4c9ddfc2d5efca0b3cc9f54380062dae62b04a100552d1a76b2d73b1e9b6f858a763d6dd8bf72f00ff20323981410f531c23f2cb30528c4ab63616b29bc4d725a03e3a140238e4d5839cd532b290273866014641778255128a9574f730f6734f5f1561a2367c1769e4cfcb9a773b67000a9b18ca60c2e27d9353758cb62fa7e02315682709051d49363462d6644eb8a2083390dd19aa82f0fe981777ae8afe884ae83fbd8cc2e5cd1eebbc887f847fc8a391f584b81229921dc585c7ddd7d23f8c4fc56f17a996053b8c87e10fbe9fea77b665a368ce754516301389379d3a80f5f789d06697e4674c4da13d244ca758f2399538bff23⟩,
 ⟨73,54,0xca8ebf9875364f0b2fa8bc0358d0127a1e05c5734a832274714eb47218fda27be74535937b0fb04aee28f5f1b556b06c08541b285e6f323890654bb25a690c232d4df523e073986413d42d557d60b7e8e87fcc5d17c3609a443f78d119af69e2270fbd8923f4c2892b7005db4f49cf4cac78254a471a77900b21e6fbdec22088a13fd95de01f2a069e2f7ccdaa12fd603e73fd4bff3129da1a9e146012b83987272f8169999ee58fb967a4dbd350794accc8337ee71251f5bd65bfc161c7b19d8a76c825e438b402f26259ad5ad47c67fae78de3393351d404dc11a26729d73938c3f3593dd59116b7cff29adc478dd70856f03fd9b15d38b46983ae68c3eab778b96b5942028272a9e59edfde83c2ec833ea6f1b3a637d82ae7beeadeff41c491556b77afda7b30e54100851a51df1649476da34949b2b11171c4feeed3a343ac0a74fc522808d8eed8e420757b61201de7efa0b1d868bc6c81c5aaab9e09f2fb93bb333f3f1829236c4a0a5130c668820dc8362bcbec9f1b44e841a6f4986fbf3cc29b8a415779dba61b6d37bbf52a885919d50ae9b0755610443385139c69191537432988813938df9afd2a9ccf51c955aaf7888df96a5717056f37facb12c6e7fd0cb004e11440697167cd4360870695d3a4c3e138fab0b238cbd7497c18480a448fe31ec1edee835b153b461432af30c03e452e0099bec70c65c444e658b7b618e22923be015f1a60d5747fb5c9e7d36039fcff41d859c2817947f0fbe55a37e3caef00f95034e284ff63374a10714c048d95505b7946232fe555146e721612c846ea662a5dc22f63e49308eb7f2346d3769d1330781bb44a44c6301774a809ff81d905e3192955f54fc4e5c1e43b706016ba7d83599ecf429b05420186482989d4d1068a390d3a69a4ec802f20a5c476deaeb4d250d441⟩,
 ⟨79,14,0x1506237968dc9d13fe0cb225d481835950b38dc42aba8e84bc510c146083807418dae65b018bc027227e8b1ea8d6381b6fb9d5edbbf159dd6c6c47cbe98d68ffcdf842198d08342cc93aa6307dacf9eeb2bf75575e123104e3c71d9e0dfdff09a97e3643f56ff931d94f5c9f018376ce386f5012c5cd11cf75c2de8ea2aa7df3ae55aa366d30ff39fcda88c8e98c65bde96f0556118681109b12c8acdd926f1bba7b2b0c3a11bf3bff584ab3a57ac054ea3ff436068baf8647fb9313bcb3ab00614ff147ffdea1734a5b6b7d6b868d00bc76b288b94437982ad5361c11fec3f5a23602df2c933d1bba89a6e365651a6df23861fbc1c53555dd6a1dadf7688023bf82a3a5e8553590e6dc59415a40a8a54b1bdf781e5b4ace506b38df7143254574cd9165117d3f9435c6ea3f129db21409ad507f2662f9e33539c0d14f498e4c8c3af761ce491838917673933825380972ce5fd396a61d9f1b7174e9863464215ea17bd60e7cc26ff4881dbbf3544e4cc5e12f6d3e533032a6b0171073a97b43ea603d6304d5a93068897e5cfb32c272703e9e396c8b6b1e1b89f970608076eb3432c44544b2963974c1a205cfefb192c32d248569ebae1a79845d24634aa4fdf4d70b0d584733b6c0819b8887163c47138ffda27f51e4b6b195cf8ed55387b06cdb52d477a693f20dc0db6bef451752d379dfecb70c91abcc73efc49a5e9193479418010a55e68e8fda30e4ac18987ffbeccefe2a2148546ea546b6f0557c2afff8259921c9103995c47e5e99efc159553fce1772d5f57ff6a09d2ab1837d3e42be99b46f7a49deb42dc86417ffc65faf6ab252c45e567f2be57e5006331bc9d1aeeffb9928ead99e69d1188736b1160feb925dc1b9c3a329050c8a735553a466718863b58253af2e7d253478f02916b04de98e85a7d33c1a70aa0f149391476d0ec74682070a2a7cdd449d2d3bb6dd3beed18b6c599a3ea3bdba9fa2f08ff61fad11b016d361d050d35871fdc620e2468662e1c87dd5089c218d79b165c97793ed1beee25bdf48eea7e2c88b0a31f52c8e4a893e6a5959518874dd5b0ca9e0dd5c096148b836e0b844ecb18⟩,
 ⟨83,32,0x1b6910eeff04bb35d067e41572511004f2537c6bed7fef077442d69ac74b43bb7b044bc6bc7c78a7df142c9cdb93e8b303eaef788e77b92cd1798a65f9dd3eb6b8965207783090a23316a39ecc88ab468d4fb8251d3dce6ab68facebf61f5de1c60ff321acc8e6de0a00acc565147fd54ee55d44bfd8ac2de2789c13d79b939e116520524da19022c34cd804c16094b6bb517ea509eb16c9b1bbf6b9852b7717a7bc47be4a5e367f8876f25d8ee5ec14156eeee2f1660dda96aa67a6218c85c77e96c361c3e300af4aae6f8f6cf0d12431f0c582dd232b77d9717b21ec275942a0b3917e8fa03ba0a2c3257acf4b41233aa9dd4a48782a17c0a4890ba95e6d7e87c74156b480563514173f52ec5a02bbd457ec45f9ab6e5c64a78daee341d2bd520a64dba1bc4280d0fd1273b16beb954591eeedff1c833d5a086936c8f26e639f1c84cffbdbf6127a284afb065036c41f9851a7205dd19c1c29296bb43d7a97ca46c4213b6db9f157e9954f2d99dbe9d8f1714999f6a502aa31523ce3f495aa37f5733ddc5f5281bc432d0ee88dabf0c8c143a55dff291cf594a95eb9316ffa346b9fdd540af3747ff8bc69564c070d29c61aff36df8a010f01fcee272f73a52ac04a6550d6905d5b733a4f71ce21559048438fac30c328677eabe53edee55d56cf096ef9868e53c27694fee149c2ffdb7404d12185df13521ed60571073bb62a8c4f7fb5a61777a79bce52149507ad2122423c763afc8b48272234261a116f6943eadaf6b1a059394014e52dd21ef26d815c26890c2ef89a90f620ff02156ec9b5d1e3de5b707cfa84a02124c3b636b61f523f69edac89247b5a6b4b4b3993139367c97164c80d3ed84754696254ebd7692d553bfe3d24aeaedd15fa703dcf81313fff7cfb893a0584c5ed0ba0cdbedc7a32a25e8199959012c47c8b07ea5c7de7bfc1fef99e9fe269e050dd2e3a99ba57749a56775e42a541b8e87fe67714367bb57b211a92536122c02851059152e9c18472c81c6e6001167e318df25e40562292bb5a178adc4ac3423d5bc370e5dda1b1ec35c4d1377d15c936b05e01c6b8795e863f551c051e27fb9948905498109d807dd99be7813fa2a0e82069980fb90f87889e8fc2c679d7bb3f6637f78ec51c72d4bdf52ce8799631ff70611c223a34f24dbfb328b6aba0077d856a78b40823b8c0a7f0039707b1f17083c⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p11i0 : (stored3p11.take 14).all (genuine 96 33)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p11i1 : ((stored3p11.drop 14).take 3).all (genuine 96 33)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p11i2 : ((stored3p11.drop 17).take 2).all (genuine 96 33)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3p11i3 : (stored3p11.drop 19).all (genuine 96 33)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3p11 : Valid 96 33 stored3p11 :=
  convert ((combine (n:=14) portion3p11i0 (combine (n:=3) portion3p11i1 (combine (n:=2) portion3p11i2 portion3p11i3))))

def hit3p11 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn1355 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-1355) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn935 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-935) 41=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn894 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-894) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn857 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-857) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn815 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-815) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn778 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-778) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn741 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-741) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn699 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-699) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn661 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-661) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn621 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-621) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn582 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-582) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn542 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-542) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn505 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-505) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn463 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-463) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn426 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-426) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn389 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-389) 42=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn347 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-347) 38=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn309 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-309) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn269 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-269) 39=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn230 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-230) 40=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn190 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-190) 37=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atn153 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) (-153) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atp267 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) 267 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atp687 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) 687 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3p11atp1107 : Ark.batch (row 32511000 3 33 hit3p11 stored3p11) 1107 249=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3p11j0 (X : Verdict) (v : ∀ y ∈ hit3p11, X y.1 y.2.1 y.2.2) : Pane 32511000 3 11 (-1355) 2711 X :=
  (stitch (l:=(-1355)) (n:=850) (r₀:=(-505)) (m:=1861) (j:=2711)
      (stitch (l:=(-1355)) (n:=614) (r₀:=(-741)) (m:=236) (j:=850)
      (stitch (l:=(-1355)) (n:=498) (r₀:=(-857)) (m:=116) (j:=614)
      (stitch (l:=(-1355)) (n:=420) (r₀:=(-935)) (m:=78) (j:=498)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=420) (b:=(-1355)) (by decide) tested3p11 survey3p11atn1355 v)
      (stitch (l:=(-935)) (n:=41) (r₀:=(-894)) (m:=37) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=41) (b:=(-935)) (by decide) tested3p11 survey3p11atn935 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-894)) (by decide) tested3p11 survey3p11atn894 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-857)) (n:=42) (r₀:=(-815)) (m:=74) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=42) (b:=(-857)) (by decide) tested3p11 survey3p11atn857 v)
      (stitch (l:=(-815)) (n:=37) (r₀:=(-778)) (m:=37) (j:=74)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-815)) (by decide) tested3p11 survey3p11atn815 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-778)) (by decide) tested3p11 survey3p11atn778 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-741)) (n:=120) (r₀:=(-621)) (m:=116) (j:=236)
      (stitch (l:=(-741)) (n:=42) (r₀:=(-699)) (m:=78) (j:=120)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=42) (b:=(-741)) (by decide) tested3p11 survey3p11atn741 v)
      (stitch (l:=(-699)) (n:=38) (r₀:=(-661)) (m:=40) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=38) (b:=(-699)) (by decide) tested3p11 survey3p11atn699 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=40) (b:=(-661)) (by decide) tested3p11 survey3p11atn661 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-621)) (n:=39) (r₀:=(-582)) (m:=77) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=39) (b:=(-621)) (by decide) tested3p11 survey3p11atn621 v)
      (stitch (l:=(-582)) (n:=40) (r₀:=(-542)) (m:=37) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=40) (b:=(-582)) (by decide) tested3p11 survey3p11atn582 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-542)) (by decide) tested3p11 survey3p11atn542 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-505)) (n:=236) (r₀:=(-269)) (m:=1625) (j:=1861)
      (stitch (l:=(-505)) (n:=116) (r₀:=(-389)) (m:=120) (j:=236)
      (stitch (l:=(-505)) (n:=42) (r₀:=(-463)) (m:=74) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=42) (b:=(-505)) (by decide) tested3p11 survey3p11atn505 v)
      (stitch (l:=(-463)) (n:=37) (r₀:=(-426)) (m:=37) (j:=74)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-463)) (by decide) tested3p11 survey3p11atn463 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-426)) (by decide) tested3p11 survey3p11atn426 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-389)) (n:=42) (r₀:=(-347)) (m:=78) (j:=120)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=42) (b:=(-389)) (by decide) tested3p11 survey3p11atn389 v)
      (stitch (l:=(-347)) (n:=38) (r₀:=(-309)) (m:=40) (j:=78)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=38) (b:=(-347)) (by decide) tested3p11 survey3p11atn347 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=40) (b:=(-309)) (by decide) tested3p11 survey3p11atn309 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-269)) (n:=116) (r₀:=(-153)) (m:=1509) (j:=1625)
      (stitch (l:=(-269)) (n:=39) (r₀:=(-230)) (m:=77) (j:=116)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=39) (b:=(-269)) (by decide) tested3p11 survey3p11atn269 v)
      (stitch (l:=(-230)) (n:=40) (r₀:=(-190)) (m:=37) (j:=77)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=40) (b:=(-230)) (by decide) tested3p11 survey3p11atn230 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=37) (b:=(-190)) (by decide) tested3p11 survey3p11atn190 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-153)) (n:=840) (r₀:=687) (m:=669) (j:=1509)
      (stitch (l:=(-153)) (n:=420) (r₀:=267) (m:=420) (j:=840)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=420) (b:=(-153)) (by decide) tested3p11 survey3p11atn153 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=420) (b:=267) (by decide) tested3p11 survey3p11atp267 v) (by decide) (by decide))
      (stitch (l:=687) (n:=420) (r₀:=1107) (m:=249) (j:=669)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=420) (b:=687) (by decide) tested3p11 survey3p11atp687 v)
      (apply_pane (h:=32511000) (g:=3) (k:=11) (n:=249) (b:=1107) (by decide) tested3p11 survey3p11atp1107 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3p11 (X : Verdict) (v : ∀ y ∈ hit3p11, X y.1 y.2.1 y.2.2) : Strip 32511000 3 11 1 X :=
  of_pane (span3p11j0 X v)

end A366724.Cedar
#print axioms A366724.Cedar.rowset3p11
