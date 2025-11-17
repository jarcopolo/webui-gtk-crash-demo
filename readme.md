# Case 2
Only WebUI in the project, linking GTK-3 (or importing any module that will link it) produces similar error.  
Also, I have to set WebUI's `.is_static = true` build option, otherwise I get the same segfault even without linking GTK-3.
```
/usr/bin/zig build run
Segmentation fault at address 0x11df9a8
???:?:?: 0x11df9a8 in ??? (???)
Unwind error at address `:0x11df9a8` (error.AddressOutOfRange), trace may be incomplete

???:?:?: 0x7f07ce589aa6 in ??? (libgtk-3.so.0)
???:?:?: 0x7f07cecbbdaf in ??? (libglib-2.0.so.0)
???:?:?: 0x7f07ce585bf8 in ??? (libgtk-3.so.0)
???:?:?: 0x7f07ce589821 in ??? (libgtk-3.so.0)
???:?:?: 0x7f07ce58986c in ??? (libgtk-3.so.0)
/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c:12293:13: 0x1085d50 in _webui_load_gtk_and_webkit (/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c)
            gtk_init(NULL, NULL);
            ^
/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c:2918:13: 0x1057600 in webui_set_center (/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c)
        if (_webui_load_gtk_and_webkit()) {
            ^
/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c:1029:5: 0x10563aa in webui_new_window_id (/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c)
    webui_set_center(num);
    ^
/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c:980:12: 0x1055cc0 in webui_new_window (/home/wilson2/.cache/zig/p/webui-2.5.0-beta.4-pxqD5ahSNwAE_vnS170oThHZ3blPcHQ85Ut2XHf65f1u/src/webui.c)
    return webui_new_window_id(webui_get_new_window_id());
           ^
/home/wilson2/.cache/zig/p/zig_webui-2.5.0-beta.4-M4z7zbFYAQDke_SExQn8kx1PDa9jlOdLvnVANRh0MKoX/src/webui.zig:69:45: 0x11aad04 in newWindow (webui_gtk_crash_demo)
    const window_handle = c.webui_new_window();
                                            ^
/home/wilson2/Documents/Coding/Zig/webui-gtk-crash-demo/src/main.zig:8:31: 0x11aac64 in main (webui_gtk_crash_demo)
    var nwin = webui.newWindow();
                              ^
/usr/lib/zig/std/start.zig:660:37: 0x11ab177 in main (webui_gtk_crash_demo)
            const result = root.main() catch |err| {
                                    ^
???:?:?: 0x7f07ce20f5b4 in ??? (libc.so.6)
???:?:?: 0x7f07ce20f667 in ??? (libc.so.6)
???:?:?: 0x10505e4 in ??? (???)
run
└─ run webui_gtk_crash_demo failure
```