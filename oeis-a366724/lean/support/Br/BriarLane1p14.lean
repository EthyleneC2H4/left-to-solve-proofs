import BriarSieve
namespace A366724.Briar

def stored1p14 : List Ark.Mod := [
 ⟨5,3,0xff6aeb⟩,
 ⟨7,2,0x1d5d8c9e8a817⟩,
 ⟨11,10,0x2a09d77d0eacc2c929d528d2cd7f1e⟩,
 ⟨13,11,0x1fd6f7536c030ef1f8f0ee9303b13154f4b5221308d⟩,
 ⟨17,8,0x49f2449f222a96bbc53f90fb63f7ab8a97e3cb7f4617e3d52f87ef5d81f4fe4a5aef5488⟩,
 ⟨19,3,0xac37dfc8d7a86ca473061a3230ac51eca85e1e69478ed66a0e09490b39163362afc34ce76533f796e7da7b5988⟩,
 ⟨23,18,0xdbe6cf94961990588cc073c79a40ae0a859d968b1a9531ddb484aec0888586f232622af224dc3cea2797b8d3205a105299cd1856cb45993bafe6059f0af5fa94fb2e⟩,
 ⟨29,10,0x1927a1cf537e100b0bb74364dfa8d2216762bb67d9ee65e5a238c9640c4dcdf9d97c666793e1b1448dbb6667fc880f364da09496ebfba3361c289ec23f9746514b602eb0607d0c9b6a233b20a1cdb2e48fc111c04d89d158ba297c679fc6ac85760fd1feac9b2f4a321⟩,
 ⟨31,1,0x8456264e62c4022df85aadc1f2a17f2da8c119d6bbbc50be38f547e2d64d30b6f8717aa7d69462b07d78d48867f81a4822a18116d6ad655df83b62b4454d9208365d487a9305897edd1684c09b2b966eed1406a5965a2ffe869d6941aa3400af91b318cb0ea8ef8e39dcfda52175ae270637a3b50b25cc80⟩,
 ⟨37,22,0x8fa5928ca87a77840e85b5343bdd1448eb06dd5a10e24f49f6f2f5b1835106cb763bc3ae649d0ffcfcebcdb077f4fa4e6cb4792485d092493d66c7acfb4a6587346dff706ee3db2bc7f4ccd2903affde9b60577ec263f2694fdbae66416f2ffb7cd4839d3b20692b9aa82a3839798ce6431030beafbd00b20af5f424413f0e8879ec8acde9ad363f36d271f4797a7d4328a7ff6be0a9dd8bce7a917e49c2015ad3dec03506579c6673793e⟩,
 ⟨41,9,0x13dbe492582ccdf50fe7eb4f2a48b643df0c9905f299af1e416bb76a9824594558b4af53a7fdfe6cea1953d39ff19415059a6598c9f5e719c44b6dedc0bb67b22e9d50bcbf39d2318737d9e15aa193612b8682fb95167a72061c2acba2f821cae0fa708271ba64955fbf1386f1664d848ba9e76ba4b56e269e63bdc9aa27d31a739159f4fef427da559f79f34d70c60a0c1c4199e354d46616bed33f8add017b33655fca95b77a6fb743431d414d0a4b773cc1c87c8efebcf9adf276993303a7b8fd8ffd5e4423a720b4c21f08f8ee459d0b7⟩,
 ⟨43,39,0xa5a73a352e5a08d8688fa89f03aa9e55fb04e8a2aeaa1752d84c2cf322f3f13940560b9f3cfc810b22413d58e249ff79868165e15782a3246733da9f0eda260790f0e940919b308cff0165b763fb0f754ea58d39d620e2ffafd0f17f3670c9574689dbdf9329c3084d95e3f6a4b0bca1ce7b74a68bcba6250a48c3e60c5de3207e9fbaba9420cee46cadf0e9f4f395a6feaab9bb1e4f1b570a97ed2c8d95be1d3bf3956c6ce0fdeee4534198cdd57fa4dcc174fdbbd7d7bf9272a100e732281f2832f934eaeaffca62e12bb954888e9742182c81cf3ff1dc30c8400e483c8cf1511eb4787a676f⟩,
 ⟨47,25,0xcb4c1805fdbf1ab0da93414ea60bb31fa034f0530e28b4e19dd00515a91dbf7cd97c600e3b19be32ad3af95148fc0af65915ec5bdb9e4df9eb0928f02a4422adc72a0e333a7115df98b3bcade798f2138c43772d766ce3bb6d778e53255e2f31eb932c6211e57291d1555ea5796bca9f0b414aab2faa4e4c1a6ea97e74177fe28a4a3fb2cbc21dd0d2d3177be765ebf72ad12d960398f31fceb51afdf08bb44dde9765621fb38081f993556f41ac6fa7dc7d3848c1041739f92f69959ae4710e722983b964b1ae623b77e3d28f3b38c74297d21763ff076fc3aa364ea7be10a2d22067f1ed3b0fdf4a3dde284f2c4c5ee60b208f2d00ffbfb9871cc97a7fad1ab71cd3afa9fc77ac264f9b25c265d0201c719f6c⟩,
 ⟨53,5,0x136fe8fbcc2d98558777e134a16e6e113f8655d8e5a372fd6385f1ff2d7d6275514614d9c403037372b2c284b77a66c6bbb14d8e2b9c005349fa1fafc56a57b0f89811f6573e50b5f1eaa157701c1688ca5726a3650240182a4f5c21cf56be57a938d2a65bbcd47f6739aec79b844fe1954a2054b51b8c4fb756d4d1902fb7de25b9ab521e10048b48b34fa016609fd67fb7950d39ce306c2d74a2801d9645a2f2446bbd3307d784731f3d85d49ac43e2c64d03c033d004cb38c53c0df9557015483b1dee9b293a90ad38d25bc0698adb40362d7e26b252812adb3ca21583068d377fef78f5e620c374280b60b88a92fe343830a130618b38f07ea95240fcb094931166cf73852862de4a4a469436c34385be2999de13ee3704b929b2edd35c317dfbc68c83d86de723723a85f97184f84ea2df396f0f56955bddb47aab4cd53871ec6cc94412ac178a92527ac8cf680049dfcd99168198a92ed4445bf301d2⟩,
 ⟨59,24,0x505ce93616b26357e544d451bf2d7e6fb5bb25d178bffbbe77b7c40448102721f234b7a4fa8dff86a1d6f6dbe31efc4d57efe743f7a3b00a4f125b947eaf3d02ff5f7f67d3dab708bb6a45b3b985f753980e8e07ab0e48e43d7cde082e1047755f2115e1a4b6c5c5360e486fec17630939487b7fb6544f669a30634460c308da8b752779f5e79df8f25a0a95b50805c8ba679fcf867987e9a276ac81aee15bdd0d997c5174d49551d1f7b446bfe5b01dd3d95950d398e30f33a4583c7f05893ddcbb0d9c621e06d2f86a8206376801f53244a71ad71fdafd23e53fb9475b15e9fc3cf9317bff59e3a6ec6bc3ffb619cf0af8b18168dea3c640ccc0b0e56b4a9a674778df27c60b27dd8c475a80d60ed428dff11337f004fc3d825eac78997d71e7872f5e5b0a16477de3ccfe0fe7af136fa673973f9d3e9b3a71afeabb8ffc5174d49551cd45bad3bcf8308ea4ef3e0c236a2d8a0c9ffb5896608b3ebc8f84f79c5b1b38ef4d54497fa1e7de723ada1c6fc3e4149ae0ebfbbcf2ec19e2a039ff8cbc2f0b3c0ec4df7ff971c1c55795c07aef6029e4d3f47081966dd8ad0555ae4bba861512accff24a2598e3d6da1b8eb3fade⟩,
 ⟨61,21,0x1dc7f2ea4436e1c6de39b3280a1bf964adb837ce5900cf170f4281ec2b15cb32a9f0e1e74c6160b6409f05ef264bb22861c212e8676883d25514a996f68778264be092521f36907d6e0d504201f5fa573bfd64cb1f063484c6a330c8a2fa6957309639958285b38fa3152b120daf8c5229fb36e85362da6ecfda9ad29ac2044ed3ccd99142cdd1093ccd53c04e122b60946d858daa49df518b34c0f3c73e21d9d499732066e82f15ef12fc5f5308f817a1e36f0a79ebe89a8d7bd4e47e965900c4d9ae4d02b7ed040068181fe6bd8bdf4909d9bff90c9b6cd198642b819133a72c00a2550ed7b247d7e40f0321be70f0db19a665ebf78c1a0a11985a02f8f81ea57cdbf0abe1c18033b09479a38c91201e035cfb642ee6a9a4b241318414e3268dddd40a7c8157f6ab633bcfc1376762870714bf6f7ea3bde445c8df497a68ff9075f629f2784f2924c2c2fb8a3e705285d16f7723a830fd48a9b9c6b0d74c3b67b6fc855aa35589d2aeefe53eecf177f278e215fd9850d6863e5f08e83c301bb4250091fcbbe23f2b63d3380f3f0dad642bc8a598e96a35ab3be6b28860c372d50d504f077c2dbbfc2d04390181e981671d1abb4dbb5596292dd492ee56bf72dc119cd88b5ce54b0432b3b59c1c0564111⟩,
 ⟨67,44,0x11ffbac3021bd8962f6b36efe4948e2115dcfd6490ac95ae637aa738efcefbbe8411a6e928626249a114bae109c24cf8fe18cb074c8c822ab6a3742b8c3d0be945b7f5db50b78bcd65ae67db28a818a94795bc0eba59dc61f47166e1124b836dfe55725b76c54ba7995a9d0da9d03ba404f44970f07ab6aada678b5b049c051f0a0d8f276ad8eb618944019ec470f5b7a6e0d78d20e9d6675dae2e3b48d2b3cdec7e21b788bcbeff059b3cdb7e262d98b810865447e970225b757b1925a7fc96f9c4521865437eba75b311daa4494bad7b074dab3e5696aabe4dd7dfa1de5e279d9c7a38676565f577319f7af87bf1c5ccb8f9978ff50662deb643f5f9176850e6b6531e53b964c4e1d1b7283a6eb33dab3790db89c1cea8f59b0b5e87e0698f2d21c14abda338279bfda792829dbb057638e8ddfae66c2bc16f01b8bf3a681cc818fc4e4cbdbd884e61e220976d6ab8a97065ca45755d0f1aa272d0c7eb5ef5c0e2a89f5a0dd571fb0ab9e727dafd4e3c7f8a832be7c3953d8596c27cef4954fe67ab4c5d78123b5b270381cde94890c436ad3f1842068c8df22d1cb349c57e580c01ae458f795802b3816932001e69aede6605a4b772a216749b2c4388572aca4ea237f4e0b6c562d6f7c890be0b757aac72052ec36aaf98ee35ac61fe86ebb7eae784b9e0a959ce013cb9450681e37d61e2f863ad0cbeebdeda2d63de58b9ed466e7d980b2ffd3dbaa65a7f1c3d6ea052bfcf44151346f261eeb3361457adb0c255d3c50c0f1c845f187382f974e683c⟩,
 ⟨71,20,0x1917e7ed321c23cc5be4b7293c4a2b90bafe12dbc1ec3875715209f88514d8a022d3ea07a3aaa53d5683e7a6af76b20510211ca80eaf29716b1d977f022c8bccb267d83f4be317ea82456978a1de4a01d453cd591b73a184317a441c2c64b82facb2c3660cdc779e544976732051eb0e1004fce9fb3e3f3cbeec11d30faf0c2413764aa0e42693f1b8cb8ca8791a2d2950d7d027547d138d0a67d6c9d260021fe258bdd8d7fe3c701576affcabedad9135a8ae9a3d09f5ff7de480d3f673554a22ef1f35ff530f90102b0620fda59bb86aaeb2632fe66b65cfa9000faa0122d31a74106a6f868f869a1c2466a6a36a0977e0e8103d0454de9f662653b5702891a39135dd9d1de75f62c5012a8b4d605fddefe2c90f2e552aab558b0f6853e9548d843f9400fca49d1ad88e2ce97503a0ba4641c9142d3fe943cc390738d93ffc1ebcc4956cca109da64150ee4d6d5fa6f1dda4c10af7d4131f01af61aac6c9a159130186cccb8abd4d16d85b3968f762e7e74c625e51e51725582e6bf4bfe590c14bc42dae1511f047d5b4221e92a7b320cf8e91cf7715d3163746867f2fcfd3a1a80ca28cc13a8e4d6a32c781344fcf42c1eb2a0d1e029464189f897578433de5eed95d435e2c2621bd7d3fc7631dcb33dbd8208520aaf9349046ee5983112d3ab40b64eda8be78c9ae3072bc9a9d95ab4933deb30e38bcb476419814f3003769b37e7564a3767b40e23cd1bd2dde52b14f47fc1fe69f99eb474391dfcadcc1eb4e704b7aa97a278c34e8fc6757174dde137b9be3a11fe2e3a377bf4d32c1e67dfd30ae9ac4d8357958296d5c4120fd1d53bd08ebf0c8502bfd8ffe1ae949012cb7ae4c7853a1a2d51b020e69df42ba1896ac44f2a57⟩,
 ⟨73,16,0x1775353abfe6d4cdf13c1ee78d741eed1ad25419099a31329a54b43534425ee56e2ffe07366e160b226d9bd7891428f2055e1eef90b12ad6576db1752bdcfcb8eb514dbb1ad6032dcf8e1fcf424ed3367dbab7594d59b33fcf2cdcd15b766258fc8a8fcab46470ba50e213bfc4b6025eb08425736a0f15c9cefaff38d1e52e2ad45b566ed757065a8f9b69a29980cd3ecc91a18b0fe3a9b88782243553124da11b164a04764f44dbbee331357bc65450ac0b40a9af9cf475e9f4ab999200afbe73205f3e8e622b60111fc6b06a110af2625aaa23e585ffa27a9d194c1f5c12bbd284fd8735697965b1c88dfcc179ce83fe1ca75e52046a0c57a2aad2445be852214a87f9ff9d36c72cfd45cde89c5c1b03f36d1bfac601f4f5baa034382f5924de5ad742dbb123faa4fd8b8b4c285b4e05be6f85bb92682ca61f1afd1082bacbc30cfec6ea647e03683a685b038d4a8d2e5131507747cdd9e5be2b994666922600fe063ca41e2d09930f87e91519619789e44fb5ac94bf92e68309367096a5d3f7b1b2f1ef522cebeb321dad24113eafcb487f3d690fc936d3eea2a8775178c1f8cb05af88994bb44376334f31d2fae7ab3272a40bafd06e085f700a8a8acf6b1be33be2c943d86a63d30546d083b896344a48ce816c187cb96ffa2233d91c767c4e516c130f0c8011e5fd3c404864f347f0c9f7aa579a273235352e585bebc86a84af4c19339772bbde65c5580883599493fb27ebf0bd1fe01eb92099396737afa89b543377ac23c121424d48163a13c85c689affacaa4d8b2ba0aa8f4fa75bae29af540d4be4a810ca63167fa0c755261cf1b92cba23af26170864557f829a6cc0c901a0277e5e10131176274e377ccceef72cc9e90ebecea903a4940533a22c3f71304c5e56a580dd66e92b38e20922014e27cbea71b18934b⟩,
 ⟨79,42,0x1157b2d673a5ae2d89f76fc3792ba9a21803fb0ff9c2cd80d27a4371b58111d85a9c845caeae4d591f59f6e2d05a09a3216178856ca9c2754081d7c0252a598f8ced8d0195f3b316602bceff43f113ffe7e2b73df943d6c117fe49bf292e24f2eea1dee6455531789bd950d6f6676bb99e563a8ede7187cdc9a5a04f3aa8c37e96ffd14a3e1bc94ef3e7e9e1c908f7bfcb6104f961ddb240ce53396aa55f0bc5132a93a36cbf85f87676913f7bd0d558a6da9164040759ef3456fffa583f5dde7667adbc7740a87fe23f52ca354cadff273894caa97d852e46088e23685866f20e4e5cf02672d8edfb9b14d7263f4fd0b97abcbd95af8cd1291f2e71c261b32ebfb57754454a9ca7e0f63523c2b7c9f6412e74b5de0fa16ffbf062c90ee962bbbd91cf530011b7e0b93df6a89fcce8e8d77fb492465dac2a78eff3de97eb4cf5f07e0e7a3c66ce79c010d0736ebe28a9f9c9a60462a57a0b65c5abda4e43785a407c7fdb484f0a5e9a615749739f36f6699438dd92959ef9dd461bf4bcdc985a04f6a40824e28ff1f790b47de7c3599c7f512b3e54b09ff5e31facbe96cae1a391d9f18d9fb557075073cd3bafef56ec45e3ab82aa11181e34e3d8fdd39e7f3b4f7e25fa907dc602dcfff9604a797e5f87ccbf2303329754665ec6fc4f4a05bc7b2471122971c147724ed5325afd502378d3f74f82c08208e1ec8d9d90f567ce3064ab8ee34f4ff5bdd7a6a6d5a11137b9d8cdc4470572648350726b88a085dba5022670e863e07e3431ee37bda116b916c610b71d13c948615e9ed50133665116c3551ec79704f3aa8c37eb79b930b4096ac4ba665843195855d9808b7defbd35ea7126a354580af7f497f9a6cdeae29c492bfa9b4bc6bad38eb4b7d3047b87d11dc5c9f3ae593fb7c30174a6172f2f974c8bff5e1081bff2bfd9eac7d1e120f2ed9fde214dd557546642097218dc6ba4a6426b8f7a87bd9a19f57992ca671fd1d65f67538511d9c4b22a7e027a29098535ad47c551357ebcee08f375efe50ecb65e5a454142761ded26f18de1bd54c64edb5dacf32d0fe980e7a80e20eaa6a64aa97949712797750ef7e49b⟩,
 ⟨83,13,0x1fca934ab3ab31d16436fa93a7913abdc31778cfb289673612e8a8e949ec76cba4cdb5f27bd5b52d98a8891976761d98ed21c5c123f037aca70ea4f819433b4f839d3ef846518584966db6c81d901ff2db89d53606bb7b94414669558b049eff6b4c2e41ceed8aa33bedb917de98f91819fa84097486a787b19c637f5cf3bc4160714bf124433ee5d99351d2e49888c356463ebc4420133cd8f8a79d31e7c828dba982568a216f5946f21ec8740bb197d789cf0430ec7bb7bb90a3f683f10a6770815510d659f8bf4ddf65a94bc5dd0e1e033e5931a7ace7e81d76a16ae7544171b62d5a0fc56ef65297bd0bcb99ecca14ffea2885b034fb57d568207ef619b502b32b6f418cb8c247ff36b590d9dad7fe7bcbfcae090d8f255a87801042411f5cf0eaec05d6f89924b61b04896b34d47dd66ec2fb9e695aab2090875cce93dc73880f0054962b44cee7fc80d63c6fd24b97a252d89cd470536faf882df5370cf57c53cee3ebc4420133cd84d30c941f391640cd961caa5fe20941262934834bd8f879532372c542a2483d9c7972ea988c0fbc2e3917658493dc977d019f32860f051f79f06f76b8326185e7f547d0be61d26fa7523e8c0a76fd2c01371902a1ffbd845b0b0745ebaf1cc1f5618a9b8a54a5425aab7785446b7ec2b56f6089a2ec2e006a9e92c4fd6381e58eb29a64ca1435fd1722259294b1b9923924434fd9374e1c1dc935467cbf8e5e29914e43ee9a6dec65fe7ae5f3384278e08495550485ff9dd472a007cceb2224b5d574b80fbf3e7f34d5b53a3beed611d5c7277e61ff1ce5b0c3a2a58cc0a957f8390aa97182b68aa80ac19f852eb8aaff186c6f86b8c32a94e75f03b9fc3ea05736639d41a03b51f7e0354df43c08ba2c9800c3f6f9e0b1558f61ae3d5bc370e5dda170e0e14e16ef90957041adf3edf536afd750d24e8a7b704972230ba865bd18875f3236700982e368cd0df6eda11fc68c90a685f0b494d1769ef5753a9bfb89683f7ebffa1c6315a8eba2a013daab11dcc9a269da450a3456da1c011aaa466587a2a2216a73defc15daf30456df02e7754df3f126cb56ae56a7bad577ec70c1f07e34beaba6f2b59e4b18e00f3023638a88d8bf8e1fcd17affa06eb4932e260fdf26cddf4da72d637e026ff98267def378adf1783b56ac6f352a272cb6a9b0045d6752a541b096070336bce0aa95f336⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p14i0 : (stored1p14.take 14).all (genuine 32 14)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p14i1 : ((stored1p14.drop 14).take 3).all (genuine 32 14)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p14i2 : ((stored1p14.drop 17).take 2).all (genuine 32 14)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion1p14i3 : (stored1p14.drop 19).all (genuine 32 14)=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested1p14 : Valid 32 14 stored1p14 :=
  convert ((combine (n:=14) portion1p14i0 (combine (n:=3) portion1p14i1 (combine (n:=2) portion1p14i2 portion1p14i3))))

def hit1p14 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn1517 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-1517) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn1097 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-1097) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn677 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-677) 128=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn549 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-549) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn493 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-493) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn437 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-437) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn381 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-381) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn325 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-325) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn269 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-269) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn213 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-213) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn157 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-157) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn101 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-101) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atn45 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) (-45) 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp11 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 11 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp67 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 67 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp123 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 123 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp179 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 179 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp235 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 235 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp291 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 291 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp347 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 347 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp403 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 403 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp459 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 459 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp515 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 515 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp571 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 571 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp627 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 627 56=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp683 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 683 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey1p14atp1103 : Ark.batch (row 8340000 1 14 hit1p14 stored1p14) 1103 415=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span1p14j0 (X : Verdict) (v : ∀ y ∈ hit1p14, X y.1 y.2.1 y.2.2) : Pane 8340000 1 14 (-1517) 3035 X :=
  (stitch (l:=(-1517)) (n:=1528) (r₀:=11) (m:=1507) (j:=3035)
      (stitch (l:=(-1517)) (n:=1136) (r₀:=(-381)) (m:=392) (j:=1528)
      (stitch (l:=(-1517)) (n:=968) (r₀:=(-549)) (m:=168) (j:=1136)
      (stitch (l:=(-1517)) (n:=420) (r₀:=(-1097)) (m:=548) (j:=968)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=420) (b:=(-1517)) (by decide) tested1p14 survey1p14atn1517 v)
      (stitch (l:=(-1097)) (n:=420) (r₀:=(-677)) (m:=128) (j:=548)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=420) (b:=(-1097)) (by decide) tested1p14 survey1p14atn1097 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=128) (b:=(-677)) (by decide) tested1p14 survey1p14atn677 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-549)) (n:=56) (r₀:=(-493)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-549)) (by decide) tested1p14 survey1p14atn549 v)
      (stitch (l:=(-493)) (n:=56) (r₀:=(-437)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-493)) (by decide) tested1p14 survey1p14atn493 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-437)) (by decide) tested1p14 survey1p14atn437 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-381)) (n:=168) (r₀:=(-213)) (m:=224) (j:=392)
      (stitch (l:=(-381)) (n:=56) (r₀:=(-325)) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-381)) (by decide) tested1p14 survey1p14atn381 v)
      (stitch (l:=(-325)) (n:=56) (r₀:=(-269)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-325)) (by decide) tested1p14 survey1p14atn325 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-269)) (by decide) tested1p14 survey1p14atn269 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-213)) (n:=112) (r₀:=(-101)) (m:=112) (j:=224)
      (stitch (l:=(-213)) (n:=56) (r₀:=(-157)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-213)) (by decide) tested1p14 survey1p14atn213 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-157)) (by decide) tested1p14 survey1p14atn157 v) (by decide) (by decide))
      (stitch (l:=(-101)) (n:=56) (r₀:=(-45)) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-101)) (by decide) tested1p14 survey1p14atn101 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=(-45)) (by decide) tested1p14 survey1p14atn45 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=11) (n:=392) (r₀:=403) (m:=1115) (j:=1507)
      (stitch (l:=11) (n:=168) (r₀:=179) (m:=224) (j:=392)
      (stitch (l:=11) (n:=56) (r₀:=67) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=11) (by decide) tested1p14 survey1p14atp11 v)
      (stitch (l:=67) (n:=56) (r₀:=123) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=67) (by decide) tested1p14 survey1p14atp67 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=123) (by decide) tested1p14 survey1p14atp123 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=179) (n:=112) (r₀:=291) (m:=112) (j:=224)
      (stitch (l:=179) (n:=56) (r₀:=235) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=179) (by decide) tested1p14 survey1p14atp179 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=235) (by decide) tested1p14 survey1p14atp235 v) (by decide) (by decide))
      (stitch (l:=291) (n:=56) (r₀:=347) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=291) (by decide) tested1p14 survey1p14atp291 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=347) (by decide) tested1p14 survey1p14atp347 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=403) (n:=168) (r₀:=571) (m:=947) (j:=1115)
      (stitch (l:=403) (n:=56) (r₀:=459) (m:=112) (j:=168)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=403) (by decide) tested1p14 survey1p14atp403 v)
      (stitch (l:=459) (n:=56) (r₀:=515) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=459) (by decide) tested1p14 survey1p14atp459 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=515) (by decide) tested1p14 survey1p14atp515 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=571) (n:=112) (r₀:=683) (m:=835) (j:=947)
      (stitch (l:=571) (n:=56) (r₀:=627) (m:=56) (j:=112)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=571) (by decide) tested1p14 survey1p14atp571 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=56) (b:=627) (by decide) tested1p14 survey1p14atp627 v) (by decide) (by decide))
      (stitch (l:=683) (n:=420) (r₀:=1103) (m:=415) (j:=835)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=420) (b:=683) (by decide) tested1p14 survey1p14atp683 v)
      (apply_pane (h:=8340000) (g:=1) (k:=14) (n:=415) (b:=1103) (by decide) tested1p14 survey1p14atp1103 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset1p14 (X : Verdict) (v : ∀ y ∈ hit1p14, X y.1 y.2.1 y.2.2) : Strip 8340000 1 14 1 X :=
  of_pane (span1p14j0 X v)

end A366724.Briar
#print axioms A366724.Briar.rowset1p14
