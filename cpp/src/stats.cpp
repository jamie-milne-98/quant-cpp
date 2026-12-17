#include "quant/stats.hpp"

#include <numeric>
#include <stdexcept>

namespace quant {

double mean(const std::vector<double>& xs) {
    if (xs.empty()) throw std::invalid_argument("mean() of empty vector");
    return std::accumulate(xs.begin(), xs.end(), 0.0) / static_cast<double>(xs.size());
}

}  // namespace quant
