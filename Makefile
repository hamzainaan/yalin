CFLAGS=-O3 -march=native -flto -pthread -s -DBK='"$(CURDIR)/book.txt"'
bin/yalin: main.c
	@mkdir -p bin
	$(CC) $(CFLAGS) -fprofile-generate main.c -o $@
	{ echo "position fen r3k2r/p1ppqpb1/bn2pnp1/3PN3/1p2P3/2N2Q1p/PPPBBPPP/R3K2R w KQkq -"; echo "go depth 13"; sleep 2; echo quit; } | $@ >/dev/null
	$(CC) $(CFLAGS) -fprofile-use -fprofile-partial-training main.c -o $@
	@rm -f bin/*.gcda
	@echo "$@: $$(du -h --apparent-size $@ | cut -f1)B"
clean:
	rm -rf bin
fmt:
	clang-format -i --style="{ColumnLimit: 100000, AllowShortFunctionsOnASingleLine: All}" main.c
