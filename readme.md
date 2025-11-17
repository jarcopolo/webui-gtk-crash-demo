# Case 3
Same as Case 1, except using `osdialog-zig` instead of `nfd-zig`
WebUI is not even called in code, just imported into build.zig:
```
/usr/bin/zig build run
Segmentation fault at address 0x7f5492449b28
???:?:?: 0x7f5492449b28 in ??? (???)
Unwind error at address `libwebui.so:0x7f5492449b28` (error.AddressOutOfRange), trace may be incomplete

???:?:?: 0x7f5491b89aa6 in ??? (libgtk-3.so.0)
???:?:?: 0x7f54918fddaf in ??? (libglib-2.0.so.0)
???:?:?: 0x7f5491b85bf8 in ??? (libgtk-3.so.0)
???:?:?: 0x7f5491b89821 in ??? (libgtk-3.so.0)
/home/wilson2/.cache/zig/p/N-V-__8AAMDCAADw4a37x2SNLUfW5qi3IrnJ4CMpwp8fM6-i/osdialog_gtk2.c:99:7: 0x10f71be in osdialog_file (/home/wilson2/.cache/zig/p/N-V-__8AAMDCAADw4a37x2SNLUfW5qi3IrnJ4CMpwp8fM6-i/osdialog_gtk3.c)
 if (!gtk_init_check(NULL, NULL))
      ^
/home/wilson2/.cache/zig/p/osdialog-0.1.0-AAAAAIUUAADnAYgpZBGt7g7mCiEZ3ypLe8afIpFDV52A/src/lib.zig:70:61: 0x10e631f in path (webui_gtk_crash_demo)
 return bindings.toZString(allocator, bindings.osdialog_file(@intFromEnum(action), options.path, options.filename, null));
                                                            ^
/home/wilson2/Documents/Coding/Zig/webui-gtk-crash-demo/src/main.zig:10:22: 0x10e61e6 in main (webui_gtk_crash_demo)
    if (osdialog.path(allocator, .open, .{})) |path|
                     ^
/usr/lib/zig/std/start.zig:660:37: 0x10e6e12 in main (webui_gtk_crash_demo)
            const result = root.main() catch |err| {
                                    ^
???:?:?: 0x7f54916b95b4 in ??? (libc.so.6)
???:?:?: 0x7f54916b9667 in ??? (libc.so.6)
???:?:?: 0x1038ef4 in ??? (???)
run
└─ run webui_gtk_crash_demo failure
```