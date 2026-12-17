#include <pybind11/pybind11.h>
#include <pybind11/stl.h>  // list[float] <-> std::vector<double>

#include "quant/stats.hpp"

namespace py = pybind11;

PYBIND11_MODULE(quant_cpp, m) {
    m.doc() = "C++ core for quant-cpp";
    m.def("mean", &quant::mean, py::arg("xs"), "Arithmetic mean of a list of floats");
}
