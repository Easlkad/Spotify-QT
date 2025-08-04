cmake_minimum_required(VERSION 3.16)

project(Spotify VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Qml Multimedia Sql Network)

qt_standard_project_setup(REQUIRES 6.5)


qt_add_resources(RESOURCES
    resources.qrc
)
qt_add_executable(appSpotify
    main.cpp
    musicplayer.cpp
    musicplayer.h
    ${RESOURCES}
)

qt_add_qml_module(appSpotify
    URI Spotify
    VERSION 1.0
    QML_FILES
        Main.qml
        SOURCES musicplayer.h
        SOURCES musicplayer.cpp
        RESOURCES resources.qrc
        RESOURCES
        SOURCES databasemanager.h
        SOURCES databasemanager.cpp
        SOURCES userrepository.h
        SOURCES userrepository.cpp
        SOURCES authclient.h
        SOURCES authclient.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appSpotify PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appSpotify
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appSpotify
    PRIVATE
        Qt6::Quick
        Qt6::Qml
        Qt6::Multimedia
        Qt6::Sql
        Qt6::Network
)

include(GNUInstallDirs)
install(TARGETS appSpotify
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
