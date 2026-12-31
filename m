Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704849;
	b=pwMvNxnIAFdP/eHwg5XE1cNMnTVQ5Un8DDPRKsQiELvzuInl1CeBGAILeEDjWqkG9+ly
	 EVriSMTyY34/6F9jmmpP608KbbpZ5ayccprvW0kTycwEaBLkbfjuQKMlK62j4YGuaDUAw
	 2BiyM60rJo1hSj2WuDhN3yKSxY8ZiU19uqEmbSXgkKXTt9mOdZLvy9HIaSURtcShxqcGQ
	 eNZY2TO5shD4Gavk1Nb1CxUFrZG8yljMSzfttAGc6X4epjjeAk6QLvNwC3kqpAym+CiLr
	 DQSxLtv9UErwmcVEzAB9DRJgZua+NrTmrF9D+7rx56YcKY+b3I9v8SlYT4wVpmypHsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
	b=iqiax7EULbvoqDjXbuffPTn0yPEnEQNyFo8nUuT24YY+RmODkOVP7yzJdq4hm1tXZiCZ
	 b+h3DTQlmeX0Ox42445PhJ6ykVpNQ+KB+dkMSNOdaPh0wsfsLF0ejdSRb/3ng5z0O8JcD
	 MJ1CtIXaNHK54rL245JDWm+g9412vwQzTrSc2XsLWlNuod5/MBtoTipzWIPacXqHF3ZGj
	 C8d1DRAknZIFaBQZCU8A7BHeQxXN0aOZ6I6dZH78B+EYj9Zxbd2oGnoRem3xqWSp+O3ss
	 J6t8MPl3Nrp5rBjvSqFnhCNaiOjmf1Ddr60ONpFGbKmJpeno2s5bYTr2pl3XARVCJ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nPVKh7an;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7131606A685
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7131606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=nPVKh7an
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so10435845a12.3
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704846; x=1799309646; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=nPVKh7an/YMr+Y/y+k/wOlbGLv13llwO8fXZ/Mglgm0E9bvFFtyMw3MQ6sncbaF+mx
         XxxOpxiAbJor/TAzoKKqh7vJJa8y2TnJzKUH0g6jmLw1L2g9ljEj4q01GxMd4s8rGIbI
         XK0UZTRzHO21plSLgFaWYF+gEYA2PuDmA6q9VWCdw/VsZw4A4azAqVnjl3S/ga/qK+C4
         JZovNXeAdHirLCAdIJ1sDrDN0+0Hu8RwsHZy12NtaFppeHgfsEdt0scCMsWmMCM9eFZr
         906xDjUuV93Tm4xgcDhIJq/nuoEefAFU8jfRh8HdqFkokZHxK1PjXLUYuNNHxiZkaG3L
         dM8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704846; x=1799309646;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YIYv5uL8yKE/d+Sj5bNpIT8XnPjQPOPdZkOyNq8NPgg=;
        b=eagEL4zebITz5+4unZ4QOkwQzoqtTRcvHpavgRoIQuFUNhyxVZVTOfLiPopx/9Dhth
         DEgQL5L9BBIBUPFkjptRQl2aDqVcWvcHIc5F2iY1Kw8AJSMpsUmEwJx9WGCK6FtxSfaw
         /QGf+Yvf6QUuxOZ9+rELt4VfWuFLQI1zyz31y2cvqgQz7r6I/gGD7IvC71Iwgwwnwnr0
         xQ+kOwzTYGGw4OKiwHsr3BEGjf3lDUxX6LXbw3IZZkYhvKZx0/+whBljIlUZfVqaDvcT
         rjZYIJtAZL+0OMuGFolaBL4YoFaUz9C5ekoGN5Mx6xhcHMGpjm2B6e6BywknzA9PlcUD
         2rXw==
X-Forwarded-Encrypted: i=1; AL+hErHf8u6usKNYwulLx0VD55HTvkOM+Br4BJxIAcfq87qWhS4R+A5jhYcjCIX4QMheBFAWd+M=@lists.linux.dev
X-Gm-Message-State: AB4q+uEHlcQ2AJ8Zh+UhudJwe6XGG/ckonbDXmrZtgkBensIIrPsSnGI
	9qCa7Iz6Q2c8FwLCSHoYD3M4ZCrdfZjBBGQSONodvQ/wB3HcGfiKEti5eZ+qN6qZnWU=
X-Gm-Gg: AZFdTZeLtxEIoUES1vAuewzP2+agIVYyul2eYleZsAADfnsDmAxcoBugTT7RVbdHJdd
	Nl8PMWf8WQ8sKkvUU+2YKz91xG+8RE9NL5TKv4BqsI9oOkT3Tvr+DyvdktaqkDN0RMb30yjrUJe
	+vH/2d2FVKmSAoBFa+8GZVzrCb7nDAER1bcH8SNiE5CdowrYX5FGSaJ/KrVgnnHeL7xrrVfoXar
	C6WFYNVbBBhYVjsGUJO1+gCK2KAQNIFrVJaLHe/5E689QvzILi8hv1c7N+lPg/+bGZ8vH/SOT3i
	DgNyKYfENg1y0ay4MBLPM4UiMHr8P2AVYa+sc0Zi3KbJoAhawj1FkCfxFkK0zqq0pvFx7USJ/NP
	QP9N/NS4zL6zE9sl1uxf/qV1H9tAUYBIiaVaaNUe4Rh738LVB0d9UzuwxhpMaiYSV3jy27HR4i1
	GlJ9C6LJYUq6ImJJm54P0tnzGBUD3fOs7MQ/HAUPQj0taxrljlelatDHe7UIJcpiebgJGvQ1VnP
	8Q6DziYqdtufMCE4M41oJTdm6Xc+jESeBpk1IIwOdFPBhIejiSOE8mZL8ByLNg+9TZlh+l3+NTr
	XS7QX2InUce9kFXRMGCAPEPGCAfKiP4lRTlD6Eqfh+p43uvyajBkhvz3FcoZYizi2EHZ1HnUM+B
	rshWE9MhxQJ58rmFMcMZz3Qc1eF1x8WqDE3LWLtZp5jaXaQtNjKb1fGLGaG1C+/mCiihWLmmW0W
	rALCxsDXzR5Wztjnyl
X-Received: by 2002:a05:6402:2343:b0:6d0:e305:8582 with SMTP id 4fb4d7f45d1cf-6d2ffabc00fmr13821922a12.12.1798704846122;
        Thu, 31 Dec 2026 00:14:06 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:05 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v3 0/8] Pixelworks PX8618 bridge support
Date: Thu, 31 Dec 2026 09:13:58 +0100
Message-Id: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OyQ6CMBRFf4V0bU0HKcPK/zAuaHlITaTYlgZD+
 HfLEGNYvdzknnPfhBxYDQ6VyYQsBO206WLgpwSptuoegHUdM2KECcpojvsxF/EIWQNRoinIJUO
 x3Fto9LiKbvctu0E+QfmF3hsW3kNc8FsNycoBVub10r5MOhg93lcEWhStdt7Yz/paoCtx/CJQT
 DAokYoCKi6pujaVtn1rOjhH8aoJ7A9l7IeyiKYyJymrScZ5cUTnef4C6qE5hR4BAAA=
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
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=3236;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=TVZYQlRvWqbWgFPXnilZXMQ5RCCcdPM2i9dm1CcB+JU=;
 b=0AV8OOl7Wzu8RXAJw5OUxuEnZNQf5nAKVWapFNnblvYTNkRzm2LbBU0ksWibYrmP7yb/eX9lY
 QhRNecGzh6qCwTbQiFa/TPWuuQtglcgenxcpq8AdZzhGFIZw3rk1m3v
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
Changes in v3:
- Use drm_bridge_add() instead of devm_drm_bridge_add() to avoid double
  drm_bridge_remove() (Sashiko)
- Pick up tags
- Link to v2: https://patch.msgid.link/20261222-px8618-v2-0-5b8052d07339@fairphone.com

Changes in v2:
- Move clkdiv clock-names to dts (caused dtb validation fail for boards
  where clkdiv stayed disabled) (sashiko)
- Remove | from description field in dt-bindings (Krzysztof)
- Track enabled state in driver, handle failures in pre_enable (sashiko)
- Handle readx_poll_timeout errors better (sashiko)
- Add bridge-supply handles to simple-framebuffer so framebuffer stays
  alive (sashiko)
- Plenty drm_bridge_enter/drm_bridge_exit/devm_*_action resource
  handling, following Luca Ceresoli's ti-sn65dsi83 changes (sashiko)
- Also enable SPMI_PMIC_CLKDIV in defconfig (sashiko)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com

---
Luca Weiss (8):
      dt-bindings: mfd: qcom,spmi-pmic: Add clock-controller to SPMI device types
      arm64: dts: qcom: pmk8350: Add clkdiv node
      dt-bindings: vendor-prefixes: Add Pixelworks
      dt-bindings: display: bridge: Document Pixelworks PX8618
      drm/bridge: Add Pixelworks PX8618 bridge driver
      arm64: dts: qcom: sm7225-fairphone-fp4: Add Pixelworks PX8618 bridge
      arm64: dts: qcom: qcm6490-fairphone-fp5: Add Pixelworks PX8618 bridge
      arm64: defconfig: Enable Pixelworks PX8618 DRM bridge and SPMI CLKDIV

 .../bindings/display/bridge/pixelworks,px8618.yaml | 118 +++++++++++
 .../devicetree/bindings/mfd/qcom,spmi-pmic.yaml    |   4 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 arch/arm64/boot/dts/qcom/pmk8350.dtsi              |  12 ++
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 229 +++++++++++++++++++++
 10 files changed, 577 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

