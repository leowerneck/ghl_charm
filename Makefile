# Change these two as needed
CHARMDIR  := /home/leo/codes/changa/charm
GRHAYLDIR := /home/leo/codes/grhayl

# Charm++ executable and include/lib paths
CHARMC   := $(CHARMDIR)/bin/charmc
INCLUDES := -I$(GRHAYLDIR)/build/include
LIBS     := -L$(GRHAYLDIR)/build/lib -lgrhayl

# Default target
TARGET := Hello

all: $(TARGET)

Hello.decl.h Hello.def.h: Hello.ci
	$(CHARMC) $<

Hello.o: Hello.cc Hello.decl.h
	$(CHARMC) $(INCLUDES) -c $< -o $@

$(TARGET): Hello.o
	$(CHARMC) -o $(TARGET) $< $(LIBS)

clean:
	rm -f *.o *.decl.h *.def.h $(TARGET)
