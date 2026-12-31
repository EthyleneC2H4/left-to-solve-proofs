import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at6800 : job kept 6800 = true := by decide +kernel
theorem tested6800 : Done 6800 6801 := one at6800
theorem at6801p0 : part 6801 0 = true := by decide +kernel
theorem at6801p1 : part 6801 1 = true := by decide +kernel
theorem at6801p2 : part 6801 2 = true := by decide +kernel
theorem at6801p3 : part 6801 3 = true := by decide +kernel
theorem tested6801 : Done 6801 6802 := one (join at6801p0 at6801p1 at6801p2 at6801p3)
theorem at6802 : job kept 6802 = true := by decide +kernel
theorem tested6802 : Done 6802 6803 := one at6802
theorem at6803 : job kept 6803 = true := by decide +kernel
theorem tested6803 : Done 6803 6804 := one at6803
theorem at6804 : job kept 6804 = true := by decide +kernel
theorem tested6804 : Done 6804 6805 := one at6804
theorem at6805 : job kept 6805 = true := by decide +kernel
theorem tested6805 : Done 6805 6806 := one at6805
theorem at6806 : batch kept 6806 2 = true := by decide +kernel
theorem tested6806 : Done 6806 6808 := lane at6806
theorem at6808 : job kept 6808 = true := by decide +kernel
theorem tested6808 : Done 6808 6809 := one at6808
theorem at6809 : job kept 6809 = true := by decide +kernel
theorem tested6809 : Done 6809 6810 := one at6809
theorem at6810 : job kept 6810 = true := by decide +kernel
theorem tested6810 : Done 6810 6811 := one at6810
theorem at6811 : job kept 6811 = true := by decide +kernel
theorem tested6811 : Done 6811 6812 := one at6811
theorem at6812 : batch kept 6812 2 = true := by decide +kernel
theorem tested6812 : Done 6812 6814 := lane at6812
theorem at6814 : job kept 6814 = true := by decide +kernel
theorem tested6814 : Done 6814 6815 := one at6814
theorem at6815 : job kept 6815 = true := by decide +kernel
theorem tested6815 : Done 6815 6816 := one at6815
theorem at6816 : job kept 6816 = true := by decide +kernel
theorem tested6816 : Done 6816 6817 := one at6816
theorem at6817p0 : part 6817 0 = true := by decide +kernel
theorem at6817p1 : part 6817 1 = true := by decide +kernel
theorem at6817p2 : part 6817 2 = true := by decide +kernel
theorem at6817p3 : part 6817 3 = true := by decide +kernel
theorem tested6817 : Done 6817 6818 := one (join at6817p0 at6817p1 at6817p2 at6817p3)
theorem at6818 : job kept 6818 = true := by decide +kernel
theorem tested6818 : Done 6818 6819 := one at6818
theorem at6819 : job kept 6819 = true := by decide +kernel
theorem tested6819 : Done 6819 6820 := one at6819
theorem at6820p0 : part 6820 0 = true := by decide +kernel
theorem at6820p1 : part 6820 1 = true := by decide +kernel
theorem at6820p2 : part 6820 2 = true := by decide +kernel
theorem at6820p3 : part 6820 3 = true := by decide +kernel
theorem tested6820 : Done 6820 6821 := one (join at6820p0 at6820p1 at6820p2 at6820p3)
theorem at6821 : batch kept 6821 2 = true := by decide +kernel
theorem tested6821 : Done 6821 6823 := lane at6821
theorem at6823 : job kept 6823 = true := by decide +kernel
theorem tested6823 : Done 6823 6824 := one at6823
theorem at6824 : job kept 6824 = true := by decide +kernel
theorem tested6824 : Done 6824 6825 := one at6824
theorem at6825 : job kept 6825 = true := by decide +kernel
theorem tested6825 : Done 6825 6826 := one at6825
theorem at6826p0 : part 6826 0 = true := by decide +kernel
theorem at6826p1 : part 6826 1 = true := by decide +kernel
theorem at6826p2 : part 6826 2 = true := by decide +kernel
theorem at6826p3 : part 6826 3 = true := by decide +kernel
theorem tested6826 : Done 6826 6827 := one (join at6826p0 at6826p1 at6826p2 at6826p3)
theorem at6827 : job kept 6827 = true := by decide +kernel
theorem tested6827 : Done 6827 6828 := one at6827
theorem at6828 : job kept 6828 = true := by decide +kernel
theorem tested6828 : Done 6828 6829 := one at6828
theorem at6829 : job kept 6829 = true := by decide +kernel
theorem tested6829 : Done 6829 6830 := one at6829
theorem at6830 : job kept 6830 = true := by decide +kernel
theorem tested6830 : Done 6830 6831 := one at6830
theorem at6831 : job kept 6831 = true := by decide +kernel
theorem tested6831 : Done 6831 6832 := one at6831
theorem at6832 : job kept 6832 = true := by decide +kernel
theorem tested6832 : Done 6832 6833 := one at6832
theorem at6833 : job kept 6833 = true := by decide +kernel
theorem tested6833 : Done 6833 6834 := one at6833
theorem at6834 : job kept 6834 = true := by decide +kernel
theorem tested6834 : Done 6834 6835 := one at6834
theorem at6835 : job kept 6835 = true := by decide +kernel
theorem tested6835 : Done 6835 6836 := one at6835
theorem at6836 : batch kept 6836 2 = true := by decide +kernel
theorem tested6836 : Done 6836 6838 := lane at6836
theorem at6838 : job kept 6838 = true := by decide +kernel
theorem tested6838 : Done 6838 6839 := one at6838
theorem at6839 : job kept 6839 = true := by decide +kernel
theorem tested6839 : Done 6839 6840 := one at6839
theorem at6840 : job kept 6840 = true := by decide +kernel
theorem tested6840 : Done 6840 6841 := one at6840
theorem at6841p0 : part 6841 0 = true := by decide +kernel
theorem at6841p1 : part 6841 1 = true := by decide +kernel
theorem at6841p2 : part 6841 2 = true := by decide +kernel
theorem at6841p3 : part 6841 3 = true := by decide +kernel
theorem tested6841 : Done 6841 6842 := one (join at6841p0 at6841p1 at6841p2 at6841p3)
theorem at6842 : batch kept 6842 2 = true := by decide +kernel
theorem tested6842 : Done 6842 6844 := lane at6842
theorem at6844p0 : part 6844 0 = true := by decide +kernel
theorem at6844p1 : part 6844 1 = true := by decide +kernel
theorem at6844p2 : part 6844 2 = true := by decide +kernel
theorem at6844p3 : part 6844 3 = true := by decide +kernel
theorem tested6844 : Done 6844 6845 := one (join at6844p0 at6844p1 at6844p2 at6844p3)
theorem at6845 : job kept 6845 = true := by decide +kernel
theorem tested6845 : Done 6845 6846 := one at6845
theorem at6846 : job kept 6846 = true := by decide +kernel
theorem tested6846 : Done 6846 6847 := one at6846
theorem at6847 : job kept 6847 = true := by decide +kernel
theorem tested6847 : Done 6847 6848 := one at6847
theorem at6848 : job kept 6848 = true := by decide +kernel
theorem tested6848 : Done 6848 6849 := one at6848
theorem at6849p0 : part 6849 0 = true := by decide +kernel
theorem at6849p1 : part 6849 1 = true := by decide +kernel
theorem at6849p2 : part 6849 2 = true := by decide +kernel
theorem at6849p3 : part 6849 3 = true := by decide +kernel
theorem tested6849 : Done 6849 6850 := one (join at6849p0 at6849p1 at6849p2 at6849p3)
theorem at6850 : job kept 6850 = true := by decide +kernel
theorem tested6850 : Done 6850 6851 := one at6850
theorem at6851 : job kept 6851 = true := by decide +kernel
theorem tested6851 : Done 6851 6852 := one at6851
theorem at6852 : job kept 6852 = true := by decide +kernel
theorem tested6852 : Done 6852 6853 := one at6852
theorem at6853 : job kept 6853 = true := by decide +kernel
theorem tested6853 : Done 6853 6854 := one at6853
theorem at6854 : job kept 6854 = true := by decide +kernel
theorem tested6854 : Done 6854 6855 := one at6854
theorem at6855 : job kept 6855 = true := by decide +kernel
theorem tested6855 : Done 6855 6856 := one at6855
theorem at6856p0 : part 6856 0 = true := by decide +kernel
theorem at6856p1 : part 6856 1 = true := by decide +kernel
theorem at6856p2 : part 6856 2 = true := by decide +kernel
theorem at6856p3 : part 6856 3 = true := by decide +kernel
theorem tested6856 : Done 6856 6857 := one (join at6856p0 at6856p1 at6856p2 at6856p3)
theorem at6857 : batch kept 6857 2 = true := by decide +kernel
theorem tested6857 : Done 6857 6859 := lane at6857
theorem at6859 : job kept 6859 = true := by decide +kernel
theorem tested6859 : Done 6859 6860 := one at6859
theorem at6860 : job kept 6860 = true := by decide +kernel
theorem tested6860 : Done 6860 6861 := one at6860
theorem at6861 : job kept 6861 = true := by decide +kernel
theorem tested6861 : Done 6861 6862 := one at6861
theorem at6862 : job kept 6862 = true := by decide +kernel
theorem tested6862 : Done 6862 6863 := one at6862
theorem at6863 : job kept 6863 = true := by decide +kernel
theorem tested6863 : Done 6863 6864 := one at6863
theorem at6864 : job kept 6864 = true := by decide +kernel
theorem tested6864 : Done 6864 6865 := one at6864
theorem at6865p0 : part 6865 0 = true := by decide +kernel
theorem at6865p1 : part 6865 1 = true := by decide +kernel
theorem at6865p2 : part 6865 2 = true := by decide +kernel
theorem at6865p3 : part 6865 3 = true := by decide +kernel
theorem tested6865 : Done 6865 6866 := one (join at6865p0 at6865p1 at6865p2 at6865p3)
theorem at6866 : batch kept 6866 2 = true := by decide +kernel
theorem tested6866 : Done 6866 6868 := lane at6866
theorem at6868p0 : part 6868 0 = true := by decide +kernel
theorem at6868p1 : part 6868 1 = true := by decide +kernel
theorem at6868p2 : part 6868 2 = true := by decide +kernel
theorem at6868p3 : part 6868 3 = true := by decide +kernel
theorem tested6868 : Done 6868 6869 := one (join at6868p0 at6868p1 at6868p2 at6868p3)
theorem at6869 : job kept 6869 = true := by decide +kernel
theorem tested6869 : Done 6869 6870 := one at6869
theorem at6870 : job kept 6870 = true := by decide +kernel
theorem tested6870 : Done 6870 6871 := one at6870
theorem at6871 : job kept 6871 = true := by decide +kernel
theorem tested6871 : Done 6871 6872 := one at6871
theorem at6872 : job kept 6872 = true := by decide +kernel
theorem tested6872 : Done 6872 6873 := one at6872
theorem at6873p0 : part 6873 0 = true := by decide +kernel
theorem at6873p1 : part 6873 1 = true := by decide +kernel
theorem at6873p2 : part 6873 2 = true := by decide +kernel
theorem at6873p3 : part 6873 3 = true := by decide +kernel
theorem tested6873 : Done 6873 6874 := one (join at6873p0 at6873p1 at6873p2 at6873p3)
theorem at6874 : job kept 6874 = true := by decide +kernel
theorem tested6874 : Done 6874 6875 := one at6874
theorem at6875 : job kept 6875 = true := by decide +kernel
theorem tested6875 : Done 6875 6876 := one at6875
theorem at6876p0 : part 6876 0 = true := by decide +kernel
theorem at6876p1 : part 6876 1 = true := by decide +kernel
theorem at6876p2 : part 6876 2 = true := by decide +kernel
theorem at6876p3 : part 6876 3 = true := by decide +kernel
theorem tested6876 : Done 6876 6877 := one (join at6876p0 at6876p1 at6876p2 at6876p3)
theorem at6877 : batch kept 6877 2 = true := by decide +kernel
theorem tested6877 : Done 6877 6879 := lane at6877
theorem at6879 : job kept 6879 = true := by decide +kernel
theorem tested6879 : Done 6879 6880 := one at6879
theorem at6880p0 : part 6880 0 = true := by decide +kernel
theorem at6880p1 : part 6880 1 = true := by decide +kernel
theorem at6880p2 : part 6880 2 = true := by decide +kernel
theorem at6880p3 : part 6880 3 = true := by decide +kernel
theorem tested6880 : Done 6880 6881 := one (join at6880p0 at6880p1 at6880p2 at6880p3)
theorem at6881 : job kept 6881 = true := by decide +kernel
theorem tested6881 : Done 6881 6882 := one at6881
theorem at6882 : job kept 6882 = true := by decide +kernel
theorem tested6882 : Done 6882 6883 := one at6882
theorem at6883 : job kept 6883 = true := by decide +kernel
theorem tested6883 : Done 6883 6884 := one at6883
theorem at6884 : batch kept 6884 2 = true := by decide +kernel
theorem tested6884 : Done 6884 6886 := lane at6884
theorem at6886 : job kept 6886 = true := by decide +kernel
theorem tested6886 : Done 6886 6887 := one at6886
theorem at6887 : batch kept 6887 2 = true := by decide +kernel
theorem tested6887 : Done 6887 6889 := lane at6887
theorem at6889p0 : part 6889 0 = true := by decide +kernel
theorem at6889p1 : part 6889 1 = true := by decide +kernel
theorem at6889p2 : part 6889 2 = true := by decide +kernel
theorem at6889p3 : part 6889 3 = true := by decide +kernel
theorem tested6889 : Done 6889 6890 := one (join at6889p0 at6889p1 at6889p2 at6889p3)
theorem at6890 : job kept 6890 = true := by decide +kernel
theorem tested6890 : Done 6890 6891 := one at6890
theorem at6891 : job kept 6891 = true := by decide +kernel
theorem tested6891 : Done 6891 6892 := one at6891
theorem at6892 : job kept 6892 = true := by decide +kernel
theorem tested6892 : Done 6892 6893 := one at6892
theorem at6893 : job kept 6893 = true := by decide +kernel
theorem tested6893 : Done 6893 6894 := one at6893
theorem at6894 : job kept 6894 = true := by decide +kernel
theorem tested6894 : Done 6894 6895 := one at6894
theorem at6895 : job kept 6895 = true := by decide +kernel
theorem tested6895 : Done 6895 6896 := one at6895
theorem at6896 : job kept 6896 = true := by decide +kernel
theorem tested6896 : Done 6896 6897 := one at6896
theorem at6897 : job kept 6897 = true := by decide +kernel
theorem tested6897 : Done 6897 6898 := one at6897
theorem at6898 : job kept 6898 = true := by decide +kernel
theorem tested6898 : Done 6898 6899 := one at6898
theorem at6899 : job kept 6899 = true := by decide +kernel
theorem tested6899 : Done 6899 6900 := one at6899
theorem at6900 : job kept 6900 = true := by decide +kernel
theorem tested6900 : Done 6900 6901 := one at6900
theorem at6901 : job kept 6901 = true := by decide +kernel
theorem tested6901 : Done 6901 6902 := one at6901
theorem at6902 : batch kept 6902 2 = true := by decide +kernel
theorem tested6902 : Done 6902 6904 := lane at6902
theorem at6904p0 : part 6904 0 = true := by decide +kernel
theorem at6904p1 : part 6904 1 = true := by decide +kernel
theorem at6904p2 : part 6904 2 = true := by decide +kernel
theorem at6904p3 : part 6904 3 = true := by decide +kernel
theorem tested6904 : Done 6904 6905 := one (join at6904p0 at6904p1 at6904p2 at6904p3)
theorem at6905 : job kept 6905 = true := by decide +kernel
theorem tested6905 : Done 6905 6906 := one at6905
theorem at6906 : job kept 6906 = true := by decide +kernel
theorem tested6906 : Done 6906 6907 := one at6906
theorem at6907 : batch kept 6907 2 = true := by decide +kernel
theorem tested6907 : Done 6907 6909 := lane at6907
theorem at6909 : job kept 6909 = true := by decide +kernel
theorem tested6909 : Done 6909 6910 := one at6909
theorem at6910p0 : part 6910 0 = true := by decide +kernel
theorem at6910p1 : part 6910 1 = true := by decide +kernel
theorem at6910p2 : part 6910 2 = true := by decide +kernel
theorem at6910p3 : part 6910 3 = true := by decide +kernel
theorem tested6910 : Done 6910 6911 := one (join at6910p0 at6910p1 at6910p2 at6910p3)
theorem at6911 : job kept 6911 = true := by decide +kernel
theorem tested6911 : Done 6911 6912 := one at6911
theorem at6912 : job kept 6912 = true := by decide +kernel
theorem tested6912 : Done 6912 6913 := one at6912
theorem at6913p0 : part 6913 0 = true := by decide +kernel
theorem at6913p1 : part 6913 1 = true := by decide +kernel
theorem at6913p2 : part 6913 2 = true := by decide +kernel
theorem at6913p3 : part 6913 3 = true := by decide +kernel
theorem tested6913 : Done 6913 6914 := one (join at6913p0 at6913p1 at6913p2 at6913p3)
theorem at6914 : batch kept 6914 2 = true := by decide +kernel
theorem tested6914 : Done 6914 6916 := lane at6914
theorem at6916p0 : part 6916 0 = true := by decide +kernel
theorem at6916p1 : part 6916 1 = true := by decide +kernel
theorem at6916p2 : part 6916 2 = true := by decide +kernel
theorem at6916p3 : part 6916 3 = true := by decide +kernel
theorem tested6916 : Done 6916 6917 := one (join at6916p0 at6916p1 at6916p2 at6916p3)
theorem at6917 : job kept 6917 = true := by decide +kernel
theorem tested6917 : Done 6917 6918 := one at6917
theorem at6918 : job kept 6918 = true := by decide +kernel
theorem tested6918 : Done 6918 6919 := one at6918
theorem at6919 : job kept 6919 = true := by decide +kernel
theorem tested6919 : Done 6919 6920 := one at6919
theorem at6920 : job kept 6920 = true := by decide +kernel
theorem tested6920 : Done 6920 6921 := one at6920
theorem at6921p0 : part 6921 0 = true := by decide +kernel
theorem at6921p1 : part 6921 1 = true := by decide +kernel
theorem at6921p2 : part 6921 2 = true := by decide +kernel
theorem at6921p3 : part 6921 3 = true := by decide +kernel
theorem tested6921 : Done 6921 6922 := one (join at6921p0 at6921p1 at6921p2 at6921p3)
theorem at6922 : job kept 6922 = true := by decide +kernel
theorem tested6922 : Done 6922 6923 := one at6922
theorem at6923 : job kept 6923 = true := by decide +kernel
theorem tested6923 : Done 6923 6924 := one at6923
theorem at6924p0 : part 6924 0 = true := by decide +kernel
theorem at6924p1 : part 6924 1 = true := by decide +kernel
theorem at6924p2 : part 6924 2 = true := by decide +kernel
theorem at6924p3 : part 6924 3 = true := by decide +kernel
theorem tested6924 : Done 6924 6925 := one (join at6924p0 at6924p1 at6924p2 at6924p3)
theorem at6925 : job kept 6925 = true := by decide +kernel
theorem tested6925 : Done 6925 6926 := one at6925
theorem at6926 : batch kept 6926 2 = true := by decide +kernel
theorem tested6926 : Done 6926 6928 := lane at6926
theorem at6928 : job kept 6928 = true := by decide +kernel
theorem tested6928 : Done 6928 6929 := one at6928
theorem at6929 : job kept 6929 = true := by decide +kernel
theorem tested6929 : Done 6929 6930 := one at6929
theorem at6930 : job kept 6930 = true := by decide +kernel
theorem tested6930 : Done 6930 6931 := one at6930
theorem at6931 : job kept 6931 = true := by decide +kernel
theorem tested6931 : Done 6931 6932 := one at6931
theorem at6932 : batch kept 6932 2 = true := by decide +kernel
theorem tested6932 : Done 6932 6934 := lane at6932
theorem at6934 : job kept 6934 = true := by decide +kernel
theorem tested6934 : Done 6934 6935 := one at6934
theorem at6935 : job kept 6935 = true := by decide +kernel
theorem tested6935 : Done 6935 6936 := one at6935
theorem at6936p0 : part 6936 0 = true := by decide +kernel
theorem at6936p1 : part 6936 1 = true := by decide +kernel
theorem at6936p2 : part 6936 2 = true := by decide +kernel
theorem at6936p3 : part 6936 3 = true := by decide +kernel
theorem tested6936 : Done 6936 6937 := one (join at6936p0 at6936p1 at6936p2 at6936p3)
theorem at6937p0 : part 6937 0 = true := by decide +kernel
theorem at6937p1 : part 6937 1 = true := by decide +kernel
theorem at6937p2 : part 6937 2 = true := by decide +kernel
theorem at6937p3 : part 6937 3 = true := by decide +kernel
theorem tested6937 : Done 6937 6938 := one (join at6937p0 at6937p1 at6937p2 at6937p3)
theorem at6938 : job kept 6938 = true := by decide +kernel
theorem tested6938 : Done 6938 6939 := one at6938
theorem at6939 : job kept 6939 = true := by decide +kernel
theorem tested6939 : Done 6939 6940 := one at6939
theorem at6940p0 : part 6940 0 = true := by decide +kernel
theorem at6940p1 : part 6940 1 = true := by decide +kernel
theorem at6940p2 : part 6940 2 = true := by decide +kernel
theorem at6940p3 : part 6940 3 = true := by decide +kernel
theorem tested6940 : Done 6940 6941 := one (join at6940p0 at6940p1 at6940p2 at6940p3)
theorem at6941 : batch kept 6941 2 = true := by decide +kernel
theorem tested6941 : Done 6941 6943 := lane at6941
theorem at6943 : job kept 6943 = true := by decide +kernel
theorem tested6943 : Done 6943 6944 := one at6943
theorem at6944 : job kept 6944 = true := by decide +kernel
theorem tested6944 : Done 6944 6945 := one at6944
theorem at6945p0 : part 6945 0 = true := by decide +kernel
theorem at6945p1 : part 6945 1 = true := by decide +kernel
theorem at6945p2 : part 6945 2 = true := by decide +kernel
theorem at6945p3 : part 6945 3 = true := by decide +kernel
theorem tested6945 : Done 6945 6946 := one (join at6945p0 at6945p1 at6945p2 at6945p3)
theorem at6946p0 : part 6946 0 = true := by decide +kernel
theorem at6946p1 : part 6946 1 = true := by decide +kernel
theorem at6946p2 : part 6946 2 = true := by decide +kernel
theorem at6946p3 : part 6946 3 = true := by decide +kernel
theorem tested6946 : Done 6946 6947 := one (join at6946p0 at6946p1 at6946p2 at6946p3)
theorem at6947 : batch kept 6947 2 = true := by decide +kernel
theorem tested6947 : Done 6947 6949 := lane at6947
theorem at6949 : job kept 6949 = true := by decide +kernel
theorem tested6949 : Done 6949 6950 := one at6949
theorem at6950 : batch kept 6950 2 = true := by decide +kernel
theorem tested6950 : Done 6950 6952 := lane at6950
theorem at6952p0 : part 6952 0 = true := by decide +kernel
theorem at6952p1 : part 6952 1 = true := by decide +kernel
theorem at6952p2 : part 6952 2 = true := by decide +kernel
theorem at6952p3 : part 6952 3 = true := by decide +kernel
theorem tested6952 : Done 6952 6953 := one (join at6952p0 at6952p1 at6952p2 at6952p3)
theorem at6953 : job kept 6953 = true := by decide +kernel
theorem tested6953 : Done 6953 6954 := one at6953
theorem at6954 : job kept 6954 = true := by decide +kernel
theorem tested6954 : Done 6954 6955 := one at6954
theorem at6955 : job kept 6955 = true := by decide +kernel
theorem tested6955 : Done 6955 6956 := one at6955
theorem at6956 : batch kept 6956 2 = true := by decide +kernel
theorem tested6956 : Done 6956 6958 := lane at6956
theorem at6958 : job kept 6958 = true := by decide +kernel
theorem tested6958 : Done 6958 6959 := one at6958
theorem at6959 : job kept 6959 = true := by decide +kernel
theorem tested6959 : Done 6959 6960 := one at6959
theorem at6960 : job kept 6960 = true := by decide +kernel
theorem tested6960 : Done 6960 6961 := one at6960
theorem at6961p0 : part 6961 0 = true := by decide +kernel
theorem at6961p1 : part 6961 1 = true := by decide +kernel
theorem at6961p2 : part 6961 2 = true := by decide +kernel
theorem at6961p3 : part 6961 3 = true := by decide +kernel
theorem tested6961 : Done 6961 6962 := one (join at6961p0 at6961p1 at6961p2 at6961p3)
theorem at6962 : batch kept 6962 2 = true := by decide +kernel
theorem tested6962 : Done 6962 6964 := lane at6962
theorem at6964p0 : part 6964 0 = true := by decide +kernel
theorem at6964p1 : part 6964 1 = true := by decide +kernel
theorem at6964p2 : part 6964 2 = true := by decide +kernel
theorem at6964p3 : part 6964 3 = true := by decide +kernel
theorem tested6964 : Done 6964 6965 := one (join at6964p0 at6964p1 at6964p2 at6964p3)
theorem at6965 : job kept 6965 = true := by decide +kernel
theorem tested6965 : Done 6965 6966 := one at6965
theorem at6966 : job kept 6966 = true := by decide +kernel
theorem tested6966 : Done 6966 6967 := one at6966
theorem at6967 : job kept 6967 = true := by decide +kernel
theorem tested6967 : Done 6967 6968 := one at6967
theorem at6968 : job kept 6968 = true := by decide +kernel
theorem tested6968 : Done 6968 6969 := one at6968
theorem at6969p0 : part 6969 0 = true := by decide +kernel
theorem at6969p1 : part 6969 1 = true := by decide +kernel
theorem at6969p2 : part 6969 2 = true := by decide +kernel
theorem at6969p3 : part 6969 3 = true := by decide +kernel
theorem tested6969 : Done 6969 6970 := one (join at6969p0 at6969p1 at6969p2 at6969p3)
theorem at6970 : job kept 6970 = true := by decide +kernel
theorem tested6970 : Done 6970 6971 := one at6970
theorem at6971 : job kept 6971 = true := by decide +kernel
theorem tested6971 : Done 6971 6972 := one at6971
theorem at6972 : job kept 6972 = true := by decide +kernel
theorem tested6972 : Done 6972 6973 := one at6972
theorem at6973 : job kept 6973 = true := by decide +kernel
theorem tested6973 : Done 6973 6974 := one at6973
theorem at6974 : batch kept 6974 2 = true := by decide +kernel
theorem tested6974 : Done 6974 6976 := lane at6974
theorem at6976p0 : part 6976 0 = true := by decide +kernel
theorem at6976p1 : part 6976 1 = true := by decide +kernel
theorem at6976p2 : part 6976 2 = true := by decide +kernel
theorem at6976p3 : part 6976 3 = true := by decide +kernel
theorem tested6976 : Done 6976 6977 := one (join at6976p0 at6976p1 at6976p2 at6976p3)
theorem at6977 : job kept 6977 = true := by decide +kernel
theorem tested6977 : Done 6977 6978 := one at6977
theorem at6978 : job kept 6978 = true := by decide +kernel
theorem tested6978 : Done 6978 6979 := one at6978
theorem at6979 : job kept 6979 = true := by decide +kernel
theorem tested6979 : Done 6979 6980 := one at6979
theorem at6980 : job kept 6980 = true := by decide +kernel
theorem tested6980 : Done 6980 6981 := one at6980
theorem at6981 : job kept 6981 = true := by decide +kernel
theorem tested6981 : Done 6981 6982 := one at6981
theorem at6982 : job kept 6982 = true := by decide +kernel
theorem tested6982 : Done 6982 6983 := one at6982
theorem at6983 : job kept 6983 = true := by decide +kernel
theorem tested6983 : Done 6983 6984 := one at6983
theorem at6984 : job kept 6984 = true := by decide +kernel
theorem tested6984 : Done 6984 6985 := one at6984
theorem at6985p0 : part 6985 0 = true := by decide +kernel
theorem at6985p1 : part 6985 1 = true := by decide +kernel
theorem at6985p2 : part 6985 2 = true := by decide +kernel
theorem at6985p3 : part 6985 3 = true := by decide +kernel
theorem tested6985 : Done 6985 6986 := one (join at6985p0 at6985p1 at6985p2 at6985p3)
theorem at6986 : batch kept 6986 2 = true := by decide +kernel
theorem tested6986 : Done 6986 6988 := lane at6986
theorem at6988p0 : part 6988 0 = true := by decide +kernel
theorem at6988p1 : part 6988 1 = true := by decide +kernel
theorem at6988p2 : part 6988 2 = true := by decide +kernel
theorem at6988p3 : part 6988 3 = true := by decide +kernel
theorem tested6988 : Done 6988 6989 := one (join at6988p0 at6988p1 at6988p2 at6988p3)
theorem at6989 : job kept 6989 = true := by decide +kernel
theorem tested6989 : Done 6989 6990 := one at6989
theorem at6990 : job kept 6990 = true := by decide +kernel
theorem tested6990 : Done 6990 6991 := one at6990
theorem at6991 : job kept 6991 = true := by decide +kernel
theorem tested6991 : Done 6991 6992 := one at6991
theorem at6992 : job kept 6992 = true := by decide +kernel
theorem tested6992 : Done 6992 6993 := one at6992
theorem at6993 : job kept 6993 = true := by decide +kernel
theorem tested6993 : Done 6993 6994 := one at6993
theorem at6994p0 : part 6994 0 = true := by decide +kernel
theorem at6994p1 : part 6994 1 = true := by decide +kernel
theorem at6994p2 : part 6994 2 = true := by decide +kernel
theorem at6994p3 : part 6994 3 = true := by decide +kernel
theorem tested6994 : Done 6994 6995 := one (join at6994p0 at6994p1 at6994p2 at6994p3)
theorem at6995 : job kept 6995 = true := by decide +kernel
theorem tested6995 : Done 6995 6996 := one at6995
theorem at6996 : job kept 6996 = true := by decide +kernel
theorem tested6996 : Done 6996 6997 := one at6996
theorem at6997 : batch kept 6997 2 = true := by decide +kernel
theorem tested6997 : Done 6997 6999 := lane at6997
theorem at6999 : job kept 6999 = true := by decide +kernel
theorem tested6999 : Done 6999 7000 := one at6999
theorem at7000p0 : part 7000 0 = true := by decide +kernel
theorem at7000p1 : part 7000 1 = true := by decide +kernel
theorem at7000p2 : part 7000 2 = true := by decide +kernel
theorem at7000p3 : part 7000 3 = true := by decide +kernel
theorem tested7000 : Done 7000 7001 := one (join at7000p0 at7000p1 at7000p2 at7000p3)
theorem at7001 : job kept 7001 = true := by decide +kernel
theorem tested7001 : Done 7001 7002 := one at7001

theorem page6800 : Done 6800 7002 :=
  (pair (pair (pair (pair (pair (pair (pair tested6800 tested6801) (pair tested6802 (pair tested6803 tested6804))) (pair (pair tested6805 (pair tested6806 tested6808)) (pair tested6809 (pair tested6810 tested6811)))) (pair (pair (pair tested6812 tested6814) (pair tested6815 (pair tested6816 tested6817))) (pair (pair tested6818 (pair tested6819 tested6820)) (pair tested6821 (pair tested6823 tested6824))))) (pair (pair (pair (pair tested6825 tested6826) (pair tested6827 (pair tested6828 tested6829))) (pair (pair tested6830 (pair tested6831 tested6832)) (pair tested6833 (pair tested6834 tested6835)))) (pair (pair (pair tested6836 tested6838) (pair tested6839 (pair tested6840 tested6841))) (pair (pair tested6842 (pair tested6844 tested6845)) (pair tested6846 (pair tested6847 tested6848)))))) (pair (pair (pair (pair (pair tested6849 tested6850) (pair tested6851 (pair tested6852 tested6853))) (pair (pair tested6854 (pair tested6855 tested6856)) (pair tested6857 (pair tested6859 tested6860)))) (pair (pair (pair tested6861 tested6862) (pair tested6863 (pair tested6864 tested6865))) (pair (pair tested6866 (pair tested6868 tested6869)) (pair tested6870 (pair tested6871 tested6872))))) (pair (pair (pair (pair tested6873 tested6874) (pair tested6875 (pair tested6876 tested6877))) (pair (pair tested6879 (pair tested6880 tested6881)) (pair tested6882 (pair tested6883 tested6884)))) (pair (pair (pair tested6886 (pair tested6887 tested6889)) (pair tested6890 (pair tested6891 tested6892))) (pair (pair tested6893 (pair tested6894 tested6895)) (pair tested6896 (pair tested6897 tested6898))))))) (pair (pair (pair (pair (pair (pair tested6899 tested6900) (pair tested6901 (pair tested6902 tested6904))) (pair (pair tested6905 (pair tested6906 tested6907)) (pair tested6909 (pair tested6910 tested6911)))) (pair (pair (pair tested6912 tested6913) (pair tested6914 (pair tested6916 tested6917))) (pair (pair tested6918 (pair tested6919 tested6920)) (pair tested6921 (pair tested6922 tested6923))))) (pair (pair (pair (pair tested6924 tested6925) (pair tested6926 (pair tested6928 tested6929))) (pair (pair tested6930 (pair tested6931 tested6932)) (pair tested6934 (pair tested6935 tested6936)))) (pair (pair (pair tested6937 (pair tested6938 tested6939)) (pair tested6940 (pair tested6941 tested6943))) (pair (pair tested6944 (pair tested6945 tested6946)) (pair tested6947 (pair tested6949 tested6950)))))) (pair (pair (pair (pair (pair tested6952 tested6953) (pair tested6954 (pair tested6955 tested6956))) (pair (pair tested6958 (pair tested6959 tested6960)) (pair tested6961 (pair tested6962 tested6964)))) (pair (pair (pair tested6965 tested6966) (pair tested6967 (pair tested6968 tested6969))) (pair (pair tested6970 (pair tested6971 tested6972)) (pair tested6973 (pair tested6974 tested6976))))) (pair (pair (pair (pair tested6977 tested6978) (pair tested6979 (pair tested6980 tested6981))) (pair (pair tested6982 (pair tested6983 tested6984)) (pair tested6985 (pair tested6986 tested6988)))) (pair (pair (pair tested6989 (pair tested6990 tested6991)) (pair tested6992 (pair tested6993 tested6994))) (pair (pair tested6995 (pair tested6996 tested6997)) (pair tested6999 (pair tested7000 tested7001))))))))

end A366724.Junco
#print axioms A366724.Junco.page6800
