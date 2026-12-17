#include <gtest/gtest.h>
#include <stdexcept>

#include "quant/stats.hpp"

TEST(Stats, MeanOfSimpleVector) {
    EXPECT_DOUBLE_EQ(quant::mean({1.0, 2.0, 3.0, 4.0}), 2.5);
}

TEST(Stats, MeanOfEmptyThrows) {
    EXPECT_THROW(quant::mean({}), std::invalid_argument);
}
