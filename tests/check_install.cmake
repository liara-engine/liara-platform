# Installs the runtime component, which is what a release archive ships, and checks that the module can be loaded from it
# alone. Called with BUILD_DIR, CONFIG, BIN_DIR, MODULE and PREFIX.

file(REMOVE_RECURSE "${PREFIX}")
execute_process(
        COMMAND "${CMAKE_COMMAND}" --install "${BUILD_DIR}" --config "${CONFIG}" --prefix "${PREFIX}"
                --component liara-platform-runtime
        COMMAND_ERROR_IS_FATAL ANY)

# SDL3.dll is spelled out rather than asked of the build, which is what this checks.
foreach(library IN ITEMS "${MODULE}" SDL3.dll)
    if(NOT EXISTS "${PREFIX}/${BIN_DIR}/${library}")
        message(FATAL_ERROR "The runtime component does not install ${library}.")
    endif()
endforeach()
