Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742151;
	b=VRY6lN7Wd4Fq/1CntKD+cgxa5qmYvXq6+IDdBy14oMG/e6kV/RUrGDPx3l7lIGEoitvl
	 vhAdo5GIkNaJa4JvgfChZcWS/dczeMGZBGzlivtu6AolW5htXzKcEvNLb8rEAjbpebDuK
	 R8NTkMwFaxPqT2b2Hf9m1gYcQowOiWC3IPUCyYhpDJhyblSY1GbHTJxT9BqFXB02x5tSt
	 30VtK4thze8De4ter7X6k8YTP9uDfMjcarIdk9zRB3p3N4Qk6rbOqO8alk8bVpHTLeTD+
	 mMypYRpWnib5MWk8Yk9kVW/pvluhKFoKYSRk2CQpoHPupin3Xalj8gYDJ1M12gm1fDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
	b=rDhRxatplxMU5S1TWhUjfuPXYbrL77TgcCrxK5UYQv+VlDgjkWX6ZorKckr7cmqpaIvT
	 HdOBWk3kIuPS3pWGklwBYHNGYdd/RNJIJO7GzsAQ+PovxQ8NRpx3JxtRWX0H4ItpXRfTH
	 10/Ct4Vo8M6piKHlePhkt41IMybXqcUhUum1AUY1WdUPXNPSrdZcFmkC1Mmaq/OGwUgmI
	 Q+42pr+3XaGnJ3dFUc6M9FnxB74eJvjEgF7xs+aXIZ0ml6zWYJnCCa63b6qUj4DGUMTn5
	 R//60XOdGCNm5rugPtv1OQcq2Wb6Nkxp2oxdcbQwozuLGfty8V4G2rz52IhxhR9a2EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agi6SKr6;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E041606A6B6
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E041606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agi6SKr6
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso583334b3a.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742151; x=1797346951; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=agi6SKr6/S25vCRQTc2wSxm+hxXeWq5s9z1poJs7tgmvSlCPbEcuZEk7GkrVmf8/Om
         fRWem6cAeC/kAzDxjqWenxGtiYYCkSee9FEuI+DvAkF0YP6FTtU4kSU9mcBY+JhACPmX
         MLpoSYLE+j4CJ6AAmDNIOH+GeVVYT9bRrNB2GiX2B2S7U70PgNcNIhdjonjKI7qt9ghb
         qmHTwPWb3CWiC1IPicr3Uj85fZBoOpy93q2uEXZsUnDeV6h7Lb6a3jWHOtQafXXGdEgz
         ChN7vlnRl4FJqFlqiBgvIX+1mAqgwYrlENmSgmWBUaYifIassU+ef4ab1AgkbqS6ctY1
         gIkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742151; x=1797346951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=Auj+cyofeAFDnbQpje4m/5LpM21mcZl3oKN08LO4u7T39rLz418TWT/RHTv9hYQ60s
         bfg6cY+MjHyFqeVSStWodLriHzkWpfmI7nXgV/atbCrWbckxMGE3L6mL2N91RJqRkX3l
         vxA8OHjgn3+kpLSS5j2oVVQfihrjfC2uqNgVP2bk0zHFVqFmwtqhY702ANBhx2MAM2LL
         8sx/fj8tVmuWSzPbpa8yKbZvhrTk+eSKgJX0rGaVbEOmxQBRAiyRSPSK/SUtRm9bSh3h
         9wATziRMDcVFOCdm4bUpXxyBsIhtNS5sl2uFRg8TL/RRPYpy8QDtNj4hqkzUGgUpwOkN
         Zv3Q==
X-Gm-Message-State: APuU4Z8TIfkGDlutpgsftDmR0Iw5T0UZQFv+PLQAs6uICQy1BG5CLtnO
	76U6NTr7aaye5Mdenu/53Ln7JEbvaOExieN+h/eU8clLYkGCe6xjMkLIBUWWZDQPvKk=
X-Gm-Gg: AZFdTZehLIrOjYB2IcF+oji1XvqXkhedxhKqTgY8/zfPkEqR6AAwNKHuBBDPUI1zPYP
	PImL8OFgXS3bQOBWXUvThduSIv+fQ+v5S2Fo277cKuq27pThdDaU7HOQUprq9yAf9oiWDu3qSBB
	2oZO0XcQNsVq9lHnLIVaKIYX8bAzGW/NXUgoZvf5+XegqQhDSyz+nvZgvSnSO6PhLIXvpkgPEZY
	FwjlJwlS4VNI0weO0jsBHSBxBmHp0K8ergqgv0Ux14U7JD/vOflLC4eZM93jZRT2gCt7P57CyAX
	N+XaWcFuVQOASypSTQZ4wy65ZGp3H3a+gUl9+2pLdLEJDefL0W2X9A0fKm3At4azHxMa7wUj101
	54zPObi+Cl4t7hpauW9TCwKJhburwac3M3b31l21BhS/+gQN+R1CV3ISATaS0LknkoMTqtUP3dc
	6qU9VbrEY5M/E2SuuetN0A20hnmyEwHCVG5NEYrTsybYg3WkSskzPJEuCJHzC/pd6vVfyCbnAvq
	Sy0MPy7hxxr6iLxnKUN1sidgp8fyWpnTOTXq993vyHAR66Df62HJXf4kOYWS6R7lSRjUL2nkgT4
	LO6qpzyDuvxTScr5hyHhHR7OgkdoplUN6L28GaQjRAZMRHo4OW9J3UG+jJsCyrnlJ0BU5+RxdY6
	TxKcL8SFL+RyT3PTLiQ==
X-Received: by 2002:a05:6a00:2355:b0:8e2:6a6:74b8 with SMTP id d2e1a72fcca58-8e39b6cff08mr2363878b3a.6.1796742150660;
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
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
Subject: [PATCH 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:46 +0800
Message-ID: <20261208150146.591931-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 2c3ffd3024f9..92471332526e 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -276,11 +276,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
