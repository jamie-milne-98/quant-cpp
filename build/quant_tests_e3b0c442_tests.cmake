add_test([=[Stats.MeanOfSimpleVector]=]  /Users/Jamie/Documents/Coding/quant-cpp/build/quant_tests [==[--gtest_filter=Stats.MeanOfSimpleVector]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[Stats.MeanOfSimpleVector]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/Jamie/Documents/Coding/quant-cpp/build/quant_tests]==]
    DEF_SOURCE_LINE [==[/Users/Jamie/Documents/Coding/quant-cpp/cpp/tests/test_stats.cpp:6]==]
    WORKING_DIRECTORY [==[/Users/Jamie/Documents/Coding/quant-cpp/build]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
add_test([=[Stats.MeanOfEmptyThrows]=]  /Users/Jamie/Documents/Coding/quant-cpp/build/quant_tests [==[--gtest_filter=Stats.MeanOfEmptyThrows]==] --gtest_also_run_disabled_tests)
set_tests_properties([=[Stats.MeanOfEmptyThrows]=]
  PROPERTIES
    
    _CMAKE_TEST_BUILD_DEPENDS [==[/Users/Jamie/Documents/Coding/quant-cpp/build/quant_tests]==]
    DEF_SOURCE_LINE [==[/Users/Jamie/Documents/Coding/quant-cpp/cpp/tests/test_stats.cpp:10]==]
    WORKING_DIRECTORY [==[/Users/Jamie/Documents/Coding/quant-cpp/build]==]
    SKIP_REGULAR_EXPRESSION [==[\[  SKIPPED \]]==]
    
)
set(quant_tests_TESTS [==[Stats.MeanOfSimpleVector]==] [==[Stats.MeanOfEmptyThrows]==])
