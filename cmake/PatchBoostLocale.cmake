# Boost 1.87.0 libs/locale/CMakeLists.txt passes include/boost/locale.hpp to
# source_group(TREE include/boost/locale ...), which CMake 4.x rejects.
set(_file "libs/locale/CMakeLists.txt")
if(EXISTS "${_file}")
    file(READ "${_file}" _content)
    string(REPLACE
        "list(FILTER sources_inc EXCLUDE REGEX \"^src/\")"
        "list(FILTER sources_inc INCLUDE REGEX \"^include/boost/locale/\")"
        _updated "${_content}")
    if(NOT _updated STREQUAL _content)
        file(WRITE "${_file}" "${_updated}")
