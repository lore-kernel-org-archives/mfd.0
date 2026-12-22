Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949945;
	b=fElcHFF8Sz1fufghvsJnQYfcBTMxsKPm6cY8LF+pHbFPRDC23xMnprlqfrwdy5cwnz2e
	 W00fo1LsBFNjyj4vDIZ5rswKuWcAxx+hIuNYZSiYBrE+9WxiyGcuLuR58+y6TtlzlwbKL
	 aIZ36ABU87QK2ndFXzceTwmWcTISyobwbp3Gl6bc+9paD/VkoOzASlTKmvctxF59CJmcK
	 +o3xVg2mrK95xUKt9MhcXdw+lNnc/03mzYvwa5dj4W1WIViCWyNVybbwd2cVAL3AURTsN
	 C7632e3Npo8Cd9jwtTgm0VVa3CeTQrZkTq1ePfZJURb11B3S7MRAgYK1a7MKkbxI7jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
	b=PBzfMcUnnl0X/O333Rzgn8BV0friGNDfwFtLzgArcnn25QjqtSVVFvPqiynMV/kvTtTJ
	 ffToNTxLVmWCImvLE5rFngb6QEGSJrXag8vcyA+49Z5D6+Lx5Qxb89NJkP1QNjljM4vJA
	 LjHG7g3vqtZI/u+eT7+4j2DVEaRU8F78ksHIfoFrkxLQJir0RxV6jxk5ZwqzcYSolm38d
	 DDTZJPlCsfRTMAObogE+QldOGbxbKSwz9CoPCH6yMOSiQHoxAIxUasa19MOCSx7H6TZU/
	 ayhGpL0KjLJnckoFLMTt6Y7mRln4R0Rz4m3jhVPidQUON4ykU4RNvhw1Dehl29my8dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=DjHDeIfN;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E19B606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 14:32:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E19B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=DjHDeIfN
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c59f8a10782so1318266b.2
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 06:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797949943; x=1798554743; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=DjHDeIfNSm/WRuazswx0ZKNeOXccRMpvP3o+JIA41zkYrwmrKeITZ5NmyrvsbQMMXZ
         2mYorJFTdqzGA2R2a5c4qdS6VYSn/7lP2kncyylLoI4lptEzy043WmHgRT+3ZOmQGjl0
         jzXY3P2G0HEZ5L0n3O97Ld3eiSBPHuiSbXemK7AJd7yKPqPle02XriuCeuYZL3jPTu7B
         ED7J0W2Z1vIAQPIQrb9BhHMlMqNujmkQTo4g55Ikt+jz8WbdXqE06NG1PvUqjlfCaXve
         GLP6ZrKJAd2lrVnLlq+rKUng3+Rvv9s3tZURjKeVUBbIUPkvUNApt4+jG5Gw3ssKDXfh
         lwEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949943; x=1798554743;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKa/T69475EFCWYq5j+EFwS3NL/Gx+GMtXuhCO4KPAE=;
        b=ZM6EhuDxcJX+eHnGTJmcHyHtjRRZ3IyOvfgQGNJXEqEzODPxSJwC1w/1ial28TOIUw
         RCx7qnFE2Wr8SkCp2IGtZSgNo05ROmEQifnqu8mpFLuzA5Sz43llUgql1PH2Vl/kaQ4l
         FoWgrylAXjWRwe90E7Bn0tn0/8ns3LbtDffhuEyB71ZCnEK+Xtfki1r4Rypax6nGEfF0
         a93GaL0+bSZcXOW8ZsYn6DGLtax/IZCS3sxW3OWcL0QqSee0/QKUNVBfsK0lDGt3CDs6
         pHOcDgFQj0JM/fei7Sz6MgMJjHNhB2V58udgVAbURVWWp+gFvRXm7gSARKpfWtOFpIIO
         6M3Q==
X-Forwarded-Encrypted: i=1; AL+hErFHi2+DTxb6b453fBA9ETIxonH/oiB5ZIeIQIWkb67pFTONMyweTnFiRlh29lxMvGDqyWM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzZj5hcNiAt3/UW6O3+lWQ/ey5Q2bpTSw7VRCe1BPZa0AvBg/e
	Qk6DQM6hLDl0XhffK6v4NOnZcjAojr3OEELkBornJrvk2cJWVchO9qJgz8t2cvOY7Fo=
X-Gm-Gg: AZFdTZd1AMGEcQB13t/UYZ1c4Dv+g3a8Ni8SmT/h38XsGJNhDdmdBKzm4FFsbYS1F4Q
	FsgpdtHKMfoTbE2Ei64JXr9IfpHMEgWKp/iGkZHjQy3iREVh7zjx3/vqDJZaId+cxSEeFR0n1l+
	6BXQXbCMEIiwxrsDD//jMyK5w0eskss+AchMwTvqmeRahX8Zxrm/IBhO8YCehP+isyEgkNcMCh9
	oIG0VRTQ/qCr9EcOWMmqfAp2+EhP/4wKF2Qw1+IxWotsvGE/QAZ53QYx+r9ULZtsUaNaLy+vNw+
	Sezrkc24MR6tlFaDrfR0G6QRfhlvigwFi72s11oJLvUJt7kefwi2hzqbhS3LeUplJSQvZPE3sh7
	oGuu+Li+IMZvG6kVUu9EOAr6OPlfiPSAse8R94lc9mhIUIW70O6rrjHazlXUt5MPVKieQnPgv6m
	0j4S3PB5zMPRnzqPp2xAZG52ahkMI67zjb4RocythKl4qir+3OuAoLF4Hcv52/Z/jOVh6KAUN5p
	RiZvIjnAzngXuLjW/kfNo1YxIcmwHchns0GdHqRTUYcS6OoEuTNVWJMhi66nePYi6ZA58dwqiu/
	5PIaW/BCHc2PJ1QwvcnzXBo8WEGUsojdajKaRcDL+2AFKKZZ7iEYtuEXa5kiPOOTLFZfoa6CiuJ
	kAuVaZIrP3sIk5KW7Ekx4tccbFmDQ
X-Received: by 2002:a17:906:7305:b0:c56:76f2:efe5 with SMTP id a640c23a62f3a-c59ea7c064dmr169980866b.8.1797949942682;
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm245855266b.44.2026.12.22.06.32.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:32:22 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/8] Pixelworks PX8618 bridge support
Date: Tue, 22 Dec 2026 15:32:15 +0100
Message-Id: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OSw6DIBRFt2LeuDRAW6qOuo/GAeCz0kSwgMbGu
 PfiZ9TRzUnub4aA3mCAMpvB42iCcTYBP2WgW2lfSEydGDjlgnGWk37KRRKhaqRaNAW93iGZe4+
 NmbaiZ7VzGNQbdVzTh8PjZ0gLcbeBkgGJdl1nYplZnCI5VgSsFa0J0fnvdm1kW+L/xcgIJajFT
 RQoL4rpRyON71tn8ZyKoVqW5QfIV11H4wAAAA==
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797949941; l=3009;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=yzfPphWQzfA7XrudnysHHhOZFk69M5zrRrcUtfnMy80=;
 b=xHd7RFYGW+kXW9KAWlBgJT0/D+bh2sNnymHmM5OT0jdxScS/7UHJs2vKMF5RKe4HA+kgNnFR7
 1URlgOPqVzUDuFQME/EupxezxLbEdc4WKIMecM9eKkOssEN5s9k0sT2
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
 arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 +++++++++-
 arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts  | 104 +++++++++-
 arch/arm64/configs/defconfig                       |   2 +
 drivers/gpu/drm/bridge/Kconfig                     |   8 +
 drivers/gpu/drm/bridge/Makefile                    |   1 +
 drivers/gpu/drm/bridge/pixelworks-px8618.c         | 227 +++++++++++++++++++++
 10 files changed, 575 insertions(+), 6 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-px8618-6bde0c6f9047

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

