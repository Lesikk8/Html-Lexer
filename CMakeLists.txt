cmake_minimum_required(VERSION 3.10)
project(HtmlLexer LANGUAGES C CXX)

find_package(FLEX REQUIRED)

set(LEX_FILE ${CMAKE_CURRENT_SOURCE_DIR}/html_lexer.l)

FLEX_TARGET(MyScanner ${LEX_FILE}
        ${CMAKE_CURRENT_BINARY_DIR}/lex.yy.c)

add_executable(HtmlLexer
        main.cpp
        ${FLEX_MyScanner_OUTPUTS}
        tokens.h
)

target_include_directories(HtmlLexer PRIVATE
        ${CMAKE_CURRENT_BINARY_DIR}
        ${CMAKE_CURRENT_SOURCE_DIR}
)
