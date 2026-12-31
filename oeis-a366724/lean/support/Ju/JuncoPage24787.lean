import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at24787 : job kept 24787 = true := by decide +kernel
theorem tested24787 : Done 24787 24788 := one at24787
theorem at24788 : job kept 24788 = true := by decide +kernel
theorem tested24788 : Done 24788 24789 := one at24788
theorem at24789 : job kept 24789 = true := by decide +kernel
theorem tested24789 : Done 24789 24790 := one at24789
theorem at24790 : job kept 24790 = true := by decide +kernel
theorem tested24790 : Done 24790 24791 := one at24790
theorem at24791 : job kept 24791 = true := by decide +kernel
theorem tested24791 : Done 24791 24792 := one at24791
theorem at24792 : job kept 24792 = true := by decide +kernel
theorem tested24792 : Done 24792 24793 := one at24792
theorem at24793p0 : part 24793 0 = true := by decide +kernel
theorem at24793p1 : part 24793 1 = true := by decide +kernel
theorem at24793p2 : part 24793 2 = true := by decide +kernel
theorem at24793p3 : part 24793 3 = true := by decide +kernel
theorem tested24793 : Done 24793 24794 := one (join at24793p0 at24793p1 at24793p2 at24793p3)
theorem at24794 : job kept 24794 = true := by decide +kernel
theorem tested24794 : Done 24794 24795 := one at24794
theorem at24795 : job kept 24795 = true := by decide +kernel
theorem tested24795 : Done 24795 24796 := one at24795
theorem at24796p0 : part 24796 0 = true := by decide +kernel
theorem at24796p1 : part 24796 1 = true := by decide +kernel
theorem at24796p2 : part 24796 2 = true := by decide +kernel
theorem at24796p3 : part 24796 3 = true := by decide +kernel
theorem tested24796 : Done 24796 24797 := one (join at24796p0 at24796p1 at24796p2 at24796p3)
theorem at24797 : batch kept 24797 2 = true := by decide +kernel
theorem tested24797 : Done 24797 24799 := lane at24797
theorem at24799 : job kept 24799 = true := by decide +kernel
theorem tested24799 : Done 24799 24800 := one at24799
theorem at24800 : job kept 24800 = true := by decide +kernel
theorem tested24800 : Done 24800 24801 := one at24800
theorem at24801p0 : part 24801 0 = true := by decide +kernel
theorem at24801p1 : part 24801 1 = true := by decide +kernel
theorem at24801p2 : part 24801 2 = true := by decide +kernel
theorem at24801p3 : part 24801 3 = true := by decide +kernel
theorem tested24801 : Done 24801 24802 := one (join at24801p0 at24801p1 at24801p2 at24801p3)
theorem at24802 : job kept 24802 = true := by decide +kernel
theorem tested24802 : Done 24802 24803 := one at24802
theorem at24803 : job kept 24803 = true := by decide +kernel
theorem tested24803 : Done 24803 24804 := one at24803
theorem at24804p0 : part 24804 0 = true := by decide +kernel
theorem at24804p1 : part 24804 1 = true := by decide +kernel
theorem at24804p2 : part 24804 2 = true := by decide +kernel
theorem at24804p3 : part 24804 3 = true := by decide +kernel
theorem tested24804 : Done 24804 24805 := one (join at24804p0 at24804p1 at24804p2 at24804p3)
theorem at24805 : job kept 24805 = true := by decide +kernel
theorem tested24805 : Done 24805 24806 := one at24805
theorem at24806 : batch kept 24806 2 = true := by decide +kernel
theorem tested24806 : Done 24806 24808 := lane at24806
theorem at24808 : job kept 24808 = true := by decide +kernel
theorem tested24808 : Done 24808 24809 := one at24808
theorem at24809 : job kept 24809 = true := by decide +kernel
theorem tested24809 : Done 24809 24810 := one at24809
theorem at24810 : job kept 24810 = true := by decide +kernel
theorem tested24810 : Done 24810 24811 := one at24810
theorem at24811 : job kept 24811 = true := by decide +kernel
theorem tested24811 : Done 24811 24812 := one at24811
theorem at24812 : batch kept 24812 2 = true := by decide +kernel
theorem tested24812 : Done 24812 24814 := lane at24812
theorem at24814p0 : part 24814 0 = true := by decide +kernel
theorem at24814p1 : part 24814 1 = true := by decide +kernel
theorem at24814p2 : part 24814 2 = true := by decide +kernel
theorem at24814p3 : part 24814 3 = true := by decide +kernel
theorem tested24814 : Done 24814 24815 := one (join at24814p0 at24814p1 at24814p2 at24814p3)
theorem at24815 : job kept 24815 = true := by decide +kernel
theorem tested24815 : Done 24815 24816 := one at24815
theorem at24816p0 : part 24816 0 = true := by decide +kernel
theorem at24816p1 : part 24816 1 = true := by decide +kernel
theorem at24816p2 : part 24816 2 = true := by decide +kernel
theorem at24816p3 : part 24816 3 = true := by decide +kernel
theorem tested24816 : Done 24816 24817 := one (join at24816p0 at24816p1 at24816p2 at24816p3)
theorem at24817p0 : part 24817 0 = true := by decide +kernel
theorem at24817p1 : part 24817 1 = true := by decide +kernel
theorem at24817p2 : part 24817 2 = true := by decide +kernel
theorem at24817p3 : part 24817 3 = true := by decide +kernel
theorem tested24817 : Done 24817 24818 := one (join at24817p0 at24817p1 at24817p2 at24817p3)
theorem at24818 : batch kept 24818 2 = true := by decide +kernel
theorem tested24818 : Done 24818 24820 := lane at24818
theorem at24820p0 : part 24820 0 = true := by decide +kernel
theorem at24820p1 : part 24820 1 = true := by decide +kernel
theorem at24820p2 : part 24820 2 = true := by decide +kernel
theorem at24820p3 : part 24820 3 = true := by decide +kernel
theorem tested24820 : Done 24820 24821 := one (join at24820p0 at24820p1 at24820p2 at24820p3)
theorem at24821 : batch kept 24821 2 = true := by decide +kernel
theorem tested24821 : Done 24821 24823 := lane at24821
theorem at24823 : job kept 24823 = true := by decide +kernel
theorem tested24823 : Done 24823 24824 := one at24823
theorem at24824 : job kept 24824 = true := by decide +kernel
theorem tested24824 : Done 24824 24825 := one at24824
theorem at24825 : job kept 24825 = true := by decide +kernel
theorem tested24825 : Done 24825 24826 := one at24825
theorem at24826p0 : part 24826 0 = true := by decide +kernel
theorem at24826p1 : part 24826 1 = true := by decide +kernel
theorem at24826p2 : part 24826 2 = true := by decide +kernel
theorem at24826p3 : part 24826 3 = true := by decide +kernel
theorem tested24826 : Done 24826 24827 := one (join at24826p0 at24826p1 at24826p2 at24826p3)
theorem at24827 : job kept 24827 = true := by decide +kernel
theorem tested24827 : Done 24827 24828 := one at24827
theorem at24828 : job kept 24828 = true := by decide +kernel
theorem tested24828 : Done 24828 24829 := one at24828
theorem at24829 : job kept 24829 = true := by decide +kernel
theorem tested24829 : Done 24829 24830 := one at24829
theorem at24830 : job kept 24830 = true := by decide +kernel
theorem tested24830 : Done 24830 24831 := one at24830
theorem at24831 : job kept 24831 = true := by decide +kernel
theorem tested24831 : Done 24831 24832 := one at24831
theorem at24832 : job kept 24832 = true := by decide +kernel
theorem tested24832 : Done 24832 24833 := one at24832
theorem at24833 : job kept 24833 = true := by decide +kernel
theorem tested24833 : Done 24833 24834 := one at24833
theorem at24834 : job kept 24834 = true := by decide +kernel
theorem tested24834 : Done 24834 24835 := one at24834
theorem at24835 : job kept 24835 = true := by decide +kernel
theorem tested24835 : Done 24835 24836 := one at24835
theorem at24836 : job kept 24836 = true := by decide +kernel
theorem tested24836 : Done 24836 24837 := one at24836
theorem at24837 : job kept 24837 = true := by decide +kernel
theorem tested24837 : Done 24837 24838 := one at24837
theorem at24838 : job kept 24838 = true := by decide +kernel
theorem tested24838 : Done 24838 24839 := one at24838
theorem at24839 : job kept 24839 = true := by decide +kernel
theorem tested24839 : Done 24839 24840 := one at24839
theorem at24840 : job kept 24840 = true := by decide +kernel
theorem tested24840 : Done 24840 24841 := one at24840
theorem at24841p0 : part 24841 0 = true := by decide +kernel
theorem at24841p1 : part 24841 1 = true := by decide +kernel
theorem at24841p2 : part 24841 2 = true := by decide +kernel
theorem at24841p3 : part 24841 3 = true := by decide +kernel
theorem tested24841 : Done 24841 24842 := one (join at24841p0 at24841p1 at24841p2 at24841p3)
theorem at24842 : batch kept 24842 2 = true := by decide +kernel
theorem tested24842 : Done 24842 24844 := lane at24842
theorem at24844p0 : part 24844 0 = true := by decide +kernel
theorem at24844p1 : part 24844 1 = true := by decide +kernel
theorem at24844p2 : part 24844 2 = true := by decide +kernel
theorem at24844p3 : part 24844 3 = true := by decide +kernel
theorem tested24844 : Done 24844 24845 := one (join at24844p0 at24844p1 at24844p2 at24844p3)
theorem at24845 : job kept 24845 = true := by decide +kernel
theorem tested24845 : Done 24845 24846 := one at24845
theorem at24846 : job kept 24846 = true := by decide +kernel
theorem tested24846 : Done 24846 24847 := one at24846
theorem at24847 : batch kept 24847 2 = true := by decide +kernel
theorem tested24847 : Done 24847 24849 := lane at24847
theorem at24849p0 : part 24849 0 = true := by decide +kernel
theorem at24849p1 : part 24849 1 = true := by decide +kernel
theorem at24849p2 : part 24849 2 = true := by decide +kernel
theorem at24849p3 : part 24849 3 = true := by decide +kernel
theorem tested24849 : Done 24849 24850 := one (join at24849p0 at24849p1 at24849p2 at24849p3)
theorem at24850 : job kept 24850 = true := by decide +kernel
theorem tested24850 : Done 24850 24851 := one at24850
theorem at24851 : job kept 24851 = true := by decide +kernel
theorem tested24851 : Done 24851 24852 := one at24851
theorem at24852 : job kept 24852 = true := by decide +kernel
theorem tested24852 : Done 24852 24853 := one at24852
theorem at24853 : batch kept 24853 2 = true := by decide +kernel
theorem tested24853 : Done 24853 24855 := lane at24853
theorem at24855 : job kept 24855 = true := by decide +kernel
theorem tested24855 : Done 24855 24856 := one at24855
theorem at24856p0 : part 24856 0 = true := by decide +kernel
theorem at24856p1 : part 24856 1 = true := by decide +kernel
theorem at24856p2 : part 24856 2 = true := by decide +kernel
theorem at24856p3 : part 24856 3 = true := by decide +kernel
theorem tested24856 : Done 24856 24857 := one (join at24856p0 at24856p1 at24856p2 at24856p3)
theorem at24857 : job kept 24857 = true := by decide +kernel
theorem tested24857 : Done 24857 24858 := one at24857
theorem at24858 : job kept 24858 = true := by decide +kernel
theorem tested24858 : Done 24858 24859 := one at24858
theorem at24859 : job kept 24859 = true := by decide +kernel
theorem tested24859 : Done 24859 24860 := one at24859
theorem at24860 : job kept 24860 = true := by decide +kernel
theorem tested24860 : Done 24860 24861 := one at24860
theorem at24861 : job kept 24861 = true := by decide +kernel
theorem tested24861 : Done 24861 24862 := one at24861
theorem at24862 : job kept 24862 = true := by decide +kernel
theorem tested24862 : Done 24862 24863 := one at24862
theorem at24863 : job kept 24863 = true := by decide +kernel
theorem tested24863 : Done 24863 24864 := one at24863
theorem at24864p0 : part 24864 0 = true := by decide +kernel
theorem at24864p1 : part 24864 1 = true := by decide +kernel
theorem at24864p2 : part 24864 2 = true := by decide +kernel
theorem at24864p3 : part 24864 3 = true := by decide +kernel
theorem tested24864 : Done 24864 24865 := one (join at24864p0 at24864p1 at24864p2 at24864p3)
theorem at24865p0 : part 24865 0 = true := by decide +kernel
theorem at24865p1 : part 24865 1 = true := by decide +kernel
theorem at24865p2 : part 24865 2 = true := by decide +kernel
theorem at24865p3 : part 24865 3 = true := by decide +kernel
theorem tested24865 : Done 24865 24866 := one (join at24865p0 at24865p1 at24865p2 at24865p3)
theorem at24866 : batch kept 24866 2 = true := by decide +kernel
theorem tested24866 : Done 24866 24868 := lane at24866
theorem at24868p0 : part 24868 0 = true := by decide +kernel
theorem at24868p1 : part 24868 1 = true := by decide +kernel
theorem at24868p2 : part 24868 2 = true := by decide +kernel
theorem at24868p3 : part 24868 3 = true := by decide +kernel
theorem tested24868 : Done 24868 24869 := one (join at24868p0 at24868p1 at24868p2 at24868p3)
theorem at24869 : job kept 24869 = true := by decide +kernel
theorem tested24869 : Done 24869 24870 := one at24869
theorem at24870 : job kept 24870 = true := by decide +kernel
theorem tested24870 : Done 24870 24871 := one at24870
theorem at24871 : job kept 24871 = true := by decide +kernel
theorem tested24871 : Done 24871 24872 := one at24871
theorem at24872 : job kept 24872 = true := by decide +kernel
theorem tested24872 : Done 24872 24873 := one at24872
theorem at24873p0 : part 24873 0 = true := by decide +kernel
theorem at24873p1 : part 24873 1 = true := by decide +kernel
theorem at24873p2 : part 24873 2 = true := by decide +kernel
theorem at24873p3 : part 24873 3 = true := by decide +kernel
theorem tested24873 : Done 24873 24874 := one (join at24873p0 at24873p1 at24873p2 at24873p3)
theorem at24874p0 : part 24874 0 = true := by decide +kernel
theorem at24874p1 : part 24874 1 = true := by decide +kernel
theorem at24874p2 : part 24874 2 = true := by decide +kernel
theorem at24874p3 : part 24874 3 = true := by decide +kernel
theorem tested24874 : Done 24874 24875 := one (join at24874p0 at24874p1 at24874p2 at24874p3)
theorem at24875 : job kept 24875 = true := by decide +kernel
theorem tested24875 : Done 24875 24876 := one at24875
theorem at24876 : job kept 24876 = true := by decide +kernel
theorem tested24876 : Done 24876 24877 := one at24876
theorem at24877 : job kept 24877 = true := by decide +kernel
theorem tested24877 : Done 24877 24878 := one at24877
theorem at24878 : job kept 24878 = true := by decide +kernel
theorem tested24878 : Done 24878 24879 := one at24878
theorem at24879 : job kept 24879 = true := by decide +kernel
theorem tested24879 : Done 24879 24880 := one at24879
theorem at24880p0 : part 24880 0 = true := by decide +kernel
theorem at24880p1 : part 24880 1 = true := by decide +kernel
theorem at24880p2 : part 24880 2 = true := by decide +kernel
theorem at24880p3 : part 24880 3 = true := by decide +kernel
theorem tested24880 : Done 24880 24881 := one (join at24880p0 at24880p1 at24880p2 at24880p3)
theorem at24881 : job kept 24881 = true := by decide +kernel
theorem tested24881 : Done 24881 24882 := one at24881
theorem at24882 : job kept 24882 = true := by decide +kernel
theorem tested24882 : Done 24882 24883 := one at24882
theorem at24883 : job kept 24883 = true := by decide +kernel
theorem tested24883 : Done 24883 24884 := one at24883
theorem at24884 : job kept 24884 = true := by decide +kernel
theorem tested24884 : Done 24884 24885 := one at24884
theorem at24885 : job kept 24885 = true := by decide +kernel
theorem tested24885 : Done 24885 24886 := one at24885
theorem at24886p0 : part 24886 0 = true := by decide +kernel
theorem at24886p1 : part 24886 1 = true := by decide +kernel
theorem at24886p2 : part 24886 2 = true := by decide +kernel
theorem at24886p3 : part 24886 3 = true := by decide +kernel
theorem tested24886 : Done 24886 24887 := one (join at24886p0 at24886p1 at24886p2 at24886p3)
theorem at24887 : job kept 24887 = true := by decide +kernel
theorem tested24887 : Done 24887 24888 := one at24887
theorem at24888 : job kept 24888 = true := by decide +kernel
theorem tested24888 : Done 24888 24889 := one at24888
theorem at24889p0 : part 24889 0 = true := by decide +kernel
theorem at24889p1 : part 24889 1 = true := by decide +kernel
theorem at24889p2 : part 24889 2 = true := by decide +kernel
theorem at24889p3 : part 24889 3 = true := by decide +kernel
theorem tested24889 : Done 24889 24890 := one (join at24889p0 at24889p1 at24889p2 at24889p3)
theorem at24890 : job kept 24890 = true := by decide +kernel
theorem tested24890 : Done 24890 24891 := one at24890
theorem at24891 : job kept 24891 = true := by decide +kernel
theorem tested24891 : Done 24891 24892 := one at24891
theorem at24892 : job kept 24892 = true := by decide +kernel
theorem tested24892 : Done 24892 24893 := one at24892
theorem at24893 : job kept 24893 = true := by decide +kernel
theorem tested24893 : Done 24893 24894 := one at24893
theorem at24894 : job kept 24894 = true := by decide +kernel
theorem tested24894 : Done 24894 24895 := one at24894
theorem at24895 : job kept 24895 = true := by decide +kernel
theorem tested24895 : Done 24895 24896 := one at24895
theorem at24896 : job kept 24896 = true := by decide +kernel
theorem tested24896 : Done 24896 24897 := one at24896
theorem at24897 : job kept 24897 = true := by decide +kernel
theorem tested24897 : Done 24897 24898 := one at24897
theorem at24898 : job kept 24898 = true := by decide +kernel
theorem tested24898 : Done 24898 24899 := one at24898
theorem at24899 : job kept 24899 = true := by decide +kernel
theorem tested24899 : Done 24899 24900 := one at24899
theorem at24900p0 : part 24900 0 = true := by decide +kernel
theorem at24900p1 : part 24900 1 = true := by decide +kernel
theorem at24900p2 : part 24900 2 = true := by decide +kernel
theorem at24900p3 : part 24900 3 = true := by decide +kernel
theorem tested24900 : Done 24900 24901 := one (join at24900p0 at24900p1 at24900p2 at24900p3)
theorem at24901 : job kept 24901 = true := by decide +kernel
theorem tested24901 : Done 24901 24902 := one at24901
theorem at24902 : batch kept 24902 2 = true := by decide +kernel
theorem tested24902 : Done 24902 24904 := lane at24902
theorem at24904p0 : part 24904 0 = true := by decide +kernel
theorem at24904p1 : part 24904 1 = true := by decide +kernel
theorem at24904p2 : part 24904 2 = true := by decide +kernel
theorem at24904p3 : part 24904 3 = true := by decide +kernel
theorem tested24904 : Done 24904 24905 := one (join at24904p0 at24904p1 at24904p2 at24904p3)
theorem at24905 : job kept 24905 = true := by decide +kernel
theorem tested24905 : Done 24905 24906 := one at24905
theorem at24906 : job kept 24906 = true := by decide +kernel
theorem tested24906 : Done 24906 24907 := one at24906
theorem at24907 : job kept 24907 = true := by decide +kernel
theorem tested24907 : Done 24907 24908 := one at24907
theorem at24908 : job kept 24908 = true := by decide +kernel
theorem tested24908 : Done 24908 24909 := one at24908
theorem at24909 : job kept 24909 = true := by decide +kernel
theorem tested24909 : Done 24909 24910 := one at24909
theorem at24910 : job kept 24910 = true := by decide +kernel
theorem tested24910 : Done 24910 24911 := one at24910
theorem at24911 : job kept 24911 = true := by decide +kernel
theorem tested24911 : Done 24911 24912 := one at24911
theorem at24912 : job kept 24912 = true := by decide +kernel
theorem tested24912 : Done 24912 24913 := one at24912
theorem at24913p0 : part 24913 0 = true := by decide +kernel
theorem at24913p1 : part 24913 1 = true := by decide +kernel
theorem at24913p2 : part 24913 2 = true := by decide +kernel
theorem at24913p3 : part 24913 3 = true := by decide +kernel
theorem tested24913 : Done 24913 24914 := one (join at24913p0 at24913p1 at24913p2 at24913p3)
theorem at24914 : job kept 24914 = true := by decide +kernel
theorem tested24914 : Done 24914 24915 := one at24914
theorem at24915 : job kept 24915 = true := by decide +kernel
theorem tested24915 : Done 24915 24916 := one at24915
theorem at24916p0 : part 24916 0 = true := by decide +kernel
theorem at24916p1 : part 24916 1 = true := by decide +kernel
theorem at24916p2 : part 24916 2 = true := by decide +kernel
theorem at24916p3 : part 24916 3 = true := by decide +kernel
theorem tested24916 : Done 24916 24917 := one (join at24916p0 at24916p1 at24916p2 at24916p3)
theorem at24917 : batch kept 24917 2 = true := by decide +kernel
theorem tested24917 : Done 24917 24919 := lane at24917
theorem at24919 : job kept 24919 = true := by decide +kernel
theorem tested24919 : Done 24919 24920 := one at24919
theorem at24920 : job kept 24920 = true := by decide +kernel
theorem tested24920 : Done 24920 24921 := one at24920
theorem at24921p0 : part 24921 0 = true := by decide +kernel
theorem at24921p1 : part 24921 1 = true := by decide +kernel
theorem at24921p2 : part 24921 2 = true := by decide +kernel
theorem at24921p3 : part 24921 3 = true := by decide +kernel
theorem tested24921 : Done 24921 24922 := one (join at24921p0 at24921p1 at24921p2 at24921p3)
theorem at24922 : job kept 24922 = true := by decide +kernel
theorem tested24922 : Done 24922 24923 := one at24922
theorem at24923 : job kept 24923 = true := by decide +kernel
theorem tested24923 : Done 24923 24924 := one at24923
theorem at24924 : job kept 24924 = true := by decide +kernel
theorem tested24924 : Done 24924 24925 := one at24924
theorem at24925 : job kept 24925 = true := by decide +kernel
theorem tested24925 : Done 24925 24926 := one at24925
theorem at24926 : job kept 24926 = true := by decide +kernel
theorem tested24926 : Done 24926 24927 := one at24926
theorem at24927 : job kept 24927 = true := by decide +kernel
theorem tested24927 : Done 24927 24928 := one at24927
theorem at24928p0 : part 24928 0 = true := by decide +kernel
theorem at24928p1 : part 24928 1 = true := by decide +kernel
theorem at24928p2 : part 24928 2 = true := by decide +kernel
theorem at24928p3 : part 24928 3 = true := by decide +kernel
theorem tested24928 : Done 24928 24929 := one (join at24928p0 at24928p1 at24928p2 at24928p3)
theorem at24929 : job kept 24929 = true := by decide +kernel
theorem tested24929 : Done 24929 24930 := one at24929
theorem at24930 : job kept 24930 = true := by decide +kernel
theorem tested24930 : Done 24930 24931 := one at24930
theorem at24931 : job kept 24931 = true := by decide +kernel
theorem tested24931 : Done 24931 24932 := one at24931
theorem at24932 : batch kept 24932 2 = true := by decide +kernel
theorem tested24932 : Done 24932 24934 := lane at24932
theorem at24934p0 : part 24934 0 = true := by decide +kernel
theorem at24934p1 : part 24934 1 = true := by decide +kernel
theorem at24934p2 : part 24934 2 = true := by decide +kernel
theorem at24934p3 : part 24934 3 = true := by decide +kernel
theorem tested24934 : Done 24934 24935 := one (join at24934p0 at24934p1 at24934p2 at24934p3)
theorem at24935 : job kept 24935 = true := by decide +kernel
theorem tested24935 : Done 24935 24936 := one at24935
theorem at24936p0 : part 24936 0 = true := by decide +kernel
theorem at24936p1 : part 24936 1 = true := by decide +kernel
theorem at24936p2 : part 24936 2 = true := by decide +kernel
theorem at24936p3 : part 24936 3 = true := by decide +kernel
theorem tested24936 : Done 24936 24937 := one (join at24936p0 at24936p1 at24936p2 at24936p3)
theorem at24937p0 : part 24937 0 = true := by decide +kernel
theorem at24937p1 : part 24937 1 = true := by decide +kernel
theorem at24937p2 : part 24937 2 = true := by decide +kernel
theorem at24937p3 : part 24937 3 = true := by decide +kernel
theorem tested24937 : Done 24937 24938 := one (join at24937p0 at24937p1 at24937p2 at24937p3)
theorem at24938 : batch kept 24938 2 = true := by decide +kernel
theorem tested24938 : Done 24938 24940 := lane at24938
theorem at24940p0 : part 24940 0 = true := by decide +kernel
theorem at24940p1 : part 24940 1 = true := by decide +kernel
theorem at24940p2 : part 24940 2 = true := by decide +kernel
theorem at24940p3 : part 24940 3 = true := by decide +kernel
theorem tested24940 : Done 24940 24941 := one (join at24940p0 at24940p1 at24940p2 at24940p3)
theorem at24941 : job kept 24941 = true := by decide +kernel
theorem tested24941 : Done 24941 24942 := one at24941
theorem at24942 : job kept 24942 = true := by decide +kernel
theorem tested24942 : Done 24942 24943 := one at24942
theorem at24943 : job kept 24943 = true := by decide +kernel
theorem tested24943 : Done 24943 24944 := one at24943
theorem at24944 : job kept 24944 = true := by decide +kernel
theorem tested24944 : Done 24944 24945 := one at24944
theorem at24945p0 : part 24945 0 = true := by decide +kernel
theorem at24945p1 : part 24945 1 = true := by decide +kernel
theorem at24945p2 : part 24945 2 = true := by decide +kernel
theorem at24945p3 : part 24945 3 = true := by decide +kernel
theorem tested24945 : Done 24945 24946 := one (join at24945p0 at24945p1 at24945p2 at24945p3)
theorem at24946p0 : part 24946 0 = true := by decide +kernel
theorem at24946p1 : part 24946 1 = true := by decide +kernel
theorem at24946p2 : part 24946 2 = true := by decide +kernel
theorem at24946p3 : part 24946 3 = true := by decide +kernel
theorem tested24946 : Done 24946 24947 := one (join at24946p0 at24946p1 at24946p2 at24946p3)
theorem at24947 : job kept 24947 = true := by decide +kernel
theorem tested24947 : Done 24947 24948 := one at24947
theorem at24948 : job kept 24948 = true := by decide +kernel
theorem tested24948 : Done 24948 24949 := one at24948
theorem at24949 : job kept 24949 = true := by decide +kernel
theorem tested24949 : Done 24949 24950 := one at24949
theorem at24950 : job kept 24950 = true := by decide +kernel
theorem tested24950 : Done 24950 24951 := one at24950
theorem at24951 : job kept 24951 = true := by decide +kernel
theorem tested24951 : Done 24951 24952 := one at24951
theorem at24952 : job kept 24952 = true := by decide +kernel
theorem tested24952 : Done 24952 24953 := one at24952
theorem at24953 : job kept 24953 = true := by decide +kernel
theorem tested24953 : Done 24953 24954 := one at24953
theorem at24954p0 : part 24954 0 = true := by decide +kernel
theorem at24954p1 : part 24954 1 = true := by decide +kernel
theorem at24954p2 : part 24954 2 = true := by decide +kernel
theorem at24954p3 : part 24954 3 = true := by decide +kernel
theorem tested24954 : Done 24954 24955 := one (join at24954p0 at24954p1 at24954p2 at24954p3)
theorem at24955 : job kept 24955 = true := by decide +kernel
theorem tested24955 : Done 24955 24956 := one at24955
theorem at24956 : job kept 24956 = true := by decide +kernel
theorem tested24956 : Done 24956 24957 := one at24956
theorem at24957 : job kept 24957 = true := by decide +kernel
theorem tested24957 : Done 24957 24958 := one at24957
theorem at24958 : job kept 24958 = true := by decide +kernel
theorem tested24958 : Done 24958 24959 := one at24958
theorem at24959 : job kept 24959 = true := by decide +kernel
theorem tested24959 : Done 24959 24960 := one at24959
theorem at24960 : job kept 24960 = true := by decide +kernel
theorem tested24960 : Done 24960 24961 := one at24960
theorem at24961p0 : part 24961 0 = true := by decide +kernel
theorem at24961p1 : part 24961 1 = true := by decide +kernel
theorem at24961p2 : part 24961 2 = true := by decide +kernel
theorem at24961p3 : part 24961 3 = true := by decide +kernel
theorem tested24961 : Done 24961 24962 := one (join at24961p0 at24961p1 at24961p2 at24961p3)

theorem page24787 : Done 24787 24962 :=
  (pair (pair (pair (pair (pair (pair (pair tested24787 tested24788) (pair tested24789 (pair tested24790 tested24791))) (pair (pair tested24792 tested24793) (pair tested24794 (pair tested24795 tested24796)))) (pair (pair (pair tested24797 tested24799) (pair tested24800 (pair tested24801 tested24802))) (pair (pair tested24803 tested24804) (pair tested24805 (pair tested24806 tested24808))))) (pair (pair (pair (pair tested24809 tested24810) (pair tested24811 (pair tested24812 tested24814))) (pair (pair tested24815 tested24816) (pair tested24817 (pair tested24818 tested24820)))) (pair (pair (pair tested24821 tested24823) (pair tested24824 (pair tested24825 tested24826))) (pair (pair tested24827 tested24828) (pair tested24829 (pair tested24830 tested24831)))))) (pair (pair (pair (pair (pair tested24832 tested24833) (pair tested24834 (pair tested24835 tested24836))) (pair (pair tested24837 tested24838) (pair tested24839 (pair tested24840 tested24841)))) (pair (pair (pair tested24842 tested24844) (pair tested24845 (pair tested24846 tested24847))) (pair (pair tested24849 tested24850) (pair tested24851 (pair tested24852 tested24853))))) (pair (pair (pair (pair tested24855 tested24856) (pair tested24857 (pair tested24858 tested24859))) (pair (pair tested24860 tested24861) (pair tested24862 (pair tested24863 tested24864)))) (pair (pair (pair tested24865 tested24866) (pair tested24868 (pair tested24869 tested24870))) (pair (pair tested24871 (pair tested24872 tested24873)) (pair tested24874 (pair tested24875 tested24876))))))) (pair (pair (pair (pair (pair (pair tested24877 tested24878) (pair tested24879 (pair tested24880 tested24881))) (pair (pair tested24882 tested24883) (pair tested24884 (pair tested24885 tested24886)))) (pair (pair (pair tested24887 tested24888) (pair tested24889 (pair tested24890 tested24891))) (pair (pair tested24892 tested24893) (pair tested24894 (pair tested24895 tested24896))))) (pair (pair (pair (pair tested24897 tested24898) (pair tested24899 (pair tested24900 tested24901))) (pair (pair tested24902 tested24904) (pair tested24905 (pair tested24906 tested24907)))) (pair (pair (pair tested24908 tested24909) (pair tested24910 (pair tested24911 tested24912))) (pair (pair tested24913 tested24914) (pair tested24915 (pair tested24916 tested24917)))))) (pair (pair (pair (pair (pair tested24919 tested24920) (pair tested24921 (pair tested24922 tested24923))) (pair (pair tested24924 tested24925) (pair tested24926 (pair tested24927 tested24928)))) (pair (pair (pair tested24929 tested24930) (pair tested24931 (pair tested24932 tested24934))) (pair (pair tested24935 tested24936) (pair tested24937 (pair tested24938 tested24940))))) (pair (pair (pair (pair tested24941 tested24942) (pair tested24943 (pair tested24944 tested24945))) (pair (pair tested24946 tested24947) (pair tested24948 (pair tested24949 tested24950)))) (pair (pair (pair tested24951 tested24952) (pair tested24953 (pair tested24954 tested24955))) (pair (pair tested24956 (pair tested24957 tested24958)) (pair tested24959 (pair tested24960 tested24961))))))))

end A366724.Junco
#print axioms A366724.Junco.page24787
