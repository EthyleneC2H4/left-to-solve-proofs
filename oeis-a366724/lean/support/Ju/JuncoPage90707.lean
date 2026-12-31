import JuncoSplit

namespace A366724.Junco
set_option maxRecDepth 26000
set_option maxHeartbeats 48000000

theorem at90707 : batch kept 90707 2 = true := by decide +kernel
theorem tested90707 : Done 90707 90709 := lane at90707
theorem at90709 : batch kept 90709 3 = true := by decide +kernel
theorem tested90709 : Done 90709 90712 := lane at90709
theorem at90712 : batch kept 90712 2 = true := by decide +kernel
theorem tested90712 : Done 90712 90714 := lane at90712
theorem at90714 : batch kept 90714 2 = true := by decide +kernel
theorem tested90714 : Done 90714 90716 := lane at90714
theorem at90716 : batch kept 90716 4 = true := by decide +kernel
theorem tested90716 : Done 90716 90720 := lane at90716
theorem at90720 : job kept 90720 = true := by decide +kernel
theorem tested90720 : Done 90720 90721 := one at90720
theorem at90721p0 : part 90721 0 = true := by decide +kernel
theorem at90721p1 : part 90721 1 = true := by decide +kernel
theorem at90721p2 : part 90721 2 = true := by decide +kernel
theorem at90721p3 : part 90721 3 = true := by decide +kernel
theorem tested90721 : Done 90721 90722 := one (join at90721p0 at90721p1 at90721p2 at90721p3)
theorem at90722 : batch kept 90722 2 = true := by decide +kernel
theorem tested90722 : Done 90722 90724 := lane at90722
theorem at90724 : job kept 90724 = true := by decide +kernel
theorem tested90724 : Done 90724 90725 := one at90724
theorem at90725 : batch kept 90725 3 = true := by decide +kernel
theorem tested90725 : Done 90725 90728 := lane at90725
theorem at90728 : job kept 90728 = true := by decide +kernel
theorem tested90728 : Done 90728 90729 := one at90728
theorem at90729 : job kept 90729 = true := by decide +kernel
theorem tested90729 : Done 90729 90730 := one at90729
theorem at90730 : batch kept 90730 3 = true := by decide +kernel
theorem tested90730 : Done 90730 90733 := lane at90730
theorem at90733 : batch kept 90733 3 = true := by decide +kernel
theorem tested90733 : Done 90733 90736 := lane at90733
theorem at90736 : job kept 90736 = true := by decide +kernel
theorem tested90736 : Done 90736 90737 := one at90736
theorem at90737 : batch kept 90737 4 = true := by decide +kernel
theorem tested90737 : Done 90737 90741 := lane at90737
theorem at90741 : batch kept 90741 3 = true := by decide +kernel
theorem tested90741 : Done 90741 90744 := lane at90741
theorem at90744 : job kept 90744 = true := by decide +kernel
theorem tested90744 : Done 90744 90745 := one at90744
theorem at90745 : job kept 90745 = true := by decide +kernel
theorem tested90745 : Done 90745 90746 := one at90745
theorem at90746 : batch kept 90746 4 = true := by decide +kernel
theorem tested90746 : Done 90746 90750 := lane at90746
theorem at90750 : batch kept 90750 3 = true := by decide +kernel
theorem tested90750 : Done 90750 90753 := lane at90750
theorem at90753 : job kept 90753 = true := by decide +kernel
theorem tested90753 : Done 90753 90754 := one at90753
theorem at90754 : job kept 90754 = true := by decide +kernel
theorem tested90754 : Done 90754 90755 := one at90754
theorem at90755 : batch kept 90755 2 = true := by decide +kernel
theorem tested90755 : Done 90755 90757 := lane at90755
theorem at90757 : batch kept 90757 3 = true := by decide +kernel
theorem tested90757 : Done 90757 90760 := lane at90757
theorem at90760 : job kept 90760 = true := by decide +kernel
theorem tested90760 : Done 90760 90761 := one at90760
theorem at90761 : batch kept 90761 3 = true := by decide +kernel
theorem tested90761 : Done 90761 90764 := lane at90761
theorem at90764 : batch kept 90764 2 = true := by decide +kernel
theorem tested90764 : Done 90764 90766 := lane at90764
theorem at90766 : batch kept 90766 2 = true := by decide +kernel
theorem tested90766 : Done 90766 90768 := lane at90766
theorem at90768 : job kept 90768 = true := by decide +kernel
theorem tested90768 : Done 90768 90769 := one at90768
theorem at90769 : job kept 90769 = true := by decide +kernel
theorem tested90769 : Done 90769 90770 := one at90769
theorem at90770 : batch kept 90770 2 = true := by decide +kernel
theorem tested90770 : Done 90770 90772 := lane at90770
theorem at90772 : batch kept 90772 3 = true := by decide +kernel
theorem tested90772 : Done 90772 90775 := lane at90772
theorem at90775 : batch kept 90775 2 = true := by decide +kernel
theorem tested90775 : Done 90775 90777 := lane at90775
theorem at90777 : job kept 90777 = true := by decide +kernel
theorem tested90777 : Done 90777 90778 := one at90777
theorem at90778 : batch kept 90778 2 = true := by decide +kernel
theorem tested90778 : Done 90778 90780 := lane at90778
theorem at90780 : batch kept 90780 4 = true := by decide +kernel
theorem tested90780 : Done 90780 90784 := lane at90780
theorem at90784 : job kept 90784 = true := by decide +kernel
theorem tested90784 : Done 90784 90785 := one at90784
theorem at90785 : batch kept 90785 4 = true := by decide +kernel
theorem tested90785 : Done 90785 90789 := lane at90785
theorem at90789 : batch kept 90789 3 = true := by decide +kernel
theorem tested90789 : Done 90789 90792 := lane at90789
theorem at90792 : job kept 90792 = true := by decide +kernel
theorem tested90792 : Done 90792 90793 := one at90792
theorem at90793 : batch kept 90793 3 = true := by decide +kernel
theorem tested90793 : Done 90793 90796 := lane at90793
theorem at90796 : job kept 90796 = true := by decide +kernel
theorem tested90796 : Done 90796 90797 := one at90796
theorem at90797 : batch kept 90797 3 = true := by decide +kernel
theorem tested90797 : Done 90797 90800 := lane at90797
theorem at90800 : batch kept 90800 2 = true := by decide +kernel
theorem tested90800 : Done 90800 90802 := lane at90800
theorem at90802 : batch kept 90802 3 = true := by decide +kernel
theorem tested90802 : Done 90802 90805 := lane at90802
theorem at90805 : batch kept 90805 3 = true := by decide +kernel
theorem tested90805 : Done 90805 90808 := lane at90805
theorem at90808 : batch kept 90808 2 = true := by decide +kernel
theorem tested90808 : Done 90808 90810 := lane at90808
theorem at90810 : batch kept 90810 3 = true := by decide +kernel
theorem tested90810 : Done 90810 90813 := lane at90810
theorem at90813 : batch kept 90813 3 = true := by decide +kernel
theorem tested90813 : Done 90813 90816 := lane at90813
theorem at90816 : job kept 90816 = true := by decide +kernel
theorem tested90816 : Done 90816 90817 := one at90816
theorem at90817 : job kept 90817 = true := by decide +kernel
theorem tested90817 : Done 90817 90818 := one at90817
theorem at90818 : batch kept 90818 2 = true := by decide +kernel
theorem tested90818 : Done 90818 90820 := lane at90818
theorem at90820 : job kept 90820 = true := by decide +kernel
theorem tested90820 : Done 90820 90821 := one at90820
theorem at90821 : batch kept 90821 4 = true := by decide +kernel
theorem tested90821 : Done 90821 90825 := lane at90821
theorem at90825 : job kept 90825 = true := by decide +kernel
theorem tested90825 : Done 90825 90826 := one at90825
theorem at90826 : job kept 90826 = true := by decide +kernel
theorem tested90826 : Done 90826 90827 := one at90826
theorem at90827 : batch kept 90827 5 = true := by decide +kernel
theorem tested90827 : Done 90827 90832 := lane at90827
theorem at90832 : batch kept 90832 2 = true := by decide +kernel
theorem tested90832 : Done 90832 90834 := lane at90832
theorem at90834 : batch kept 90834 2 = true := by decide +kernel
theorem tested90834 : Done 90834 90836 := lane at90834
theorem at90836 : batch kept 90836 4 = true := by decide +kernel
theorem tested90836 : Done 90836 90840 := lane at90836
theorem at90840 : job kept 90840 = true := by decide +kernel
theorem tested90840 : Done 90840 90841 := one at90840
theorem at90841p0 : part 90841 0 = true := by decide +kernel
theorem at90841p1 : part 90841 1 = true := by decide +kernel
theorem at90841p2 : part 90841 2 = true := by decide +kernel
theorem at90841p3 : part 90841 3 = true := by decide +kernel
theorem tested90841 : Done 90841 90842 := one (join at90841p0 at90841p1 at90841p2 at90841p3)
theorem at90842 : batch kept 90842 2 = true := by decide +kernel
theorem tested90842 : Done 90842 90844 := lane at90842
theorem at90844 : job kept 90844 = true := by decide +kernel
theorem tested90844 : Done 90844 90845 := one at90844
theorem at90845 : batch kept 90845 4 = true := by decide +kernel
theorem tested90845 : Done 90845 90849 := lane at90845
theorem at90849 : job kept 90849 = true := by decide +kernel
theorem tested90849 : Done 90849 90850 := one at90849
theorem at90850 : batch kept 90850 2 = true := by decide +kernel
theorem tested90850 : Done 90850 90852 := lane at90850
theorem at90852 : batch kept 90852 3 = true := by decide +kernel
theorem tested90852 : Done 90852 90855 := lane at90852
theorem at90855 : job kept 90855 = true := by decide +kernel
theorem tested90855 : Done 90855 90856 := one at90855
theorem at90856 : job kept 90856 = true := by decide +kernel
theorem tested90856 : Done 90856 90857 := one at90856
theorem at90857 : batch kept 90857 4 = true := by decide +kernel
theorem tested90857 : Done 90857 90861 := lane at90857
theorem at90861 : batch kept 90861 3 = true := by decide +kernel
theorem tested90861 : Done 90861 90864 := lane at90861
theorem at90864 : job kept 90864 = true := by decide +kernel
theorem tested90864 : Done 90864 90865 := one at90864
theorem at90865 : job kept 90865 = true := by decide +kernel
theorem tested90865 : Done 90865 90866 := one at90865
theorem at90866 : batch kept 90866 2 = true := by decide +kernel
theorem tested90866 : Done 90866 90868 := lane at90866
theorem at90868 : job kept 90868 = true := by decide +kernel
theorem tested90868 : Done 90868 90869 := one at90868
theorem at90869 : batch kept 90869 4 = true := by decide +kernel
theorem tested90869 : Done 90869 90873 := lane at90869
theorem at90873 : job kept 90873 = true := by decide +kernel
theorem tested90873 : Done 90873 90874 := one at90873
theorem at90874 : batch kept 90874 2 = true := by decide +kernel
theorem tested90874 : Done 90874 90876 := lane at90874
theorem at90876 : batch kept 90876 2 = true := by decide +kernel
theorem tested90876 : Done 90876 90878 := lane at90876
theorem at90878 : batch kept 90878 2 = true := by decide +kernel
theorem tested90878 : Done 90878 90880 := lane at90878
theorem at90880 : job kept 90880 = true := by decide +kernel
theorem tested90880 : Done 90880 90881 := one at90880
theorem at90881 : batch kept 90881 4 = true := by decide +kernel
theorem tested90881 : Done 90881 90885 := lane at90881
theorem at90885 : batch kept 90885 3 = true := by decide +kernel
theorem tested90885 : Done 90885 90888 := lane at90885
theorem at90888 : job kept 90888 = true := by decide +kernel
theorem tested90888 : Done 90888 90889 := one at90888
theorem at90889p0 : part 90889 0 = true := by decide +kernel
theorem at90889p1 : part 90889 1 = true := by decide +kernel
theorem at90889p2 : part 90889 2 = true := by decide +kernel
theorem at90889p3 : part 90889 3 = true := by decide +kernel
theorem tested90889 : Done 90889 90890 := one (join at90889p0 at90889p1 at90889p2 at90889p3)
theorem at90890 : batch kept 90890 4 = true := by decide +kernel
theorem tested90890 : Done 90890 90894 := lane at90890
theorem at90894 : batch kept 90894 2 = true := by decide +kernel
theorem tested90894 : Done 90894 90896 := lane at90894
theorem at90896 : job kept 90896 = true := by decide +kernel
theorem tested90896 : Done 90896 90897 := one at90896
theorem at90897 : job kept 90897 = true := by decide +kernel
theorem tested90897 : Done 90897 90898 := one at90897
theorem at90898 : batch kept 90898 3 = true := by decide +kernel
theorem tested90898 : Done 90898 90901 := lane at90898
theorem at90901 : batch kept 90901 3 = true := by decide +kernel
theorem tested90901 : Done 90901 90904 := lane at90901
theorem at90904 : job kept 90904 = true := by decide +kernel
theorem tested90904 : Done 90904 90905 := one at90904
theorem at90905 : batch kept 90905 4 = true := by decide +kernel
theorem tested90905 : Done 90905 90909 := lane at90905
theorem at90909 : batch kept 90909 2 = true := by decide +kernel
theorem tested90909 : Done 90909 90911 := lane at90909
theorem at90911 : batch kept 90911 2 = true := by decide +kernel
theorem tested90911 : Done 90911 90913 := lane at90911
theorem at90913 : batch kept 90913 2 = true := by decide +kernel
theorem tested90913 : Done 90913 90915 := lane at90913
theorem at90915 : job kept 90915 = true := by decide +kernel
theorem tested90915 : Done 90915 90916 := one at90915
theorem at90916 : job kept 90916 = true := by decide +kernel
theorem tested90916 : Done 90916 90917 := one at90916
theorem at90917 : batch kept 90917 4 = true := by decide +kernel
theorem tested90917 : Done 90917 90921 := lane at90917
theorem at90921 : job kept 90921 = true := by decide +kernel
theorem tested90921 : Done 90921 90922 := one at90921
theorem at90922 : batch kept 90922 2 = true := by decide +kernel
theorem tested90922 : Done 90922 90924 := lane at90922
theorem at90924 : job kept 90924 = true := by decide +kernel
theorem tested90924 : Done 90924 90925 := one at90924
theorem at90925 : batch kept 90925 3 = true := by decide +kernel
theorem tested90925 : Done 90925 90928 := lane at90925
theorem at90928 : batch kept 90928 2 = true := by decide +kernel
theorem tested90928 : Done 90928 90930 := lane at90928
theorem at90930 : batch kept 90930 3 = true := by decide +kernel
theorem tested90930 : Done 90930 90933 := lane at90930
theorem at90933 : batch kept 90933 3 = true := by decide +kernel
theorem tested90933 : Done 90933 90936 := lane at90933
theorem at90936 : job kept 90936 = true := by decide +kernel
theorem tested90936 : Done 90936 90937 := one at90936
theorem at90937 : batch kept 90937 2 = true := by decide +kernel
theorem tested90937 : Done 90937 90939 := lane at90937
theorem at90939 : batch kept 90939 2 = true := by decide +kernel
theorem tested90939 : Done 90939 90941 := lane at90939
theorem at90941 : batch kept 90941 4 = true := by decide +kernel
theorem tested90941 : Done 90941 90945 := lane at90941
theorem at90945 : job kept 90945 = true := by decide +kernel
theorem tested90945 : Done 90945 90946 := one at90945
theorem at90946 : job kept 90946 = true := by decide +kernel
theorem tested90946 : Done 90946 90947 := one at90946
theorem at90947 : batch kept 90947 5 = true := by decide +kernel
theorem tested90947 : Done 90947 90952 := lane at90947
theorem at90952 : job kept 90952 = true := by decide +kernel
theorem tested90952 : Done 90952 90953 := one at90952
theorem at90953 : batch kept 90953 4 = true := by decide +kernel
theorem tested90953 : Done 90953 90957 := lane at90953
theorem at90957 : batch kept 90957 3 = true := by decide +kernel
theorem tested90957 : Done 90957 90960 := lane at90957
theorem at90960 : job kept 90960 = true := by decide +kernel
theorem tested90960 : Done 90960 90961 := one at90960
theorem at90961 : job kept 90961 = true := by decide +kernel
theorem tested90961 : Done 90961 90962 := one at90961
theorem at90962 : batch kept 90962 2 = true := by decide +kernel
theorem tested90962 : Done 90962 90964 := lane at90962
theorem at90964 : job kept 90964 = true := by decide +kernel
theorem tested90964 : Done 90964 90965 := one at90964
theorem at90965 : batch kept 90965 4 = true := by decide +kernel
theorem tested90965 : Done 90965 90969 := lane at90965
theorem at90969 : job kept 90969 = true := by decide +kernel
theorem tested90969 : Done 90969 90970 := one at90969
theorem at90970 : batch kept 90970 3 = true := by decide +kernel
theorem tested90970 : Done 90970 90973 := lane at90970
theorem at90973 : batch kept 90973 3 = true := by decide +kernel
theorem tested90973 : Done 90973 90976 := lane at90973
theorem at90976 : job kept 90976 = true := by decide +kernel
theorem tested90976 : Done 90976 90977 := one at90976
theorem at90977 : batch kept 90977 3 = true := by decide +kernel
theorem tested90977 : Done 90977 90980 := lane at90977
theorem at90980 : batch kept 90980 4 = true := by decide +kernel
theorem tested90980 : Done 90980 90984 := lane at90980
theorem at90984 : job kept 90984 = true := by decide +kernel
theorem tested90984 : Done 90984 90985 := one at90984
theorem at90985 : job kept 90985 = true := by decide +kernel
theorem tested90985 : Done 90985 90986 := one at90985
theorem at90986 : batch kept 90986 2 = true := by decide +kernel
theorem tested90986 : Done 90986 90988 := lane at90986
theorem at90988 : batch kept 90988 2 = true := by decide +kernel
theorem tested90988 : Done 90988 90990 := lane at90988
theorem at90990 : batch kept 90990 3 = true := by decide +kernel
theorem tested90990 : Done 90990 90993 := lane at90990
theorem at90993 : job kept 90993 = true := by decide +kernel
theorem tested90993 : Done 90993 90994 := one at90993
theorem at90994 : job kept 90994 = true := by decide +kernel
theorem tested90994 : Done 90994 90995 := one at90994
theorem at90995 : batch kept 90995 3 = true := by decide +kernel
theorem tested90995 : Done 90995 90998 := lane at90995
theorem at90998 : batch kept 90998 2 = true := by decide +kernel
theorem tested90998 : Done 90998 91000 := lane at90998
theorem at91000 : job kept 91000 = true := by decide +kernel
theorem tested91000 : Done 91000 91001 := one at91000
theorem at91001 : batch kept 91001 4 = true := by decide +kernel
theorem tested91001 : Done 91001 91005 := lane at91001
theorem at91005 : job kept 91005 = true := by decide +kernel
theorem tested91005 : Done 91005 91006 := one at91005
theorem at91006 : job kept 91006 = true := by decide +kernel
theorem tested91006 : Done 91006 91007 := one at91006
theorem at91007 : batch kept 91007 2 = true := by decide +kernel
theorem tested91007 : Done 91007 91009 := lane at91007
theorem at91009p0 : part 91009 0 = true := by decide +kernel
theorem at91009p1 : part 91009 1 = true := by decide +kernel
theorem at91009p2 : part 91009 2 = true := by decide +kernel
theorem at91009p3 : part 91009 3 = true := by decide +kernel
theorem tested91009 : Done 91009 91010 := one (join at91009p0 at91009p1 at91009p2 at91009p3)
theorem at91010 : batch kept 91010 4 = true := by decide +kernel
theorem tested91010 : Done 91010 91014 := lane at91010
theorem at91014 : batch kept 91014 2 = true := by decide +kernel
theorem tested91014 : Done 91014 91016 := lane at91014
theorem at91016 : batch kept 91016 4 = true := by decide +kernel
theorem tested91016 : Done 91016 91020 := lane at91016
theorem at91020 : batch kept 91020 2 = true := by decide +kernel
theorem tested91020 : Done 91020 91022 := lane at91020
theorem at91022 : batch kept 91022 2 = true := by decide +kernel
theorem tested91022 : Done 91022 91024 := lane at91022
theorem at91024 : job kept 91024 = true := by decide +kernel
theorem tested91024 : Done 91024 91025 := one at91024
theorem at91025 : batch kept 91025 4 = true := by decide +kernel
theorem tested91025 : Done 91025 91029 := lane at91025
theorem at91029 : job kept 91029 = true := by decide +kernel
theorem tested91029 : Done 91029 91030 := one at91029
theorem at91030 : batch kept 91030 2 = true := by decide +kernel
theorem tested91030 : Done 91030 91032 := lane at91030
theorem at91032 : job kept 91032 = true := by decide +kernel
theorem tested91032 : Done 91032 91033 := one at91032
theorem at91033 : batch kept 91033 3 = true := by decide +kernel
theorem tested91033 : Done 91033 91036 := lane at91033
theorem at91036 : job kept 91036 = true := by decide +kernel
theorem tested91036 : Done 91036 91037 := one at91036
theorem at91037 : batch kept 91037 4 = true := by decide +kernel
theorem tested91037 : Done 91037 91041 := lane at91037
theorem at91041 : job kept 91041 = true := by decide +kernel
theorem tested91041 : Done 91041 91042 := one at91041
theorem at91042 : batch kept 91042 2 = true := by decide +kernel
theorem tested91042 : Done 91042 91044 := lane at91042
theorem at91044 : job kept 91044 = true := by decide +kernel
theorem tested91044 : Done 91044 91045 := one at91044
theorem at91045 : batch kept 91045 3 = true := by decide +kernel
theorem tested91045 : Done 91045 91048 := lane at91045
theorem at91048 : job kept 91048 = true := by decide +kernel
theorem tested91048 : Done 91048 91049 := one at91048
theorem at91049 : batch kept 91049 2 = true := by decide +kernel
theorem tested91049 : Done 91049 91051 := lane at91049
theorem at91051 : batch kept 91051 3 = true := by decide +kernel
theorem tested91051 : Done 91051 91054 := lane at91051
theorem at91054 : batch kept 91054 2 = true := by decide +kernel
theorem tested91054 : Done 91054 91056 := lane at91054
theorem at91056 : job kept 91056 = true := by decide +kernel
theorem tested91056 : Done 91056 91057 := one at91056
theorem at91057 : job kept 91057 = true := by decide +kernel
theorem tested91057 : Done 91057 91058 := one at91057
theorem at91058 : batch kept 91058 2 = true := by decide +kernel
theorem tested91058 : Done 91058 91060 := lane at91058
theorem at91060 : batch kept 91060 2 = true := by decide +kernel
theorem tested91060 : Done 91060 91062 := lane at91060
theorem at91062 : batch kept 91062 3 = true := by decide +kernel
theorem tested91062 : Done 91062 91065 := lane at91062
theorem at91065 : job kept 91065 = true := by decide +kernel
theorem tested91065 : Done 91065 91066 := one at91065
theorem at91066 : batch kept 91066 3 = true := by decide +kernel
theorem tested91066 : Done 91066 91069 := lane at91066
theorem at91069 : batch kept 91069 3 = true := by decide +kernel
theorem tested91069 : Done 91069 91072 := lane at91069
theorem at91072 : batch kept 91072 2 = true := by decide +kernel
theorem tested91072 : Done 91072 91074 := lane at91072
theorem at91074 : batch kept 91074 4 = true := by decide +kernel
theorem tested91074 : Done 91074 91078 := lane at91074
theorem at91078 : batch kept 91078 3 = true := by decide +kernel
theorem tested91078 : Done 91078 91081 := lane at91078
theorem at91081 : job kept 91081 = true := by decide +kernel
theorem tested91081 : Done 91081 91082 := one at91081
theorem at91082 : batch kept 91082 2 = true := by decide +kernel
theorem tested91082 : Done 91082 91084 := lane at91082
theorem at91084 : job kept 91084 = true := by decide +kernel
theorem tested91084 : Done 91084 91085 := one at91084
theorem at91085 : batch kept 91085 3 = true := by decide +kernel
theorem tested91085 : Done 91085 91088 := lane at91085
theorem at91088 : batch kept 91088 2 = true := by decide +kernel
theorem tested91088 : Done 91088 91090 := lane at91088
theorem at91090 : batch kept 91090 2 = true := by decide +kernel
theorem tested91090 : Done 91090 91092 := lane at91090
theorem at91092 : batch kept 91092 3 = true := by decide +kernel
theorem tested91092 : Done 91092 91095 := lane at91092
theorem at91095 : job kept 91095 = true := by decide +kernel
theorem tested91095 : Done 91095 91096 := one at91095
theorem at91096 : job kept 91096 = true := by decide +kernel
theorem tested91096 : Done 91096 91097 := one at91096
theorem at91097 : batch kept 91097 3 = true := by decide +kernel
theorem tested91097 : Done 91097 91100 := lane at91097
theorem at91100 : batch kept 91100 4 = true := by decide +kernel
theorem tested91100 : Done 91100 91104 := lane at91100
theorem at91104 : job kept 91104 = true := by decide +kernel
theorem tested91104 : Done 91104 91105 := one at91104
theorem at91105 : job kept 91105 = true := by decide +kernel
theorem tested91105 : Done 91105 91106 := one at91105
theorem at91106 : batch kept 91106 4 = true := by decide +kernel
theorem tested91106 : Done 91106 91110 := lane at91106
theorem at91110 : batch kept 91110 3 = true := by decide +kernel
theorem tested91110 : Done 91110 91113 := lane at91110
theorem at91113 : job kept 91113 = true := by decide +kernel
theorem tested91113 : Done 91113 91114 := one at91113
theorem at91114 : job kept 91114 = true := by decide +kernel
theorem tested91114 : Done 91114 91115 := one at91114
theorem at91115 : batch kept 91115 5 = true := by decide +kernel
theorem tested91115 : Done 91115 91120 := lane at91115
theorem at91120 : job kept 91120 = true := by decide +kernel
theorem tested91120 : Done 91120 91121 := one at91120
theorem at91121 : batch kept 91121 4 = true := by decide +kernel
theorem tested91121 : Done 91121 91125 := lane at91121
theorem at91125 : batch kept 91125 3 = true := by decide +kernel
theorem tested91125 : Done 91125 91128 := lane at91125
theorem at91128 : job kept 91128 = true := by decide +kernel
theorem tested91128 : Done 91128 91129 := one at91128
theorem at91129 : job kept 91129 = true := by decide +kernel
theorem tested91129 : Done 91129 91130 := one at91129
theorem at91130 : batch kept 91130 2 = true := by decide +kernel
theorem tested91130 : Done 91130 91132 := lane at91130
theorem at91132 : batch kept 91132 2 = true := by decide +kernel
theorem tested91132 : Done 91132 91134 := lane at91132
theorem at91134 : batch kept 91134 2 = true := by decide +kernel
theorem tested91134 : Done 91134 91136 := lane at91134
theorem at91136 : batch kept 91136 4 = true := by decide +kernel
theorem tested91136 : Done 91136 91140 := lane at91136
theorem at91140 : job kept 91140 = true := by decide +kernel
theorem tested91140 : Done 91140 91141 := one at91140
theorem at91141 : batch kept 91141 3 = true := by decide +kernel
theorem tested91141 : Done 91141 91144 := lane at91141
theorem at91144 : job kept 91144 = true := by decide +kernel
theorem tested91144 : Done 91144 91145 := one at91144
theorem at91145 : batch kept 91145 4 = true := by decide +kernel
theorem tested91145 : Done 91145 91149 := lane at91145
theorem at91149 : batch kept 91149 3 = true := by decide +kernel
theorem tested91149 : Done 91149 91152 := lane at91149
theorem at91152 : job kept 91152 = true := by decide +kernel
theorem tested91152 : Done 91152 91153 := one at91152
theorem at91153 : job kept 91153 = true := by decide +kernel
theorem tested91153 : Done 91153 91154 := one at91153
theorem at91154 : batch kept 91154 2 = true := by decide +kernel
theorem tested91154 : Done 91154 91156 := lane at91154
theorem at91156 : job kept 91156 = true := by decide +kernel
theorem tested91156 : Done 91156 91157 := one at91156
theorem at91157 : batch kept 91157 4 = true := by decide +kernel
theorem tested91157 : Done 91157 91161 := lane at91157
theorem at91161 : job kept 91161 = true := by decide +kernel
theorem tested91161 : Done 91161 91162 := one at91161
theorem at91162 : batch kept 91162 2 = true := by decide +kernel
theorem tested91162 : Done 91162 91164 := lane at91162
theorem at91164 : batch kept 91164 3 = true := by decide +kernel
theorem tested91164 : Done 91164 91167 := lane at91164
theorem at91167 : batch kept 91167 2 = true := by decide +kernel
theorem tested91167 : Done 91167 91169 := lane at91167
theorem at91169 : batch kept 91169 2 = true := by decide +kernel
theorem tested91169 : Done 91169 91171 := lane at91169
theorem at91171 : batch kept 91171 3 = true := by decide +kernel
theorem tested91171 : Done 91171 91174 := lane at91171
theorem at91174 : job kept 91174 = true := by decide +kernel
theorem tested91174 : Done 91174 91175 := one at91174
theorem at91175 : job kept 91175 = true := by decide +kernel
theorem tested91175 : Done 91175 91176 := one at91175
theorem at91176 : job kept 91176 = true := by decide +kernel
theorem tested91176 : Done 91176 91177 := one at91176
theorem at91177 : job kept 91177 = true := by decide +kernel
theorem tested91177 : Done 91177 91178 := one at91177
theorem at91178 : batch kept 91178 3 = true := by decide +kernel
theorem tested91178 : Done 91178 91181 := lane at91178
theorem at91181 : batch kept 91181 4 = true := by decide +kernel
theorem tested91181 : Done 91181 91185 := lane at91181
theorem at91185 : job kept 91185 = true := by decide +kernel
theorem tested91185 : Done 91185 91186 := one at91185
theorem at91186 : job kept 91186 = true := by decide +kernel
theorem tested91186 : Done 91186 91187 := one at91186

theorem page90707 : Done 90707 91187 :=
  (pair (pair (pair (pair (pair (pair (pair tested90707 (pair tested90709 tested90712)) (pair (pair tested90714 tested90716) (pair tested90720 tested90721))) (pair (pair tested90722 (pair tested90724 tested90725)) (pair (pair tested90728 tested90729) (pair tested90730 tested90733)))) (pair (pair (pair tested90736 (pair tested90737 tested90741)) (pair (pair tested90744 tested90745) (pair tested90746 tested90750))) (pair (pair tested90753 (pair tested90754 tested90755)) (pair (pair tested90757 tested90760) (pair tested90761 tested90764))))) (pair (pair (pair (pair tested90766 (pair tested90768 tested90769)) (pair (pair tested90770 tested90772) (pair tested90775 tested90777))) (pair (pair tested90778 (pair tested90780 tested90784)) (pair (pair tested90785 tested90789) (pair tested90792 tested90793)))) (pair (pair (pair tested90796 (pair tested90797 tested90800)) (pair (pair tested90802 tested90805) (pair tested90808 tested90810))) (pair (pair tested90813 (pair tested90816 tested90817)) (pair (pair tested90818 tested90820) (pair tested90821 tested90825)))))) (pair (pair (pair (pair (pair tested90826 (pair tested90827 tested90832)) (pair (pair tested90834 tested90836) (pair tested90840 tested90841))) (pair (pair tested90842 (pair tested90844 tested90845)) (pair (pair tested90849 tested90850) (pair tested90852 tested90855)))) (pair (pair (pair tested90856 (pair tested90857 tested90861)) (pair (pair tested90864 tested90865) (pair tested90866 tested90868))) (pair (pair tested90869 (pair tested90873 tested90874)) (pair (pair tested90876 tested90878) (pair tested90880 tested90881))))) (pair (pair (pair (pair tested90885 (pair tested90888 tested90889)) (pair (pair tested90890 tested90894) (pair tested90896 tested90897))) (pair (pair tested90898 (pair tested90901 tested90904)) (pair (pair tested90905 tested90909) (pair tested90911 tested90913)))) (pair (pair (pair tested90915 (pair tested90916 tested90917)) (pair (pair tested90921 tested90922) (pair tested90924 tested90925))) (pair (pair (pair tested90928 tested90930) (pair tested90933 tested90936)) (pair (pair tested90937 tested90939) (pair tested90941 tested90945))))))) (pair (pair (pair (pair (pair (pair tested90946 (pair tested90947 tested90952)) (pair (pair tested90953 tested90957) (pair tested90960 tested90961))) (pair (pair tested90962 (pair tested90964 tested90965)) (pair (pair tested90969 tested90970) (pair tested90973 tested90976)))) (pair (pair (pair tested90977 (pair tested90980 tested90984)) (pair (pair tested90985 tested90986) (pair tested90988 tested90990))) (pair (pair tested90993 (pair tested90994 tested90995)) (pair (pair tested90998 tested91000) (pair tested91001 tested91005))))) (pair (pair (pair (pair tested91006 (pair tested91007 tested91009)) (pair (pair tested91010 tested91014) (pair tested91016 tested91020))) (pair (pair tested91022 (pair tested91024 tested91025)) (pair (pair tested91029 tested91030) (pair tested91032 tested91033)))) (pair (pair (pair tested91036 (pair tested91037 tested91041)) (pair (pair tested91042 tested91044) (pair tested91045 tested91048))) (pair (pair (pair tested91049 tested91051) (pair tested91054 tested91056)) (pair (pair tested91057 tested91058) (pair tested91060 tested91062)))))) (pair (pair (pair (pair (pair tested91065 (pair tested91066 tested91069)) (pair (pair tested91072 tested91074) (pair tested91078 tested91081))) (pair (pair tested91082 (pair tested91084 tested91085)) (pair (pair tested91088 tested91090) (pair tested91092 tested91095)))) (pair (pair (pair tested91096 (pair tested91097 tested91100)) (pair (pair tested91104 tested91105) (pair tested91106 tested91110))) (pair (pair tested91113 (pair tested91114 tested91115)) (pair (pair tested91120 tested91121) (pair tested91125 tested91128))))) (pair (pair (pair (pair tested91129 (pair tested91130 tested91132)) (pair (pair tested91134 tested91136) (pair tested91140 tested91141))) (pair (pair tested91144 (pair tested91145 tested91149)) (pair (pair tested91152 tested91153) (pair tested91154 tested91156)))) (pair (pair (pair tested91157 (pair tested91161 tested91162)) (pair (pair tested91164 tested91167) (pair tested91169 tested91171))) (pair (pair (pair tested91174 tested91175) (pair tested91176 tested91177)) (pair (pair tested91178 tested91181) (pair tested91185 tested91186))))))))

end A366724.Junco
#print axioms A366724.Junco.page90707
