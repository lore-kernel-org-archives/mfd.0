Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914832;
	b=UrbCoYqCS3qp8NG6Ierrr1tPTzv4m70bX1OUyh4qEW2mW/xQwPhvIMMF7UNt7ZeRHhKU
	 OB6ynV3aII12rC6yS6YO0puOHexY5C8Er8jUCKFKTnaC5detezKiVSehjYke0zdxktMlh
	 K3nqn56v7lSntfUaFerRz+rZy49po//NwmOwt7F+A98UMPaEDWC6jBvXPUeueOFuaGYo8
	 KxuK9y6v8OrqHZXhxawK0SL37dLpNFWp9EH8oJnVhgff5r5d/F00r7yMaDCa31G3A/lFN
	 TO5Aps48CtApiHZM+Cni0p7kE7YX/BBxbcx9RdgVjmpd7y5w0NQmqTHOqVndacKr0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=UFGMPtXq9K+NLKkqid6QWIqtSQ7c5IXkV2yKR6Jw4MhlLtjoeQwiyARSoNY6CCaZE/L1
	 Uz0RsHUMHPQkokaYJOWeFXsUiwtvztRy1ZXFOElmAdImYdGV+9Bv4H6UxwthictP1oAYl
	 wLsaL3rn4lYhd96alR2L2LzHXe7REHmCPBFAiVyVz3SWCf2/uNf1kPVT9W1lRLrlnCzTI
	 mTootDIMMabz5pgC6AakwUyUO3/RV7IPTCD53v+nmWvUb/pJBcLUOIjn4zm7aUi1l64z3
	 9FOv2lAdOPVB0mdGvaKQJ7q0tTXFtWM5rrkiTK8plg2qo6pybIEfLHZIX6EOOz2PuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPhOvvjS;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8892660A262F
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8892660A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPhOvvjS
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso669477a91.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914832; x=1797519632; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=KPhOvvjS7/oanfpcYLc1g9/Exm2Z8j2S6VJ/hnfS3EzsRay7RDIJ9qHZyYlyYehfmJ
         3MErc/iLhDeR2aIwnT1V+6gZtOsgy//ZoOoEP8sqbMh2CFjI1bwCg8P/fkd6l5l+BcLr
         kLVgr0YeiiqgynNnKk2alJpnY+ZQO2cODXIYLjtJ5TeSRfEPUbF0ZhqrW+bbYndeOB9q
         nBEEy0lqp0UkV//EkS3InXi+/97jz3TCVsVMnJHmHnBxPpt+rmvT8BZUbc+mq3Ewfm2x
         IcqbBqXEShKJ6TYpBskfjebpZGpxi7Q5GxQwIqSYYknPCvfp/48jWCPYZlPaCgEVUTdB
         YJ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914832; x=1797519632;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=wRtWAezQRU+hI/ltX+1ShHUmldi4GBgf/94mgIo15aeOYe6PE9829RfabmXRVr7F6z
         WVTVLsPLi0enMKjsSXgfM2QpTuNaD3b65+MW1zBBZaIz2E640RT1Ub0ZLgf3IdOqR+NB
         3/LCmrxLLvr6Mm2jVIJivOZZ4Uax0XYQzm0pq7RkQGNMo1PV+q6uoMlbyb7olm+H037v
         Lp29R2FBInuKT9EaOJc6odywPcE7IWfPaF3VKbKUo+sLNlv433R+M2smGhc7BHUJLMrc
         aDMFh4iWVh4pD8rHZsH79zPfXd5x6u5GlJJNadFIyMN1IRQir9kYZxsEpsojR8oMsmcg
         K+9g==
X-Gm-Message-State: AB4q+uFG90CLbqa7oCaCcHnJ+qigUGDFWeHMWA2SJNzPiYV1KBgHddOe
	AHwiB2lo5McHXxrf6j1nyfhOuybLUoG4T3jfnG2n7chTGpd4KdqESrkg
X-Gm-Gg: AZFdTZeYDLmAeCBAROU1MhKu80SnX2vCEZIYpug3x5LnCQP+ghoiElQYWEmKjMRm7yq
	wmArtR+y42yWbvx6gRgosIzmVNdNjha4nKAO7jDdZhfV0Z8KPhNiSNj9JHteq2GZpgDmEBPG08e
	Lp6ZHkJO4RvkfnBPnaiTQiK/6MDQ4eSU5yqUoZ/LV3sb5oeX8H16ZyKWB5InAz6B2Wp+VE601BA
	L4tnES2OI4usXoaMJ/WAthiYN9GxkJctfLvOoNvxd07YopTkLR0crjUZhWlcIWN3s+8D63QLXCE
	FrzcsED9aR8/Bh6Af6SCywVKLbF/vZlgntGq0yplDq2Cxx0g9/RvHTgqpjGhZEc38WsaOnkcTQt
	xSQ5UhEpPfVhwdRuxxkAyUQc+1V5ldh676HTxVj00/7MfRZluHEXWAz+c2l9moAD6olJa+I+syu
	J2HOFJaVp+0tTghnOOmRlxOcZaW04Q9IX8sYuCXkWeUGm1IJzeYF49wMfRAojk28tu33W67gct3
	40oXw5jHN2K5QKBZ83brGZF/RwoPS+8fnBZvCYnbvxzwE6Ua4BEocctLfxODizCQ0HNB2CSf3hG
	FcDwzrGZ2kWk85n9VCU5eWg87pa6bMEXzaFgfNkmOoFEw8Lk4xe7/cwwwXna6olDcLAB/Kksh9I
	5zZ/biww/e9AmX3y7tGYQo3TNBwOKKEwcsuBd/4WQ
X-Received: by 2002:a17:90b:580f:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b89cf5da2fmr1930291a91.14.1796914831856;
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:31 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v2 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Thu, 10 Dec 2026 22:59:58 +0800
Message-ID: <20261210150003.853955-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The SC8886S shares the TI BQ25703A register map. Add its device type and
the register field definitions shared by the MFD core, charger and
regulator drivers: the 12-bit charge and OTG voltage DACs, the OTG
range-select bit, and the manufacturer/device ID values.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 include/linux/mfd/bq257xx.h | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/include/linux/mfd/bq257xx.h b/include/linux/mfd/bq257xx.h
index 379ef4ee8291..3f718c5b90c9 100644
--- a/include/linux/mfd/bq257xx.h
+++ b/include/linux/mfd/bq257xx.h
@@ -518,9 +518,32 @@
 #define BQ25792_REG48_PN_MASK			GENMASK(5, 3)
 #define BQ25792_REG48_DEV_REV_MASK		GENMASK(2, 0)
 
+/* OTG Voltage Control */
+#define SC8886S_OTG_VOLT_MASK			GENMASK(13, 2)
+#define SC8886S_OTG_VOLT_STEP_UV		8000
+#define SC8886S_OTG_VOLT_MIN_UV			3000000
+#define SC8886S_OTG_VOLT_LOW_MAX_UV		22720000
+#define SC8886S_OTG_VOLT_MAX_UV			24000000
+#define SC8886S_OTG_VOLT_OFFSET_UV		1280000
+#define SC8886S_OTG_VOLT_NUM_VOLT		2626
+
+/* OTG Voltage Low Range Select */
+#define SC8886S_OTG_RANGE_LOW			BIT(2)
+
+/* Charger Voltage Control */
+#define SC8886S_MAX_CHARGE_VOLT_MASK		GENMASK(14, 3)
+#define SC8886S_VBATREG_STEP_UV			8000
+
+/* ID Information */
+#define SC8886S_MANUFACT_ID			0x03
+#define SC8886S_DEV_ID				0x66
+#define SC8886S_MANUFACT_ID_MASK		GENMASK(7, 0)
+#define SC8886S_DEV_ID_MASK			GENMASK(15, 8)
+
 enum bq257xx_type {
 	BQ25703A = 1,
 	BQ25792,
+	SC8886S,
 };
 
 struct bq257xx_device {
