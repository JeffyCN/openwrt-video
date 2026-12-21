include $(TOPDIR)/rules.mk

PKG_NAME:=weston
PKG_RELEASE:=1

PKG_VERSION:=16.0.92
LIBWESTON_MAJOR:=17
PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://gitlab.freedesktop.org/wayland/$(PKG_NAME).git
PKG_SOURCE_VERSION:=edf4f0cda90d6b3bd88a17d8f523471aa15e81de
PKG_SOURCE_SUBDIR:=$(PKG_NAME)-$(PKG_VERSION)
PKG_SOURCE:=$(PKG_NAME)-$(PKG_VERSION).tar.xz
PKG_MIRROR_HASH:=skip
PKG_HASH:=skip

PKG_MAINTAINER:=Daniel Golle <daniel@makrotopia.org>
PKG_LICENSE:=MIT
PKG_LICENSE_FILES:=COPYING

PKG_INSTALL:=1
PKG_BUILD_DEPENDS:=wayland/host

include $(INCLUDE_DIR)/package.mk
include $(INCLUDE_DIR)/meson.mk

define Package/weston
  SECTION:=video-frameworks
  CATEGORY:=Video
  SUBMENU:=Frameworks and Toolkits
  TITLE:=weston
  URL:=https://wayland.freedesktop.org/
  DEPENDS:=+gstreamer1-plugins-base +libcairo +libdrm +libevdev \
	+libdisplay-info +libgst1allocators +libgst1app +libgst1video \
	+libgstreamer1 +libinput +libjpeg +libmali +libpango +libpng \
	+libseat +libwayland +libwebp +libxkbcommon +pixman +seatd \
	+wayland-protocols +xkeyboard-config
endef

define Package/weston/description
endef

MESON_ARGS += \
	-Dbackend-default=drm \
	-Dbackend-drm=true \
	-Dbackend-headless=true \
	-Dbackend-pipewire=false \
	-Dbackend-rdp=false \
	-Dbackend-vnc=false \
	-Dvnc-allow-no-pam=false \
	-Dbackend-wayland=false \
	-Ddeprecated-backend-x11=false \
	-Drenderer-gl=true \
	-Drenderer-vulkan=false \
	-Dxwayland=false \
	-Dcolor-management-lcms=false \
	-Dsystemd=false \
	-Dtest-junit-xml=false \
	-Ddemo-clients=true \
	-Dsimple-clients=damage,im,pointer,shm,touch,egl,dmabuf-egl \
	-Dshell-desktop=true \
	-Dshell-ivi=true \
	-Dshell-kiosk=true \
	-Dshell-lua=false \
	-Ddesktop-surface-control=true \
	-Dkeyboard-pinyin=false \
	-Dimage-jpeg=true \
	-Dimage-webp=true \
	-Dtools=calibrator,debug,info,terminal,touch-calibrator \
	-Dtests=false \
	-Ddoc=false

define Build/InstallDev
	$(INSTALL_DIR) $(1)/usr/include
	$(CP) $(PKG_INSTALL_DIR)/usr/include/* $(1)/usr/include/
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/lib*.so* $(1)/usr/lib/
	$(INSTALL_DIR) $(1)/usr/lib/pkgconfig
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/pkgconfig/*.pc $(1)/usr/lib/pkgconfig
endef

define Package/weston/install
	$(INSTALL_DIR) $(1)/usr/lib
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/*.so* $(1)/usr/lib
	$(INSTALL_DIR) $(1)/usr/lib/libweston-$(LIBWESTON_MAJOR)
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/lib/libweston-$(LIBWESTON_MAJOR)/*.so* \
		$(1)/usr/lib/libweston-$(LIBWESTON_MAJOR)
	$(INSTALL_DIR) $(1)/usr/lib/weston
	$(CP) $(PKG_INSTALL_DIR)/usr/lib/weston/*.so* $(1)/usr/lib/weston
	$(INSTALL_DIR) $(1)/usr/bin
	$(CP) $(PKG_INSTALL_DIR)/usr/bin/* $(1)/usr/bin
	$(INSTALL_BIN) ./files/weston-calibration-helper.sh $(1)/usr/bin/weston-calibration-helper.sh
	$(INSTALL_DIR) $(1)/usr/libexec
	$(CP) $(PKG_INSTALL_DIR)/usr/libexec/* $(1)/usr/libexec
	$(INSTALL_DIR) $(1)/usr/share/libweston-$(LIBWESTON_MAJOR)/protocols
	$(CP) \
		$(PKG_INSTALL_DIR)/usr/share/libweston-$(LIBWESTON_MAJOR)/protocols/* \
		$(1)/usr/share/libweston-$(LIBWESTON_MAJOR)/protocols
	$(INSTALL_DIR) $(1)/usr/share/weston
	$(CP) $(PKG_INSTALL_DIR)/usr/share/weston/* $(1)/usr/share/weston
	$(INSTALL_DIR) $(1)/etc/profile.d
	$(INSTALL_DATA) ./files/weston.sh $(1)/etc/profile.d/weston.sh
	$(INSTALL_DIR) $(1)/etc/xdg/weston/weston.ini.d
	$(INSTALL_DATA) ./files/04-desktop-launcher-group.ini \
		$(1)/etc/xdg/weston/weston.ini.d/04-desktop-launcher-group.ini
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_BIN) ./files/weston.init $(1)/etc/init.d/weston
endef

$(eval $(call BuildPackage,weston))
