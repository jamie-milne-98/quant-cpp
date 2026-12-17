#pragma once
#include <vector>

namespace quant {

// Arithmetic mean. Throws std::invalid_argument on an empty vector.
double mean(const std::vector<double>& xs);

}  // namespace quant
