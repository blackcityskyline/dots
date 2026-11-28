-- ===========================================
-- env.lua - Environment variables
-- ===========================================

-- Session
hl.env("XDG_SESSION_CLASS", "user")

-- Cursor
hl.env("HYPRCURSOR_THEME", "tahoe-cursors")
hl.env("XCURSOR_SIZE", "14")
hl.env("HYPRCURSOR_SIZE", "14")

-- GPU (Intel iGPU)
hl.env("LIBVA_DRIVER_NAME", "i965")
-- Mesa Ivy Bridge reports conformanceVersion.major=0 -> wgpu hides adapter -> skwd-wall dies.
-- Local layer patches 0 -> 1 (only when 0), everything else untouched.
hl.env("VK_INSTANCE_LAYERS", "VK_LAYER_black_skwd_conformance")
hl.env("WGPU_BACKEND", "gl")
-- hl.env("VK_ICD_FILENAMES", "/usr/share/vulkan/icd.d/intel_icd.json")
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/card1")
-- hl.env("VK_ICD_FILENAMES", "/usr/share/vulkan/icd.d/intel_hasvk_icd.x86_64.json")
-- hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/50_mesa.json")
hl.env("LIBVA_DRIVERS_PATH", "/usr/lib/dri")
-- hl.env("VDPAU_DRIVER", "va_gl")
-- hl.env("WLR_NO_HARDWARE_CURSORS", "0")
-- hl.env("WLR_DRM_DEVICES", "/dev/dri/card2")

-- Qt / GTK
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_LOGGING_RULES", "qt.scenegraph.general=false")
hl.env("GDK_BACKEND", "wayland,x11")
-- GTK_THEME pins every GTK3 app to one variant and overrides both gsettings and
-- gtk-3.0/settings.ini: with "adw-gtk3" here, GTK3 always loaded the light
-- stylesheet, so the literals it hardcodes (message-dialog buttons) stayed
-- light-theme while dch painted the background dark. dch switches the variant
-- per mode; leave the choice to it.
-- hl.env("GTK_THEME", "adw-gtk3")
-- GTK4 binds ext_background_effect_manager_v1 but sets no blur region ->
-- Hyprland 0.56 treats the window as "client handles background" -> no compositor
-- blur (Nautilus, Papers, Foliate, Resources). Disabling the protocol restores it.
hl.env("GDK_WAYLAND_DISABLE", "ext_background_effect_manager_v1")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- Wayland native
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("MOZ_ENABLE_WAYLAND", "1")
-- hl.env("MOZ_DISABLE_RDD_SANDBOX", "1")
-- hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-- Sync
-- hl.env("__GL_SYNC_TO_VBLANK", "1")
-- hl.env("WLR_DRM_NO_ATOMIC", "1")

-- Proxy
-- hl.env("http_proxy", "http://127.0.0.1:3067")
-- hl.env("https_proxy", "https://127.0.0.1:3067")
-- hl.env("all_proxy", "socks5://127.0.0.1:3067")
