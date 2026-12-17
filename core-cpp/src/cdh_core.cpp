#include "cdh_core.hpp"

namespace cdh {

std::int64_t add(const std::int32_t lhs, const std::int32_t rhs) noexcept {
    return static_cast<std::int64_t>(lhs) + static_cast<std::int64_t>(rhs);
}

}  // namespace cdh
