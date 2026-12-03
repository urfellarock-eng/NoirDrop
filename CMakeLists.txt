cmake_minimum_required(VERSION 3.22)
project(NoirDrop VERSION 1.0.0 LANGUAGES C CXX)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_OSX_DEPLOYMENT_TARGET 11.0)
set(CMAKE_MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
if(DEFINED JUCE_DIR_LOCAL)
  add_subdirectory(${JUCE_DIR_LOCAL} juce)
else()
  include(FetchContent)
  FetchContent_Declare(JUCE GIT_REPOSITORY https://github.com/juce-framework/JUCE GIT_TAG 8.0.4 GIT_SHALLOW TRUE)
  FetchContent_MakeAvailable(JUCE)
endif()
juce_add_plugin(NoirDrop
  PRODUCT_NAME "Noir Drop" COMPANY_NAME "NoirDrop"
  PLUGIN_MANUFACTURER_CODE Nrdp PLUGIN_CODE Ndr1
  FORMATS VST3 IS_SYNTH TRUE NEEDS_MIDI_INPUT TRUE VST3_CATEGORIES Instrument Sampler)
target_sources(NoirDrop PRIVATE Source/Plugin.cpp)
target_compile_definitions(NoirDrop PUBLIC JUCE_USE_MP3AUDIOFORMAT=1 JUCE_WEB_BROWSER=0
  JUCE_USE_CURL=0 JUCE_VST3_CAN_REPLACE_VST2=0 JUCE_USE_XRANDR=0 JUCE_USE_XINERAMA=0 JUCE_USE_XCURSOR=0)
target_link_libraries(NoirDrop PRIVATE juce::juce_audio_processors juce::juce_audio_formats juce::juce_recommended_config_flags)
