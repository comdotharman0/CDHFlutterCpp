cmake_minimum_required(VERSION 3.20)

project(cdh_core VERSION 1.0.0 LANGUAGES CXX)

include(CTest)

add_library(cdh_core SHARED
    src/cdh_core.cpp
    src/cdh_c_api.cpp
)
add_library(cdh::core ALIAS cdh_core)
target_compile_definitions(cdh_core PRIVATE CDH_CORE_BUILD)

target_compile_features(cdh_core PUBLIC cxx_std_20)
target_include_directories(cdh_core
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:include>
)
set_target_properties(cdh_core PROPERTIES
    CXX_EXTENSIONS OFF
    VERSION ${PROJECT_VERSION}
    SOVERSION ${PROJECT_VERSION_MAJOR}
)

if(BUILD_TESTING)
    add_executable(cdh_core_tests tests/test_core.cpp)
    target_compile_features(cdh_core_tests PRIVATE cxx_std_20)
    target_link_libraries(cdh_core_tests PRIVATE cdh::core)
    add_test(NAME cdh_core_tests COMMAND cdh_core_tests)
endif()
