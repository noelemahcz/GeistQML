qt_add_library(GeistQML STATIC)

target_link_libraries(GeistQML
    PRIVATE
    Qt::Quick
)

set(plain_qml_files
    qml/Themes/Theme.qml
    qml/Themes/Light.qml
    qml/Components/Button.qml
)

set(qml_singletons
    qml/Tailwind.qml
    qml/Styles.qml
    qml/Globals.qml
)

set_source_files_properties(${qml_singletons}
    PROPERTIES QT_QML_SINGLETON_TYPE TRUE
)

file(GLOB_RECURSE font_assets
    CONFIGURE_DEPENDS
    RELATIVE ${CMAKE_CURRENT_SOURCE_DIR}
    "fonts/*.ttf"
    "fonts/*.otf"
)

qt_add_qml_module(GeistQML
    URI "GeistQML"

    SOURCES
    FontManager.h
    FontManager.cpp

    QML_FILES ${plain_qml_files} ${qml_singletons}

    RESOURCES ${font_assets}
)
