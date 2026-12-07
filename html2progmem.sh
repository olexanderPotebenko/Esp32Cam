#!/bin/sh

{
  printf '#pragma once\n'
  printf '#include <Arduino.h>\n'
  printf 'const uint8_t index_html[] PROGMEM = {\n'
  gzip -9 -n -c index.html | xxd -i
  printf '};\n'
  printf 'const size_t index_html_len = sizeof(index_html);\n'
} > index_html.h
