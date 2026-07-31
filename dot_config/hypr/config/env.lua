-- ===========================================
-- env.lua - Environment variables
-- ===========================================

-- Cursor
hl.env("HYPRCURSOR_THEME", "tahoe-cursors")
hl.env("XCURSOR_SIZE", "14")
hl.env("HYPRCURSOR_SIZE", "14")

-- GPU (Intel iGPU)
hl.env("LIBVA_DRIVER_NAME", "i965")
hl.env("WLR_RENDERER", "gles2")
-- hl.env("AQ_DRM_DEVICES", "/dev/dri/intel-igpu:/dev/dri/nvidia-dgpu")
-- hl.env("VK_ICD_FILENAMES", "/usr/share/vulkan/icd.d/intel_hasvk_icd.x86_64.json")
-- hl.env("__EGL_VENDOR_LIBRARY_FILENAMES", "/usr/share/glvnd/egl_vendor.d/50_mesa.json")
-- hl.env("LIBVA_DRIVERS_PATH", "/usr/lib/dri")
-- hl.env("VDPAU_DRIVER", "va_gl")
-- hl.env("WLR_NO_HARDWARE_CURSORS", "1")
-- hl.env("WLR_DRM_DEVICES", "/dev/dri/card2")

-- Qt / GTK
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("QT_LOGGING_RULES", "qt.scenegraph.general=false")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("GTK_THEME", "adw-gtk3")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

-- Wayland native
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
-- hl.env("SDL_VIDEODRIVER", "wayland")
-- hl.env("MOZ_ENABLE_WAYLAND", "1")
-- hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-- Sync
-- hl.env("__GL_SYNC_TO_VBLANK", "1")
-- hl.env("WLR_DRM_NO_ATOMIC", "1")

-- Proxy
-- hl.env("http_proxy", "http://127.0.0.1:3067")
-- hl.env("https_proxy", "https://127.0.0.1:3067")
-- hl.env("all_proxy", "socks5://127.0.0.1:3067")
