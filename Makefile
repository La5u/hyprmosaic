CXX ?= g++
CXXFLAGS ?= -O2
CXXFLAGS += -shared -fPIC -std=c++23 \
	$(shell pkg-config --cflags hyprgraphics pixman-1 libdrm hyprland pangocairo libinput libudev wayland-server xkbcommon)

all: hyprmosaic.so

# Resolve imports at load time. A missing symbol on the first frame would
# otherwise terminate Hyprland. Track system headers across package updates.
hyprmosaic.so: hyprmosaic.cpp Makefile
	$(CXX) $(CXXFLAGS) -MD -MP -MF $@.d -MT $@ $< $(LDFLAGS) -Wl,-z,now -o $@

-include hyprmosaic.so.d

clean:
	rm -f hyprmosaic.so hyprmosaic.so.d

.PHONY: all clean
