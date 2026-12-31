import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at3803 : job kept 3803 = true := by decide +kernel
theorem tested3803 : Done 3803 3804 := one at3803
theorem at3804 : job kept 3804 = true := by decide +kernel
theorem tested3804 : Done 3804 3805 := one at3804
theorem at3805 : batch kept 3805 2 = true := by decide +kernel
theorem tested3805 : Done 3805 3807 := lane at3805
theorem at3807 : job kept 3807 = true := by decide +kernel
theorem tested3807 : Done 3807 3808 := one at3807
theorem at3808 : job kept 3808 = true := by decide +kernel
theorem tested3808 : Done 3808 3809 := one at3808
theorem at3809 : job kept 3809 = true := by decide +kernel
theorem tested3809 : Done 3809 3810 := one at3809
theorem at3810 : job kept 3810 = true := by decide +kernel
theorem tested3810 : Done 3810 3811 := one at3810
theorem at3811 : batch kept 3811 2 = true := by decide +kernel
theorem tested3811 : Done 3811 3813 := lane at3811
theorem at3813 : job kept 3813 = true := by decide +kernel
theorem tested3813 : Done 3813 3814 := one at3813
theorem at3814p0 : part 3814 0 = true := by decide +kernel
theorem at3814p1 : part 3814 1 = true := by decide +kernel
theorem at3814p2 : part 3814 2 = true := by decide +kernel
theorem at3814p3 : part 3814 3 = true := by decide +kernel
theorem tested3814 : Done 3814 3815 := one (join at3814p0 at3814p1 at3814p2 at3814p3)
theorem at3815 : job kept 3815 = true := by decide +kernel
theorem tested3815 : Done 3815 3816 := one at3815
theorem at3816 : job kept 3816 = true := by decide +kernel
theorem tested3816 : Done 3816 3817 := one at3816
theorem at3817p0 : part 3817 0 = true := by decide +kernel
theorem at3817p1 : part 3817 1 = true := by decide +kernel
theorem at3817p2 : part 3817 2 = true := by decide +kernel
theorem at3817p3 : part 3817 3 = true := by decide +kernel
theorem tested3817 : Done 3817 3818 := one (join at3817p0 at3817p1 at3817p2 at3817p3)
theorem at3818 : batch kept 3818 2 = true := by decide +kernel
theorem tested3818 : Done 3818 3820 := lane at3818
theorem at3820 : job kept 3820 = true := by decide +kernel
theorem tested3820 : Done 3820 3821 := one at3820
theorem at3821 : batch kept 3821 2 = true := by decide +kernel
theorem tested3821 : Done 3821 3823 := lane at3821
theorem at3823 : job kept 3823 = true := by decide +kernel
theorem tested3823 : Done 3823 3824 := one at3823
theorem at3824 : job kept 3824 = true := by decide +kernel
theorem tested3824 : Done 3824 3825 := one at3824
theorem at3825 : job kept 3825 = true := by decide +kernel
theorem tested3825 : Done 3825 3826 := one at3825
theorem at3826 : job kept 3826 = true := by decide +kernel
theorem tested3826 : Done 3826 3827 := one at3826
theorem at3827 : job kept 3827 = true := by decide +kernel
theorem tested3827 : Done 3827 3828 := one at3827
theorem at3828 : job kept 3828 = true := by decide +kernel
theorem tested3828 : Done 3828 3829 := one at3828
theorem at3829 : job kept 3829 = true := by decide +kernel
theorem tested3829 : Done 3829 3830 := one at3829
theorem at3830 : job kept 3830 = true := by decide +kernel
theorem tested3830 : Done 3830 3831 := one at3830
theorem at3831 : job kept 3831 = true := by decide +kernel
theorem tested3831 : Done 3831 3832 := one at3831
theorem at3832 : job kept 3832 = true := by decide +kernel
theorem tested3832 : Done 3832 3833 := one at3832
theorem at3833 : job kept 3833 = true := by decide +kernel
theorem tested3833 : Done 3833 3834 := one at3833
theorem at3834 : job kept 3834 = true := by decide +kernel
theorem tested3834 : Done 3834 3835 := one at3834
theorem at3835 : job kept 3835 = true := by decide +kernel
theorem tested3835 : Done 3835 3836 := one at3835
theorem at3836 : batch kept 3836 2 = true := by decide +kernel
theorem tested3836 : Done 3836 3838 := lane at3836
theorem at3838 : job kept 3838 = true := by decide +kernel
theorem tested3838 : Done 3838 3839 := one at3838
theorem at3839 : job kept 3839 = true := by decide +kernel
theorem tested3839 : Done 3839 3840 := one at3839
theorem at3840 : job kept 3840 = true := by decide +kernel
theorem tested3840 : Done 3840 3841 := one at3840
theorem at3841p0 : part 3841 0 = true := by decide +kernel
theorem at3841p1 : part 3841 1 = true := by decide +kernel
theorem at3841p2 : part 3841 2 = true := by decide +kernel
theorem at3841p3 : part 3841 3 = true := by decide +kernel
theorem tested3841 : Done 3841 3842 := one (join at3841p0 at3841p1 at3841p2 at3841p3)
theorem at3842 : batch kept 3842 2 = true := by decide +kernel
theorem tested3842 : Done 3842 3844 := lane at3842
theorem at3844p0 : part 3844 0 = true := by decide +kernel
theorem at3844p1 : part 3844 1 = true := by decide +kernel
theorem at3844p2 : part 3844 2 = true := by decide +kernel
theorem at3844p3 : part 3844 3 = true := by decide +kernel
theorem tested3844 : Done 3844 3845 := one (join at3844p0 at3844p1 at3844p2 at3844p3)
theorem at3845 : batch kept 3845 2 = true := by decide +kernel
theorem tested3845 : Done 3845 3847 := lane at3845
theorem at3847 : batch kept 3847 2 = true := by decide +kernel
theorem tested3847 : Done 3847 3849 := lane at3847
theorem at3849p0 : part 3849 0 = true := by decide +kernel
theorem at3849p1 : part 3849 1 = true := by decide +kernel
theorem at3849p2 : part 3849 2 = true := by decide +kernel
theorem at3849p3 : part 3849 3 = true := by decide +kernel
theorem tested3849 : Done 3849 3850 := one (join at3849p0 at3849p1 at3849p2 at3849p3)
theorem at3850 : job kept 3850 = true := by decide +kernel
theorem tested3850 : Done 3850 3851 := one at3850
theorem at3851 : job kept 3851 = true := by decide +kernel
theorem tested3851 : Done 3851 3852 := one at3851
theorem at3852 : job kept 3852 = true := by decide +kernel
theorem tested3852 : Done 3852 3853 := one at3852
theorem at3853 : batch kept 3853 3 = true := by decide +kernel
theorem tested3853 : Done 3853 3856 := lane at3853
theorem at3856p0 : part 3856 0 = true := by decide +kernel
theorem at3856p1 : part 3856 1 = true := by decide +kernel
theorem at3856p2 : part 3856 2 = true := by decide +kernel
theorem at3856p3 : part 3856 3 = true := by decide +kernel
theorem tested3856 : Done 3856 3857 := one (join at3856p0 at3856p1 at3856p2 at3856p3)
theorem at3857 : job kept 3857 = true := by decide +kernel
theorem tested3857 : Done 3857 3858 := one at3857
theorem at3858 : job kept 3858 = true := by decide +kernel
theorem tested3858 : Done 3858 3859 := one at3858
theorem at3859 : job kept 3859 = true := by decide +kernel
theorem tested3859 : Done 3859 3860 := one at3859
theorem at3860 : batch kept 3860 2 = true := by decide +kernel
theorem tested3860 : Done 3860 3862 := lane at3860
theorem at3862 : batch kept 3862 2 = true := by decide +kernel
theorem tested3862 : Done 3862 3864 := lane at3862
theorem at3864 : job kept 3864 = true := by decide +kernel
theorem tested3864 : Done 3864 3865 := one at3864
theorem at3865p0 : part 3865 0 = true := by decide +kernel
theorem at3865p1 : part 3865 1 = true := by decide +kernel
theorem at3865p2 : part 3865 2 = true := by decide +kernel
theorem at3865p3 : part 3865 3 = true := by decide +kernel
theorem tested3865 : Done 3865 3866 := one (join at3865p0 at3865p1 at3865p2 at3865p3)
theorem at3866 : batch kept 3866 2 = true := by decide +kernel
theorem tested3866 : Done 3866 3868 := lane at3866
theorem at3868 : job kept 3868 = true := by decide +kernel
theorem tested3868 : Done 3868 3869 := one at3868
theorem at3869 : job kept 3869 = true := by decide +kernel
theorem tested3869 : Done 3869 3870 := one at3869
theorem at3870 : job kept 3870 = true := by decide +kernel
theorem tested3870 : Done 3870 3871 := one at3870
theorem at3871 : job kept 3871 = true := by decide +kernel
theorem tested3871 : Done 3871 3872 := one at3871
theorem at3872 : job kept 3872 = true := by decide +kernel
theorem tested3872 : Done 3872 3873 := one at3872
theorem at3873 : job kept 3873 = true := by decide +kernel
theorem tested3873 : Done 3873 3874 := one at3873
theorem at3874 : job kept 3874 = true := by decide +kernel
theorem tested3874 : Done 3874 3875 := one at3874
theorem at3875 : job kept 3875 = true := by decide +kernel
theorem tested3875 : Done 3875 3876 := one at3875
theorem at3876 : job kept 3876 = true := by decide +kernel
theorem tested3876 : Done 3876 3877 := one at3876
theorem at3877 : batch kept 3877 2 = true := by decide +kernel
theorem tested3877 : Done 3877 3879 := lane at3877
theorem at3879 : job kept 3879 = true := by decide +kernel
theorem tested3879 : Done 3879 3880 := one at3879
theorem at3880p0 : part 3880 0 = true := by decide +kernel
theorem at3880p1 : part 3880 1 = true := by decide +kernel
theorem at3880p2 : part 3880 2 = true := by decide +kernel
theorem at3880p3 : part 3880 3 = true := by decide +kernel
theorem tested3880 : Done 3880 3881 := one (join at3880p0 at3880p1 at3880p2 at3880p3)
theorem at3881 : batch kept 3881 2 = true := by decide +kernel
theorem tested3881 : Done 3881 3883 := lane at3881
theorem at3883 : job kept 3883 = true := by decide +kernel
theorem tested3883 : Done 3883 3884 := one at3883
theorem at3884 : job kept 3884 = true := by decide +kernel
theorem tested3884 : Done 3884 3885 := one at3884
theorem at3885 : job kept 3885 = true := by decide +kernel
theorem tested3885 : Done 3885 3886 := one at3885
theorem at3886p0 : part 3886 0 = true := by decide +kernel
theorem at3886p1 : part 3886 1 = true := by decide +kernel
theorem at3886p2 : part 3886 2 = true := by decide +kernel
theorem at3886p3 : part 3886 3 = true := by decide +kernel
theorem tested3886 : Done 3886 3887 := one (join at3886p0 at3886p1 at3886p2 at3886p3)
theorem at3887 : batch kept 3887 2 = true := by decide +kernel
theorem tested3887 : Done 3887 3889 := lane at3887
theorem at3889p0 : part 3889 0 = true := by decide +kernel
theorem at3889p1 : part 3889 1 = true := by decide +kernel
theorem at3889p2 : part 3889 2 = true := by decide +kernel
theorem at3889p3 : part 3889 3 = true := by decide +kernel
theorem tested3889 : Done 3889 3890 := one (join at3889p0 at3889p1 at3889p2 at3889p3)
theorem at3890 : batch kept 3890 2 = true := by decide +kernel
theorem tested3890 : Done 3890 3892 := lane at3890
theorem at3892 : job kept 3892 = true := by decide +kernel
theorem tested3892 : Done 3892 3893 := one at3892
theorem at3893 : job kept 3893 = true := by decide +kernel
theorem tested3893 : Done 3893 3894 := one at3893
theorem at3894 : job kept 3894 = true := by decide +kernel
theorem tested3894 : Done 3894 3895 := one at3894
theorem at3895 : batch kept 3895 2 = true := by decide +kernel
theorem tested3895 : Done 3895 3897 := lane at3895
theorem at3897 : job kept 3897 = true := by decide +kernel
theorem tested3897 : Done 3897 3898 := one at3897
theorem at3898 : job kept 3898 = true := by decide +kernel
theorem tested3898 : Done 3898 3899 := one at3898
theorem at3899 : job kept 3899 = true := by decide +kernel
theorem tested3899 : Done 3899 3900 := one at3899
theorem at3900 : job kept 3900 = true := by decide +kernel
theorem tested3900 : Done 3900 3901 := one at3900
theorem at3901 : job kept 3901 = true := by decide +kernel
theorem tested3901 : Done 3901 3902 := one at3901
theorem at3902 : batch kept 3902 2 = true := by decide +kernel
theorem tested3902 : Done 3902 3904 := lane at3902
theorem at3904p0 : part 3904 0 = true := by decide +kernel
theorem at3904p1 : part 3904 1 = true := by decide +kernel
theorem at3904p2 : part 3904 2 = true := by decide +kernel
theorem at3904p3 : part 3904 3 = true := by decide +kernel
theorem tested3904 : Done 3904 3905 := one (join at3904p0 at3904p1 at3904p2 at3904p3)
theorem at3905 : job kept 3905 = true := by decide +kernel
theorem tested3905 : Done 3905 3906 := one at3905
theorem at3906 : job kept 3906 = true := by decide +kernel
theorem tested3906 : Done 3906 3907 := one at3906
theorem at3907 : job kept 3907 = true := by decide +kernel
theorem tested3907 : Done 3907 3908 := one at3907
theorem at3908 : batch kept 3908 2 = true := by decide +kernel
theorem tested3908 : Done 3908 3910 := lane at3908
theorem at3910 : job kept 3910 = true := by decide +kernel
theorem tested3910 : Done 3910 3911 := one at3910
theorem at3911 : job kept 3911 = true := by decide +kernel
theorem tested3911 : Done 3911 3912 := one at3911
theorem at3912 : job kept 3912 = true := by decide +kernel
theorem tested3912 : Done 3912 3913 := one at3912
theorem at3913 : job kept 3913 = true := by decide +kernel
theorem tested3913 : Done 3913 3914 := one at3913
theorem at3914 : batch kept 3914 2 = true := by decide +kernel
theorem tested3914 : Done 3914 3916 := lane at3914
theorem at3916p0 : part 3916 0 = true := by decide +kernel
theorem at3916p1 : part 3916 1 = true := by decide +kernel
theorem at3916p2 : part 3916 2 = true := by decide +kernel
theorem at3916p3 : part 3916 3 = true := by decide +kernel
theorem tested3916 : Done 3916 3917 := one (join at3916p0 at3916p1 at3916p2 at3916p3)
theorem at3917 : batch kept 3917 2 = true := by decide +kernel
theorem tested3917 : Done 3917 3919 := lane at3917
theorem at3919 : job kept 3919 = true := by decide +kernel
theorem tested3919 : Done 3919 3920 := one at3919
theorem at3920 : job kept 3920 = true := by decide +kernel
theorem tested3920 : Done 3920 3921 := one at3920
theorem at3921p0 : part 3921 0 = true := by decide +kernel
theorem at3921p1 : part 3921 1 = true := by decide +kernel
theorem at3921p2 : part 3921 2 = true := by decide +kernel
theorem at3921p3 : part 3921 3 = true := by decide +kernel
theorem tested3921 : Done 3921 3922 := one (join at3921p0 at3921p1 at3921p2 at3921p3)
theorem at3922 : job kept 3922 = true := by decide +kernel
theorem tested3922 : Done 3922 3923 := one at3922
theorem at3923 : job kept 3923 = true := by decide +kernel
theorem tested3923 : Done 3923 3924 := one at3923
theorem at3924 : job kept 3924 = true := by decide +kernel
theorem tested3924 : Done 3924 3925 := one at3924
theorem at3925 : job kept 3925 = true := by decide +kernel
theorem tested3925 : Done 3925 3926 := one at3925
theorem at3926 : batch kept 3926 2 = true := by decide +kernel
theorem tested3926 : Done 3926 3928 := lane at3926
theorem at3928 : job kept 3928 = true := by decide +kernel
theorem tested3928 : Done 3928 3929 := one at3928
theorem at3929 : job kept 3929 = true := by decide +kernel
theorem tested3929 : Done 3929 3930 := one at3929
theorem at3930 : job kept 3930 = true := by decide +kernel
theorem tested3930 : Done 3930 3931 := one at3930
theorem at3931 : batch kept 3931 2 = true := by decide +kernel
theorem tested3931 : Done 3931 3933 := lane at3931
theorem at3933 : job kept 3933 = true := by decide +kernel
theorem tested3933 : Done 3933 3934 := one at3933
theorem at3934 : job kept 3934 = true := by decide +kernel
theorem tested3934 : Done 3934 3935 := one at3934
theorem at3935 : job kept 3935 = true := by decide +kernel
theorem tested3935 : Done 3935 3936 := one at3935
theorem at3936 : job kept 3936 = true := by decide +kernel
theorem tested3936 : Done 3936 3937 := one at3936
theorem at3937 : job kept 3937 = true := by decide +kernel
theorem tested3937 : Done 3937 3938 := one at3937
theorem at3938 : batch kept 3938 2 = true := by decide +kernel
theorem tested3938 : Done 3938 3940 := lane at3938
theorem at3940p0 : part 3940 0 = true := by decide +kernel
theorem at3940p1 : part 3940 1 = true := by decide +kernel
theorem at3940p2 : part 3940 2 = true := by decide +kernel
theorem at3940p3 : part 3940 3 = true := by decide +kernel
theorem tested3940 : Done 3940 3941 := one (join at3940p0 at3940p1 at3940p2 at3940p3)
theorem at3941 : batch kept 3941 2 = true := by decide +kernel
theorem tested3941 : Done 3941 3943 := lane at3941
theorem at3943 : job kept 3943 = true := by decide +kernel
theorem tested3943 : Done 3943 3944 := one at3943
theorem at3944 : job kept 3944 = true := by decide +kernel
theorem tested3944 : Done 3944 3945 := one at3944
theorem at3945 : job kept 3945 = true := by decide +kernel
theorem tested3945 : Done 3945 3946 := one at3945
theorem at3946 : job kept 3946 = true := by decide +kernel
theorem tested3946 : Done 3946 3947 := one at3946
theorem at3947 : batch kept 3947 2 = true := by decide +kernel
theorem tested3947 : Done 3947 3949 := lane at3947
theorem at3949 : job kept 3949 = true := by decide +kernel
theorem tested3949 : Done 3949 3950 := one at3949
theorem at3950 : batch kept 3950 2 = true := by decide +kernel
theorem tested3950 : Done 3950 3952 := lane at3950
theorem at3952 : job kept 3952 = true := by decide +kernel
theorem tested3952 : Done 3952 3953 := one at3952
theorem at3953 : job kept 3953 = true := by decide +kernel
theorem tested3953 : Done 3953 3954 := one at3953
theorem at3954 : job kept 3954 = true := by decide +kernel
theorem tested3954 : Done 3954 3955 := one at3954
theorem at3955 : job kept 3955 = true := by decide +kernel
theorem tested3955 : Done 3955 3956 := one at3955
theorem at3956 : job kept 3956 = true := by decide +kernel
theorem tested3956 : Done 3956 3957 := one at3956
theorem at3957 : job kept 3957 = true := by decide +kernel
theorem tested3957 : Done 3957 3958 := one at3957
theorem at3958 : batch kept 3958 2 = true := by decide +kernel
theorem tested3958 : Done 3958 3960 := lane at3958
theorem at3960 : job kept 3960 = true := by decide +kernel
theorem tested3960 : Done 3960 3961 := one at3960
theorem at3961p0 : part 3961 0 = true := by decide +kernel
theorem at3961p1 : part 3961 1 = true := by decide +kernel
theorem at3961p2 : part 3961 2 = true := by decide +kernel
theorem at3961p3 : part 3961 3 = true := by decide +kernel
theorem tested3961 : Done 3961 3962 := one (join at3961p0 at3961p1 at3961p2 at3961p3)
theorem at3962 : batch kept 3962 2 = true := by decide +kernel
theorem tested3962 : Done 3962 3964 := lane at3962
theorem at3964p0 : part 3964 0 = true := by decide +kernel
theorem at3964p1 : part 3964 1 = true := by decide +kernel
theorem at3964p2 : part 3964 2 = true := by decide +kernel
theorem at3964p3 : part 3964 3 = true := by decide +kernel
theorem tested3964 : Done 3964 3965 := one (join at3964p0 at3964p1 at3964p2 at3964p3)
theorem at3965 : job kept 3965 = true := by decide +kernel
theorem tested3965 : Done 3965 3966 := one at3965
theorem at3966 : job kept 3966 = true := by decide +kernel
theorem tested3966 : Done 3966 3967 := one at3966
theorem at3967 : batch kept 3967 2 = true := by decide +kernel
theorem tested3967 : Done 3967 3969 := lane at3967
theorem at3969 : job kept 3969 = true := by decide +kernel
theorem tested3969 : Done 3969 3970 := one at3969
theorem at3970 : job kept 3970 = true := by decide +kernel
theorem tested3970 : Done 3970 3971 := one at3970
theorem at3971 : batch kept 3971 2 = true := by decide +kernel
theorem tested3971 : Done 3971 3973 := lane at3971
theorem at3973 : batch kept 3973 2 = true := by decide +kernel
theorem tested3973 : Done 3973 3975 := lane at3973
theorem at3975 : job kept 3975 = true := by decide +kernel
theorem tested3975 : Done 3975 3976 := one at3975
theorem at3976p0 : part 3976 0 = true := by decide +kernel
theorem at3976p1 : part 3976 1 = true := by decide +kernel
theorem at3976p2 : part 3976 2 = true := by decide +kernel
theorem at3976p3 : part 3976 3 = true := by decide +kernel
theorem tested3976 : Done 3976 3977 := one (join at3976p0 at3976p1 at3976p2 at3976p3)
theorem at3977 : job kept 3977 = true := by decide +kernel
theorem tested3977 : Done 3977 3978 := one at3977
theorem at3978 : job kept 3978 = true := by decide +kernel
theorem tested3978 : Done 3978 3979 := one at3978
theorem at3979 : job kept 3979 = true := by decide +kernel
theorem tested3979 : Done 3979 3980 := one at3979
theorem at3980 : batch kept 3980 2 = true := by decide +kernel
theorem tested3980 : Done 3980 3982 := lane at3980
theorem at3982 : job kept 3982 = true := by decide +kernel
theorem tested3982 : Done 3982 3983 := one at3982
theorem at3983 : job kept 3983 = true := by decide +kernel
theorem tested3983 : Done 3983 3984 := one at3983
theorem at3984p0 : part 3984 0 = true := by decide +kernel
theorem at3984p1 : part 3984 1 = true := by decide +kernel
theorem at3984p2 : part 3984 2 = true := by decide +kernel
theorem at3984p3 : part 3984 3 = true := by decide +kernel
theorem tested3984 : Done 3984 3985 := one (join at3984p0 at3984p1 at3984p2 at3984p3)
theorem at3985p0 : part 3985 0 = true := by decide +kernel
theorem at3985p1 : part 3985 1 = true := by decide +kernel
theorem at3985p2 : part 3985 2 = true := by decide +kernel
theorem at3985p3 : part 3985 3 = true := by decide +kernel
theorem tested3985 : Done 3985 3986 := one (join at3985p0 at3985p1 at3985p2 at3985p3)
theorem at3986 : batch kept 3986 2 = true := by decide +kernel
theorem tested3986 : Done 3986 3988 := lane at3986
theorem at3988 : job kept 3988 = true := by decide +kernel
theorem tested3988 : Done 3988 3989 := one at3988
theorem at3989 : batch kept 3989 2 = true := by decide +kernel
theorem tested3989 : Done 3989 3991 := lane at3989
theorem at3991 : job kept 3991 = true := by decide +kernel
theorem tested3991 : Done 3991 3992 := one at3991
theorem at3992 : job kept 3992 = true := by decide +kernel
theorem tested3992 : Done 3992 3993 := one at3992
theorem at3993 : job kept 3993 = true := by decide +kernel
theorem tested3993 : Done 3993 3994 := one at3993
theorem at3994 : job kept 3994 = true := by decide +kernel
theorem tested3994 : Done 3994 3995 := one at3994
theorem at3995 : job kept 3995 = true := by decide +kernel
theorem tested3995 : Done 3995 3996 := one at3995
theorem at3996 : job kept 3996 = true := by decide +kernel
theorem tested3996 : Done 3996 3997 := one at3996
theorem at3997 : batch kept 3997 2 = true := by decide +kernel
theorem tested3997 : Done 3997 3999 := lane at3997
theorem at3999 : job kept 3999 = true := by decide +kernel
theorem tested3999 : Done 3999 4000 := one at3999
theorem at4000 : job kept 4000 = true := by decide +kernel
theorem tested4000 : Done 4000 4001 := one at4000
theorem at4001 : job kept 4001 = true := by decide +kernel
theorem tested4001 : Done 4001 4002 := one at4001
theorem at4002 : job kept 4002 = true := by decide +kernel
theorem tested4002 : Done 4002 4003 := one at4002
theorem at4003 : job kept 4003 = true := by decide +kernel
theorem tested4003 : Done 4003 4004 := one at4003
theorem at4004 : batch kept 4004 2 = true := by decide +kernel
theorem tested4004 : Done 4004 4006 := lane at4004
theorem at4006p0 : part 4006 0 = true := by decide +kernel
theorem at4006p1 : part 4006 1 = true := by decide +kernel
theorem at4006p2 : part 4006 2 = true := by decide +kernel
theorem at4006p3 : part 4006 3 = true := by decide +kernel
theorem tested4006 : Done 4006 4007 := one (join at4006p0 at4006p1 at4006p2 at4006p3)
theorem at4007 : batch kept 4007 2 = true := by decide +kernel
theorem tested4007 : Done 4007 4009 := lane at4007
theorem at4009p0 : part 4009 0 = true := by decide +kernel
theorem at4009p1 : part 4009 1 = true := by decide +kernel
theorem at4009p2 : part 4009 2 = true := by decide +kernel
theorem at4009p3 : part 4009 3 = true := by decide +kernel
theorem tested4009 : Done 4009 4010 := one (join at4009p0 at4009p1 at4009p2 at4009p3)
theorem at4010 : batch kept 4010 2 = true := by decide +kernel
theorem tested4010 : Done 4010 4012 := lane at4010
theorem at4012 : job kept 4012 = true := by decide +kernel
theorem tested4012 : Done 4012 4013 := one at4012
theorem at4013 : batch kept 4013 2 = true := by decide +kernel
theorem tested4013 : Done 4013 4015 := lane at4013
theorem at4015 : batch kept 4015 2 = true := by decide +kernel
theorem tested4015 : Done 4015 4017 := lane at4015
theorem at4017 : job kept 4017 = true := by decide +kernel
theorem tested4017 : Done 4017 4018 := one at4017
theorem at4018 : job kept 4018 = true := by decide +kernel
theorem tested4018 : Done 4018 4019 := one at4018
theorem at4019 : job kept 4019 = true := by decide +kernel
theorem tested4019 : Done 4019 4020 := one at4019
theorem at4020p0 : part 4020 0 = true := by decide +kernel
theorem at4020p1 : part 4020 1 = true := by decide +kernel
theorem at4020p2 : part 4020 2 = true := by decide +kernel
theorem at4020p3 : part 4020 3 = true := by decide +kernel
theorem tested4020 : Done 4020 4021 := one (join at4020p0 at4020p1 at4020p2 at4020p3)
theorem at4021 : batch kept 4021 2 = true := by decide +kernel
theorem tested4021 : Done 4021 4023 := lane at4021
theorem at4023 : job kept 4023 = true := by decide +kernel
theorem tested4023 : Done 4023 4024 := one at4023
theorem at4024p0 : part 4024 0 = true := by decide +kernel
theorem at4024p1 : part 4024 1 = true := by decide +kernel
theorem at4024p2 : part 4024 2 = true := by decide +kernel
theorem at4024p3 : part 4024 3 = true := by decide +kernel
theorem tested4024 : Done 4024 4025 := one (join at4024p0 at4024p1 at4024p2 at4024p3)
theorem at4025 : job kept 4025 = true := by decide +kernel
theorem tested4025 : Done 4025 4026 := one at4025
theorem at4026 : job kept 4026 = true := by decide +kernel
theorem tested4026 : Done 4026 4027 := one at4026
theorem at4027 : batch kept 4027 2 = true := by decide +kernel
theorem tested4027 : Done 4027 4029 := lane at4027
theorem at4029 : job kept 4029 = true := by decide +kernel
theorem tested4029 : Done 4029 4030 := one at4029
theorem at4030 : job kept 4030 = true := by decide +kernel
theorem tested4030 : Done 4030 4031 := one at4030
theorem at4031 : batch kept 4031 2 = true := by decide +kernel
theorem tested4031 : Done 4031 4033 := lane at4031
theorem at4033p0 : part 4033 0 = true := by decide +kernel
theorem at4033p1 : part 4033 1 = true := by decide +kernel
theorem at4033p2 : part 4033 2 = true := by decide +kernel
theorem at4033p3 : part 4033 3 = true := by decide +kernel
theorem tested4033 : Done 4033 4034 := one (join at4033p0 at4033p1 at4033p2 at4033p3)
theorem at4034 : batch kept 4034 2 = true := by decide +kernel
theorem tested4034 : Done 4034 4036 := lane at4034
theorem at4036p0 : part 4036 0 = true := by decide +kernel
theorem at4036p1 : part 4036 1 = true := by decide +kernel
theorem at4036p2 : part 4036 2 = true := by decide +kernel
theorem at4036p3 : part 4036 3 = true := by decide +kernel
theorem tested4036 : Done 4036 4037 := one (join at4036p0 at4036p1 at4036p2 at4036p3)
theorem at4037 : batch kept 4037 2 = true := by decide +kernel
theorem tested4037 : Done 4037 4039 := lane at4037
theorem at4039 : job kept 4039 = true := by decide +kernel
theorem tested4039 : Done 4039 4040 := one at4039
theorem at4040 : job kept 4040 = true := by decide +kernel
theorem tested4040 : Done 4040 4041 := one at4040
theorem at4041p0 : part 4041 0 = true := by decide +kernel
theorem at4041p1 : part 4041 1 = true := by decide +kernel
theorem at4041p2 : part 4041 2 = true := by decide +kernel
theorem at4041p3 : part 4041 3 = true := by decide +kernel
theorem tested4041 : Done 4041 4042 := one (join at4041p0 at4041p1 at4041p2 at4041p3)
theorem at4042 : batch kept 4042 2 = true := by decide +kernel
theorem tested4042 : Done 4042 4044 := lane at4042
theorem at4044 : job kept 4044 = true := by decide +kernel
theorem tested4044 : Done 4044 4045 := one at4044
theorem at4045 : job kept 4045 = true := by decide +kernel
theorem tested4045 : Done 4045 4046 := one at4045
theorem at4046 : batch kept 4046 2 = true := by decide +kernel
theorem tested4046 : Done 4046 4048 := lane at4046
theorem at4048 : job kept 4048 = true := by decide +kernel
theorem tested4048 : Done 4048 4049 := one at4048
theorem at4049 : job kept 4049 = true := by decide +kernel
theorem tested4049 : Done 4049 4050 := one at4049
theorem at4050 : job kept 4050 = true := by decide +kernel
theorem tested4050 : Done 4050 4051 := one at4050
theorem at4051 : job kept 4051 = true := by decide +kernel
theorem tested4051 : Done 4051 4052 := one at4051
theorem at4052 : batch kept 4052 2 = true := by decide +kernel
theorem tested4052 : Done 4052 4054 := lane at4052
theorem at4054p0 : part 4054 0 = true := by decide +kernel
theorem at4054p1 : part 4054 1 = true := by decide +kernel
theorem at4054p2 : part 4054 2 = true := by decide +kernel
theorem at4054p3 : part 4054 3 = true := by decide +kernel
theorem tested4054 : Done 4054 4055 := one (join at4054p0 at4054p1 at4054p2 at4054p3)
theorem at4055 : job kept 4055 = true := by decide +kernel
theorem tested4055 : Done 4055 4056 := one at4055
theorem at4056 : job kept 4056 = true := by decide +kernel
theorem tested4056 : Done 4056 4057 := one at4056
theorem at4057 : job kept 4057 = true := by decide +kernel
theorem tested4057 : Done 4057 4058 := one at4057
theorem at4058 : batch kept 4058 2 = true := by decide +kernel
theorem tested4058 : Done 4058 4060 := lane at4058
theorem at4060 : job kept 4060 = true := by decide +kernel
theorem tested4060 : Done 4060 4061 := one at4060
theorem at4061 : batch kept 4061 2 = true := by decide +kernel
theorem tested4061 : Done 4061 4063 := lane at4061
theorem at4063 : batch kept 4063 2 = true := by decide +kernel
theorem tested4063 : Done 4063 4065 := lane at4063
theorem at4065 : job kept 4065 = true := by decide +kernel
theorem tested4065 : Done 4065 4066 := one at4065
theorem at4066p0 : part 4066 0 = true := by decide +kernel
theorem at4066p1 : part 4066 1 = true := by decide +kernel
theorem at4066p2 : part 4066 2 = true := by decide +kernel
theorem at4066p3 : part 4066 3 = true := by decide +kernel
theorem tested4066 : Done 4066 4067 := one (join at4066p0 at4066p1 at4066p2 at4066p3)
theorem at4067 : job kept 4067 = true := by decide +kernel
theorem tested4067 : Done 4067 4068 := one at4067
theorem at4068 : job kept 4068 = true := by decide +kernel
theorem tested4068 : Done 4068 4069 := one at4068
theorem at4069 : job kept 4069 = true := by decide +kernel
theorem tested4069 : Done 4069 4070 := one at4069

theorem page3803 : Done 3803 4070 :=
  (pair (pair (pair (pair (pair (pair (pair tested3803 (pair tested3804 tested3805)) (pair tested3807 (pair tested3808 tested3809))) (pair (pair tested3810 (pair tested3811 tested3813)) (pair (pair tested3814 tested3815) (pair tested3816 tested3817)))) (pair (pair (pair tested3818 (pair tested3820 tested3821)) (pair tested3823 (pair tested3824 tested3825))) (pair (pair tested3826 (pair tested3827 tested3828)) (pair (pair tested3829 tested3830) (pair tested3831 tested3832))))) (pair (pair (pair (pair tested3833 (pair tested3834 tested3835)) (pair tested3836 (pair tested3838 tested3839))) (pair (pair tested3840 (pair tested3841 tested3842)) (pair (pair tested3844 tested3845) (pair tested3847 tested3849)))) (pair (pair (pair tested3850 (pair tested3851 tested3852)) (pair (pair tested3853 tested3856) (pair tested3857 tested3858))) (pair (pair tested3859 (pair tested3860 tested3862)) (pair (pair tested3864 tested3865) (pair tested3866 tested3868)))))) (pair (pair (pair (pair (pair tested3869 (pair tested3870 tested3871)) (pair tested3872 (pair tested3873 tested3874))) (pair (pair tested3875 (pair tested3876 tested3877)) (pair (pair tested3879 tested3880) (pair tested3881 tested3883)))) (pair (pair (pair tested3884 (pair tested3885 tested3886)) (pair (pair tested3887 tested3889) (pair tested3890 tested3892))) (pair (pair tested3893 (pair tested3894 tested3895)) (pair (pair tested3897 tested3898) (pair tested3899 tested3900))))) (pair (pair (pair (pair tested3901 (pair tested3902 tested3904)) (pair tested3905 (pair tested3906 tested3907))) (pair (pair tested3908 (pair tested3910 tested3911)) (pair (pair tested3912 tested3913) (pair tested3914 tested3916)))) (pair (pair (pair tested3917 (pair tested3919 tested3920)) (pair (pair tested3921 tested3922) (pair tested3923 tested3924))) (pair (pair tested3925 (pair tested3926 tested3928)) (pair (pair tested3929 tested3930) (pair tested3931 tested3933))))))) (pair (pair (pair (pair (pair (pair tested3934 (pair tested3935 tested3936)) (pair tested3937 (pair tested3938 tested3940))) (pair (pair tested3941 (pair tested3943 tested3944)) (pair (pair tested3945 tested3946) (pair tested3947 tested3949)))) (pair (pair (pair tested3950 (pair tested3952 tested3953)) (pair tested3954 (pair tested3955 tested3956))) (pair (pair tested3957 (pair tested3958 tested3960)) (pair (pair tested3961 tested3962) (pair tested3964 tested3965))))) (pair (pair (pair (pair tested3966 (pair tested3967 tested3969)) (pair tested3970 (pair tested3971 tested3973))) (pair (pair tested3975 (pair tested3976 tested3977)) (pair (pair tested3978 tested3979) (pair tested3980 tested3982)))) (pair (pair (pair tested3983 (pair tested3984 tested3985)) (pair (pair tested3986 tested3988) (pair tested3989 tested3991))) (pair (pair tested3992 (pair tested3993 tested3994)) (pair (pair tested3995 tested3996) (pair tested3997 tested3999)))))) (pair (pair (pair (pair (pair tested4000 (pair tested4001 tested4002)) (pair tested4003 (pair tested4004 tested4006))) (pair (pair tested4007 (pair tested4009 tested4010)) (pair (pair tested4012 tested4013) (pair tested4015 tested4017)))) (pair (pair (pair tested4018 (pair tested4019 tested4020)) (pair (pair tested4021 tested4023) (pair tested4024 tested4025))) (pair (pair tested4026 (pair tested4027 tested4029)) (pair (pair tested4030 tested4031) (pair tested4033 tested4034))))) (pair (pair (pair (pair tested4036 (pair tested4037 tested4039)) (pair tested4040 (pair tested4041 tested4042))) (pair (pair tested4044 (pair tested4045 tested4046)) (pair (pair tested4048 tested4049) (pair tested4050 tested4051)))) (pair (pair (pair tested4052 (pair tested4054 tested4055)) (pair (pair tested4056 tested4057) (pair tested4058 tested4060))) (pair (pair tested4061 (pair tested4063 tested4065)) (pair (pair tested4066 tested4067) (pair tested4068 tested4069))))))))

end A366724.Junco
#print axioms A366724.Junco.page3803
