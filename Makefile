.POSIX:
.SUFFIXES: .o .c

PREFIX = /usr/local
BINDIR = $(PREFIX)/bin

COMMOBJ  = main.o util.o parse.o abi.o cfg.o mem.o ssa.o alias.o load.o \
           copy.o fold.o gvn.o gcm.o simpl.o ifopt.o live.o spill.o rega.o \
           emit.o inline.o lpromote.o
AMD64OBJ = amd64/targ.o amd64/sysv.o amd64/isel.o amd64/emit.o amd64/winabi.o
ARM64OBJ = arm64/targ.o arm64/abi.o arm64/isel.o arm64/emit.o
RV64OBJ  = rv64/targ.o rv64/abi.o rv64/isel.o rv64/emit.o
IE64OBJ  = ie64/targ.o ie64/regs.o ie64/abi.o ie64/ext.o ie64/opt.o ie64/state.o ie64/layout.o ie64/peep.o ie64/isel.o ie64/emit.o ie64/fpsr.o
OBJ      = $(COMMOBJ) $(AMD64OBJ) $(ARM64OBJ) $(RV64OBJ) $(IE64OBJ)

SRCALL   = $(OBJ:.o=.c)

CC       = cc
CFLAGS   = -std=c99 -g -Wall -Wextra -Wpedantic

qbe: $(OBJ)
	$(CC) $(LDFLAGS) $(OBJ) -o $@

.c.o:
	$(CC) $(CFLAGS) -c $< -o $@

$(OBJ): all.h ops.h
$(AMD64OBJ): amd64/all.h
$(ARM64OBJ): arm64/all.h
$(RV64OBJ): rv64/all.h
$(IE64OBJ): ie64/all.h
main.o: config.h

config.h:
	@case `uname` in                               \
	*Darwin*)                                      \
		case `uname -m` in                     \
		*arm64*)                               \
			echo "#define Deftgt T_arm64_apple";\
			;;                             \
		*)                                     \
			echo "#define Deftgt T_amd64_apple";\
			;;                             \
		esac                                   \
		;;                                     \
	*)                                             \
		case `uname -m` in                     \
		*aarch64*|*arm64*)                     \
			echo "#define Deftgt T_arm64"; \
			;;                             \
		*riscv64*)                             \
			echo "#define Deftgt T_rv64";  \
			;;                             \
		*)                                     \
			echo "#define Deftgt T_amd64_sysv";\
			;;                             \
		esac                                   \
		;;                                     \
	esac > $@

install: qbe
	mkdir -p "$(DESTDIR)$(BINDIR)"
	install -m755 qbe "$(DESTDIR)$(BINDIR)/qbe"

uninstall:
	rm -f "$(DESTDIR)$(BINDIR)/qbe"

clean:
	rm -f *.o */*.o qbe ie64-argregs-test

clean-gen: clean
	rm -f config.h

check: qbe
	tools/test.sh all

check-x86_64: qbe
	TARGET=x86_64 tools/test.sh all

check-arm64: qbe
	TARGET=arm64 tools/test.sh all

check-rv64: qbe
	TARGET=rv64 tools/test.sh all

ie64-argregs-test: ie64/regs.o tools/ie64-argregs-test.c
	$(CC) $(CFLAGS) $(LDFLAGS) tools/ie64-argregs-test.c ie64/regs.o -o $@

check-ie64: qbe ie64-argregs-test
	./ie64-argregs-test
	sh tools/test-opt-levels.sh ./qbe
	sh tools/test-ie64.sh ./qbe
	sh tools/test-ie64-loop-ir.sh ./qbe
	sh tools/test-ie64-state-row.sh ./qbe
	sh tools/test-ie64-inline-calls.sh ./qbe
	sh tools/test-ie64-extend-load.sh ./qbe
	sh tools/test-ie64-signed-load.sh ./qbe
	sh tools/test-ie64-fpext.sh ./qbe
	sh tools/test-ie64-fpsr.sh ./qbe
	sh tools/test-ie64-switch.sh ./qbe
	sh tools/test-ie64-shape.sh ./qbe

check-ie64-libc:
	sh tools/test-ie64-libc.sh

check-amd64_win: qbe
	TARGET=amd64_win tools/test.sh all

src:
	@echo $(SRCALL)

80:
	@for F in $(SRCALL);                       \
	do                                         \
		awk "{                             \
			gsub(/\\t/, \"        \"); \
			if (length(\$$0) > $@)     \
				printf(\"$$F:%d: %s\\n\", NR, \$$0); \
		}" < $$F;                          \
	done

wc:
	@wc -l $(SRCALL)

.PHONY: clean clean-gen check check-arm64 check-rv64 check-ie64 check-ie64-libc check-amd64_win src 80 wc install uninstall
