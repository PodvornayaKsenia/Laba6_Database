cmake_minimum_required(VERSION 3.16)

project(ExoplanetCatalog LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets Sql)

add_executable(ExoplanetCatalog
    main.cpp
    Database.cpp
    CatalogQueries.cpp
    Window.cpp
)

target_link_libraries(ExoplanetCatalog PRIVATE
    Qt6::Widgets
    Qt6::Sql
)