cmake_minimum_required(VERSION 3.16)

project(task1_splashScreen VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)
find_package(Qt6 REQUIRED COMPONENTS LinguistTools)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(apptask1_splashScreen
    main.cpp
)


set_target_properties(apptask1_splashScreen PROPERTIES AUTORCC ON)

target_sources(apptask1_splashScreen
    PRIVATE
        splashScreen.qrc
)

qt_add_qml_module(apptask1_splashScreen
    URI task1_splashScreen
    QML_FILES
    Main.qml
    CardItem.qml
)
qt_add_translations(apptask1_splashScreen
    TS_FILES
        qml_en_US.ts
        qml_ar_EG.ts
    RESOURCE_PREFIX "/qt/qml/task1_splashScreen/i18n"
)
# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(apptask1_splashScreen PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.apptask1_splashScreen
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(apptask1_splashScreen
    PRIVATE Qt6::Quick
)

install(TARGETS apptask1_splashScreen
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
