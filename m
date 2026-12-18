Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607281;
	b=NgZnxptH69GVIj2b7KQHDrKoCKz8f32j7IOCgfMptaN8hm8hoLuh6nji9JXLqxoTqxbK
	 7Jz16qNCQFcIWHU4I7JJD35Daj7AjYD8YDSWutbATEjUahfURFxyoicMg4kFxlSqpmtFo
	 rjeogALBJcKbJIA3S4wkTh2ZPNty1z8STtaHf4Nyhr+aS3RgFbhT5RWueL4vLkpxHshDl
	 9OjVAM58olPBp9E19vnavGHQOS1NdSBLE8ns/BfsjJucg5FYW9X+uqBM1/Lcn3ON4bOZy
	 Nph4Wfn70DtLaqIqZry3gyBDVHnOOfVpaUbLicvSv/lDpNoS369ufBkQoceY2TZDbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
	b=iL52U3uO+euv0ZXs0eI1fbIp/F6Q9J3pFpoNecOwvgCHUHpaQeQhxEOW0jl30wpDC6hL
	 FoLtjGVxkIfBAp0zLC538J9tKO/qtTfHR4gr5t0aYKbxW537g7R32NHaryH0HWl++pHI7
	 oMmB83t6AzXl9EzndrM0dHNMSd7Z2v8HwVnSrJhIB0OPtOV0+C6f5eMpe249kMFNe6FMg
	 DPljFb9pk2LupRP9HkOTnNUX+f2VcvEY0dUmmZjvMIiRhIrhBdchD9pRwBR1fzrJA+/uJ
	 wJ+uipRQIo8y3QyMcnOcfctnpsoYp2XnTy2V/1RdfERGi4M8GsHL16dZ0xG72kWvH8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m4FSg/d3";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8BE606A6B4
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8BE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4FSg/d3
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f49f3fe7fbso11509275ad.2
        for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607279; x=1798212079; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=m4FSg/d3bqvuo4TGchFuaPu6huIAvvwN37UcatGjmRfxyrjRIAWc40oZI7KtWy2i5i
         z2uWV1SLhW9riAkm/6C6sbrEYTgDPCtsIoG5HCNC74t2D7JdNCCCqJQqGqUAEK3guFEm
         jnBlJz9OJBUPY3wDcp9QaKUDc+vJA3twxOJ+euXQR189vt54umgUUY9TFRuKfoJDnh+G
         7GWM64o6F5YqNqtrGVzj6HUkfzjntqPHhO5GlnwOkGp8lj37KucM7BQvkrWz62JCreX4
         MJkbJ8VvUqyuOeK2oEixsc4xZ52PeTznNUe45mJNarkLfPBVfWrpf6tGbwJKpPfdgsX4
         TxnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607279; x=1798212079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=ZSRGShr4eDW1exAIAi4Jy6LA3E66pEeW5uGAwuFx03V1xld5Wg1hDJRkgAkGSie9qz
         m8K08UrIACOF8B3RTejcjc6Feo/uQfM1tYaSQwdQmCGGK6mw8qoTLofbgVxlG9XScbrt
         3rFnmh3hJDdvBIHI2N7mvbNRLOIPEVQb4ePyRKnFP005SF2LVqUIoc+okNF7uRWyoSB4
         DBM+WVgQQFoUaJO61NvSIFZ1NTqJbOR/h8O5d87qE2M72guuRBrl/j4DO26cmX3TdnM4
         hrD64DnSN4Cj+1MWbT7UzA1mGCB6n8C/0mRciFkKEhhYpu3+OztK7/e1TaujNPDcvYUX
         3MdQ==
X-Forwarded-Encrypted: i=1; AL+hErEy44btdTsI/qkllCDGQ6T8zEAR3PfLj26Tc8Ie408GKsh6DcASZ0as4LZEgrTAewGduSw=@lists.linux.dev
X-Gm-Message-State: AB4q+uH5hJmcbRx2QkjxatiLKVnP0KddEjJ3o8Z1odCH6UmDAuC4Ttff
	0I3Gb+FQFcxBFFDimTQsBEYF+KU/VKJTofoJgYBMwU7zCWhcbUFi5u+y
X-Gm-Gg: AZFdTZcqTt5Z3EmuitdwlBd/CqYpVDY+hISuJSzPFcSaTQYOxXCjJOsTvz+9auUTVaz
	PdSee1C88pbo8yc39oQaRZX/dkkKqABxXrKMqJSYY2L/Zgoe+7Ut05YqGzgMYFSqvbxoU3oPtML
	/5n9b4BEoxfnQDBBp3qvgq+7UMdY9kSJM+GDPwzgLsaJCmD/DkwO3Ksq3v7+/JvW39LUTUZlYpH
	T7JiAznzuEcruiSkrQAy24lJWP4R9c32jWYxUia/F6UiEBzLdGEHzBC5ltsY459O/+LZftYNpFG
	WSwCA+CmIk//rnMkXynJSbYaRx9JLenSZohEUHGc7IOuMD/HnoU+fn7yVMxI2r+fDZ4IAvvhHlT
	ohJPcXIHjBoRGVlOQKALRiYGxzRzGQMGXGCLXEzs6XOqN3L1Vc0jPALpZeeeEPnnnFAFfj+Gd/m
	rfdgDdqwmmD8hKDS79Lk5FRC3sf7AsQD63Fu7UC501YmpakJtCNjMN3W6mic+HUVF78yOx2wG/5
	Oh+NJDZgAxGplIQEArHmmMFokTke7mZhjdJjViAgEbL5jyOuKOhfoansfnpQ7h4lB8qThGY9sVQ
	uG1tXOl0I1Jt6BxXW/dB834U4xz2wHc6c9VEaCsu/zG+Cm55MtdI9L/GSKUUowF6Hbn7r8DC4j+
	/5DiATRqe7ThZC9Wok4IFmvRsBtO/9XG9cjQoXJVQAi+kWCl+BeWlbiLhIFTbpEzHGHcVeqI5Hk
	vmS4NpbtIpZtKdI61oILXW
X-Received: by 2002:a17:903:2301:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f548881cf3mr58494755ad.5.1797607279239;
        Fri, 18 Dec 2026 07:21:19 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:18 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 8/8] regulator: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:22 +0800
Message-ID: <20261218152022.13561-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index a1876a355aa6..0e07e7ed106a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -383,11 +383,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
