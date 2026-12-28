import HazelSieve
namespace A366724.Rowan.Hazel

def stored24n2 : List Ark.Mod := [
 ⟨5,1,0x19ede6f⟩,
 ⟨7,3,0x636ac6a2ade9⟩,
 ⟨11,7,0x1715b8adc17f8b5c5ee3b70dbaadf96⟩,
 ⟨13,8,0x17f93bf5d629b7fd00458b3db1a8d7bf1cc08968566⟩,
 ⟨17,14,0xab7bd25cef9bfdd24f7ebdcaefef99625ff3befcdc697397e88a657f60238347ef06ecfc⟩,
 ⟨19,1,0xa6f140435fc659bd13e4b6561a8b97e87cb64cfa08387d76c97a8528da8623f48c0f32a9b0afd6e3414951b577⟩,
 ⟨23,6,0x155a5d9c20c62e8bacdc2796149fc5aa88e190588b29c832f44ebeb40237ab4df8f3e300d262b8b20db33ceb5ee03c279786fff45e47412c8750c2a04432d13c50d4e⟩,
 ⟨29,13,0x130d83b9966c85586f51be2e627fae280abe9031748c979ef44955c301d07e6c92dd2fb5a5b7e7735f7fab21a0ce8bbfbe8a7e806efe590d2eea70bc616d62ebf93d27775d5992a4cc9314c230b7cde6fbf8fe040e809eefd83c9d6ef4c4ef8054d9724d1b758f5d99b⟩,
 ⟨31,21,0x1d490cbeede2b84bb47a2637733fde997763c15a486cdfba832db21604e296290db067655ebe272e372e19a02baeace9930c675e79ec3cac67b5f82d8e00f49080a5f304e719cfbb63dd0862a4500aea8beb1e213fdb64463700cb511f56db0e3a51f0c892cce1643ec7c7bcf91a9b0aa71387be128b251b⟩,
 ⟨37,32,0xdfd0171e58a1883b967d3cdef820d5306677dc3b0d17d7e80cc5b337e8c0549f60ad0cabbde89d12b4805ac537f6b3712706086a98333bf187306d036fa059aeda146d6d94d825e2c583ad61330c7cb20eb1c078a50bd7ac88f5a25731bed4af46398a250afa562c62110f1badbcfb495651cadd7b71f96e4fbe6332f5039f5c376ac4fedf39620551496f8c94f396522dc5f0034572c6be37a14a3f5ebfbeae281d8bbc7f7b5ef68abf12⟩,
 ⟨41,3,0xd797396823c7d4af8c92222f0ee9a257df0eef49593ff281e96d194f29f6b3dbf1c27647a5b7170977d730ff37bc8f3fd6d78965a55768dfcbd6a3f14a3b2e80107fafebf5fd8437b406521ae5aebe76005b18345acd4ed806f815039f2f5584ed524c7d4af8d86c71300f203b9b394285575f9725b681e96c9ff9dc3efa525efed8aea36fe2c4ff937fcebfffd0cb4d7476ee77baeb5599ec2ca58389875f020bf72ca9bf6e37d62226e3874ba21be5983eb3833f1fcdeb5bc32c87216fb1e80b11efee6c2729bc55fb537f46c9263ea57c⟩,
 ⟨43,13,0x1148f58e018fd281c531321505296eccfafe684271faeb8b1f4eb13b3642ab8aaa01096fe5cff6b86d7572a633effda9c511de398fbe9423e762863c357cbff836e82ded710a221336de3dec8d95824126fd9fb0bc2c96968908c576b04b121ed3e9b36120229daa919e16a43defb5cc62d166fa10cd09f0b06f0e3637eb3d5e4070c7bd2b87b02cd38e503383a3ee537b15514867b46d6f0182d904298085e8389b440f4a9b2647bb93855a6efba474cfa05ad8a06efcf44806c0cbc7cf6d2cb2dd3532496f05f31dd6094c522ebfcd7b47d58ec9945cdd4f65af135eb0288e231bf840664770c⟩,
 ⟨47,24,0x167481caef3c7ea2d11969077b957c455ce94178576b0148125b6036bd053867be14791787d86efc229bdb5de394c944adc9aff91bca42523ff1f36c0eb7d43fef3211cb0441ea351b11bc09af74df61f462b7e3955ee720621967a944222b308eda68a42e5aaadc4aaa335f846aede01062eb0b049c33e4d0cb3a06a27b5252c7d3595514e3056bc5d2a7592ee84db7a54773dce1941d3cd9761c8defc777c736b44ab85f029f461e934a9560f509831004f369919b86190f2e34e5021aad93a9efa8cbd3c45bd417fd55571ac92dab7e66db1e40bf194e40c0bae8cfcceafa2ba240d6357c64fa124a1b0142c826976d96fe34bb61622c8480bfcfba994333fed3904a922ba3d1a4b068fb5653da5b3b04bb6eb⟩,
 ⟨53,37,0x1516bc30bfc622a5b02660e4e03b3c56d3b1e0747ea5fccd38aec318d3d59793e71c8e7ae84160dafecd31c87f985d634d857958f6bccbbd724df8d252688831bdeb795bbf7e1118bb0ed00fe0f095022bf652fe49f6de5a49b5a80dd31241c4dffbf3ae67ac98eff3f2225c487d97962bb06800bf98045eb5e310c9825cfc5fbba0b5d1aa6fb36a90e4381f762eca18d6eeb23893501bb8822113373f03e404270bd91860e61700e587cddfbdc480491313bdb45717da4cde56161656bc128215e563daac69b090b5c1362c1ecdb6e7cdaf0719de4f4d5e58c6396a4f949eff4d715cb748f2d6ae22b2cce4bdf295385c8789e5d18b3971d70a54c1a07c38cb9e6ad5c7f3ac02d3ec24b2ce10b6419282884826dd4933fe2bb5ca26b1d560e2253127f6a8a950b458ee110e497b21ab4fc67566732f5d5d5be6fa7d6a86cb998ab9cfafd86b91d3f3b8aee6a5c64d97d8a6292f5cd465337483c2aecf7a051⟩,
 ⟨59,8,0xc86d5603c1a3bece900733db284a35152ebd8a4f458d96b2411e525060b579960763c23310e8ce046b0b5d1979f6ffc07eb0286b42be4a7bde85e95811d8e69ac2228c81fde17d29d9cbb5c3a51330cd1224f5390b1ddaeaebda982103ca5e4da84543b904d1e0d635c3fdbcc37fcaf4eee79acbd4623b187944e6f9d19aa1efb2417cd248d092e666c22a14a07d1ce638a0984e7abcfab0373b2ae19f73ad6643d3608a59fdd512f871e86588244e56d137f9b415def2e57218b8efe9249f3d6be296de0ec9522f0232cbb3876302157b37adb6edc332671ddac4c5fa75eb7b1ba0314ed2514444ce0d757d1c257509538b69bdbdcaa2514eed93b7900a51d048df04942f9c14df72c4c130d4ae09a2fd30ba387bfd232c27a69a6c20a7405e8f6c9ea8ec0c8ba6fa7d6b37a1d98cd815e8d93f8152afde3087de70813140dceecf033b2f367b4b8167144eb16917a1a7479e15835361273b9cc9b5abbcd7d94a07a7f1321dde1c2dffc3a632ef903fabc877e99938a594ce385d0d7b3a8fc61616ca60424b7660bdf19e3fd4babdac89c2a0581308e926d06025cdc38600eee0119d3305846d45ba93bcfd07f37e12d5207f⟩,
 ⟨61,7,0x12106cb39cbb91aa2f6ed1ead81303d49d65aa3e92ed0bd19b75903b20702d6c048e9298b842fc166c529cef79f6baed4e4bdc7aec92ebbcc7c65c5d1c545f3bdc2e6111215d5733b94eca449aeb04bcffff3d20ecc6bfab47fe9ae450175ecb33631a40f7d90e8c7d0257863007e191286b8e31c204f47158f63a773bfc4af0d3ee9b51c88fc13b00044384c4bdc36d0e0b592a9e1a128ba3e6243813d98ad4087f89a0b19b56058e4571fde7e2448839f5adbf38586a49ae863088d7938a75440d498d83d1e37bd700b9757b2bcec196bf5a60dc5536da7ab1ab00c6780c52d402f85cdfb1cc792edbda67aeeeb5176f4dec73051d4a9e2f4b2f6cbf84f52676779b8c6e26f6bdce39ae7f5457e1d74667dcbf782acd98e101411a84f9d65de4282f4f28491953942bed0e31737b4b6e241b3ffa9edaa41a73b3fa824fb0fe61489e902df8e35438bca83154451fe737ea2c3777a28034cf9a73e13ae7192b1d6ec3eab1f3d6f20a5561c6ad6b3bff72f552ad2b43cfb88297572d48bad777d3153f57403cd2369a6719945fd297446d9f6b595ea6be1f73a7985bb4e7842981b4cacc9aaca478f95378744d18be80695227f1ae5f59aa25957fdd6978f49af951c8fd00ef5e767b1c6644c48efa3639e⟩,
 ⟨67,37,0x75e90c42039b07940467305c79a9a9a0afdc6c1c6a828ee642b94f4327aa6a962018142f601199869e55e4d2767fbc8b939d1fe29b60d6bbc9ff464f4d154143e82992d8da04e86432f441959324619c0e777d1e88dc12573b858d30196d6a6439440bbe02d794243a1c5882ea757db46529097f612d526ab92cf76086d69630abbd33b5d17ad08ff816d5ecda254e99c9774ee4e2071037a8899ce4b9fa502e2d67157576fc171fd5f08603e1bfd2e0fd8db2a257c58540a6623dccd070f0f1f49b7c97379f21cdb6eee3e6e9053b19b122a3c885d037d3573b2632a2cb9816489694f44ea6950e6eb5a3cce7f02faebad6290d3e03c7164fbc6bda41b787972aa63a494b94506caf99571be223b7b364b51633f7b72e2ca71b55a56fd8effd2f79e0b08d13555e8ad1003355f0ab905c4d0212f75c5423220941f7fca1eee4d274ae51e613cd48f22e6c5ce375043c4842e47e4c39cbfef2b9ba6594ed8eef27a815f97682fde5d3017ccb5673876f59ec6295dc7d8af10e02ac8f288991921df24f32dec7736fcdb975431c0ad1bad19edee4efaf223ee5d9f3003e82124676c6bd36030f2cce90870f4f2c43b0b02e38154aca73e6d0e9a03c5fe9a4f60c42daac06a81d63caab82d1687b59c281ba27ebc653b1fc31ad63b8cfaab2e8e81666bb25782e2dfa7a41a1608c41aeb933d2211e3c32d54a0e12d3c6581adfcfa5a4ed1e0f2eeffe74a918b7f6d55b119a9a9ca23f53dc90a86c47d4a56912807f9130b9ae35f88ba2ba267131493a9923⟩,
 ⟨71,54,0x181868cef80cb87fecc79c89c46a4471355b527327e3dd193d4b58d2d6ecafbce98a63ae22d68c1f7bb8e511c98e6dc280b8187ffd475f1aca62857e78e22afcfe81d7c5fc61b0f8de6db5b11a081f49ebcde36c498c558c5931c2eefd4e21866445ff1ea8366197ca4b9e4a176c5d54959a230a7daff12cec344aa0a85cda45c7022d5f5b3cb93cf9301fe5eba48785f552e8a1117e6834b44183b851e6ffef8a261471f2896561442372a03afdef71fabde81f833fa5e768e524c49771464f5872b401cf2823c8104fe6daa68a4f839d2058bd7fcc97092e95a402a5341b97a89921680a1338495c5e6d7ea4467a2d1986b69b5d7f964ff7d11fdfc77d2d627c030622f6fb2330537481c21743c50a99f87980d54cab31dca36ae24d293101664fd6580f0fdc029d1b78540ebfd83c83959b0b44d3537b91b3bed3b0470659b80520cafaadd3c8cb60697897e7ca93677ed9484f44c4c3244dace14c8c2f630865a7ac36f3505917473dc66110bcc4f03cd5175e8b5244c0ae033f337303af527a684a481fe2ab6074dd82e3fa2e193a3c6cee6d0955e83bdf940e77f79b38e39d1e7c32178d459aaf441a0d2ebb747bb7695cb4493b14356551dc3bb52c99e4ba11821dd29bb1707e27e01553210946a17be520e0bd20d043a172716d79c10a44f20c2c05c3d172c3aa5b52a7cf69b1f728b6bf712bf73ed470504a83e8b5481d98bc0f599211a806820f1caa1675852f12410f3f27ee3dae16db4cc14bc490438e550b3ac103555ed7f8669054934c59c90424a57843883604c68fb6461abf3774b1c002321a166a670443b945fa3e7ea9e3ec9783b97a1f8f1923c591fcf4e7807f77ceae9c40c52655f62851905de095139c330⟩,
 ⟨73,54,0x17ad53f70b1273565360947650cf3f7df3dd5178973d1d216c88780334933f940ef020079f664bffb3abc28a61e73aebf763cfc91ef11472b49ce4700a42c1ae391f1168c13a8ae8f204a1a8a9639e11f7833fbef201154204549ec0eecbce9f55951f888c8517a8b6f2784e0c6711c09c99af343b1a5e9285966f5ec95ea7ccf1ee19cef7b70bf3847d211cdce84f5e03531693a8eb81981e84f6b451325d4ec0a4c1d8bfe8e87fea16aabeb058c398179495029a1e6ba10d2d957a3b85949bfded02f4b5c3791602d235588ae1d13bfdfa8dbb07da36cf819cf8e991ec834aec73dda2975c1da6342b6504f1ef48f4007844da12e2f1c98a7a84fa2a86affe8c3474428b5bdd08c8486d06c5e909c19a0100fdbb2337f7a7be0941fbaffb50c31573d22bdd70734a13e32eb921a907adb2a93e2cdf034c8b030e0f47ca05fc06012f2b9d7b4109fe7381f12becad3904c3c6c550addd2ca675b84023eab78f79ffc86173f61636a8db1e70fde8e0514e9f814fca8aa8942cf84e483e3c519b785dbd89f2fc4cf716bf97c27096ccadf5de0ebf7d8f73b7c9e7119bb5b86a754c0aa15f788f7ece08ff227dd115c9b2b6ded15d673e07efca662c98baea5d553fc350fe35483095f68953f68ff2b8ad6b5fed1fe5715ad6be8952484fd9e2ffe184bad0a39a1add8c9aaf577f1cca95413160b9310b03dbbfb405fa3cc8534dd052580ed1be7be879df277607a03126006cc837f8942b122a330f10d99627154d192da83db3db8dd61f9c30cf2e34aeda4dc96e9368a9835014abcf95c718a16edb406ecb7fdfc8501b2a87343705fe7f390b766003ea86c56fdd7c80237ba88a06e24c335df3440553d3c5aad821c1a80d2e2cf9a89c46d6c331895dacbb5986135d0a16832e88abda7889c3ef624a233da3d5045d6b8eeda36⟩,
 ⟨79,14,0x1c5364ec02b92e2164594df46e06d7604d8063e1073824b1e0bae07539bc57735deee8c9d984389032b7057b96e13a00ff1841b8f628a50d4c6869cccbc81651407230bdfa033af88699f442a74482ba1739727633886f168299d5a5c03ed57f2ab5719c4e186fd1443463d397539d0bafc38b85f967db8a329e89a8f439b9d704a53340bbb210eebc4c2f3d7e74f58ef4b845f59abea2bb43fa6176acf2b68372a1473466c69e3abd722cedb676cd0c6aefc42db2eea84a79dee2a346e3425848f562c999f8dda15c6f9f674b167761f0200ddffc48777c2e97416df6d13e903aa295f3def0d72b4346a1643ccc713bdcfa52b2569aa1c59e4e7bfc960f7a2be937599c294ca6b1315b90bef267a3f482e5a1489a865a7c05947cc42ec4d0730efb09efbb835c17feb3a4dc0bd7f2f49dd1bb8ebbd7cf36b95242ba5c280223e673223e7019190ff83f1f5afd79a27958d17ba604658a91662b9ffe204cae8408a070c1629b837c4d723fe6600c6baa859b87d68fe124a02dba2a999168d75b5842890819f34ef2792929cb92f3e47bc7e9fe01d09148ec959dbd8e572e09f125ed1d0d482e9b482e04f83968d04d8456dabac656d5e316efda056fb81e1f06bed04a66737151039254edf18b8e36900db568085c984cc9a5098c82eb8910bddb29cc4c6e7f15a9c9e78eca659a8e9a30d08dcc72d522c0aa90807e0c9ee1a0dfb6e3fc5eb98a455649d7f31a4199b49d943bfc6db7513076a880cdf31142247cb0ee6fc56ae24fc53c7d44a077207820b058e4f6bcabf76b8c18fe892f8e553419c884f659d0aacde453b8ce3ab2bf804da865e497e0fff8d59edc2ed3bcfa6aa74670c9422f7b3340402515b25218165875de8311d10cde0237a94a4cecab10a30e584dac3bb20e2010af5dcf205a193b3d2fd862836728263ea6754c5b4721eea631bf3ac12f061f7e7b4cc22ac28c184cf10ed07ff6f1d07630bcc07a1e73c2238b853fda97ac7c6dbb03a0fad33b84243ae829af8ccb35c4584571c659fac55b8e317619778b8b3cb3ef6a3255f1b4261c2000bfb5b0465220fdb8eb76fe369453375c77c7afaefc2ca⟩,
 ⟨83,32,0x1d7e059d85372cbc466dcca9f6c70cdfb1bcbcff9a636e553466397c11918d997c09498624fb4dc80328914de28e63b025aa2267c6024a04e0a47163ac1cfff4be4f4b06bb916fc16f8e6ff746aadc0813c893773836c5896540a200d7ba899b2c9a857a07428383bb47693f6bc77dc75ae50478a14d3ba20cd0ccc77c9d80621e7ba9a405692666ccff69fbc66e1ce5e66eab6c2e931cecf1025e842bc75fe178bc028e15c5c89617520f2ed7b31ef7d5e796ed91b54bc2d51c2659033bedfa653edc95f2393154b39da983a072c764a691aba06e3d5d2d61ab6afe3593d45a31858b34fc20c98655f0fda5bff81684d0fad6abe0aa046ff98b848eeff6c85eec82756937dd23d62eb5823902165543d7359cd469c02a4f714f7f91dddc6519443227f6312065e02587a1a9c578c82bb6969068de4b88fe73b4fa7567838da75ff104ad5900e4c6ae94ff8e37f711c9eae7cc9bce157258534a1c25003b0b3b0de7f42a57394a7723c7cd48c1a8c48c68be104a9de778386556db7693d2d90695b6b48a34bbfcd259e57086ca628e5d0723e13cba5bcaa824d012ede0b0aa42b089acce5d96bf0df5c08545a94e24da18cca7f7e3908e8fd16d6243695a44ec7a3f7d538e936849bf9314fed1f7ec06b7ca7709ea81edcf6cd363dbb9d34ba480dc20507ed3e1f285f5b6828e11018be36c46bac21a5902829f24ff7102d05d052c9e704c7c68341bef63ae9de33c8117336c52621a401e059d5ee3ec1294c93ef48e50cf3aa5537ae3844ce69f446184b61f48d0e808698e988668ef486914c8318d0dc20e60bbc0fa258cd21ecd23197cf0d594bc213c1e5fa2539f23c415b57e557dec9bb1dca5e2ec6f4451ad96984123f9f790377edb547811bdf48639de3d2dd86a2496d98b937d37bfff4d943f673990f58462704a4c52151a1db3d8e140c79b0207150e2c8fc5da55e3095e1c220ffea0ee5c915fd3b234057385d6cbc7da4bd8d2bc0ff2642462d8387e8af6d4699342d517ea33827aedaf6c043d336ef4d25a7d7819e50875fa079aea2257b0d8a049a9dc209a0df23b73ab2f6bdb40764a10d278e466a11ab1e5cf9cf8c8a364e2cfb3558a543d395c463917f54c914d3abd352f2c032bc3eb4d98baf94e2b81080cb1b07cde40cfd90d653bade0ea435fec17e3e33ea54cc2396a448c1049f19bafdad525b84f2caa01b⟩]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24n2i0 : (stored24n2.take 14).all (genuine 96 (-48))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24n2i1 : ((stored24n2.drop 14).take 3).all (genuine 96 (-48))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24n2i2 : ((stored24n2.drop 17).take 2).all (genuine 96 (-48))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem portion24n2i3 : (stored24n2.drop 19).all (genuine 96 (-48))=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem tested24n2 : Valid 96 (-48) stored24n2 :=
  convert ((combine (n:=14) portion24n2i0 (combine (n:=3) portion24n2i1 (combine (n:=2) portion24n2i2 portion24n2i3))))

def hit24n2 : Ark.Hits := [
  ]

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn3453 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-3453) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn3033 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-3033) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn2613 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-2613) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn2193 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-2193) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn1773 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-1773) 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn1353 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-1353) 296=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn1057 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-1057) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn1032 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-1032) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn1001 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-1001) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn976 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-976) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn945 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-945) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn920 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-920) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn889 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-889) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn864 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-864) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn833 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-833) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn808 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-808) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn777 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-777) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn752 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-752) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn721 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-721) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn696 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-696) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn665 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-665) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn640 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-640) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn609 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-609) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn584 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-584) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn553 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-553) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn528 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-528) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn497 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-497) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn472 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-472) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn441 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-441) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn416 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-416) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn385 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-385) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn360 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-360) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn329 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-329) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn304 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-304) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn273 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-273) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn248 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-248) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn217 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-217) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn192 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-192) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn161 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-161) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn136 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-136) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn105 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-105) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn80 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-80) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn49 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-49) 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atn24 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) (-24) 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp7 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 7 25=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp32 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 32 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp63 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 63 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp483 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 483 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp903 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 903 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp1323 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 1323 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp1743 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 1743 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp2163 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 2163 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp2583 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 2583 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp3003 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 3003 420=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem survey24n2atp3423 : Ark.batch (row 41430000 24 (-48) hit24n2 stored24n2) 3423 31=true := by decide +kernel

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem span24n2j0 (X : Verdict) (v : ∀ y ∈ hit24n2, X y.1 y.2.1 y.2.2) : Pane 41430000 24 (-2) (-3453) 6907 X :=
  (stitch (l:=(-3453)) (n:=2981) (r₀:=(-472)) (m:=3926) (j:=6907)
      (stitch (l:=(-3453)) (n:=2589) (r₀:=(-864)) (m:=392) (j:=2981)
      (stitch (l:=(-3453)) (n:=2396) (r₀:=(-1057)) (m:=193) (j:=2589)
      (stitch (l:=(-3453)) (n:=1260) (r₀:=(-2193)) (m:=1136) (j:=2396)
      (stitch (l:=(-3453)) (n:=420) (r₀:=(-3033)) (m:=840) (j:=1260)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=(-3453)) (by decide) tested24n2 survey24n2atn3453 v)
      (stitch (l:=(-3033)) (n:=420) (r₀:=(-2613)) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=(-3033)) (by decide) tested24n2 survey24n2atn3033 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=(-2613)) (by decide) tested24n2 survey24n2atn2613 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-2193)) (n:=420) (r₀:=(-1773)) (m:=716) (j:=1136)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=(-2193)) (by decide) tested24n2 survey24n2atn2193 v)
      (stitch (l:=(-1773)) (n:=420) (r₀:=(-1353)) (m:=296) (j:=716)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=(-1773)) (by decide) tested24n2 survey24n2atn1773 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=296) (b:=(-1353)) (by decide) tested24n2 survey24n2atn1353 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-1057)) (n:=81) (r₀:=(-976)) (m:=112) (j:=193)
      (stitch (l:=(-1057)) (n:=25) (r₀:=(-1032)) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-1057)) (by decide) tested24n2 survey24n2atn1057 v)
      (stitch (l:=(-1032)) (n:=31) (r₀:=(-1001)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-1032)) (by decide) tested24n2 survey24n2atn1032 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-1001)) (by decide) tested24n2 survey24n2atn1001 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-976)) (n:=56) (r₀:=(-920)) (m:=56) (j:=112)
      (stitch (l:=(-976)) (n:=31) (r₀:=(-945)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-976)) (by decide) tested24n2 survey24n2atn976 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-945)) (by decide) tested24n2 survey24n2atn945 v) (by decide) (by decide))
      (stitch (l:=(-920)) (n:=31) (r₀:=(-889)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-920)) (by decide) tested24n2 survey24n2atn920 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-889)) (by decide) tested24n2 survey24n2atn889 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-864)) (n:=199) (r₀:=(-665)) (m:=193) (j:=392)
      (stitch (l:=(-864)) (n:=87) (r₀:=(-777)) (m:=112) (j:=199)
      (stitch (l:=(-864)) (n:=31) (r₀:=(-833)) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-864)) (by decide) tested24n2 survey24n2atn864 v)
      (stitch (l:=(-833)) (n:=25) (r₀:=(-808)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-833)) (by decide) tested24n2 survey24n2atn833 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-808)) (by decide) tested24n2 survey24n2atn808 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-777)) (n:=56) (r₀:=(-721)) (m:=56) (j:=112)
      (stitch (l:=(-777)) (n:=25) (r₀:=(-752)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-777)) (by decide) tested24n2 survey24n2atn777 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-752)) (by decide) tested24n2 survey24n2atn752 v) (by decide) (by decide))
      (stitch (l:=(-721)) (n:=25) (r₀:=(-696)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-721)) (by decide) tested24n2 survey24n2atn721 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-696)) (by decide) tested24n2 survey24n2atn696 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-665)) (n:=81) (r₀:=(-584)) (m:=112) (j:=193)
      (stitch (l:=(-665)) (n:=25) (r₀:=(-640)) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-665)) (by decide) tested24n2 survey24n2atn665 v)
      (stitch (l:=(-640)) (n:=31) (r₀:=(-609)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-640)) (by decide) tested24n2 survey24n2atn640 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-609)) (by decide) tested24n2 survey24n2atn609 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-584)) (n:=56) (r₀:=(-528)) (m:=56) (j:=112)
      (stitch (l:=(-584)) (n:=31) (r₀:=(-553)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-584)) (by decide) tested24n2 survey24n2atn584 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-553)) (by decide) tested24n2 survey24n2atn553 v) (by decide) (by decide))
      (stitch (l:=(-528)) (n:=31) (r₀:=(-497)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-528)) (by decide) tested24n2 survey24n2atn528 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-497)) (by decide) tested24n2 survey24n2atn497 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-472)) (n:=392) (r₀:=(-80)) (m:=3534) (j:=3926)
      (stitch (l:=(-472)) (n:=199) (r₀:=(-273)) (m:=193) (j:=392)
      (stitch (l:=(-472)) (n:=87) (r₀:=(-385)) (m:=112) (j:=199)
      (stitch (l:=(-472)) (n:=31) (r₀:=(-441)) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-472)) (by decide) tested24n2 survey24n2atn472 v)
      (stitch (l:=(-441)) (n:=25) (r₀:=(-416)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-441)) (by decide) tested24n2 survey24n2atn441 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-416)) (by decide) tested24n2 survey24n2atn416 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-385)) (n:=56) (r₀:=(-329)) (m:=56) (j:=112)
      (stitch (l:=(-385)) (n:=25) (r₀:=(-360)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-385)) (by decide) tested24n2 survey24n2atn385 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-360)) (by decide) tested24n2 survey24n2atn360 v) (by decide) (by decide))
      (stitch (l:=(-329)) (n:=25) (r₀:=(-304)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-329)) (by decide) tested24n2 survey24n2atn329 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-304)) (by decide) tested24n2 survey24n2atn304 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-273)) (n:=81) (r₀:=(-192)) (m:=112) (j:=193)
      (stitch (l:=(-273)) (n:=25) (r₀:=(-248)) (m:=56) (j:=81)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-273)) (by decide) tested24n2 survey24n2atn273 v)
      (stitch (l:=(-248)) (n:=31) (r₀:=(-217)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-248)) (by decide) tested24n2 survey24n2atn248 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-217)) (by decide) tested24n2 survey24n2atn217 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-192)) (n:=56) (r₀:=(-136)) (m:=56) (j:=112)
      (stitch (l:=(-192)) (n:=31) (r₀:=(-161)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-192)) (by decide) tested24n2 survey24n2atn192 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-161)) (by decide) tested24n2 survey24n2atn161 v) (by decide) (by decide))
      (stitch (l:=(-136)) (n:=31) (r₀:=(-105)) (m:=25) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-136)) (by decide) tested24n2 survey24n2atn136 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-105)) (by decide) tested24n2 survey24n2atn105 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=(-80)) (n:=983) (r₀:=903) (m:=2551) (j:=3534)
      (stitch (l:=(-80)) (n:=87) (r₀:=7) (m:=896) (j:=983)
      (stitch (l:=(-80)) (n:=31) (r₀:=(-49)) (m:=56) (j:=87)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-80)) (by decide) tested24n2 survey24n2atn80 v)
      (stitch (l:=(-49)) (n:=25) (r₀:=(-24)) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=(-49)) (by decide) tested24n2 survey24n2atn49 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=(-24)) (by decide) tested24n2 survey24n2atn24 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=7) (n:=56) (r₀:=63) (m:=840) (j:=896)
      (stitch (l:=7) (n:=25) (r₀:=32) (m:=31) (j:=56)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=25) (b:=7) (by decide) tested24n2 survey24n2atp7 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=32) (by decide) tested24n2 survey24n2atp32 v) (by decide) (by decide))
      (stitch (l:=63) (n:=420) (r₀:=483) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=63) (by decide) tested24n2 survey24n2atp63 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=483) (by decide) tested24n2 survey24n2atp483 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=903) (n:=1260) (r₀:=2163) (m:=1291) (j:=2551)
      (stitch (l:=903) (n:=420) (r₀:=1323) (m:=840) (j:=1260)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=903) (by decide) tested24n2 survey24n2atp903 v)
      (stitch (l:=1323) (n:=420) (r₀:=1743) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=1323) (by decide) tested24n2 survey24n2atp1323 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=1743) (by decide) tested24n2 survey24n2atp1743 v) (by decide) (by decide)) (by decide) (by decide))
      (stitch (l:=2163) (n:=840) (r₀:=3003) (m:=451) (j:=1291)
      (stitch (l:=2163) (n:=420) (r₀:=2583) (m:=420) (j:=840)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=2163) (by decide) tested24n2 survey24n2atp2163 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=2583) (by decide) tested24n2 survey24n2atp2583 v) (by decide) (by decide))
      (stitch (l:=3003) (n:=420) (r₀:=3423) (m:=31) (j:=451)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=420) (b:=3003) (by decide) tested24n2 survey24n2atp3003 v)
      (apply_pane (h:=41430000) (g:=24) (k:=(-2)) (n:=31) (b:=3423) (by decide) tested24n2 survey24n2atp3423 v) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide))

set_option maxHeartbeats 48000000 in
set_option maxRecDepth 65000 in
theorem rowset24n2 (X : Verdict) (v : ∀ y ∈ hit24n2, X y.1 y.2.1 y.2.2) : Strip 41430000 24 (-2) 1 X :=
  of_pane (span24n2j0 X v)

end A366724.Rowan.Hazel
#print axioms A366724.Rowan.Hazel.rowset24n2
