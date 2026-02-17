qt_add_executable(GeistQMLGallery main.cpp)

qt_add_qml_module(GeistQMLGallery
    URI "GeistQMLGallery"

    QML_FILES
    Main.qml
)

target_link_libraries(GeistQMLGallery
    PRIVATE
    Qt::Core
    Qt::Gui
    Qt::Qml
    Qt::Quick
    GeistQMLplugin
)

if (WIN32 AND EXISTS "${WINDEPLOYQT_EXECUTABLE}")
  message(STATUS "windeployqt: ${WINDEPLOYQT_EXECUTABLE}")

  add_custom_command(TARGET GeistQMLGallery POST_BUILD
      COMMAND ${CMAKE_COMMAND} -E echo "Running deployment..."

      COMMAND "${WINDEPLOYQT_EXECUTABLE}"
      --qmldir "${CMAKE_SOURCE_DIR}/GeistQML/qml"
      --qml-deploy-dir "$<TARGET_FILE_DIR:GeistQMLGallery>"
      --dir "$<TARGET_FILE_DIR:GeistQMLGallery>"
      --libdir "$<TARGET_FILE_DIR:GeistQMLGallery>"
      --plugindir "$<TARGET_FILE_DIR:GeistQMLGallery>"
      --no-translations
      --compiler-runtime
      --force
      "$<TARGET_FILE:GeistQMLGallery>"

      COMMENT "Running windeployqt..."
  )
endif ()
