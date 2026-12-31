import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at17810 : job kept 17810 = true := by decide +kernel
theorem tested17810 : Done 17810 17811 := one at17810
theorem at17811 : job kept 17811 = true := by decide +kernel
theorem tested17811 : Done 17811 17812 := one at17811
theorem at17812p0 : part 17812 0 = true := by decide +kernel
theorem at17812p1 : part 17812 1 = true := by decide +kernel
theorem at17812p2 : part 17812 2 = true := by decide +kernel
theorem at17812p3 : part 17812 3 = true := by decide +kernel
theorem tested17812 : Done 17812 17813 := one (join at17812p0 at17812p1 at17812p2 at17812p3)
theorem at17813 : job kept 17813 = true := by decide +kernel
theorem tested17813 : Done 17813 17814 := one at17813
theorem at17814 : job kept 17814 = true := by decide +kernel
theorem tested17814 : Done 17814 17815 := one at17814
theorem at17815 : job kept 17815 = true := by decide +kernel
theorem tested17815 : Done 17815 17816 := one at17815
theorem at17816 : job kept 17816 = true := by decide +kernel
theorem tested17816 : Done 17816 17817 := one at17816
theorem at17817p0 : part 17817 0 = true := by decide +kernel
theorem at17817p1 : part 17817 1 = true := by decide +kernel
theorem at17817p2 : part 17817 2 = true := by decide +kernel
theorem at17817p3 : part 17817 3 = true := by decide +kernel
theorem tested17817 : Done 17817 17818 := one (join at17817p0 at17817p1 at17817p2 at17817p3)
theorem at17818 : job kept 17818 = true := by decide +kernel
theorem tested17818 : Done 17818 17819 := one at17818
theorem at17819 : job kept 17819 = true := by decide +kernel
theorem tested17819 : Done 17819 17820 := one at17819
theorem at17820 : job kept 17820 = true := by decide +kernel
theorem tested17820 : Done 17820 17821 := one at17820
theorem at17821 : job kept 17821 = true := by decide +kernel
theorem tested17821 : Done 17821 17822 := one at17821
theorem at17822 : batch kept 17822 2 = true := by decide +kernel
theorem tested17822 : Done 17822 17824 := lane at17822
theorem at17824p0 : part 17824 0 = true := by decide +kernel
theorem at17824p1 : part 17824 1 = true := by decide +kernel
theorem at17824p2 : part 17824 2 = true := by decide +kernel
theorem at17824p3 : part 17824 3 = true := by decide +kernel
theorem tested17824 : Done 17824 17825 := one (join at17824p0 at17824p1 at17824p2 at17824p3)
theorem at17825 : job kept 17825 = true := by decide +kernel
theorem tested17825 : Done 17825 17826 := one at17825
theorem at17826 : job kept 17826 = true := by decide +kernel
theorem tested17826 : Done 17826 17827 := one at17826
theorem at17827 : job kept 17827 = true := by decide +kernel
theorem tested17827 : Done 17827 17828 := one at17827
theorem at17828 : job kept 17828 = true := by decide +kernel
theorem tested17828 : Done 17828 17829 := one at17828
theorem at17829 : job kept 17829 = true := by decide +kernel
theorem tested17829 : Done 17829 17830 := one at17829
theorem at17830p0 : part 17830 0 = true := by decide +kernel
theorem at17830p1 : part 17830 1 = true := by decide +kernel
theorem at17830p2 : part 17830 2 = true := by decide +kernel
theorem at17830p3 : part 17830 3 = true := by decide +kernel
theorem tested17830 : Done 17830 17831 := one (join at17830p0 at17830p1 at17830p2 at17830p3)
theorem at17831 : job kept 17831 = true := by decide +kernel
theorem tested17831 : Done 17831 17832 := one at17831
theorem at17832 : job kept 17832 = true := by decide +kernel
theorem tested17832 : Done 17832 17833 := one at17832
theorem at17833p0 : part 17833 0 = true := by decide +kernel
theorem at17833p1 : part 17833 1 = true := by decide +kernel
theorem at17833p2 : part 17833 2 = true := by decide +kernel
theorem at17833p3 : part 17833 3 = true := by decide +kernel
theorem tested17833 : Done 17833 17834 := one (join at17833p0 at17833p1 at17833p2 at17833p3)
theorem at17834 : job kept 17834 = true := by decide +kernel
theorem tested17834 : Done 17834 17835 := one at17834
theorem at17835 : job kept 17835 = true := by decide +kernel
theorem tested17835 : Done 17835 17836 := one at17835
theorem at17836p0 : part 17836 0 = true := by decide +kernel
theorem at17836p1 : part 17836 1 = true := by decide +kernel
theorem at17836p2 : part 17836 2 = true := by decide +kernel
theorem at17836p3 : part 17836 3 = true := by decide +kernel
theorem tested17836 : Done 17836 17837 := one (join at17836p0 at17836p1 at17836p2 at17836p3)
theorem at17837 : job kept 17837 = true := by decide +kernel
theorem tested17837 : Done 17837 17838 := one at17837
theorem at17838 : job kept 17838 = true := by decide +kernel
theorem tested17838 : Done 17838 17839 := one at17838
theorem at17839 : job kept 17839 = true := by decide +kernel
theorem tested17839 : Done 17839 17840 := one at17839
theorem at17840 : job kept 17840 = true := by decide +kernel
theorem tested17840 : Done 17840 17841 := one at17840
theorem at17841p0 : part 17841 0 = true := by decide +kernel
theorem at17841p1 : part 17841 1 = true := by decide +kernel
theorem at17841p2 : part 17841 2 = true := by decide +kernel
theorem at17841p3 : part 17841 3 = true := by decide +kernel
theorem tested17841 : Done 17841 17842 := one (join at17841p0 at17841p1 at17841p2 at17841p3)
theorem at17842 : job kept 17842 = true := by decide +kernel
theorem tested17842 : Done 17842 17843 := one at17842
theorem at17843 : job kept 17843 = true := by decide +kernel
theorem tested17843 : Done 17843 17844 := one at17843
theorem at17844p0 : part 17844 0 = true := by decide +kernel
theorem at17844p1 : part 17844 1 = true := by decide +kernel
theorem at17844p2 : part 17844 2 = true := by decide +kernel
theorem at17844p3 : part 17844 3 = true := by decide +kernel
theorem tested17844 : Done 17844 17845 := one (join at17844p0 at17844p1 at17844p2 at17844p3)
theorem at17845 : job kept 17845 = true := by decide +kernel
theorem tested17845 : Done 17845 17846 := one at17845
theorem at17846 : batch kept 17846 2 = true := by decide +kernel
theorem tested17846 : Done 17846 17848 := lane at17846
theorem at17848 : job kept 17848 = true := by decide +kernel
theorem tested17848 : Done 17848 17849 := one at17848
theorem at17849 : job kept 17849 = true := by decide +kernel
theorem tested17849 : Done 17849 17850 := one at17849
theorem at17850 : job kept 17850 = true := by decide +kernel
theorem tested17850 : Done 17850 17851 := one at17850
theorem at17851 : job kept 17851 = true := by decide +kernel
theorem tested17851 : Done 17851 17852 := one at17851
theorem at17852 : batch kept 17852 2 = true := by decide +kernel
theorem tested17852 : Done 17852 17854 := lane at17852
theorem at17854p0 : part 17854 0 = true := by decide +kernel
theorem at17854p1 : part 17854 1 = true := by decide +kernel
theorem at17854p2 : part 17854 2 = true := by decide +kernel
theorem at17854p3 : part 17854 3 = true := by decide +kernel
theorem tested17854 : Done 17854 17855 := one (join at17854p0 at17854p1 at17854p2 at17854p3)
theorem at17855 : job kept 17855 = true := by decide +kernel
theorem tested17855 : Done 17855 17856 := one at17855
theorem at17856p0 : part 17856 0 = true := by decide +kernel
theorem at17856p1 : part 17856 1 = true := by decide +kernel
theorem at17856p2 : part 17856 2 = true := by decide +kernel
theorem at17856p3 : part 17856 3 = true := by decide +kernel
theorem tested17856 : Done 17856 17857 := one (join at17856p0 at17856p1 at17856p2 at17856p3)
theorem at17857p0 : part 17857 0 = true := by decide +kernel
theorem at17857p1 : part 17857 1 = true := by decide +kernel
theorem at17857p2 : part 17857 2 = true := by decide +kernel
theorem at17857p3 : part 17857 3 = true := by decide +kernel
theorem tested17857 : Done 17857 17858 := one (join at17857p0 at17857p1 at17857p2 at17857p3)
theorem at17858 : job kept 17858 = true := by decide +kernel
theorem tested17858 : Done 17858 17859 := one at17858
theorem at17859 : job kept 17859 = true := by decide +kernel
theorem tested17859 : Done 17859 17860 := one at17859
theorem at17860p0 : part 17860 0 = true := by decide +kernel
theorem at17860p1 : part 17860 1 = true := by decide +kernel
theorem at17860p2 : part 17860 2 = true := by decide +kernel
theorem at17860p3 : part 17860 3 = true := by decide +kernel
theorem tested17860 : Done 17860 17861 := one (join at17860p0 at17860p1 at17860p2 at17860p3)
theorem at17861 : job kept 17861 = true := by decide +kernel
theorem tested17861 : Done 17861 17862 := one at17861
theorem at17862 : job kept 17862 = true := by decide +kernel
theorem tested17862 : Done 17862 17863 := one at17862
theorem at17863 : job kept 17863 = true := by decide +kernel
theorem tested17863 : Done 17863 17864 := one at17863
theorem at17864 : job kept 17864 = true := by decide +kernel
theorem tested17864 : Done 17864 17865 := one at17864
theorem at17865p0 : part 17865 0 = true := by decide +kernel
theorem at17865p1 : part 17865 1 = true := by decide +kernel
theorem at17865p2 : part 17865 2 = true := by decide +kernel
theorem at17865p3 : part 17865 3 = true := by decide +kernel
theorem tested17865 : Done 17865 17866 := one (join at17865p0 at17865p1 at17865p2 at17865p3)
theorem at17866p0 : part 17866 0 = true := by decide +kernel
theorem at17866p1 : part 17866 1 = true := by decide +kernel
theorem at17866p2 : part 17866 2 = true := by decide +kernel
theorem at17866p3 : part 17866 3 = true := by decide +kernel
theorem tested17866 : Done 17866 17867 := one (join at17866p0 at17866p1 at17866p2 at17866p3)
theorem at17867 : job kept 17867 = true := by decide +kernel
theorem tested17867 : Done 17867 17868 := one at17867
theorem at17868 : job kept 17868 = true := by decide +kernel
theorem tested17868 : Done 17868 17869 := one at17868
theorem at17869 : job kept 17869 = true := by decide +kernel
theorem tested17869 : Done 17869 17870 := one at17869
theorem at17870 : job kept 17870 = true := by decide +kernel
theorem tested17870 : Done 17870 17871 := one at17870
theorem at17871 : job kept 17871 = true := by decide +kernel
theorem tested17871 : Done 17871 17872 := one at17871
theorem at17872p0 : part 17872 0 = true := by decide +kernel
theorem at17872p1 : part 17872 1 = true := by decide +kernel
theorem at17872p2 : part 17872 2 = true := by decide +kernel
theorem at17872p3 : part 17872 3 = true := by decide +kernel
theorem tested17872 : Done 17872 17873 := one (join at17872p0 at17872p1 at17872p2 at17872p3)
theorem at17873 : job kept 17873 = true := by decide +kernel
theorem tested17873 : Done 17873 17874 := one at17873
theorem at17874 : job kept 17874 = true := by decide +kernel
theorem tested17874 : Done 17874 17875 := one at17874
theorem at17875 : job kept 17875 = true := by decide +kernel
theorem tested17875 : Done 17875 17876 := one at17875
theorem at17876 : job kept 17876 = true := by decide +kernel
theorem tested17876 : Done 17876 17877 := one at17876
theorem at17877 : job kept 17877 = true := by decide +kernel
theorem tested17877 : Done 17877 17878 := one at17877
theorem at17878 : job kept 17878 = true := by decide +kernel
theorem tested17878 : Done 17878 17879 := one at17878
theorem at17879 : job kept 17879 = true := by decide +kernel
theorem tested17879 : Done 17879 17880 := one at17879
theorem at17880p0 : part 17880 0 = true := by decide +kernel
theorem at17880p1 : part 17880 1 = true := by decide +kernel
theorem at17880p2 : part 17880 2 = true := by decide +kernel
theorem at17880p3 : part 17880 3 = true := by decide +kernel
theorem tested17880 : Done 17880 17881 := one (join at17880p0 at17880p1 at17880p2 at17880p3)
theorem at17881p0 : part 17881 0 = true := by decide +kernel
theorem at17881p1 : part 17881 1 = true := by decide +kernel
theorem at17881p2 : part 17881 2 = true := by decide +kernel
theorem at17881p3 : part 17881 3 = true := by decide +kernel
theorem tested17881 : Done 17881 17882 := one (join at17881p0 at17881p1 at17881p2 at17881p3)
theorem at17882 : batch kept 17882 2 = true := by decide +kernel
theorem tested17882 : Done 17882 17884 := lane at17882
theorem at17884p0 : part 17884 0 = true := by decide +kernel
theorem at17884p1 : part 17884 1 = true := by decide +kernel
theorem at17884p2 : part 17884 2 = true := by decide +kernel
theorem at17884p3 : part 17884 3 = true := by decide +kernel
theorem tested17884 : Done 17884 17885 := one (join at17884p0 at17884p1 at17884p2 at17884p3)
theorem at17885 : job kept 17885 = true := by decide +kernel
theorem tested17885 : Done 17885 17886 := one at17885
theorem at17886 : job kept 17886 = true := by decide +kernel
theorem tested17886 : Done 17886 17887 := one at17886
theorem at17887 : job kept 17887 = true := by decide +kernel
theorem tested17887 : Done 17887 17888 := one at17887
theorem at17888 : job kept 17888 = true := by decide +kernel
theorem tested17888 : Done 17888 17889 := one at17888
theorem at17889p0 : part 17889 0 = true := by decide +kernel
theorem at17889p1 : part 17889 1 = true := by decide +kernel
theorem at17889p2 : part 17889 2 = true := by decide +kernel
theorem at17889p3 : part 17889 3 = true := by decide +kernel
theorem tested17889 : Done 17889 17890 := one (join at17889p0 at17889p1 at17889p2 at17889p3)
theorem at17890 : job kept 17890 = true := by decide +kernel
theorem tested17890 : Done 17890 17891 := one at17890
theorem at17891 : job kept 17891 = true := by decide +kernel
theorem tested17891 : Done 17891 17892 := one at17891
theorem at17892 : job kept 17892 = true := by decide +kernel
theorem tested17892 : Done 17892 17893 := one at17892
theorem at17893 : job kept 17893 = true := by decide +kernel
theorem tested17893 : Done 17893 17894 := one at17893
theorem at17894 : job kept 17894 = true := by decide +kernel
theorem tested17894 : Done 17894 17895 := one at17894
theorem at17895 : job kept 17895 = true := by decide +kernel
theorem tested17895 : Done 17895 17896 := one at17895
theorem at17896p0 : part 17896 0 = true := by decide +kernel
theorem at17896p1 : part 17896 1 = true := by decide +kernel
theorem at17896p2 : part 17896 2 = true := by decide +kernel
theorem at17896p3 : part 17896 3 = true := by decide +kernel
theorem tested17896 : Done 17896 17897 := one (join at17896p0 at17896p1 at17896p2 at17896p3)
theorem at17897 : job kept 17897 = true := by decide +kernel
theorem tested17897 : Done 17897 17898 := one at17897
theorem at17898 : job kept 17898 = true := by decide +kernel
theorem tested17898 : Done 17898 17899 := one at17898
theorem at17899 : job kept 17899 = true := by decide +kernel
theorem tested17899 : Done 17899 17900 := one at17899
theorem at17900 : job kept 17900 = true := by decide +kernel
theorem tested17900 : Done 17900 17901 := one at17900
theorem at17901 : job kept 17901 = true := by decide +kernel
theorem tested17901 : Done 17901 17902 := one at17901
theorem at17902 : job kept 17902 = true := by decide +kernel
theorem tested17902 : Done 17902 17903 := one at17902
theorem at17903 : job kept 17903 = true := by decide +kernel
theorem tested17903 : Done 17903 17904 := one at17903
theorem at17904 : job kept 17904 = true := by decide +kernel
theorem tested17904 : Done 17904 17905 := one at17904
theorem at17905p0 : part 17905 0 = true := by decide +kernel
theorem at17905p1 : part 17905 1 = true := by decide +kernel
theorem at17905p2 : part 17905 2 = true := by decide +kernel
theorem at17905p3 : part 17905 3 = true := by decide +kernel
theorem tested17905 : Done 17905 17906 := one (join at17905p0 at17905p1 at17905p2 at17905p3)
theorem at17906 : job kept 17906 = true := by decide +kernel
theorem tested17906 : Done 17906 17907 := one at17906
theorem at17907 : job kept 17907 = true := by decide +kernel
theorem tested17907 : Done 17907 17908 := one at17907
theorem at17908p0 : part 17908 0 = true := by decide +kernel
theorem at17908p1 : part 17908 1 = true := by decide +kernel
theorem at17908p2 : part 17908 2 = true := by decide +kernel
theorem at17908p3 : part 17908 3 = true := by decide +kernel
theorem tested17908 : Done 17908 17909 := one (join at17908p0 at17908p1 at17908p2 at17908p3)
theorem at17909 : job kept 17909 = true := by decide +kernel
theorem tested17909 : Done 17909 17910 := one at17909
theorem at17910 : job kept 17910 = true := by decide +kernel
theorem tested17910 : Done 17910 17911 := one at17910
theorem at17911 : job kept 17911 = true := by decide +kernel
theorem tested17911 : Done 17911 17912 := one at17911
theorem at17912 : job kept 17912 = true := by decide +kernel
theorem tested17912 : Done 17912 17913 := one at17912
theorem at17913 : job kept 17913 = true := by decide +kernel
theorem tested17913 : Done 17913 17914 := one at17913
theorem at17914p0 : part 17914 0 = true := by decide +kernel
theorem at17914p1 : part 17914 1 = true := by decide +kernel
theorem at17914p2 : part 17914 2 = true := by decide +kernel
theorem at17914p3 : part 17914 3 = true := by decide +kernel
theorem tested17914 : Done 17914 17915 := one (join at17914p0 at17914p1 at17914p2 at17914p3)
theorem at17915 : job kept 17915 = true := by decide +kernel
theorem tested17915 : Done 17915 17916 := one at17915
theorem at17916p0 : part 17916 0 = true := by decide +kernel
theorem at17916p1 : part 17916 1 = true := by decide +kernel
theorem at17916p2 : part 17916 2 = true := by decide +kernel
theorem at17916p3 : part 17916 3 = true := by decide +kernel
theorem tested17916 : Done 17916 17917 := one (join at17916p0 at17916p1 at17916p2 at17916p3)
theorem at17917 : batch kept 17917 2 = true := by decide +kernel
theorem tested17917 : Done 17917 17919 := lane at17917
theorem at17919 : job kept 17919 = true := by decide +kernel
theorem tested17919 : Done 17919 17920 := one at17919
theorem at17920p0 : part 17920 0 = true := by decide +kernel
theorem at17920p1 : part 17920 1 = true := by decide +kernel
theorem at17920p2 : part 17920 2 = true := by decide +kernel
theorem at17920p3 : part 17920 3 = true := by decide +kernel
theorem tested17920 : Done 17920 17921 := one (join at17920p0 at17920p1 at17920p2 at17920p3)
theorem at17921 : job kept 17921 = true := by decide +kernel
theorem tested17921 : Done 17921 17922 := one at17921
theorem at17922 : job kept 17922 = true := by decide +kernel
theorem tested17922 : Done 17922 17923 := one at17922
theorem at17923 : job kept 17923 = true := by decide +kernel
theorem tested17923 : Done 17923 17924 := one at17923
theorem at17924 : job kept 17924 = true := by decide +kernel
theorem tested17924 : Done 17924 17925 := one at17924
theorem at17925 : job kept 17925 = true := by decide +kernel
theorem tested17925 : Done 17925 17926 := one at17925
theorem at17926p0 : part 17926 0 = true := by decide +kernel
theorem at17926p1 : part 17926 1 = true := by decide +kernel
theorem at17926p2 : part 17926 2 = true := by decide +kernel
theorem at17926p3 : part 17926 3 = true := by decide +kernel
theorem tested17926 : Done 17926 17927 := one (join at17926p0 at17926p1 at17926p2 at17926p3)
theorem at17927 : job kept 17927 = true := by decide +kernel
theorem tested17927 : Done 17927 17928 := one at17927
theorem at17928 : job kept 17928 = true := by decide +kernel
theorem tested17928 : Done 17928 17929 := one at17928
theorem at17929p0 : part 17929 0 = true := by decide +kernel
theorem at17929p1 : part 17929 1 = true := by decide +kernel
theorem at17929p2 : part 17929 2 = true := by decide +kernel
theorem at17929p3 : part 17929 3 = true := by decide +kernel
theorem tested17929 : Done 17929 17930 := one (join at17929p0 at17929p1 at17929p2 at17929p3)
theorem at17930 : batch kept 17930 2 = true := by decide +kernel
theorem tested17930 : Done 17930 17932 := lane at17930
theorem at17932 : job kept 17932 = true := by decide +kernel
theorem tested17932 : Done 17932 17933 := one at17932
theorem at17933 : job kept 17933 = true := by decide +kernel
theorem tested17933 : Done 17933 17934 := one at17933
theorem at17934 : job kept 17934 = true := by decide +kernel
theorem tested17934 : Done 17934 17935 := one at17934
theorem at17935 : job kept 17935 = true := by decide +kernel
theorem tested17935 : Done 17935 17936 := one at17935
theorem at17936 : job kept 17936 = true := by decide +kernel
theorem tested17936 : Done 17936 17937 := one at17936
theorem at17937 : job kept 17937 = true := by decide +kernel
theorem tested17937 : Done 17937 17938 := one at17937
theorem at17938 : job kept 17938 = true := by decide +kernel
theorem tested17938 : Done 17938 17939 := one at17938
theorem at17939 : job kept 17939 = true := by decide +kernel
theorem tested17939 : Done 17939 17940 := one at17939
theorem at17940p0 : part 17940 0 = true := by decide +kernel
theorem at17940p1 : part 17940 1 = true := by decide +kernel
theorem at17940p2 : part 17940 2 = true := by decide +kernel
theorem at17940p3 : part 17940 3 = true := by decide +kernel
theorem tested17940 : Done 17940 17941 := one (join at17940p0 at17940p1 at17940p2 at17940p3)
theorem at17941 : job kept 17941 = true := by decide +kernel
theorem tested17941 : Done 17941 17942 := one at17941
theorem at17942 : job kept 17942 = true := by decide +kernel
theorem tested17942 : Done 17942 17943 := one at17942
theorem at17943 : job kept 17943 = true := by decide +kernel
theorem tested17943 : Done 17943 17944 := one at17943
theorem at17944p0 : part 17944 0 = true := by decide +kernel
theorem at17944p1 : part 17944 1 = true := by decide +kernel
theorem at17944p2 : part 17944 2 = true := by decide +kernel
theorem at17944p3 : part 17944 3 = true := by decide +kernel
theorem tested17944 : Done 17944 17945 := one (join at17944p0 at17944p1 at17944p2 at17944p3)
theorem at17945 : job kept 17945 = true := by decide +kernel
theorem tested17945 : Done 17945 17946 := one at17945
theorem at17946 : job kept 17946 = true := by decide +kernel
theorem tested17946 : Done 17946 17947 := one at17946
theorem at17947 : job kept 17947 = true := by decide +kernel
theorem tested17947 : Done 17947 17948 := one at17947
theorem at17948 : job kept 17948 = true := by decide +kernel
theorem tested17948 : Done 17948 17949 := one at17948
theorem at17949 : job kept 17949 = true := by decide +kernel
theorem tested17949 : Done 17949 17950 := one at17949
theorem at17950p0 : part 17950 0 = true := by decide +kernel
theorem at17950p1 : part 17950 1 = true := by decide +kernel
theorem at17950p2 : part 17950 2 = true := by decide +kernel
theorem at17950p3 : part 17950 3 = true := by decide +kernel
theorem tested17950 : Done 17950 17951 := one (join at17950p0 at17950p1 at17950p2 at17950p3)
theorem at17951 : job kept 17951 = true := by decide +kernel
theorem tested17951 : Done 17951 17952 := one at17951
theorem at17952 : job kept 17952 = true := by decide +kernel
theorem tested17952 : Done 17952 17953 := one at17952
theorem at17953p0 : part 17953 0 = true := by decide +kernel
theorem at17953p1 : part 17953 1 = true := by decide +kernel
theorem at17953p2 : part 17953 2 = true := by decide +kernel
theorem at17953p3 : part 17953 3 = true := by decide +kernel
theorem tested17953 : Done 17953 17954 := one (join at17953p0 at17953p1 at17953p2 at17953p3)
theorem at17954 : job kept 17954 = true := by decide +kernel
theorem tested17954 : Done 17954 17955 := one at17954
theorem at17955 : job kept 17955 = true := by decide +kernel
theorem tested17955 : Done 17955 17956 := one at17955
theorem at17956p0 : part 17956 0 = true := by decide +kernel
theorem at17956p1 : part 17956 1 = true := by decide +kernel
theorem at17956p2 : part 17956 2 = true := by decide +kernel
theorem at17956p3 : part 17956 3 = true := by decide +kernel
theorem tested17956 : Done 17956 17957 := one (join at17956p0 at17956p1 at17956p2 at17956p3)
theorem at17957 : batch kept 17957 2 = true := by decide +kernel
theorem tested17957 : Done 17957 17959 := lane at17957
theorem at17959 : job kept 17959 = true := by decide +kernel
theorem tested17959 : Done 17959 17960 := one at17959
theorem at17960 : job kept 17960 = true := by decide +kernel
theorem tested17960 : Done 17960 17961 := one at17960
theorem at17961p0 : part 17961 0 = true := by decide +kernel
theorem at17961p1 : part 17961 1 = true := by decide +kernel
theorem at17961p2 : part 17961 2 = true := by decide +kernel
theorem at17961p3 : part 17961 3 = true := by decide +kernel
theorem tested17961 : Done 17961 17962 := one (join at17961p0 at17961p1 at17961p2 at17961p3)
theorem at17962 : job kept 17962 = true := by decide +kernel
theorem tested17962 : Done 17962 17963 := one at17962
theorem at17963 : job kept 17963 = true := by decide +kernel
theorem tested17963 : Done 17963 17964 := one at17963
theorem at17964p0 : part 17964 0 = true := by decide +kernel
theorem at17964p1 : part 17964 1 = true := by decide +kernel
theorem at17964p2 : part 17964 2 = true := by decide +kernel
theorem at17964p3 : part 17964 3 = true := by decide +kernel
theorem tested17964 : Done 17964 17965 := one (join at17964p0 at17964p1 at17964p2 at17964p3)
theorem at17965 : job kept 17965 = true := by decide +kernel
theorem tested17965 : Done 17965 17966 := one at17965
theorem at17966 : batch kept 17966 2 = true := by decide +kernel
theorem tested17966 : Done 17966 17968 := lane at17966
theorem at17968p0 : part 17968 0 = true := by decide +kernel
theorem at17968p1 : part 17968 1 = true := by decide +kernel
theorem at17968p2 : part 17968 2 = true := by decide +kernel
theorem at17968p3 : part 17968 3 = true := by decide +kernel
theorem tested17968 : Done 17968 17969 := one (join at17968p0 at17968p1 at17968p2 at17968p3)
theorem at17969 : job kept 17969 = true := by decide +kernel
theorem tested17969 : Done 17969 17970 := one at17969
theorem at17970 : job kept 17970 = true := by decide +kernel
theorem tested17970 : Done 17970 17971 := one at17970
theorem at17971 : job kept 17971 = true := by decide +kernel
theorem tested17971 : Done 17971 17972 := one at17971
theorem at17972 : batch kept 17972 2 = true := by decide +kernel
theorem tested17972 : Done 17972 17974 := lane at17972
theorem at17974p0 : part 17974 0 = true := by decide +kernel
theorem at17974p1 : part 17974 1 = true := by decide +kernel
theorem at17974p2 : part 17974 2 = true := by decide +kernel
theorem at17974p3 : part 17974 3 = true := by decide +kernel
theorem tested17974 : Done 17974 17975 := one (join at17974p0 at17974p1 at17974p2 at17974p3)
theorem at17975 : job kept 17975 = true := by decide +kernel
theorem tested17975 : Done 17975 17976 := one at17975
theorem at17976 : job kept 17976 = true := by decide +kernel
theorem tested17976 : Done 17976 17977 := one at17976
theorem at17977p0 : part 17977 0 = true := by decide +kernel
theorem at17977p1 : part 17977 1 = true := by decide +kernel
theorem at17977p2 : part 17977 2 = true := by decide +kernel
theorem at17977p3 : part 17977 3 = true := by decide +kernel
theorem tested17977 : Done 17977 17978 := one (join at17977p0 at17977p1 at17977p2 at17977p3)

theorem page17810 : Done 17810 17978 :=
  (pair (pair (pair (pair (pair (pair (pair tested17810 tested17811) (pair tested17812 tested17813)) (pair (pair tested17814 tested17815) (pair tested17816 (pair tested17817 tested17818)))) (pair (pair (pair tested17819 tested17820) (pair tested17821 (pair tested17822 tested17824))) (pair (pair tested17825 tested17826) (pair tested17827 (pair tested17828 tested17829))))) (pair (pair (pair (pair tested17830 tested17831) (pair tested17832 (pair tested17833 tested17834))) (pair (pair tested17835 tested17836) (pair tested17837 (pair tested17838 tested17839)))) (pair (pair (pair tested17840 tested17841) (pair tested17842 (pair tested17843 tested17844))) (pair (pair tested17845 tested17846) (pair tested17848 (pair tested17849 tested17850)))))) (pair (pair (pair (pair (pair tested17851 tested17852) (pair tested17854 (pair tested17855 tested17856))) (pair (pair tested17857 tested17858) (pair tested17859 (pair tested17860 tested17861)))) (pair (pair (pair tested17862 tested17863) (pair tested17864 (pair tested17865 tested17866))) (pair (pair tested17867 tested17868) (pair tested17869 (pair tested17870 tested17871))))) (pair (pair (pair (pair tested17872 tested17873) (pair tested17874 (pair tested17875 tested17876))) (pair (pair tested17877 tested17878) (pair tested17879 (pair tested17880 tested17881)))) (pair (pair (pair tested17882 tested17884) (pair tested17885 (pair tested17886 tested17887))) (pair (pair tested17888 tested17889) (pair tested17890 (pair tested17891 tested17892))))))) (pair (pair (pair (pair (pair (pair tested17893 tested17894) (pair tested17895 (pair tested17896 tested17897))) (pair (pair tested17898 tested17899) (pair tested17900 (pair tested17901 tested17902)))) (pair (pair (pair tested17903 tested17904) (pair tested17905 (pair tested17906 tested17907))) (pair (pair tested17908 tested17909) (pair tested17910 (pair tested17911 tested17912))))) (pair (pair (pair (pair tested17913 tested17914) (pair tested17915 (pair tested17916 tested17917))) (pair (pair tested17919 tested17920) (pair tested17921 (pair tested17922 tested17923)))) (pair (pair (pair tested17924 tested17925) (pair tested17926 (pair tested17927 tested17928))) (pair (pair tested17929 tested17930) (pair tested17932 (pair tested17933 tested17934)))))) (pair (pair (pair (pair (pair tested17935 tested17936) (pair tested17937 (pair tested17938 tested17939))) (pair (pair tested17940 tested17941) (pair tested17942 (pair tested17943 tested17944)))) (pair (pair (pair tested17945 tested17946) (pair tested17947 (pair tested17948 tested17949))) (pair (pair tested17950 tested17951) (pair tested17952 (pair tested17953 tested17954))))) (pair (pair (pair (pair tested17955 tested17956) (pair tested17957 (pair tested17959 tested17960))) (pair (pair tested17961 tested17962) (pair tested17963 (pair tested17964 tested17965)))) (pair (pair (pair tested17966 tested17968) (pair tested17969 (pair tested17970 tested17971))) (pair (pair tested17972 tested17974) (pair tested17975 (pair tested17976 tested17977))))))))

end A366724.Junco
#print axioms A366724.Junco.page17810
