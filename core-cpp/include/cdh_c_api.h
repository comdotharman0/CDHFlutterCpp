#ifndef CDH_C_API_H
#define CDH_C_API_H

#include <stdint.h>

#if defined(_WIN32)
#if defined(CDH_CORE_BUILD)
#define CDH_CORE_API __declspec(dllexport)
#else
#define CDH_CORE_API __declspec(dllimport)
#endif
#elif defined(__GNUC__) || defined(__clang__)
#define CDH_CORE_API __attribute__((visibility("default")))
#else
#define CDH_CORE_API
#endif

#ifdef __cplusplus
extern "C" {
#endif

CDH_CORE_API int64_t cdh_core_add(int32_t lhs, int32_t rhs);

#ifdef __cplusplus
}
#endif

#endif  // CDH_C_API_H
