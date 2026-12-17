#include "cdh_c_api.h"

#include "cdh_core.hpp"

extern "C" CDH_CORE_API std::int64_t cdh_core_add(
    const std::int32_t lhs,
    const std::int32_t rhs) {
    return cdh::add(lhs, rhs);
}
