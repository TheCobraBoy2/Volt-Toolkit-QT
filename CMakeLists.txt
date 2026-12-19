cmake_minimum_required(VERSION 3.16)

project(VoltToolbox VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Svg)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if (EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appVoltToolbox
    main.cpp
)

qt_add_resources(appVoltToolbox "icons"
    Prefix "/"
    FILES volt-mark.svg
)
set_source_files_properties(Theme.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)
qt_add_qml_module(appVoltToolbox
    URI VoltToolbox
    QML_FILES
        Main.qml VoltToolbox.qml Theme.qml
        Copy.qml Heading.qml Mono.qml Glyph.qml Badge.qml Surface.qml
        VoltButton.qml PageHeader.qml ToolDialog.qml
        HomePage.qml ToolsPage.qml SettingsPage.qml
    RESOURCES
        volt-mark.svg volt-hero.svg
        SpaceGrotesk.ttf DMSans.ttf SpaceMono-Regular.ttf
    SOURCES ToolRunner.h ToolRunner.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appVoltToolbox PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appVoltToolbox
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appVoltToolbox
    PRIVATE Qt6::Quick Qt6::Svg
)

install(TARGETS appVoltToolbox
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
