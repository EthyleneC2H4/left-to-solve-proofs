import RowanSieve
namespace A366724.Rowan

def stored3n2 : List Ark.Mod := [
 ⟨5,1,0x12b68ae⟩,
 ⟨7,3,0x636ac6a2ade9⟩,
 ⟨11,7,0xe6f755bc2dd16f8b7c56e2b707be2d⟩,
 ⟨13,8,0x11f0b14fa77bb4428ca351282ff98a184923284a3cd⟩,
 ⟨17,14,0xad93e2afed7f806f23f3738aa737efc663d35cba997f6d5d27c4b9d0fef66ecf5fbc7bf8⟩,
 ⟨19,1,0xa3d55b1af3fa8cb79da5ffd9c7089efed58f1539796742536f5d62db8bf78c4b2cfe32c17ad3264e814bbf61c0⟩,
 ⟨23,6,0x713256cb4599dd54eb1745d59db61525211b4d44db5f2d8a3dca3a3bb9c49b36c5676fff40d461992591976265010d5004539a31461b5114af2812a19ab53f1407ce⟩,
 ⟨29,13,0xe9e974f3bf309c28d5dbf94aaf947c00da88c04be4c66fab1e0ffeb3988703a227d365407b8cbe82ce2a33e299fcaea8a1d8714c09bc18883b6399ee23b531afa29179cf46e498f324528b1cd6559d50888b5ce179c231e845b06de3d7664b8cd43d6fbeaacec07158⟩,
 ⟨31,21,0xc8a436d5464731346035150c2833f61886cb1407c4e04fa4c1d7a949dbc57ef0b2d99aed55488847e4d24b7109fb7fe8039723fedb2c582ce71e77fc7582c4eac3c649412b19fe6fd3d908de5f0b649b2543838ba8ef07a50e53e7227ed9f72885aeaed88951bfe6a17345ad4be73c8c72cc3dcc02952d7⟩,
 ⟨37,32,0x1f0a2493dd97d4eb0fd7007098a1a6f359cb5d21d485c83f3a5fc23ca371aa8351a80a3ac0c661f81c22c64a79cb3a95a9a652155b6757890ebfedd1c43357e8706bcd6da2476cc1133f54062fef9281f1e899a238b88fb47ed147171143ae55f528bc4b522e49e29802459cec2e3853998719f2bf4cfec55bb7441866b39e9aaf8a942be731459f2faab48d8081076f11582ab1ce8e2538709abaedbd22c0474aab6a23848a38a51201d3d⟩,
 ⟨41,3,0x1d13721c7ede65bc2e20e99e36b76d88cb21c85b7935795f43cf8695fe73618ad12c617e51d1e0bf77e50c03e7973d87f88cf5eccea1f8b5f1bde7bd8be9ca092e681c64f56760bbcb29cee50b76b76d88cf13126394e66ee0050a7367fc589ff26d71a6f46a417a6fde7e04b72dd44546fc64931f529fe6f79d730737fae7b1232bac70362cfa5e8cbabcddc7f34497d3dda53d7bde66ab5d6852be32498fb7ef65c835c34aa9625291debdc5f3ebbf41032a6b38370f2c3b6b97efa5762aefc41c513f3dfb2f483fec5baa968c7d4af8c92⟩,
 ⟨43,13,0x199a2e61c900e47ee508888e341577a460d9c14e36dcb92976444fc3a372ec82dfbabcc3c893b2e208a72d0bee6e78ed6ea7f98527396f88fd67707a68985f4551d7ed5b20c716ed975cad3731f90969e4d97c97d876d2c35fe719c1fdeae31bd6e57c18fc09f8ad0ef66f2e1c0959c45c78ebc9e1805232102a8d7aa89872cbfd2feb182ec2efac0a2388c6df551fabcb20e3190eb825ef67c39c53252cdf458928ae6a4d5911982a351cd85703f8b94d6341a75852dc166bd6d3bb4dffe16d95b1458f793e5a784ca78e3af55516ff9c1e77c13bd7b5c7dca6d620eb0b7ff6234ffb2af7e065d⟩,
 ⟨47,24,0x1ae4ad3dbbb220a154b8428daa356ddb9d4b9397d8c8411cdaf03c1434c2788f9cc5396d837f415ff559a9713640d18d27078b7d99d6a364ea7be11422475a357256564d0e27e1b1cf904f471ad4a9fc9d80d452be7b80572fc05e42b4d7537fc538d46a237d3d56f41ab65acecff6cb5af3e0b35a64e9e5c5cfe73e2ea1f27e4defc29459f61c6b81ea8c2a418d24b870244a4c4b0c42686e42a95a6c7e75ca47785f76bfd9d632f9047b4484c1db243a1d14097c5e59a4e39954323fa522405957146233a0c38a7875e2352a017194909757d5aa6c57ebf5403f931bf83a85215ea618a4432a27efe70fe21c5a5fe2f65db6b86ae1ca92edbad2d9d881b17626a2f054093d76185a01f48a86e63ec5eda1625f5⟩,
 ⟨53,37,0x136ce2f11a41b42e0e8618c764865f6343f7b829410cf499d9202eb09b6499d86ccaa627101226e1becd89d8c24f20415367ba0465fd4b3cf12596d4d987c78e71e57acbea99449d08cb4c25548b096dad378111e554bba7401bdca7d62c78e139336b95908a227e70cd1b671788d20da4159c86c31fd766f52688831bdea213483b1eeb772ab31256404cbda8f345c0f1b9387b6e73b4c71fe0beb22a0829cdab2a94ab77fdd7c81594f4008cc86b1214456f135fb735a8d95ce8e9111b804ce438cefc46a1224bafd23880b074efec406973ad910f30c42df25d5543a4884aacd40c5883ca8f19ac02af7b3a9dfe715eb7789e9d0ca571520f636d7f51109e288621f00a99bdbf1fdc50f74b278e48ecbf4cd9777a921b90c0f1ad3e2c75063c449823e76e4dfa6f4c90d87d021a499cd135f41f728208280cdd2b554883ab5a789769d4137f7ffb87d416f64b60ee5c077ed266f2bd15c40d3c6d6bc83fa⟩,
 ⟨59,8,0x15ec6cd67484880da818d1dd54c4617c5da25d7dd98f979df03f5cf208efbd124d3be016cb9583a61e25278ea6f59b24ee1ea5de6a4afd9e03cb69fbd98c3c313a6ff007c8c5e52063add185ab712c5f0a1a977c977ace4ccc6d0a74a0bbbdce3b7eedd0127b78f75474cdd7f56371c9ff5462bc380a1413348ddb173d6b3b61c8bd30b94251ca6c70e169a194dfe492adebd047dc13492548869d2779f0611b516ea0b9620bd5834b13844a9727248584a97bb6638c897701b3e130b18723259b2a46f73f61dde78eb8c0fece92b21cf9bee1bd7d9e77ffd12644f9bde43c171d24dc1b1ebf2abbbca69ce46c1bf680dfc6f5576e5f9d942a80eeb8e50fc1763e36cc40159c497c4d6f937384eb9a3785b80bc2eff97d5a5bb19e5cd4d60dc172864510c16b761e55fd0f9c80d3749ca38560586346ab826cc0f0b70b65de13d6e678db9f37bf8102ba7f0fedb6456f33bfabc5347095d4254e2d927937370164dc3e803cc2e7aa0edf49381bd75a1732d11597496b940a885e74d7e60c9e51f6eab329b5aac17ea3d13c2f9b2ffb329059a2b19f3dd9c0b891abe7eec6ec89c92536b6d918f5fa693724a2ee954d0ad954c1a⟩,
 ⟨61,7,0x1003ec13a118ed3fcd5ac1fa87eddb2578f23ed70821c1409dce266173845279ff3a830982144d2e6bc6916e72364f17617bc44be61124ec5155267c57486c5060a36133e6e963d5131fbdd29b43061b75c4470c987a8402c5cb34ac4dd78ef49cadd71ff036e457c0848c891c8a6ec489ec212554951f9b025c86ab0d61cd3ba22f6372f46e4b3de4348d6d071fdeeb3511dbe1aa6bd9a3572a252cd5a613d2b8815d93388985994ad7c042d57f5ba6913ef0f97570f302ebb4048a20469d5f3643a663ddb3cf424dfdf836a00c76aae18282d7053e26ad5838a163928d45dbd37b1cc5dd5db617a1bcbc16fd924e34a1611b302fc1cf6f77eca34060cb5fbd306e2a3807e44db2198594792ef40eb03c4bf8d9abcabaa2d288642495ae6897d870bc724b02035ce65735baeedf8cd52bd8b3ddc0b743c32564a7c24609526577df13b560e4578f705c62c41728a33c41eef5e76532b5a585e7f1bc8a431387df35d41d24c5888fdf7473b6b3e9681f85fa3efd2cc75c86047145869be1b18f512320d53558dd318ea646ea7190ca61aa64b4e86ccf8a5fde97e171404aeda3e73fbc55abae9731f3ce3aa2a725b9a73ea50e5f5c0ed06dbb19b91b79e66048eed98ca47051eb866e68c65b97f3805c6f1⟩,
 ⟨67,37,0x1bdf41ff9869c919d89124d705c1cefc2b032a212aa8a6b7b469ab3d2f39c18936e96b76c4897d2390e6d47c2bcf634ca35d53744fd78ca6d670e0108ceaf3bcc57e6473fa6b5dedc7278ce33bffc4f46d233c8bd918becd190f2205b8277b10ea8764464afb6d4eccb85c1ef30d5e8c44bbac549a348ed9d0183f7887dcff7f9c3141323996c9f7f8ff02f9458f0b66f4d0dea1992cf241b2578cd8baf1c2fa93af005f51daa37df426736d040718659a8bc2e20e00ad54c78a02ab736176ffbe2d63ea9bf2883e669f6ec134873415532485dbaab0b1481252ea3920dad1e65b556c84f386f67d00ff41178bb1877a3f302b4a894d7f4ee1254cae6522cac2b0822296c3bf5e4a936630ef5466227d44e38bd1003cce7f02faebad629a8a45f71dbfb5d0d863dd3ad707ec0047edb33bc9362601560d33e5c9a29ce9efd1467211814db7abb55e395fadf273cea872e73de4a882f3cca785eaebb87f319b2fdd9c96b5787fc5ec9ad4511f16d6da654437f01d570ad03497c33212de2048aff776b3af718d97f86124437a0c0cc0f312871e83650ad0222d45ef77b59b1e67d33b8b2323ba3883f1308690d04905a963f4777e629f313f72e3ab85886f09475d582b5ed3ccc68bb5c736f3f29eafe943ff977e245183a7f6953696d8cc023054c1dc70f70e45963817dc4335aff35af63c33caa7dbc393e97d6881b398d6f97b41565cd7a1f779309abd54611d0286ade439e2dc1509099adef147bf12237a7076293f3f7a7d13b33ceb8e925f77e15c4⟩,
 ⟨71,54,0x1abc46e54075fbdee3fe3d54d052ba9e4cf70bb5ea7e139d95161698353204eb4ad65cdc0174b98653743ca4dfcb97dd59c742c89611899819fc57e6eda974271272036524f1838af96ff8ac440235b9dc375cf71228e761c1ad99827c29173360e62b48d8376a4694d001a046c5c743be9040f309f512c7b34bc82759fa79eb6a5b15c481bfebbaaacf6e9e32857128b89bf57e1139120f42c8768eaa2347e07ad800bbb57503ab944fcbe682787139aede1059d1db50186d97023012bddde9ea731a19ad61be493780e0ce947566eec39d101ba05a918c595c1460151ce8793ce02e0a3f4060186cdc99d0f953c4fee479daa40703bb525230375b1c210c5c80b823ec3b697cdfa5690b941d01b3cc290b67b307085d0f142a67e1f7410ec6b6d2d185694a88108b87270aa76894d6a5e2e17e5a9d7115fef28f7903ebc74f1b4d8b5c353c7d4ebe38b69effadc7619d54eb943649bece9beefea7c456d1f99089aed82813eac4c4be417ad9789353e7cd201acc8ea4044a8b2626f2cdbbf9623305d4fb1addb01b66a5638ba3cb930caa0cb810979657c3a5f6b50e9fa8348bb72fe582ec1ee9369f435469f8deb1149da223d293c76738cb273114770565a9f8452249eee91548ff0965dbf50be57e2ee7673112ef0d4543b931d2c1ecf6e509c0d3aa7ee91b5d92d1a3057c233383143fa8d184ccfa37080663f5b1e76fa66564bd2421c223b7cf0bfb02144dd42df9f2680c989bcb34752022545bbf8b0ae94d91646e0f3633eb88295b85f8cc75b16c6ea0f30270faa8653e924f2e628483ca0e8bacb6cc064770cee48a58cfe80b00a67c6f73b9b990db7b305c5141c8cc72890ca0eab4e80d5f4187b910a80aad5a58045de⟩,
 ⟨73,54,0x66177411a80d7726563d183160fb65f2cb9014ebfcc7c56b56b348eedd2f73ac88e05bb8b1799c27d8e50efbf679e7c31c739ba56fa6345fa9d1e49d19ced363fe96a73792cdf23651bcb84e73e08f53029be300a1ae124f4363365dabcbe5cb92b59ad94ee9e92a08cfcf4bd6d9c7e9f93cc36d3f911762f5e8342f0b1db4fd4916ec757ea974eb5b107740d030b560f2a13dcf2685d1932c409485d91bcaa99da005203ebe855ce51fc4fa6d155767b8f6a8221ef2f9c25ecb0936da6b3715e909c19a0124368362ca09be1c94c5fd2dab27254cdb7a2f21cf0927e78ddfaeb8288f780d59ba97d517147a6a8f5c3c687d5426e4b5bfb416a182e7cb3ede6172c9dede1c40bc3340cb99b23bac0424ff68e3891f66300db15072421a1e512f9516cbdbbaf5791b2da2b2b8ff59253a4531d7e4fe6c3667b6def608a2f57a4101c9fc095f42b19a57328fa6980854d86d3d393970790edc1805a9c90ef600c0768a853c4fdb2896ea3b7c09bf513d864d20d089fd69cfc37672635f7d87e8f332cbdb25e69df1a74f48fea08d10c1afcc0b240f3282ee23bbd4db778ab50a425e0807479c7900e87acbcf25f7da57f77875d209f4a92856a8f768b8041e90da804030d42db6fc9dfb3b75acf1eae30933e5ed92f34ef8d3bcccb557535a81602493ea19cc82e5234d4c06f82f7d38ef9307cb4dd0eb4d804ae0e61c9cbe05c344dd83ea2284d063d11ee1643a6ca3ecc88aaf802b97a4aa6757a9ecc3950402146b5fb779aba547c96866528a43768310ea3c9e580a05a4d70ee4dba47c4e92cfa07d6ffa2485bde5127596e1b851a01d6190beeb0d2c1cd98da6979d7d30d4955a4359fe8856b67c82c9ba501e64dcb8371a4dca0b671f3981f36c5be0d83faf1a8515a29377756e06222b5d63f61e6f175ae3bb68dbb47aa0⟩,
 ⟨79,14,0x1b068056d36247ad34ca6aba920dfa8d1d38f5dff052152f789d389ed54e6ef52b87ef747a466a646c75c108e1679447917a617ee540060f16ab1826016adcc6e0cdaabfbd9fb2a258d301706a72881c362c867ec5e16ec2a91bd88cb3652508a941c3bd3f2a3126ddd9404cc86cd2601c7dd7ac146ab1a97fae2910be604d7ba6fd0be0b121f828880323b1a58b054ed2baeedfa4a0716fc26c41b9da22f7ecaf09e802048085d4d9b414f94c74a62934387b6a7797c08de739758cddb2690511f41c515c95592bf3b8b1ba0b39be96b7f9e6167dfa99c9269b94675d1efee1de92e624e99f7effab42e5b6a298424a746ecfe03a757c66da9303b6f358ebe47dccbf2698dfea9721c7d6c00ea997d364c7250944457c8823f31b250362e8f2163feaba2742c212308d76132abf035951c6773cbcf5918be6886ba129948a5ce3de2ac212d3a99c91a7c251239196caa1292e26443fde9037e4ba8ba4539998469850491d25e4439f32f3304a8a05a193b3d6fd862ab9e16bfc246b58d94a159ade60fbfc2c5c59f562681ff5f62711b057554abcd168bffa8c8a633c21c419b7d6abecc8603aa3d18066aa1b4d816d1b8640484ad76705a774e1c01c0bcf89526aa7390e729a87b7742ae1bb3a64a5ec2c2087bf01514cbeee6f61b286a7f995da94bbf6a74a64296b5b5896d170627bd8124f19ebb0931fb7b905b6a9d4d745ed820822b66c946c594bfb9d6a3093b4bcac2d236ef46bb67da14da906fb6aaa57b1f3fa0b96f2334145557fb79dc0bf0dbadb79b350847e838a6ad38898361f0075fa7092e62e0808cb4347bccc02bf072d1a09b08adb57413cee12cc930cf9974da7b24ddd5f4b9a96b1a5df52eb78bb3fb0a60e28691e47b8831803f13b67d4077825aa7aa0c27dfb5769ade112e9add7ab8b71a2f71400b3e9e4382f5d2763c281d75c3f96f1d307212929160db903c6f653fba43231edd6f6bdb4a5a32b7426bf82d69f662b5b384cfbf2eb19affd68218c9b2d00ff20b70b06663b385e8e0191a61449122e1c3c534e4f18c0219e1b9802ac5ca31e82b2ac9282e6fc9dcff13eff6f1b80f6e457fc4⟩,
 ⟨83,32,0x13d18b16a1ada94c85f2f83c5ae1e0e7a6d549a18ffb9aa459c563e018dce8d9f674d37f26f3605c0b54fb8ec698ee77650f6f984e1f6afd6333783317a7cd625485dbfbd7bab6c96f45d5f6d19ec8d71c33c73e930a0513f81a7b9b4652f064782faf2dca76523e630f7a5eadb409ad5dcbcc7b9f39ed96897258dd74af5ce1f5c342330685fa9f73fdd0b4c04aa4ff59e70440fa2cb96f6aa6ea135401a4672169466b6dc336b49492945739deb28d4da8300c6bd3c4b0ab73cc14c8ba2ef27d05fe278645e8845fd49b9a33345acd089c3735909772e5802075fdbe6a05ff5aa0abc9c0b0af10bdb5639cd4cc272394b0d76dd7f550aaa9fcf7abb41341fd3896bff898d733e647557acf9968653ea33fd2270bdf32ddfa226336c7447cff00ac3d817de4c9c5fe0aab78f89bdb01d0270eb74051d5b1cecfdbca564c6bfdd2ecaa938414739ca168ea64026dca4e795699260df6dee9a37bd71120f2270751eea8e1491f2625220d580a725f84dee17563770f87dbb407cba28e35bda87e641c5e7d17acc0fa7df7bb28db548c830ece0787806159705dde29ef0484599010ee34f8f237bbd961a5efeaecbb9c9906258fd7b6d68b6827b1ea54f879d0ef05d78a911ce7ef8ed30ae3f22eec04e4b9173f3e51b39659d7f28956bf542cf312e0eb8a8504ce4eaa7fabc2bf3f36a65c4583e81cc8a869e8b368375c2b9c2cb65e315fd3b23433e8263a3463b61d243747150e2c8fc5da55f360406b31d6fb4d5e87f668977d5d49cded94046079244668df256c1115f5a09c2567c2ae46851923d103392baed184f9c74ee2849e05f8f6a9ad781153c395f893db72a94d759d6712bc9fafa53ae782af81fe2abd975dc9d35503d63cc577c68320a7412c43d61a7e354c3dfece69acf45f9ef802146d6e4d8c08a31d84ccf15b4313296876662769f2c658b229cda6edf4707c15588211456918f6f4b40ad1fd01471f7551023224c673df2e70536975b5db6fae1162cc4529cd2b05938c894c574e95ff906f5ffda51f6f942e0926a25fc42c43d68b99579bf90bd5a89168448ac81225b5e63d1e0c0b51362b2b2a0e5d0eed41b7a83127c43cfc96829d90d38a42634bc3fcbde5b1396b804caded16a5226a924bcdf0b1d4abb486c9126f56c03b983f1648e8cef89174a8b9b7d5de770bfcdb8435b5470b549d9225865cde3aa5e⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n2i0 : (stored3n2.take 14).all (genuine 96 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n2i1 : ((stored3n2.drop 14).take 3).all (genuine 96 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n2i2 : ((stored3n2.drop 17).take 2).all (genuine 96 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion3n2i3 : (stored3n2.drop 19).all (genuine 96 (-6))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested3n2 : Valid 96 (-6) stored3n2 :=
  convert ((combine (n:=14) portion3n2i0 (combine (n:=3) portion3n2i1 (combine (n:=2) portion3n2i2 portion3n2i3))))

def hit3n2 : Ark.Hits := [
  (6572756,127,-6)]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn864 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-864) 279=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn585 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-585) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn529 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-529) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn473 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-473) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn417 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-417) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn361 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-361) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn305 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-305) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn249 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-249) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn193 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-193) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn137 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-137) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn81 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-81) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atn25 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) (-25) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp31 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 31 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp87 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 87 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp143 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 143 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp199 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 199 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp255 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 255 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp311 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 311 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp367 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 367 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp423 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 423 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp479 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 479 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp535 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 535 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey3n2atp591 : Ark.batch (row 10360000 3 (-6) hit3n2 stored3n2) 591 274=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span3n2j0 (X : Verdict) (v : ∀ y ∈ hit3n2, X y.1 y.2.1 y.2.2) : Pane 10360000 3 (-2) (-864) 1729 X :=
  (stitch (l:=(-864)) (n:=839) (r₀:=(-25)) (m:=890) (j:=1729)
      (stitch (l:=(-864)) (n:=503) (r₀:=(-361)) (m:=336) (j:=839)
      (stitch (l:=(-864)) (n:=335) (r₀:=(-529)) (m:=168) (j:=503)
      (stitch (l:=(-864)) (n:=279) (r₀:=(-585)) (m:=56) (j:=335)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=279) (b:=(-864)) (by decide) tested3n2 survey3n2atn864 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-585)) (by decide) tested3n2 survey3n2atn585 v) (by decide) (by decide))
      (stitch (l:=(-529)) (n:=56) (r₀:=(-473)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-529)) (by decide) tested3n2 survey3n2atn529 v)
      (stitch (l:=(-473)) (n:=56) (r₀:=(-417)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-473)) (by decide) tested3n2 survey3n2atn473 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-417)) (by decide) tested3n2 survey3n2atn417 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-361)) (n:=168) (r₀:=(-193)) (m:=168) (j:=336)
      (stitch (l:=(-361)) (n:=56) (r₀:=(-305)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-361)) (by decide) tested3n2 survey3n2atn361 v)
      (stitch (l:=(-305)) (n:=56) (r₀:=(-249)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-305)) (by decide) tested3n2 survey3n2atn305 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-249)) (by decide) tested3n2 survey3n2atn249 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-193)) (n:=56) (r₀:=(-137)) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-193)) (by decide) tested3n2 survey3n2atn193 v)
      (stitch (l:=(-137)) (n:=56) (r₀:=(-81)) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-137)) (by decide) tested3n2 survey3n2atn137 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-81)) (by decide) tested3n2 survey3n2atn81 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-25)) (n:=336) (r₀:=311) (m:=554) (j:=890)
      (stitch (l:=(-25)) (n:=168) (r₀:=143) (m:=168) (j:=336)
      (stitch (l:=(-25)) (n:=56) (r₀:=31) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=(-25)) (by decide) tested3n2 survey3n2atn25 v)
      (stitch (l:=31) (n:=56) (r₀:=87) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=31) (by decide) tested3n2 survey3n2atp31 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=87) (by decide) tested3n2 survey3n2atp87 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=143) (n:=56) (r₀:=199) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=143) (by decide) tested3n2 survey3n2atp143 v)
      (stitch (l:=199) (n:=56) (r₀:=255) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=199) (by decide) tested3n2 survey3n2atp199 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=255) (by decide) tested3n2 survey3n2atp255 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=311) (n:=168) (r₀:=479) (m:=386) (j:=554)
      (stitch (l:=311) (n:=56) (r₀:=367) (m:=112) (j:=168)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=311) (by decide) tested3n2 survey3n2atp311 v)
      (stitch (l:=367) (n:=56) (r₀:=423) (m:=56) (j:=112)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=367) (by decide) tested3n2 survey3n2atp367 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=423) (by decide) tested3n2 survey3n2atp423 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=479) (n:=56) (r₀:=535) (m:=330) (j:=386)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=479) (by decide) tested3n2 survey3n2atp479 v)
      (stitch (l:=535) (n:=56) (r₀:=591) (m:=274) (j:=330)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=56) (b:=535) (by decide) tested3n2 survey3n2atp535 v)
      (apply_pane (h:=10360000) (g:=3) (k:=(-2)) (n:=274) (b:=591) (by decide) tested3n2 survey3n2atp591 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset3n2 (X : Verdict) (v : ∀ y ∈ hit3n2, X y.1 y.2.1 y.2.2) : Strip 10360000 3 (-2) 1 X :=
  of_pane (span3n2j0 X v)

end A366724.Rowan
#print axioms A366724.Rowan.rowset3n2
