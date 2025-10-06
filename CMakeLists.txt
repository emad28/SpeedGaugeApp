cmake_minimum_required(VERSION 3.16)
project(SpeedGaugeApp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 🧩 تفعيل الـ AUTOMOC / AUTORCC / AUTOUIC
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 6.2 COMPONENTS Quick REQUIRED)

# 🧠 ملفات C++ العادية
qt_add_executable(appSpeedGaugeApp
    main.cpp
    SpeedGauge.cpp
    SpeedGauge.h
)

# 🎨 ربط QML module مع المشروع
qt_add_qml_module(appSpeedGaugeApp
    URI SpeedGaugeApp
    VERSION 1.0
    QML_FILES
        Main.qml
)

target_link_libraries(appSpeedGaugeApp
    PRIVATE Qt6::Quick
)
