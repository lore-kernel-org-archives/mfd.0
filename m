Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156286;
	b=qx2eyVxSB5VBzOzmpsa8N/+HXNjqutv/7JYovJ/Seluy7d+OJBkJxb60LrMpH8JxU8uh
	 TDYYGlde8kDl+jM+rnSa03F8WpqPgttMw02XUIuT/PZz1YYbOK7z32R+JpXKbt+GHDsZX
	 0/ib5fPc1jcnDAjTE7Vjo5h7pA1UCmlc1NVMW7n59Omsg6tlXBKhYJFIzRBbiUNS4rZT5
	 F3rT+rPasBG9epNsjhWmqWl1z/PTocL9xsM90BBtz77pEVd1haAuJ77cJnbc9PWMEZWe1
	 5nKIms8fF/vBAczl3egx3d8GRVt70rVlDJ/kuynE8VnprjDMjBE7nySZ1kb0Dg+Kdcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156286;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iOrsUCLrzK6n7CKxnfC/KURkPEKU5Jn9fLe/ESPNXgo=;
	b=ceUzgN9ckW/OQakJGbaHkfPwCx2g6B+gvMq3UmGPu2ZYmRgB4b/aKAUeZNHYWy6B5ujG
	 1vEOIvG9IaN7ma34MX7ljiphZnyeqHC+7RpVreoMAxNMmczHtFmFdh6QdwNLTpm97VmOU
	 x5xtQd51HTjgsvqmPfpWyGRl0rpDWoMGPmRDdmlqLa9ttnLq9xD+iKqYVaYb+5GLQcPw7
	 SNTq9h+ZH+0TNgEAtTstxpjB1m5q5m31PcI0JOGWvbuh2lA+07ZOGnekA93LfxcI0/Xhy
	 ImAETYtfpZANxNJoph+U7f99xtwG7O6FED2LxO1iQ+pNbhz+yrYJv0vUqrhYdste9HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C09C60A6F6C
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C09C60A6F6C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc28257948so20862285e9.3
        for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 02:04:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156282; x=1797761082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOrsUCLrzK6n7CKxnfC/KURkPEKU5Jn9fLe/ESPNXgo=;
        b=mA0sHLvi12QRYCT7rJxTDR4tBhT0lli4GNgYsYC3H6tc86mBmH13Qelj+ljPpbVxpR
         guBLKKV6NyWFYFoo9y3a2jo0f59D2R0eM02PsoyhDdAGkP6rlwwhEGVGNUAJFdbg5mRT
         lsClCAW6arTloo73pwuAiMgwuElq9YgAcwNPlnOkQ29OcIvGLfFBiNILKBdKjHy2E8AM
         jUlQiWRcIZCrSzU/TaQjPt+F8DAAjrX78mrqCeMa7HXZb4dj1sk2O8bCbLXhuLSdiAKk
         W/LzNTQ/ppqjaBFIBpo4v67s50HvXniaknKY1jezvZlPyn/Zka2lFbX5nGg059ZK3ecW
         QBPw==
X-Forwarded-Encrypted: i=1; AL+hErEzFjWn4/pc5H/4Or+w+TfVyt5C/ndJGZj7cs5ZdQ7HG4licz4cuQepEJ0aV/0y38jVtRU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+mHT97wJlZjEeH/BwNxFVLVBuM77OGo9bk09cYAKU2lw+RuV4E
	UPQWYH1ngcEFlyEIpeF+5o0/siYzHmY4g4mWYzsCuP4hUHAYE+jM3O42
X-Gm-Gg: AZFdTZcK+Bw86wlNyQuaKxbPTHITpc3HRZbAtOLMPs4WkiO5HPTXSZ9ZEXAqU6a5MFZ
	0BNUU0yp7xnu2xCYzSMWkX3SCvWecCy7pprN57xh9WNveP+90FyWJxrKECb8OHF9b5I/qoXvNmz
	+J/1HZG/PTYAYMrCoQjlPP7NW4rdBdsQ4/TDSnzTdt8dJQ4LeTcdAQy9QGSqamN5HQM4ERV7U0d
	iu8ixt097s3904ITQ66gJR5H5BXOcFMS32SKUlF7e20pYI0IBn/ApAx/lzDDBTzr01VpKLI/ixq
	Rai3R/7nCvVt5Cii2s6gUhGdHzYLnpfRQnhdW7CJjMEbX155yMHwZ2jG37kAPBx3loMny3MQFMg
	fKocvd1oJ8/NlHm2Sx168PfK0Ui2NLPvEIKBEgKZRtro7X83IDK1HNgOIDo+aQwWg4eEnCxTtLV
	lVtr7tIpCZLh5LJPpF68SmK/SC4f/K8qSP8VMzXVLNiFUb9XCbvo1zRgmmBvx5171Yd7USGUHDQ
	YPvhQ+lt7QXay4ugmCEnPkgFm8mpoMypkWsc6KyDDeDfE8sYblHceyEOS0M8sT+/H0rGPbEYv76
	X23Ud+wgaWEGyZ+B/lyF3pBeZ1W0GJaiTWH3olQBlIz68JDM5WluBPy8JHIDQkmXBzHoY/t7W2l
	ETOOBxKRoGTso74tE5GDXnfhc
X-Received: by 2002:a05:600c:a217:b0:4bc:3877:c85e with SMTP id 5b1f17b1804b1-4bc3877cacemr31716605e9.4.1797156281978;
        Sun, 13 Dec 2026 02:04:41 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:41 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 15/22] drm/meson: t7: add a cursor plane
Date: Sun, 13 Dec 2026 10:04:14 +0000
Message-ID: <20261213100421.907799-16-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Without a cursor plane, compositors draw the mouse pointer into the
primary plane, so every pointer move redraws and flips a full frame.

Use OSD2 as a 256x256 cursor plane, on blend input 1. Blend input 3
was tried first and made the whole screen black; the reason is not
known. The bootloader leaves OSD2 dimmed to black, and the OSD2
colour matrix must reorder RGB like the OSD1 one, otherwise the
cursor shows wrong colours.

A legacy cursor update does not wait for the previous flip, so a new
flip event can replace one that is still pending; complete the older
one then.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/gpu/drm/meson/meson_t7.h     | 18 +++++++-
 drivers/gpu/drm/meson/meson_t7_drv.c | 61 ++++++++++++++++++++++++----
 2 files changed, 71 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_t7.h b/drivers/gpu/drm/meson/meson_t7.h
index 9a6aec48a381..89b005bc1367 100644
--- a/drivers/gpu/drm/meson/meson_t7.h
+++ b/drivers/gpu/drm/meson/meson_t7.h
@@ -35,6 +35,17 @@ struct regmap;
 #define VIU_OSD1_FIFO_CTRL_STAT		0x1a2b
 #define VIU_OSD1_MALI_UNPACK_CTRL	0x1a2f
 #define VIU_OSD2_CTRL_STAT		0x1a30
+#define VIU_OSD2_BLK0_CFG_W0		0x1a3b
+#define VIU_OSD2_BLK0_CFG_W1		0x1a3c
+#define VIU_OSD2_BLK0_CFG_W2		0x1a3d
+#define VIU_OSD2_BLK0_CFG_W3		0x1a3e
+#define VIU_OSD2_FIFO_CTRL_STAT		0x1a4b
+#define VIU_OSD2_CTRL_STAT2		0x1a4d
+#define VIU_OSD2_BLK0_CFG_W4		0x1a64
+#define VIU_OSD2_BLK1_CFG_W4		0x1a65
+#define VIU_OSD2_BLK2_CFG_W4		0x1a66
+#define VIU_OSD2_MALI_UNPACK_CTRL	0x1abd
+#define VIU_OSD2_DIMM_CTRL		0x1acf
 #define VIU_OSD1_DIMM_CTRL		0x1adf
 #define VIU_OSD3_CTRL_STAT		0x3d80
 #define VIU_OSD4_CTRL_STAT		0x3dc0
@@ -43,6 +54,7 @@ struct regmap;
 #define MALI_AFBCD1_TOP_CTRL		0x1a55
 #define MALI_AFBCD2_TOP_CTRL		0x1a56
 #define VPP_OSD1_SCALE_CTRL		0x1a73
+#define VPP_OSD2_SCALE_CTRL		0x1a74
 #define VPP_VD1_DSC_CTRL		0x1a83
 #define VPP_VD2_DSC_CTRL		0x1a84
 #define VPP_VD3_DSC_CTRL		0x1a85
@@ -50,6 +62,8 @@ struct regmap;
 #define VIU_OSD_BLEND_CTRL		0x39b0
 #define VIU_OSD_BLEND_DIN0_SCOPE_H	0x39b1
 #define VIU_OSD_BLEND_DIN0_SCOPE_V	0x39b2
+#define VIU_OSD_BLEND_DIN1_SCOPE_H	0x39b3
+#define VIU_OSD_BLEND_DIN1_SCOPE_V	0x39b4
 #define VIU_OSD_BLEND_DUMMY_DATA0	0x39b9
 #define VIU_OSD_BLEND_DUMMY_ALPHA	0x39ba
 #define VIU_OSD_BLEND_BLEND0_SIZE	0x39bb
@@ -59,6 +73,7 @@ struct regmap;
 #define OSD1_HDR2_MATRIXO_EN_CTRL	0x38dc
 
 #define T7_VPP_OSD_SC_CTRL0		0x5a08
+#define T7_OSD2_SC_CTRL0		0x5a48
 
 /* VPP */
 #define VPP_PREBLEND_H_SIZE		0x1d20
@@ -75,6 +90,7 @@ struct regmap;
 #define OSD1_BLEND_SRC_CTRL		0x1dfd
 
 #define VPP_WRAP_OSD1_MATRIX		0x3d60
+#define VPP_WRAP_OSD2_MATRIX		0x3d70
 #define WRAP_MATRIX_COEF00_01		0x0
 #define WRAP_MATRIX_COEF02_10		0x1
 #define WRAP_MATRIX_COEF11_12		0x2
@@ -216,7 +232,7 @@ struct t7_osd_state {
 	u32 scope_v;
 };
 
-#define T7_NUM_OSD	1
+#define T7_NUM_OSD	2
 
 #define T7_NUM_VID_CLKS	5
 
diff --git a/drivers/gpu/drm/meson/meson_t7_drv.c b/drivers/gpu/drm/meson/meson_t7_drv.c
index c55f32c646d4..6d418046b0c1 100644
--- a/drivers/gpu/drm/meson/meson_t7_drv.c
+++ b/drivers/gpu/drm/meson/meson_t7_drv.c
@@ -58,6 +58,8 @@
 #define OSD_BLEND_HOLD_LINES(n)		((u32)(n) << 29)
 #define OSD_BLEND_SCOPE_NONE		0xffffffff
 
+#define T7_CURSOR_SIZE			256
+
 #define VENC_INTCTRL_ENCP_VSYNC_EN	BIT(9)
 
 #define OSD1_HDR2_TOP_EN		BIT(13)
@@ -107,7 +109,27 @@ static const struct t7_osd t7_osd1 = {
 	.id = 0,
 };
 
-static const struct t7_osd *const t7_osds[T7_NUM_OSD] = { &t7_osd1 };
+static const struct t7_osd t7_osd2 = {
+	.ctrl_stat = VIU_OSD2_CTRL_STAT,
+	.ctrl_stat2 = VIU_OSD2_CTRL_STAT2,
+	.blk0_cfg_w0 = VIU_OSD2_BLK0_CFG_W0,
+	.blk0_cfg_w1 = VIU_OSD2_BLK0_CFG_W1,
+	.blk0_cfg_w2 = VIU_OSD2_BLK0_CFG_W2,
+	.blk0_cfg_w3 = VIU_OSD2_BLK0_CFG_W3,
+	.blk0_cfg_w4 = VIU_OSD2_BLK0_CFG_W4,
+	.blk1_cfg_w4 = VIU_OSD2_BLK1_CFG_W4,
+	.blk2_cfg_w4 = VIU_OSD2_BLK2_CFG_W4,
+	.fifo_ctrl_stat = VIU_OSD2_FIFO_CTRL_STAT,
+	.mali_unpack_ctrl = VIU_OSD2_MALI_UNPACK_CTRL,
+	.dimm_ctrl = VIU_OSD2_DIMM_CTRL,
+	.wrap = VPP_WRAP_OSD2_MATRIX,
+	.scope_h = VIU_OSD_BLEND_DIN1_SCOPE_H,
+	.scope_v = VIU_OSD_BLEND_DIN1_SCOPE_V,
+	.din = 1,
+	.id = 1,
+};
+
+static const struct t7_osd *const t7_osds[T7_NUM_OSD] = { &t7_osd1, &t7_osd2 };
 
 static void t7_osd_disable(struct meson_t7_drm *t7, const struct t7_osd *osd)
 {
@@ -265,7 +287,9 @@ static void t7_vpp_init(struct meson_t7_drm *t7)
 	t7_vpu_bits(t7, MALI_AFBCD2_TOP_CTRL, 0, 20, 1);
 
 	t7_vpu_bits(t7, VPP_OSD1_SCALE_CTRL, 2, 0, 3);
+	t7_vpu_bits(t7, VPP_OSD2_SCALE_CTRL, 3, 0, 3);
 	t7_vpu_write(t7, T7_VPP_OSD_SC_CTRL0, 0);
+	t7_vpu_write(t7, T7_OSD2_SC_CTRL0, 0);
 
 	t7_osd1_hdr2_bypass(t7);
 	t7_osd_matrix_set(t7, false);
@@ -280,10 +304,11 @@ static void t7_vpp_init(struct meson_t7_drm *t7)
 	t7_vpu_write(t7, VIU_OSD_BLEND_CTRL,
 		     OSD_BLEND_HOLD_LINES(4) | OSD_BLEND2_PREMULT |
 		     OSD_BLEND_DIN_MUX(0, 1) |
-		     OSD_BLEND_DIN_MUX(1, OSD_BLEND_DIN_NONE) |
+		     OSD_BLEND_DIN_MUX(1, 2) |
 		     OSD_BLEND_DIN_MUX(2, OSD_BLEND_DIN_NONE) |
 		     OSD_BLEND_DIN_MUX(3, OSD_BLEND_DIN_NONE));
 	t7_osd_disable(t7, &t7_osd1);
+	t7_osd_disable(t7, &t7_osd2);
 	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_DATA0, 0);
 	t7_vpu_write(t7, VIU_OSD_BLEND_DUMMY_ALPHA, 0);
 
@@ -327,6 +352,7 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 				 struct drm_atomic_commit *state)
 {
 	struct drm_plane_state *ps = drm_atomic_get_new_plane_state(state, plane);
+	bool cursor = plane->type == DRM_PLANE_TYPE_CURSOR;
 	struct drm_crtc_state *cs = NULL;
 	int ret;
 
@@ -334,8 +360,7 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 		cs = drm_atomic_get_new_crtc_state(state, ps->crtc);
 
 	ret = drm_atomic_helper_check_plane_state(ps, cs, DRM_PLANE_NO_SCALING,
-						  DRM_PLANE_NO_SCALING, false,
-						  true);
+						  DRM_PLANE_NO_SCALING, cursor, true);
 	if (ret || !ps->visible)
 		return ret;
 
@@ -343,6 +368,10 @@ static int t7_plane_atomic_check(struct drm_plane *plane,
 	if (ps->fb->offsets[0] & 0xf || ps->fb->pitches[0] & 0xf)
 		return -EINVAL;
 
+	if (cursor && (drm_rect_width(&ps->src) >> 16 > T7_CURSOR_SIZE ||
+		       drm_rect_height(&ps->src) >> 16 > T7_CURSOR_SIZE))
+		return -EINVAL;
+
 	return 0;
 }
 
@@ -544,6 +573,7 @@ static void t7_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 
+	t7_osd_disable(t7, &t7_osd2);
 	t7_osd_disable(t7, &t7_osd1);
 	t7_vpu_write(t7, VPU_HDMI_SETTING, 0);
 	t7_vpu_write(t7, ENCP_VIDEO_EN, 0);
@@ -588,8 +618,16 @@ static void t7_crtc_atomic_flush(struct drm_crtc *crtc,
 		drm_crtc_vblank_put(crtc);
 	t7->vbl_held = true;
 
-	if (event)
+	/*
+	 * A legacy cursor update does not wait for the previous flip, so an
+	 * older event can still be pending here. Its frame is replaced by
+	 * this one, so complete it now.
+	 */
+	if (event) {
+		if (t7->event)
+			drm_crtc_send_vblank_event(crtc, t7->event);
 		t7->event = event;
+	}
 	spin_unlock_irq(&crtc->dev->event_lock);
 }
 
@@ -893,7 +931,7 @@ static struct drm_plane *t7_plane_create(struct meson_t7_drm *t7,
 static int t7_kms_init(struct meson_t7_drm *t7)
 {
 	struct drm_device *drm = &t7->drm;
-	struct drm_plane *primary;
+	struct drm_plane *primary, *cursor;
 	int ret;
 
 	ret = drmm_mode_config_init(drm);
@@ -904,6 +942,8 @@ static int t7_kms_init(struct meson_t7_drm *t7)
 	drm->mode_config.min_height = 64;
 	drm->mode_config.max_width = 4096;
 	drm->mode_config.max_height = 4096;
+	drm->mode_config.cursor_width = T7_CURSOR_SIZE;
+	drm->mode_config.cursor_height = T7_CURSOR_SIZE;
 	drm->mode_config.funcs = &t7_mode_config_funcs;
 	drm->mode_config.helper_private = &t7_mode_config_helpers;
 
@@ -913,7 +953,14 @@ static int t7_kms_init(struct meson_t7_drm *t7)
 	if (IS_ERR(primary))
 		return PTR_ERR(primary);
 
-	ret = drmm_crtc_init_with_planes(drm, &t7->crtc, primary, NULL,
+	cursor = t7_plane_create(t7, &t7_osd2, DRM_PLANE_TYPE_CURSOR,
+				 BIT(DRM_MODE_BLEND_PIXEL_NONE) |
+				 BIT(DRM_MODE_BLEND_PREMULTI) |
+				 BIT(DRM_MODE_BLEND_COVERAGE));
+	if (IS_ERR(cursor))
+		return PTR_ERR(cursor);
+
+	ret = drmm_crtc_init_with_planes(drm, &t7->crtc, primary, cursor,
 					 &t7_crtc_funcs, "venc0");
 	if (ret)
 		return ret;
-- 
2.56.1

