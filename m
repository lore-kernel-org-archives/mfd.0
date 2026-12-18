Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607255;
	b=PD2fiaElsBYoOkljKEMWOAxDVN5qHkFZZVHH2RoTl9G4hwrukSliKlIhyX1g514XJ2xE
	 kEoPiuaoqzWVrEWkWcHWZ5LdOwlEzPY7C6KsZp5iWKu9/HgyaKOHY/jL4bDP2lp9jt+nZ
	 hTZuAtAKU9nuwFHAirim7O2ttcC9wMgIzvZ1M0ASYEuDh2qVHv/2axeClsvoowAC/O72e
	 8gVEkZelEawUmgMXH+/iIagAYWslLgwS/cknsGPvz9Glm6pcCo2V70FB8rP+0ZDU5MU6T
	 Z+bW/+eYX/UFxuZP7LuReXJa/oRX9OyhNS/ooVWYfsvSLsGu3LAmfEmFulpm9FCRY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
	b=NbG23seKiyASGXNsFEDukHs6bBL1xBrFVxYKdrxr1wAOT9dj0NyoNS462kXsLIVZAXSd
	 QsFLv4ekSk6OQmX94gQ7EBYghHcIxnROiPR4/uAVELFeJ4eILhrQJR0/PlTiC7mBu6dM+
	 +rO/EXCUTd7kELWlqWoq0jLQirPksU4ToDCKT0i7zjoRmc0fF34w0E/t26RqSzR4njUmg
	 RAkpq/sxpE5YUPJ7P3v7bkOlhmtT/3m9E2mwLXjgpaTNt4ak92F2Pdv8FqzeEvPZAj+A8
	 i+vV60bDk0KwEtnwJjXuQOg0xsNMJwl8nq/8AYq9f8VaOtnGpLoKRQBTxInhGvSplvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmik6UQH;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2002E606A696
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2002E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmik6UQH
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so1014153a12.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607254; x=1798212054; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=cmik6UQHfP9oRBc0c1B0e7OPqwUx8CYAclZyjqR2+AwhP5/wOl3aX+EnJEzhV16wr4
         eT5sAkygyssg2UW+FI24AcTuetGvyyr4ZYWDgFoUCX+4VR+lfmGAxbcWLtTrbxzNZPsS
         VEelh7ikIq5sFm/+BudCqX65r6Wa39rZQPZYJnGA70GD1tGWwd0dwiqHEdxZngnA+pRG
         PnRCjfKhNXD6njA36yC91pXHBtBxF5xUBarWi9sqTBR1fr6Skrv6APNEmj2m3ayDjVZ7
         u9ggO63VjSgby8v6rOGU/XdUCoSGiM+n9n/iN/It8698UK+nFqlXnxGeg+8XFLEFtmZw
         UzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607254; x=1798212054;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QfT+Q582IyffMwwxfXIPekt1+BhZTvlPPBwLMtjJPfw=;
        b=RLm0ial+kXMtIOwmyTHMxlOurvhBvEsq5XxN0EebPnWrZZ7NZIWVeVlJxnM2dAILr8
         DDR3i+Uii749fOVzpBDDzcuzOlYmbkyr6pEI4bB3n4NyYYVg2SPajhNa84BzhLKZ4Xt3
         Ya27902mBaMdlCP4DbEciBt0gvOA4ZLYWgVCMdxETOjcZcSYKT2ftAlUyGrgb0EwmxTM
         8ujJZHkcH8Af0gtAyBb2ZJoHQWsq68mGPyrC90Fz2kRhN/4kmmn5l1yF+/FIJQr0KW7k
         wTBpEGTcPKViywXraJntbM7UE5q1jN3DPlCIiX46yVqbnOtnqpE7t/IwVBPXt+h13EAf
         5oFA==
X-Forwarded-Encrypted: i=1; AL+hErEzSXMvZcYEHVSKmCs3Rk1rd8Pq8wTgpXdg4iF02nEOPV5ljY2ZWY0RBkBIVFuzdATsfpw=@lists.linux.dev
X-Gm-Message-State: AB4q+uEeJ6FWz7/B1UwAEgOjc5sj3iWY7h0o9LxIkppzMGu464wxRETw
	+YBhM6n6QjzfWoQVOzARvmYFgKrkdtbtzEPyIkUHcCzDH5+jD+lQ8GLF
X-Gm-Gg: AZFdTZcfJqovYoA4Jo8S5ZMDvFA3t6FkNNzKsgN91eC4FagZH+GqbCkJ2BGAwHaClqC
	AoihVUKp1/GhT3KqaoFogXhQzZHV/bIl3NstMHZNjIyW9lCw5IjCa6x3WGT/jVyeOdJoj1968C2
	UFpQ0IZIwnmOflR7J/CGAcA1Nf24MwGP9YL6bETKxlaE55c9PF/o6GqwZU0S1xMQu2ROsiMME5/
	mlgBbjq5g3eTPN+kF1ptV9UsIaW/WOX1jPnRfrRJ3ix4FMXxK0sxVInL2z812FFhu36X/WenCqV
	go5Lkfl+vrbKpxl754nP2zMKlr3XY1KaKfPfXoqr0CNMdf9SQf/mj8rp44Gqjt5QUFU5nsIcnOC
	jHcrwsMCjpkPdk/ppW5o/Td/l+DTvZMYaPzFg0mtjTRTM7+5+ggE0uh6kaxtADkgZXhwaXz8hLJ
	qxoeS7EptopoYYbLW9xCzrqYP3e5Ts7qhogJings1AkR8k4KOaijtsKnRi83U3ktQyY6ToMxa93
	Lfsj88ImV7d7C2R8qG/u35wn5udaxLF1M1188C3kqw6k/xt2NwdWYqnrSfwW6uCSMU9lj/SoMT3
	WB89hKMOO2jbuT99N7n+TkIjK0SZBnp4Mt/c6+8+keK/7HOO5pGQaVikaxi3kZvKbcZ+SNIuZWX
	9zZfz8WXZiK3OVR2EnNlN6oPJzJki2HeF9CUY61TIhCESn95LlbgNol71dHeKHLXkoTrfcPLDxT
	o=
X-Received: by 2002:a17:902:e849:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f549021370mr57528495ad.38.1797607253926;
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:53 -0800 (PST)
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
Subject: [PATCH v4 3/8] mfd: bq257xx: Add SC8886/SC8886S register and type definitions
Date: Fri, 18 Dec 2026 23:20:17 +0800
Message-ID: <20261218152022.13561-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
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
