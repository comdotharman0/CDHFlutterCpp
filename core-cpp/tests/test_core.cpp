#include "cdh_c_api.h"
#include "cdh_core.hpp"

#include <cstdint>
#include <limits>

int main() {
    if (cdh::add(2, 3) != 5 || cdh::add(-4, 7) != 3 ||
        cdh::add(std::numeric_limits<std::int32_t>::max(), 1) !=
            static_cast<std::int64_t>(
                std::numeric_limits<std::int32_t>::max()) +
                1 ||
        cdh_core_add(10, -3) != 7) {
        return 1;
    }
}
