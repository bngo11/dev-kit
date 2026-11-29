# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo rust-toolchain

DESCRIPTION=""
HOMEPAGE="https://github.com//"
SRC_URI="https://api.github.com/repos/sharkdp/bat/tarball/v0.27.0 -> bat-musl_0.27.0_musl-linux-amd64.deb-0.27.0.tar.gz
https://crates.io/api/v1/crates/adler2/2.0.1/download -> adler2-2.0.1.crate
https://crates.io/api/v1/crates/aho-corasick/1.1.5/download -> aho-corasick-1.1.5.crate
https://crates.io/api/v1/crates/allocator-api2/0.2.21/download -> allocator-api2-0.2.21.crate
https://crates.io/api/v1/crates/ansi_colours/1.2.3/download -> ansi_colours-1.2.3.crate
https://crates.io/api/v1/crates/anstream/1.0.0/download -> anstream-1.0.0.crate
https://crates.io/api/v1/crates/anstyle/1.0.14/download -> anstyle-1.0.14.crate
https://crates.io/api/v1/crates/anstyle-parse/1.0.0/download -> anstyle-parse-1.0.0.crate
https://crates.io/api/v1/crates/anstyle-query/1.1.5/download -> anstyle-query-1.1.5.crate
https://crates.io/api/v1/crates/anstyle-wincon/3.0.11/download -> anstyle-wincon-3.0.11.crate
https://crates.io/api/v1/crates/anyhow/1.0.104/download -> anyhow-1.0.104.crate
https://crates.io/api/v1/crates/arc-swap/1.9.1/download -> arc-swap-1.9.1.crate
https://crates.io/api/v1/crates/assert_cmd/2.2.1/download -> assert_cmd-2.2.1.crate
https://crates.io/api/v1/crates/autocfg/1.5.1/download -> autocfg-1.5.1.crate
https://crates.io/api/v1/crates/base64/0.22.1/download -> base64-0.22.1.crate
https://crates.io/api/v1/crates/bincode/1.3.3/download -> bincode-1.3.3.crate
https://crates.io/api/v1/crates/bit-set/0.8.0/download -> bit-set-0.8.0.crate
https://crates.io/api/v1/crates/bit-vec/0.8.0/download -> bit-vec-0.8.0.crate
https://crates.io/api/v1/crates/bitflags/1.3.2/download -> bitflags-1.3.2.crate
https://crates.io/api/v1/crates/bitflags/2.13.2/download -> bitflags-2.13.2.crate
https://crates.io/api/v1/crates/block-buffer/0.12.1/download -> block-buffer-0.12.1.crate
https://crates.io/api/v1/crates/bstr/1.12.1/download -> bstr-1.12.1.crate
https://crates.io/api/v1/crates/bugreport/0.6.0/download -> bugreport-0.6.0.crate
https://crates.io/api/v1/crates/bytemuck/1.25.0/download -> bytemuck-1.25.0.crate
https://crates.io/api/v1/crates/byteorder/1.5.0/download -> byteorder-1.5.0.crate
https://crates.io/api/v1/crates/bytes/1.11.1/download -> bytes-1.11.1.crate
https://crates.io/api/v1/crates/bytesize/2.7.0/download -> bytesize-2.7.0.crate
https://crates.io/api/v1/crates/cc/1.2.62/download -> cc-1.2.62.crate
https://crates.io/api/v1/crates/cfg-if/1.0.5/download -> cfg-if-1.0.5.crate
https://crates.io/api/v1/crates/cfg_aliases/0.2.1/download -> cfg_aliases-0.2.1.crate
https://crates.io/api/v1/crates/clap/4.6.1/download -> clap-4.6.1.crate
https://crates.io/api/v1/crates/clap_builder/4.6.0/download -> clap_builder-4.6.0.crate
https://crates.io/api/v1/crates/clap_lex/1.1.0/download -> clap_lex-1.1.0.crate
https://crates.io/api/v1/crates/clircle/0.6.1/download -> clircle-0.6.1.crate
https://crates.io/api/v1/crates/clru/0.6.3/download -> clru-0.6.3.crate
https://crates.io/api/v1/crates/colorchoice/1.0.5/download -> colorchoice-1.0.5.crate
https://crates.io/api/v1/crates/console/0.16.4/download -> console-0.16.4.crate
https://crates.io/api/v1/crates/content_inspector/0.2.4/download -> content_inspector-0.2.4.crate
https://crates.io/api/v1/crates/convert_case/0.10.0/download -> convert_case-0.10.0.crate
https://crates.io/api/v1/crates/core-foundation-sys/0.8.7/download -> core-foundation-sys-0.8.7.crate
https://crates.io/api/v1/crates/cpufeatures/0.3.1/download -> cpufeatures-0.3.1.crate
https://crates.io/api/v1/crates/crc32fast/1.5.2/download -> crc32fast-1.5.2.crate
https://crates.io/api/v1/crates/crossbeam-channel/0.5.15/download -> crossbeam-channel-0.5.15.crate
https://crates.io/api/v1/crates/crossbeam-deque/0.8.6/download -> crossbeam-deque-0.8.6.crate
https://crates.io/api/v1/crates/crossbeam-epoch/0.9.20/download -> crossbeam-epoch-0.9.20.crate
https://crates.io/api/v1/crates/crossbeam-utils/0.8.23/download -> crossbeam-utils-0.8.23.crate
https://crates.io/api/v1/crates/crossterm/0.29.0/download -> crossterm-0.29.0.crate
https://crates.io/api/v1/crates/crossterm_winapi/0.9.1/download -> crossterm_winapi-0.9.1.crate
https://crates.io/api/v1/crates/crypto-common/0.2.2/download -> crypto-common-0.2.2.crate
https://crates.io/api/v1/crates/darling/0.23.0/download -> darling-0.23.0.crate
https://crates.io/api/v1/crates/darling_core/0.23.0/download -> darling_core-0.23.0.crate
https://crates.io/api/v1/crates/darling_macro/0.23.0/download -> darling_macro-0.23.0.crate
https://crates.io/api/v1/crates/dashmap/5.5.3/download -> dashmap-5.5.3.crate
https://crates.io/api/v1/crates/dashmap/6.2.1/download -> dashmap-6.2.1.crate
https://crates.io/api/v1/crates/defmt/0.3.101/download -> defmt-0.3.101.crate
https://crates.io/api/v1/crates/defmt/1.1.0/download -> defmt-1.1.0.crate
https://crates.io/api/v1/crates/defmt-macros/1.1.0/download -> defmt-macros-1.1.0.crate
https://crates.io/api/v1/crates/defmt-parser/1.0.0/download -> defmt-parser-1.0.0.crate
https://crates.io/api/v1/crates/deranged/0.5.8/download -> deranged-0.5.8.crate
https://crates.io/api/v1/crates/derive_more/2.1.1/download -> derive_more-2.1.1.crate
https://crates.io/api/v1/crates/derive_more-impl/2.1.1/download -> derive_more-impl-2.1.1.crate
https://crates.io/api/v1/crates/difflib/0.4.0/download -> difflib-0.4.0.crate
https://crates.io/api/v1/crates/digest/0.11.3/download -> digest-0.11.3.crate
https://crates.io/api/v1/crates/dissimilar/1.0.11/download -> dissimilar-1.0.11.crate
https://crates.io/api/v1/crates/document-features/0.2.12/download -> document-features-0.2.12.crate
https://crates.io/api/v1/crates/dunce/1.0.5/download -> dunce-1.0.5.crate
https://crates.io/api/v1/crates/either/1.15.0/download -> either-1.15.0.crate
https://crates.io/api/v1/crates/encode_unicode/1.0.0/download -> encode_unicode-1.0.0.crate
https://crates.io/api/v1/crates/encoding_rs/0.8.35/download -> encoding_rs-0.8.35.crate
https://crates.io/api/v1/crates/equivalent/1.0.3/download -> equivalent-1.0.3.crate
https://crates.io/api/v1/crates/errno/0.3.14/download -> errno-0.3.14.crate
https://crates.io/api/v1/crates/etcetera/0.11.0/download -> etcetera-0.11.0.crate
https://crates.io/api/v1/crates/execute/0.3.0/download -> execute-0.3.0.crate
https://crates.io/api/v1/crates/execute-command-macro/0.3.0/download -> execute-command-macro-0.3.0.crate
https://crates.io/api/v1/crates/execute-command-macro-impl/0.3.0/download -> execute-command-macro-impl-0.3.0.crate
https://crates.io/api/v1/crates/execute-command-tokens/0.3.0/download -> execute-command-tokens-0.3.0.crate
https://crates.io/api/v1/crates/expect-test/1.5.1/download -> expect-test-1.5.1.crate
https://crates.io/api/v1/crates/fancy-regex/0.16.2/download -> fancy-regex-0.16.2.crate
https://crates.io/api/v1/crates/faster-hex/0.10.1/download -> faster-hex-0.10.1.crate
https://crates.io/api/v1/crates/fastrand/2.5.0/download -> fastrand-2.5.0.crate
https://crates.io/api/v1/crates/filetime/0.2.29/download -> filetime-0.2.29.crate
https://crates.io/api/v1/crates/find-msvc-tools/0.1.9/download -> find-msvc-tools-0.1.9.crate
https://crates.io/api/v1/crates/flate2/1.1.9/download -> flate2-1.1.9.crate
https://crates.io/api/v1/crates/float-cmp/0.10.0/download -> float-cmp-0.10.0.crate
https://crates.io/api/v1/crates/fnv/1.0.7/download -> fnv-1.0.7.crate
https://crates.io/api/v1/crates/foldhash/0.2.0/download -> foldhash-0.2.0.crate
https://crates.io/api/v1/crates/getrandom/0.4.3/download -> getrandom-0.4.3.crate
https://crates.io/api/v1/crates/git-version/0.3.9/download -> git-version-0.3.9.crate
https://crates.io/api/v1/crates/git-version-macro/0.3.9/download -> git-version-macro-0.3.9.crate
https://crates.io/api/v1/crates/gix/0.90.0/download -> gix-0.90.0.crate
https://crates.io/api/v1/crates/gix-actor/0.44.1/download -> gix-actor-0.44.1.crate
https://crates.io/api/v1/crates/gix-attributes/0.37.1/download -> gix-attributes-0.37.1.crate
https://crates.io/api/v1/crates/gix-bitmap/0.6.1/download -> gix-bitmap-0.6.1.crate
https://crates.io/api/v1/crates/gix-chunk/0.10.1/download -> gix-chunk-0.10.1.crate
https://crates.io/api/v1/crates/gix-command/0.12.1/download -> gix-command-0.12.1.crate
https://crates.io/api/v1/crates/gix-commitgraph/0.42.0/download -> gix-commitgraph-0.42.0.crate
https://crates.io/api/v1/crates/gix-config/0.62.2/download -> gix-config-0.62.2.crate
https://crates.io/api/v1/crates/gix-config-value/0.21.1/download -> gix-config-value-0.21.1.crate
https://crates.io/api/v1/crates/gix-date/0.18.1/download -> gix-date-0.18.1.crate
https://crates.io/api/v1/crates/gix-diff/0.70.0/download -> gix-diff-0.70.0.crate
https://crates.io/api/v1/crates/gix-discover/0.57.1/download -> gix-discover-0.57.1.crate
https://crates.io/api/v1/crates/gix-error/0.5.2/download -> gix-error-0.5.2.crate
https://crates.io/api/v1/crates/gix-filter/0.36.1/download -> gix-filter-0.36.1.crate
https://crates.io/api/v1/crates/gix-fs/0.24.1/download -> gix-fs-0.24.1.crate
https://crates.io/api/v1/crates/gix-glob/0.29.1/download -> gix-glob-0.29.1.crate
https://crates.io/api/v1/crates/gix-hash/0.28.1/download -> gix-hash-0.28.1.crate
https://crates.io/api/v1/crates/gix-hashtable/0.18.1/download -> gix-hashtable-0.18.1.crate
https://crates.io/api/v1/crates/gix-ignore/0.24.1/download -> gix-ignore-0.24.1.crate
https://crates.io/api/v1/crates/gix-imara-diff/0.3.3/download -> gix-imara-diff-0.3.3.crate
https://crates.io/api/v1/crates/gix-index/0.58.0/download -> gix-index-0.58.0.crate
https://crates.io/api/v1/crates/gix-lock/26.0.1/download -> gix-lock-26.0.1.crate
https://crates.io/api/v1/crates/gix-macros/0.2.1/download -> gix-macros-0.2.1.crate
https://crates.io/api/v1/crates/gix-note/0.3.1/download -> gix-note-0.3.1.crate
https://crates.io/api/v1/crates/gix-object/0.66.1/download -> gix-object-0.66.1.crate
https://crates.io/api/v1/crates/gix-odb/0.87.0/download -> gix-odb-0.87.0.crate
https://crates.io/api/v1/crates/gix-pack/0.77.0/download -> gix-pack-0.77.0.crate
https://crates.io/api/v1/crates/gix-packetline/0.24.1/download -> gix-packetline-0.24.1.crate
https://crates.io/api/v1/crates/gix-parallel/0.50.1/download -> gix-parallel-0.50.1.crate
https://crates.io/api/v1/crates/gix-path/0.14.1/download -> gix-path-0.14.1.crate
https://crates.io/api/v1/crates/gix-pathspec/0.22.1/download -> gix-pathspec-0.22.1.crate
https://crates.io/api/v1/crates/gix-protocol/0.68.0/download -> gix-protocol-0.68.0.crate
https://crates.io/api/v1/crates/gix-quote/0.10.1/download -> gix-quote-0.10.1.crate
https://crates.io/api/v1/crates/gix-ref/0.69.1/download -> gix-ref-0.69.1.crate
https://crates.io/api/v1/crates/gix-refspec/0.47.1/download -> gix-refspec-0.47.1.crate
https://crates.io/api/v1/crates/gix-revision/0.52.0/download -> gix-revision-0.52.0.crate
https://crates.io/api/v1/crates/gix-revwalk/0.38.0/download -> gix-revwalk-0.38.0.crate
https://crates.io/api/v1/crates/gix-sec/0.16.1/download -> gix-sec-0.16.1.crate
https://crates.io/api/v1/crates/gix-shallow/0.15.1/download -> gix-shallow-0.15.1.crate
https://crates.io/api/v1/crates/gix-submodule/0.36.1/download -> gix-submodule-0.36.1.crate
https://crates.io/api/v1/crates/gix-tempfile/26.0.1/download -> gix-tempfile-26.0.1.crate
https://crates.io/api/v1/crates/gix-trace/0.3.1/download -> gix-trace-0.3.1.crate
https://crates.io/api/v1/crates/gix-transport/0.62.0/download -> gix-transport-0.62.0.crate
https://crates.io/api/v1/crates/gix-traverse/0.64.0/download -> gix-traverse-0.64.0.crate
https://crates.io/api/v1/crates/gix-url/0.40.1/download -> gix-url-0.40.1.crate
https://crates.io/api/v1/crates/gix-utils/0.5.2/download -> gix-utils-0.5.2.crate
https://crates.io/api/v1/crates/gix-validate/0.13.1/download -> gix-validate-0.13.1.crate
https://crates.io/api/v1/crates/gix-worktree/0.59.0/download -> gix-worktree-0.59.0.crate
https://crates.io/api/v1/crates/gix-worktree-stream/0.39.0/download -> gix-worktree-stream-0.39.0.crate
https://crates.io/api/v1/crates/gix-zlib/0.4.0/download -> gix-zlib-0.4.0.crate
https://crates.io/api/v1/crates/glob/0.3.3/download -> glob-0.3.3.crate
https://crates.io/api/v1/crates/globset/0.4.20/download -> globset-0.4.20.crate
https://crates.io/api/v1/crates/grep-cli/0.1.12/download -> grep-cli-0.1.12.crate
https://crates.io/api/v1/crates/hash32/0.3.1/download -> hash32-0.3.1.crate
https://crates.io/api/v1/crates/hashbrown/0.14.5/download -> hashbrown-0.14.5.crate
https://crates.io/api/v1/crates/hashbrown/0.16.1/download -> hashbrown-0.16.1.crate
https://crates.io/api/v1/crates/hashbrown/0.17.1/download -> hashbrown-0.17.1.crate
https://crates.io/api/v1/crates/heapless/0.8.0/download -> heapless-0.8.0.crate
https://crates.io/api/v1/crates/hybrid-array/0.4.15/download -> hybrid-array-0.4.15.crate
https://crates.io/api/v1/crates/ident_case/1.0.1/download -> ident_case-1.0.1.crate
https://crates.io/api/v1/crates/indexmap/2.14.2/download -> indexmap-2.14.2.crate
https://crates.io/api/v1/crates/is_terminal_polyfill/1.70.2/download -> is_terminal_polyfill-1.70.2.crate
https://crates.io/api/v1/crates/itertools/0.14.0/download -> itertools-0.14.0.crate
https://crates.io/api/v1/crates/itoa/1.0.18/download -> itoa-1.0.18.crate
https://crates.io/api/v1/crates/jiff/0.2.29/download -> jiff-0.2.29.crate
https://crates.io/api/v1/crates/jiff-static/0.2.29/download -> jiff-static-0.2.29.crate
https://crates.io/api/v1/crates/jiff-tzdb/0.1.6/download -> jiff-tzdb-0.1.6.crate
https://crates.io/api/v1/crates/jiff-tzdb-platform/0.1.3/download -> jiff-tzdb-platform-0.1.3.crate
https://crates.io/api/v1/crates/lazy_static/1.5.0/download -> lazy_static-1.5.0.crate
https://crates.io/api/v1/crates/libc/0.2.191/download -> libc-0.2.191.crate
https://crates.io/api/v1/crates/linked-hash-map/0.5.6/download -> linked-hash-map-0.5.6.crate
https://crates.io/api/v1/crates/linux-raw-sys/0.12.1/download -> linux-raw-sys-0.12.1.crate
https://crates.io/api/v1/crates/litrs/1.0.0/download -> litrs-1.0.0.crate
https://crates.io/api/v1/crates/lock_api/0.4.14/download -> lock_api-0.4.14.crate
https://crates.io/api/v1/crates/log/0.4.34/download -> log-0.4.34.crate
https://crates.io/api/v1/crates/memchr/2.8.3/download -> memchr-2.8.3.crate
https://crates.io/api/v1/crates/memmap2/0.9.11/download -> memmap2-0.9.11.crate
https://crates.io/api/v1/crates/miniz_oxide/0.8.9/download -> miniz_oxide-0.8.9.crate
https://crates.io/api/v1/crates/minus/5.7.2/download -> minus-5.7.2.crate
https://crates.io/api/v1/crates/mio/1.2.0/download -> mio-1.2.0.crate
https://crates.io/api/v1/crates/nix/0.31.3/download -> nix-0.31.3.crate
https://crates.io/api/v1/crates/nonempty/0.12.0/download -> nonempty-0.12.0.crate
https://crates.io/api/v1/crates/normalize-line-endings/0.3.0/download -> normalize-line-endings-0.3.0.crate
https://crates.io/api/v1/crates/ntapi/0.4.3/download -> ntapi-0.4.3.crate
https://crates.io/api/v1/crates/nu-ansi-term/0.50.3/download -> nu-ansi-term-0.50.3.crate
https://crates.io/api/v1/crates/num-conv/0.2.1/download -> num-conv-0.2.1.crate
https://crates.io/api/v1/crates/num-traits/0.2.19/download -> num-traits-0.2.19.crate
https://crates.io/api/v1/crates/once_cell/1.21.4/download -> once_cell-1.21.4.crate
https://crates.io/api/v1/crates/once_cell_polyfill/1.70.2/download -> once_cell_polyfill-1.70.2.crate
https://crates.io/api/v1/crates/onig/6.5.3/download -> onig-6.5.3.crate
https://crates.io/api/v1/crates/onig_sys/69.9.3/download -> onig_sys-69.9.3.crate
https://crates.io/api/v1/crates/parking_lot/0.12.5/download -> parking_lot-0.12.5.crate
https://crates.io/api/v1/crates/parking_lot_core/0.9.12/download -> parking_lot_core-0.9.12.crate
https://crates.io/api/v1/crates/path_abs/0.5.1/download -> path_abs-0.5.1.crate
https://crates.io/api/v1/crates/percent-encoding/2.3.2/download -> percent-encoding-2.3.2.crate
https://crates.io/api/v1/crates/pkg-config/0.3.33/download -> pkg-config-0.3.33.crate
https://crates.io/api/v1/crates/plist/1.10.0/download -> plist-1.10.0.crate
https://crates.io/api/v1/crates/portable-atomic/1.13.1/download -> portable-atomic-1.13.1.crate
https://crates.io/api/v1/crates/portable-atomic-util/0.2.7/download -> portable-atomic-util-0.2.7.crate
https://crates.io/api/v1/crates/powerfmt/0.2.0/download -> powerfmt-0.2.0.crate
https://crates.io/api/v1/crates/predicates/3.1.4/download -> predicates-3.1.4.crate
https://crates.io/api/v1/crates/predicates-core/1.0.10/download -> predicates-core-1.0.10.crate
https://crates.io/api/v1/crates/predicates-tree/1.0.13/download -> predicates-tree-1.0.13.crate
https://crates.io/api/v1/crates/prettyplease/0.2.37/download -> prettyplease-0.2.37.crate
https://crates.io/api/v1/crates/proc-macro-error-attr2/2.0.0/download -> proc-macro-error-attr2-2.0.0.crate
https://crates.io/api/v1/crates/proc-macro-error2/2.0.1/download -> proc-macro-error2-2.0.1.crate
https://crates.io/api/v1/crates/proc-macro2/1.0.107/download -> proc-macro2-1.0.107.crate
https://crates.io/api/v1/crates/prodash/31.0.1/download -> prodash-31.0.1.crate
https://crates.io/api/v1/crates/quick-xml/0.41.0/download -> quick-xml-0.41.0.crate
https://crates.io/api/v1/crates/quote/1.0.47/download -> quote-1.0.47.crate
https://crates.io/api/v1/crates/r-efi/6.0.0/download -> r-efi-6.0.0.crate
https://crates.io/api/v1/crates/rayon/1.12.0/download -> rayon-1.12.0.crate
https://crates.io/api/v1/crates/rayon-core/1.13.0/download -> rayon-core-1.13.0.crate
https://crates.io/api/v1/crates/redox_syscall/0.5.18/download -> redox_syscall-0.5.18.crate
https://crates.io/api/v1/crates/regex/1.13.1/download -> regex-1.13.1.crate
https://crates.io/api/v1/crates/regex-automata/0.4.18/download -> regex-automata-0.4.18.crate
https://crates.io/api/v1/crates/regex-syntax/0.8.11/download -> regex-syntax-0.8.11.crate
https://crates.io/api/v1/crates/rgb/0.8.53/download -> rgb-0.8.53.crate
https://crates.io/api/v1/crates/rustc_version/0.4.1/download -> rustc_version-0.4.1.crate
https://crates.io/api/v1/crates/rustix/1.1.4/download -> rustix-1.1.4.crate
https://crates.io/api/v1/crates/rustversion/1.0.23/download -> rustversion-1.0.23.crate
https://crates.io/api/v1/crates/ryu/1.0.23/download -> ryu-1.0.23.crate
https://crates.io/api/v1/crates/same-file/1.0.6/download -> same-file-1.0.6.crate
https://crates.io/api/v1/crates/scopeguard/1.2.0/download -> scopeguard-1.2.0.crate
https://crates.io/api/v1/crates/semver/1.0.28/download -> semver-1.0.28.crate
https://crates.io/api/v1/crates/serde/1.0.229/download -> serde-1.0.229.crate
https://crates.io/api/v1/crates/serde_core/1.0.229/download -> serde_core-1.0.229.crate
https://crates.io/api/v1/crates/serde_derive/1.0.229/download -> serde_derive-1.0.229.crate
https://crates.io/api/v1/crates/serde_json/1.0.154/download -> serde_json-1.0.154.crate
https://crates.io/api/v1/crates/serde_spanned/1.1.1/download -> serde_spanned-1.1.1.crate
https://crates.io/api/v1/crates/serde_with/3.21.0/download -> serde_with-3.21.0.crate
https://crates.io/api/v1/crates/serde_with_macros/3.21.0/download -> serde_with_macros-3.21.0.crate
https://crates.io/api/v1/crates/serde_yaml/0.9.34+deprecated/download -> serde_yaml-0.9.34+deprecated.crate
https://crates.io/api/v1/crates/serial_test/2.0.0/download -> serial_test-2.0.0.crate
https://crates.io/api/v1/crates/serial_test_derive/2.0.0/download -> serial_test_derive-2.0.0.crate
https://crates.io/api/v1/crates/sha1dc/0.1.5/download -> sha1dc-0.1.5.crate
https://crates.io/api/v1/crates/sha2/0.11.1/download -> sha2-0.11.1.crate
https://crates.io/api/v1/crates/shell-escape/0.1.5/download -> shell-escape-0.1.5.crate
https://crates.io/api/v1/crates/shell-words/1.1.1/download -> shell-words-1.1.1.crate
https://crates.io/api/v1/crates/shlex/1.3.0/download -> shlex-1.3.0.crate
https://crates.io/api/v1/crates/signal-hook/0.3.18/download -> signal-hook-0.3.18.crate
https://crates.io/api/v1/crates/signal-hook-mio/0.2.5/download -> signal-hook-mio-0.2.5.crate
https://crates.io/api/v1/crates/signal-hook-registry/1.4.8/download -> signal-hook-registry-1.4.8.crate
https://crates.io/api/v1/crates/simd-adler32/0.3.9/download -> simd-adler32-0.3.9.crate
https://crates.io/api/v1/crates/smallvec/1.15.2/download -> smallvec-1.15.2.crate
https://crates.io/api/v1/crates/stable_deref_trait/1.2.1/download -> stable_deref_trait-1.2.1.crate
https://crates.io/api/v1/crates/std_prelude/0.2.12/download -> std_prelude-0.2.12.crate
https://crates.io/api/v1/crates/strsim/0.11.1/download -> strsim-0.11.1.crate
https://crates.io/api/v1/crates/syn/2.0.119/download -> syn-2.0.119.crate
https://crates.io/api/v1/crates/syn/3.0.9/download -> syn-3.0.9.crate
https://crates.io/api/v1/crates/syntect/5.3.0/download -> syntect-5.3.0.crate
https://crates.io/api/v1/crates/sysinfo/0.33.1/download -> sysinfo-0.33.1.crate
https://crates.io/api/v1/crates/tempfile/3.27.0/download -> tempfile-3.27.0.crate
https://crates.io/api/v1/crates/termcolor/1.4.1/download -> termcolor-1.4.1.crate
https://crates.io/api/v1/crates/terminal-colorsaurus/1.0.3/download -> terminal-colorsaurus-1.0.3.crate
https://crates.io/api/v1/crates/terminal-trx/0.2.6/download -> terminal-trx-0.2.6.crate
https://crates.io/api/v1/crates/terminal_size/0.4.4/download -> terminal_size-0.4.4.crate
https://crates.io/api/v1/crates/termtree/0.5.1/download -> termtree-0.5.1.crate
https://crates.io/api/v1/crates/textwrap/0.16.2/download -> textwrap-0.16.2.crate
https://crates.io/api/v1/crates/thiserror/2.0.21/download -> thiserror-2.0.21.crate
https://crates.io/api/v1/crates/thiserror-impl/2.0.21/download -> thiserror-impl-2.0.21.crate
https://crates.io/api/v1/crates/time/0.3.47/download -> time-0.3.47.crate
https://crates.io/api/v1/crates/time-core/0.1.8/download -> time-core-0.1.8.crate
https://crates.io/api/v1/crates/time-macros/0.2.27/download -> time-macros-0.2.27.crate
https://crates.io/api/v1/crates/tinyvec/1.11.0/download -> tinyvec-1.11.0.crate
https://crates.io/api/v1/crates/tinyvec_macros/0.1.1/download -> tinyvec_macros-0.1.1.crate
https://crates.io/api/v1/crates/toml/1.1.2+spec-1.1.0/download -> toml-1.1.2+spec-1.1.0.crate
https://crates.io/api/v1/crates/toml_datetime/1.1.1+spec-1.1.0/download -> toml_datetime-1.1.1+spec-1.1.0.crate
https://crates.io/api/v1/crates/toml_parser/1.1.2+spec-1.1.0/download -> toml_parser-1.1.2+spec-1.1.0.crate
https://crates.io/api/v1/crates/toml_writer/1.1.1+spec-1.1.0/download -> toml_writer-1.1.1+spec-1.1.0.crate
https://crates.io/api/v1/crates/typenum/1.20.1/download -> typenum-1.20.1.crate
https://crates.io/api/v1/crates/unicode-bom/2.0.3/download -> unicode-bom-2.0.3.crate
https://crates.io/api/v1/crates/unicode-ident/1.0.27/download -> unicode-ident-1.0.27.crate
https://crates.io/api/v1/crates/unicode-normalization/0.1.25/download -> unicode-normalization-0.1.25.crate
https://crates.io/api/v1/crates/unicode-segmentation/1.13.3/download -> unicode-segmentation-1.13.3.crate
https://crates.io/api/v1/crates/unicode-width/0.2.2/download -> unicode-width-0.2.2.crate
https://crates.io/api/v1/crates/unsafe-libyaml/0.2.11/download -> unsafe-libyaml-0.2.11.crate
https://crates.io/api/v1/crates/utf8parse/0.2.2/download -> utf8parse-0.2.2.crate
https://crates.io/api/v1/crates/wait-timeout/0.2.1/download -> wait-timeout-0.2.1.crate
https://crates.io/api/v1/crates/walkdir/2.5.0/download -> walkdir-2.5.0.crate
https://crates.io/api/v1/crates/wasi/0.11.1+wasi-snapshot-preview1/download -> wasi-0.11.1+wasi-snapshot-preview1.crate
https://crates.io/api/v1/crates/wild/2.2.1/download -> wild-2.2.1.crate
https://crates.io/api/v1/crates/winapi/0.3.9/download -> winapi-0.3.9.crate
https://crates.io/api/v1/crates/winapi-i686-pc-windows-gnu/0.4.0/download -> winapi-i686-pc-windows-gnu-0.4.0.crate
https://crates.io/api/v1/crates/winapi-util/0.1.11/download -> winapi-util-0.1.11.crate
https://crates.io/api/v1/crates/winapi-x86_64-pc-windows-gnu/0.4.0/download -> winapi-x86_64-pc-windows-gnu-0.4.0.crate
https://crates.io/api/v1/crates/windows/0.56.0/download -> windows-0.56.0.crate
https://crates.io/api/v1/crates/windows/0.57.0/download -> windows-0.57.0.crate
https://crates.io/api/v1/crates/windows-core/0.56.0/download -> windows-core-0.56.0.crate
https://crates.io/api/v1/crates/windows-core/0.57.0/download -> windows-core-0.57.0.crate
https://crates.io/api/v1/crates/windows-implement/0.56.0/download -> windows-implement-0.56.0.crate
https://crates.io/api/v1/crates/windows-implement/0.57.0/download -> windows-implement-0.57.0.crate
https://crates.io/api/v1/crates/windows-interface/0.56.0/download -> windows-interface-0.56.0.crate
https://crates.io/api/v1/crates/windows-interface/0.57.0/download -> windows-interface-0.57.0.crate
https://crates.io/api/v1/crates/windows-link/0.2.1/download -> windows-link-0.2.1.crate
https://crates.io/api/v1/crates/windows-result/0.1.2/download -> windows-result-0.1.2.crate
https://crates.io/api/v1/crates/windows-sys/0.61.2/download -> windows-sys-0.61.2.crate
https://crates.io/api/v1/crates/windows-targets/0.52.6/download -> windows-targets-0.52.6.crate
https://crates.io/api/v1/crates/windows_aarch64_gnullvm/0.52.6/download -> windows_aarch64_gnullvm-0.52.6.crate
https://crates.io/api/v1/crates/windows_aarch64_msvc/0.52.6/download -> windows_aarch64_msvc-0.52.6.crate
https://crates.io/api/v1/crates/windows_i686_gnu/0.52.6/download -> windows_i686_gnu-0.52.6.crate
https://crates.io/api/v1/crates/windows_i686_gnullvm/0.52.6/download -> windows_i686_gnullvm-0.52.6.crate
https://crates.io/api/v1/crates/windows_i686_msvc/0.52.6/download -> windows_i686_msvc-0.52.6.crate
https://crates.io/api/v1/crates/windows_x86_64_gnu/0.52.6/download -> windows_x86_64_gnu-0.52.6.crate
https://crates.io/api/v1/crates/windows_x86_64_gnullvm/0.52.6/download -> windows_x86_64_gnullvm-0.52.6.crate
https://crates.io/api/v1/crates/windows_x86_64_msvc/0.52.6/download -> windows_x86_64_msvc-0.52.6.crate
https://crates.io/api/v1/crates/winnow/1.0.2/download -> winnow-1.0.2.crate
https://crates.io/api/v1/crates/xterm-color/1.0.2/download -> xterm-color-1.0.2.crate
https://crates.io/api/v1/crates/yaml-rust/0.4.5/download -> yaml-rust-0.4.5.crate
https://crates.io/api/v1/crates/zlib-rs/0.6.8/download -> zlib-rs-0.6.8.crate
https://crates.io/api/v1/crates/zmij/1.0.23/download -> zmij-1.0.23.crate"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND="
	>=dev-libs/libgit2-0.99:=
	dev-libs/oniguruma:=
	sys-libs/zlib:=
"

BDEPEND="
	virtual/pkgconfig
	virtual/rust
"

DOCS=( README.md doc/alternatives.md )

QA_FLAGS_IGNORED="/usr/bin/bat"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/sharkdp-bat-* ${S} || die
}

src_configure() {
	export RUSTONIG_SYSTEM_LIBONIG=1
	export LIBGIT2_SYS_USE_PKG_CONFIG=1
	export PKG_CONFIG_ALLOW_CROSS=1
}

src_install() {
	cargo_src_install
	einstalldocs

	# This derives the temporary build crate name where bat's
	# template generated bash completion file assets are located
	local crate_build_dir=( target/release/build/bat-*/out )

	doman "${crate_build_dir}/assets/manual/bat.1"

	newbashcomp "${crate_build_dir}/assets/completions/bat.bash" bat

	insinto /usr/share/fish/vendor_completions.d/
	doins "${crate_build_dir}/assets/completions/bat.fish"

	insinto /usr/share/zsh/site-functions/
	newins "${crate_build_dir}/assets/completions/bat.zsh" _bat

}