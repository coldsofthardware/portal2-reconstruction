CXX ?= g++
CPPFLAGS += -Isteam
CXXFLAGS += -m32 -std=c++20 -O2 -g -Wall -Wextra -Werror -Wno-unused-parameter -fPIC -fvisibility=hidden
LDFLAGS += -m32
BUILD ?= build
RUN ?=

steam_sources := $(wildcard steam/*.cpp)
steam_objects := $(steam_sources:steam/%.cpp=$(BUILD)/steam/%.o)

.PHONY: all check steam check-steam
all: steam localize audio puzzle

steam: $(BUILD)/libsteam_api.so

check: check-steam check-localize check-audio check-puzzle

$(BUILD)/steam/%.o: steam/%.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) -MMD -MP -c $< -o $@

$(BUILD)/libsteam_api.so: $(steam_objects) steam/exports.map
	$(CXX) $(LDFLAGS) -shared -Wl,-z,defs,-soname,libsteam_api.so,--version-script,steam/exports.map -o $@ $(steam_objects) -pthread

$(BUILD)/steam_test: tests/steam_test.cpp $(steam_objects)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $^ -ldl -pthread

$(BUILD)/net_test: tests/net_test.cpp $(steam_objects)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $^ -ldl -pthread

$(BUILD)/lobby_test: tests/lobby_test.cpp $(steam_objects)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $^ -ldl -pthread

check-lobby: $(BUILD)/libsteam_api.so $(BUILD)/lobby_test
	tests/lobby_test.sh $(abspath $(BUILD)/lobby_test) $(abspath $(BUILD)/libsteam_api.so)

check-net: $(BUILD)/libsteam_api.so $(BUILD)/net_test
	tests/net_test.sh $(abspath $(BUILD)/net_test) $(abspath $(BUILD)/libsteam_api.so)

check-steam: $(BUILD)/libsteam_api.so $(BUILD)/steam_test
	$(RUN) $(abspath $(BUILD)/steam_test) $(abspath $(BUILD)/libsteam_api.so)
	nm -D --defined-only $(BUILD)/libsteam_api.so | awk '{print $$3}' | LC_ALL=C sort | diff - tests/steam_exports.txt
	readelf -h $(BUILD)/libsteam_api.so | grep -Eq 'Class: +ELF32'
	readelf -h $(BUILD)/libsteam_api.so | grep -Eq 'Machine: +Intel 80386'

-include $(steam_objects:.o=.d)

SPEEX_CFLAGS ?=
SPEEX_LIBS ?= -lspeex

.PHONY: audio check-audio check-audio-golden check-net check-lobby
audio: $(BUILD)/vaudio_speex.so

$(BUILD)/vaudio_speex.so: audio/codec.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(SPEEX_CFLAGS) $(CXXFLAGS) $(LDFLAGS) -shared -Wl,-z,defs,-soname,vaudio_speex.so -o $@ $< $(SPEEX_LIBS)

$(BUILD)/vaudio_test: tests/vaudio_test.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $< -ldl

check-audio: $(BUILD)/vaudio_speex.so $(BUILD)/vaudio_test
	$(RUN) $(abspath $(BUILD)/vaudio_test) $(abspath $(BUILD)/vaudio_speex.so) --abi-only

check-audio-golden: $(BUILD)/vaudio_speex.so $(BUILD)/vaudio_test
	$(RUN) $(abspath $(BUILD)/vaudio_test) $(abspath $(BUILD)/vaudio_speex.so)

.PHONY: localize check-localize
localize: $(BUILD)/localize.so

$(BUILD)/localize.so: localize/localize.cpp localize/text.cpp localize/text.hpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -shared -Wl,-z,defs,-soname,localize.so -o $@ $(filter %.cpp,$^) -ldl

$(BUILD)/localize_test: tests/localize_test.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -rdynamic -o $@ $< -ldl

check-localize: $(BUILD)/localize.so $(BUILD)/localize_test
	$(RUN) $(abspath $(BUILD)/localize_test) $(abspath $(BUILD)/localize.so)

.PHONY: puzzle check-puzzle
puzzle: $(BUILD)/puzzlemaker_dll.so

$(BUILD)/puzzlemaker_dll.so: puzzle/facade.cpp puzzle/p2c.cpp puzzle/p2c.hpp puzzle/exports.map
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -shared -Wl,-z,defs,-soname,puzzlemaker_dll.so,--version-script,puzzle/exports.map -o $@ $(filter %.cpp,$^)

$(BUILD)/puzzle_test: tests/puzzle_test.cpp
	mkdir -p $(@D)
	$(CXX) $(CPPFLAGS) $(CXXFLAGS) $(LDFLAGS) -o $@ $< -ldl

check-puzzle: $(BUILD)/puzzlemaker_dll.so $(BUILD)/puzzle_test
	$(RUN) $(abspath $(BUILD)/puzzle_test) $(abspath $(BUILD)/puzzlemaker_dll.so)
