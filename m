Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611993;
	b=qhlEzAxcrar2T6S+yzzDXwlTW9Yqjjz/FcZ4C5wXxy0AZs9xx4I6wAB8FUH0cAksh803
	 QnV3Bv0j0lyfGmwxUZAhHyn7Xub1/8KEkqOXrsguT/GxhziCkt4jlBs9kcx+TabfM7joq
	 mEIhGaxbaLa28Sy8w/BpjP+H6E1k7/552J5HfOhWgC2Riqg8jm9r7Qr8yOnU/qNKyOD1c
	 +Z5/6guYPQUEa/pVrlA5rrhdvwE0GOQvuEecw2iIFrqH8KeL8vAqwwLfZcX6XbzhOjSk+
	 Q/7h2nY07ZqA7MmD35CWvqLbTRZh29XSJM08yL6KU8hhwKJiP5hBlZKCkvk55lgNkCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
	b=EL6p4QqVcK25gp5dWv5QdvSx8uXEe1MYgULVRwWdnK5tHumeAG5rPeReg9OHyNIwKeXE
	 g2eSLV/wNF7ECBbn7PLZfzuBSvTYl+YnGifOZFq2SQyH6ocESTOl2AgC4xcbB1wmzpfPt
	 hF/tz4f7JiwglT+mjgWHRY+wG+dY5N1o85wG4GQAaeFtXNeGmbzj6ESwKuXWShTirlUZZ
	 yLZtYjwJA7b82Gv8M3SCE8kZ06a18ItekpnpJ3KBlLXHaArDuaQlRE74HSidvzEtwsQbq
	 Rn4pUko2v1sI09sUs171jfzzkRPb9ZfAsR9U/dHvJVL78VD4haKNd2cY+mFPtYmUgZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zrhez0NO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19143606A332
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 16:39:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19143606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=zrhez0NO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5588e01920so155248366b.0
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 08:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611990; x=1798216790; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=zrhez0NO1LRoFl9K9bSmw+eBshQJFRiNl68hiZ018WFB8EFghSABt+dgF/RV7YCEY5
         2AytwfWEbI61+4kno+u8CNtVoiWe9NQAGIzrm2QMmN9XLWRKlaST6XQ5IEyqqbfSX/dT
         2XwwhuTmNzvaCuUliYpJaJBV91DyQWz5BUsHWtC+xh2FXeMoT73g+Uw5w5EY/FEQJRGK
         oZGcGMghNME/VvoO37RQZ1OIy0XtEQIPKO4AvhZ30eW7D0TBfgCsYqP516hM0VQvHN0i
         xhIeikp+LM1ANlbZjPur973iBHbSl60OXdjOXhSs7RpJCViidllGmNR3fhv3O02YGatt
         KwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611990; x=1798216790;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=btClWrWOqlp/yfFqSs1bTXLo/Ua9wTxw4qKoqs+/Occ=;
        b=g/If7dc2OiTrfSJFunio1qyKaGHvwBnTl/XsYQVMrFn1O7m+82vG1RLp+hvrRAz3ZJ
         CTOQEgsfOKvb5F0Ur5sFpiwFMY0lR4ffI6z7Fr8VZZbgk8THOBoLLdKPqgPdbsmMxTCl
         HzZz+y48rskiUtoxkVbrhrz+0l8g+VwbZGs1VRl8kK8a6p9wF5q01X00lPaQk+echtyh
         ykpPQ8w/iZoN1GB4FF17qGLtDZJmMwn98As8Y5II5Jh7jAJA5yufv/AgfHLFCLkfP4Ff
         O4Na02nAiu0yAlH8Wqg6jX/NDTRdZl37cQjUUxpe0WVwVYiZ4yQceYymEGi7pV6X/wP6
         YBrQ==
X-Forwarded-Encrypted: i=1; AL+hErES5o6tK9Ax6z380VstcJyqcKHLYH003jGm5kK+S7coupS+Th63IKWewpjC3gESVEdSWQs=@lists.linux.dev
X-Gm-Message-State: AB4q+uE+WP+GgrwS2JDDR/xCkWFC9EeWjpGCU67fGSPxRDEKJMQ3O0sT
	0vOT9drxqDh7SIGxrButtvSbnjS34mlXOLhwZ44xzk04JYcGZ2WkO/hUB60NjZskl1o=
X-Gm-Gg: AZFdTZece3IHDfI23DPzMKIpauxgS/7Zuf9axwZHXVNEQxOAmP/pwy/9h/SpUtFAYRJ
	BGD4o4z2h/jt6HJkFstUX1rt8SbcKFsrM25cKCQePmHhnz14dePSAWaLxy9Q01zdbrkilR11jct
	rXjtioC6gTTG/oMHLsI9M3DunOuWFdcf2xPxw2pKr0kMEN8RsuYuGmwG9q1UJOoRPw89lVJtyjs
	Keop7ZPD0Hoh+XQlBAYILNuocu6q9+g8gxDZi0fLdi5qc6aPGaDSYZB3pAYf6/D5zFCWJHUhEef
	X1tJp79Zb9uaq69H3uZI4RrD5uupmbLEK6qfAHI6wisFgQY0fSYCvVZ+s/FX0GsXy83nURAmIes
	es48ZyaWAXSlV6MHOsEV6r0srNBn0ukd2qd/TuuHjFstBmv7Vzc0je6YbAkKbnpJN5z8V+QSaJO
	gh7av6oGmH068bQjXnJ2/B8u6stsyf744xbJV75MJ6WBazFOsly9SNcSRFt5MIPCYDtmDD/x9GO
	EAxOGxn7tfmi69j6PWJLS2W18xP0O/BwiW3pjiV+yNskK9V2yCjzAi/lHgQ7j5XoKBS8fScZEvG
	JyR725a3JQDHRMIiTla+PSoHLNF8+yH/AQsudxgoomdZtML2QQFcIkmfiCi1yH96KAueALJ6gvB
	szcE1VT8tUf4CuIQ9BjRCp8fRcwu+msVw5unPsPsnChVhnKpbNA==
X-Received: by 2002:a17:907:d2a:b0:c51:34ae:dd7 with SMTP id a640c23a62f3a-c599146fe93mr40043066b.17.1797611990483;
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Pixelworks PX8618 bridge support
Date: Fri, 18 Dec 2026 17:39:38 +0100
Message-Id: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2N2wqDMBBEfyXscwNJKKn1V4oPJq7tFow2GyUg/
 nvj5Wk4cGZmBcZIyFCLFSIuxDSGAvomwH/a8EZJXWEwylhtdCWnXNkS1nWovO2f6v6AIk8Re8r
 H0Ks5mWf3RZ/29mVE/M3lIZ0auJZR+nEYKNUiYE7yerHQbNsf/kFmVpsAAAA=
X-Change-ID: 20261218-px8618-6bde0c6f9047
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=2289;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vqnFWe8rEtYn56oRK2W82PIneWf8jDAbdA7djRA7uEs=;
 b=Cy1u6s3psKEV6R5KssR70PvooPNpuEDNw/Sbgso+7s9J4lOF+zcEUonFO/M86J6tUJvBg/3JY
 Vb0RnLZS+jECLjeltR9tmjCYvriNQBXGdn1ZuKwKcccGwZhptA67WDU
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

The Pixelworks PX8618 IC sits between the SoC and the display panel. It
can support lots of functionality for various kinds of 'display
enhancements' and can be controlled via a one-wire protocol (via the
'wakeup' GPIO) and via I2C for different functionality.

The basic version of the driver makes sure the resources are managed and
the chip gets enabled and disabled properly when the display panel is
turned on and off, to make sure the IC doesn't use power unnecessarily
while the panel is off. The chip gets kept in Analog Bypass (ABYP) mode
without further configuration.

Worth mentioning, the bindings rightfully define it as a i2c device, but
the current driver doesn't use any of the i2c functionality and is
of type i2c_driver. Comments around this are welcome what I should do!

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  10 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 101 ++++++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 102 ++++++++++++-
 arch/arm64/configs/defconfig                       |   1 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 163 +++++++++++++++++++++
 10 files changed, 504 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

