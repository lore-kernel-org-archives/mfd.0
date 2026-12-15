Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343961;
	b=41fud5VZI8+SMgacY6oOpxy9OkXAlRT0cc+7qxHNDvcO/yWIkq051YV8pbAumr1ckhAJ
	 z3AXGCfyop91oW/jDl8/antqmT0px1F0D7B0tmjl8lrNjzwR3BMFr/5qtINP1jXqSwu/p
	 4qV/oTLjPkFKAVtlSuvC5hUI0tyFNKtaA+K2tJPMMdIWGQNOCnu/ge5l7hQ4izDHqPvmI
	 sz8mv0TuMmTe15nA3y9ioDkE8iutGm9d3wr4t0gZ/JYVpc6ykcqblpBHH55RYZsOk+ooE
	 WN4XywwoA/TOJL20C6LlEOHyyuoInFMiwfwktH3Fz5xvrar3P7X4R5m48xJOim8mXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
	b=ZbftHm+ngCr0NPy689iu5mgAKUmirXCeWU72t3qQ1hrCe7geq0QGslHl8FKvOsxSo+C3
	 /uw9bmnCEx9g/aQ5G95Lq5OPN0CR4iTh/RBBf0qF39qkZJ/OuBeebSOXfIb6U2oZhepBZ
	 1RUTSTsRkf7mVnlRDERKD4Zj1k/KqBmliCC7TJeDKZ2AiwXVsY6vIHW9yKaz0PnWQ2wqc
	 dtz+ST4VL5wvpLa1eCdX3D9CVQW9Clbjmf483cO87smaZod/UH5/Fkg2PZP+CyOhmCwv3
	 G0HKbGpAYeO+E98WN/Et74uW/uY5R5Y3zLmOZLF7sNPac/OE8zGnWhMoZAI8+vqSQdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9TyYHep;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747B1606A321
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747B1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9TyYHep
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso877751a91.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=T9TyYHepYmeFAzBteM/Lkh9KCSiAni0O0LDykVdL8Stv14CA04i2Q2cuUiIyK4BeRT
         7HrFTvyvUXk/nZtXM+XSA+EPRTn+BDWPI85ifCIvQyqUcaBxztBLCQbSQoEC/Ux+9TjD
         U3f0xdxab8jXjFm9avL2HY9GtbBq1vrVG8yIzBtNHFmkMNE5G9E3WPpL28/F8/X10Xdf
         OKz9DOO1PDjZ/IICiwsA+XR9CsWNmLPas+jNEy0fc11os/pEFJe/5/ZNaCyh8Q9Gk1n0
         WsstIw96cgalgxSisZORG0uutRroQML/VGSbAHB4rfmox1SNklUaVWZxScE6K3zEFXOB
         0mdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6mp6IlrJTAksVyi8sImsqyali7btWrGUgRgulx5E72M=;
        b=JRcmCzUczo0WrTlUcgBd13axBEjevfE54rQ2FzNFrntE54X+Ycx+k1iAySooO1BR/J
         v6xH1reEhJByODM6oWSz96qebNgCJqRZ294ckCffZkl7OIfFP9vuI8SIqfl2vtQP1Z3u
         X1r1APemCYdqdL7QvsXomv9D6SZu1wgzDxcYX2GYBlIw5p0KW7kbxdvgvyAfkKdouYes
         Pin/3HB0s3b3cttwbcJ1RRwhzzhtZLyEbTZxs1ICKEw6oJG5dQbF8a4fkxKU6xvz8Wpu
         bYIDXxm5P4bpbmyz35LUpGaqljr02RcHcJgy9HnFAT4zGvH8fjmIw9gDl9y0U2ZFEg81
         rGCQ==
X-Forwarded-Encrypted: i=1; AL+hErGcf0Ol3NGL4oBoa2y6DREOOPIBNFBzPcr7yKXLduKLWWY4A7owRHoqoqQ7To1Yw2xapxw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUPWa6tMolmHCmyecPQOvQiZO6iS7Jrlzh/zUMXdU/DfhXJy6Q
	hwC/A//xiM145+LYJ4IACCRUHBL3kz86lhkQ+0F0dcLl2/hghf571PBj
X-Gm-Gg: AZFdTZc/NfMcmE1JJ7tcjgwMh+3pMfNgFu+0REGDvVai3mOQYw/ZxIYMnTJRNVNyJ1D
	P3vAzGSUJmnSUNt8MKw/BoJ3bq69xD0FMAObXqUMKGYn3p2pwq4dXsdf08Z79mLlvPDiLP+ldzZ
	z5wpLqYmztZIbjrGMWCI0MYkvmS6+inaZER/WRhyNdpYiBmVFxj176X2VT3dKuS1F2pqHOFsJAY
	xxRzMOP6s5IweJOuFHNShhma/IzKoFzbjFrzNYIBvKANOb1tO1EcfAf3P046IdtqwIgPTcGzC+f
	fTQyUI8FxExhY6KXTo0P2S+peiqkvOxsABBuBgK+kgyffsSUSMzrH1GbebCU+uNQr/s4k1qvSDp
	7RY3P0Mp+JLdmNfE+nmX/6JkAjYui0DLYwksGXinaIaae2FSEo5e37me7/eHFo0YADXOKuygqLF
	fhyDPzSvbUeAp9wduyP8KHlX8ajfOqU0rKNveWp1tlzAfHb39EgqTbWh9LLjz+/TsTnS1AzZlC8
	sStNsxOZNt24Keo4ouWBitKDjvqsIX+dez0H+o2Clss4K+hgqVcJcAqTHI1vuSsn6AXFZA7ITG3
	LhAbGd3WHRHstq7rTFBu2X6Dyh4UsaK+IwZjUt9E8Yd9Oko7vZOiAVto7ERaT2xnLoHKiZvfUN1
	LYKc=
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1356631a91.8.1797343960698;
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:40 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Tue, 15 Dec 2026 22:12:04 +0800
Message-ID: <20261215141210.617139-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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

The SC8886 and SC8886S share the TI BQ25703A register map. Add their
device types and the register field definitions shared by the MFD core,
charger and regulator drivers: the 12-bit charge and OTG voltage DACs,
the OTG range-select bit, and the manufacturer/device ID values.

The two parts differ in their manufacturer ID and OTG voltage ranges:
the SC8886 reaches 20.80 V in its high range, the SC8886S 24.00 V.
Define the common DAC mapping once and the range limits per part.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..ff61897add38 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,42 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* SC8886/SC8886S OTG Voltage Control */
+#define SC8886_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886_OTG_VOLT_STEP_UV			8000
+#define SC8886_OTG_VOLT_MIN_UV			3000000
+#define SC8886_OTG_VOLT_OFFSET_UV		1280000
+
+/* SC8886/SC8886S OTG Voltage Low Range Select */
+#define SC8886_OTG_RANGE_LOW			BIT(2)
+
+/* SC8886/SC8886S Charger Voltage Control */
+#define SC8886_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886_VBATREG_STEP_UV			8000
+
+/* SC8886/SC8886S ID Information */
+/* The datasheet lists a default of 0x00, but hardware reports 0x01 */
+#define SC8886_MANUFACT_ID			0x01
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886_DEV_ID				0x66
+#define SC8886_MANUFACT_ID_MASK			GENMASK(7, 0)
+#define SC8886_DEV_ID_MASK			GENMASK(15, 8)
+
+/* SC8886 OTG Voltage Ranges */
+#define SC8886_OTG_VOLT_LOW_MAX_UV		19520000
+#define SC8886_OTG_VOLT_MAX_UV			20800000
+#define SC8886_OTG_VOLT_NUM_VOLT		2226
+
+/* SC8886S OTG Voltage Ranges */
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886,
+	SC8886S,
 };
 
 struct bq257xx_device {
