Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742131;
	b=X6fcXcQ4k5yr9zOkV338IALQK+fP5E9LitQWdb5qd0UGWHTf0OcikKWZq4AkYm65kHMv
	 gEDvn8vHMIesVMsDvHWTUmG1RY2+TDKR/JQHbJjx01fYgqIbTA4b7KiCNNjZRyTglSTKY
	 Pj0+bNzAM1J1UIOaTgNpOV81+4c4aI2JDvIoN0z0uA7Xz205SuKa8E86YcahNJ+lqwAg+
	 GuUSxwMEYpLqwD221VrZMbhMiUUrdVdnDUf40MyaJFpsDPjusCUbw1fcbnmHd7KYGyY+C
	 ZKMgQmcje71WGDxRq+P7gx05KzIvBsoef2/VTBe8g30L0GLFruN5TZW783VkVrgqEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
	b=ZIH1tSaoAbRlzM1ydctiGTkvr/nxvNvy72IaVT+1FqUMfflPtSto53h4PC2tUkZw7aXt
	 2fyq2ud5bcTNvM//4+TBmvaBird8io4OlEHlsi3HBtUjaePngh1w3T30YEI8Wj8pngL8S
	 IPKwW8/U+jBTJGYDxD1JpcSd/A7C3eiTdBWjZc4BCeK0A3CTQ6+iy+UfScfJfYG2l5d84
	 XXiW0AKV/advbPfEIWLbc2mlADXRlTpkoJOYIXU8H6iDAMXTUyUose6Y1JQYeeenWSLVG
	 lYueZZbxC12uzg0B+xuP6O8Mal/WPC6WZLNqhuEl5f/IhHnSh4CrKVqgB03stheAnqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQ29Snp;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7AA606A686
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7AA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DZQ29Snp
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso702277b3a.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742130; x=1797346930; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=DZQ29SnpzjstOCl9JbNFjVDJSbpF/oaVVc8WGYYzSH/YdkoVN6f8xTMPmh2af51G6R
         R6WqF3aYjqixEm8xlYSBC8fPfpT1WbeGoepLYJoQL7aRvfrgZsKAgK5TmtiOINioWR6V
         J3L609wR7BiL7z1GuZScPsO1fURpmCmF/C27qd5jvg83ZVROmLkUAn7KPM3xX1NiR0l6
         ZNAI/6J/NKgM4VDtwycAtGxxmqlpIct3Qhc2Yna7cXeXzW0Ny27iThN6fR4ouu08Wtn1
         K6iG1L5WOfd3OXv2NPLqobMbFTl5JUBygoYmxMbTCoON4E28GinthV4lhiWzVDfEHsdS
         uJBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742130; x=1797346930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=04hGCAwvV/aeUt69YDAzSle+Q0fhJDs+PGOCrTQ/kkc=;
        b=zj/esYsJB10mhcyGBdpNePwt+dMqUQ8zqlSmMicNtHI0izyKYRKQJcMDFERZm2K0Wc
         +oFCnH2kjPfxTqJPkwRzB1VW2THj6Z8Lp2G59JqjX6uT8sK7ztKGc0ljL9a14YMjYRKC
         M2QCAKuAsQXJ7jIrP8c+z7s7K51dF0F570CnKTi9pAwvWBQ5EoFswUmE5yfOD2ozbGHO
         Ww2fAEJjQbu0koRR9xokRfKgBvmMhds0hFHPC3/FmsGbX8DUciyTkooZts8dkwp9XaQR
         UzxGa7IVwVu0LwKFuLEy9xlcHnU2T4aiMEQN1lGc/F4toU5id9OboQo77glycz9znuM4
         6/xQ==
X-Gm-Message-State: APuU4Z9qp9tgTdrOmwJ9EsD9YpsIaywSdpzVHUqxn+RCVzcLEGCLCfMs
	PIoCweSCBzFX19kxFTtT6IcetM/7GbS8/7Lp16Eq9boSuY+Ha6zFfpfQ
X-Gm-Gg: AZFdTZf7F9CfqkFUZP7L9VlFSE0S7y/wFOxeHOMHFaXeLTAGLOHnnMKXR/uSjcz9JCo
	yU4OAQ22YPL8RPm0w4Y3npL3zIklr9QKVf8XfGthY+IB9LN9oZ/zk90Z+V6xjvy3NdhkGG8FLdG
	7iR712Y6fNzjRq4lqbjXVCR+e3a9kYXVpi3+bS/6UOwzDdh2Wq9RDa1kjchhH3pgxUa02sDctTX
	M/JBW5/VkL/s13W0irGlrS1hLnzDK0VBr++fPusYz6ft85xnYgepiWC52r+t6xLFrMIZCXJL9QX
	WEi8AR6OEl6M889PPrUJLPwGw5WoqSv5njQ92w8GuPT8OQ81rSlkeSRtLugWeAleWUW8J2cUiGl
	TYRq8OvcwMouiBg3Zz+uP+2NvrjPMgZcLjUvz4EmxVzVbE1QwIFBxbgtlqAih2ApZNHS1UUT9bh
	Y5sV9ZC2KULkB+8ceyoj5xlaXcIkn8DacfuVOl50Lb5ePeyUqscaR/tPQ29aDn2lTkEM69j+m7K
	z3TRwK9e+XfMmfdwQZOrCmITKl1fKk5HSwRcjcVj+xlIQ/F/yQaQl6+uKO1oAJsr8XeuB7gFc8n
	3bGrQ7ZqEbhEo0gTZ8qsomqR520CktrHCHhXZjP7GmtK6n4n3ADf0ywmmZtYYxa0q/dgMN8t6LT
	Vhws1Db7JeKKcF9GXpw==
X-Received: by 2002:a05:6a00:801a:b0:8e0:b727:8c04 with SMTP id d2e1a72fcca58-8e39c093c8bmr2062489b3a.18.1796742130073;
        Tue, 08 Dec 2026 07:02:10 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:06 -0800 (PST)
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
Subject: [PATCH 3/8] mfd: bq257xx: Add SC8886S register and type definitions
Date: Tue,  8 Dec 2026 23:01:41 +0800
Message-ID: <20261208150146.591931-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
