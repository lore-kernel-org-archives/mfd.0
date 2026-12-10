Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914860;
	b=GAIDV5rbFHSQDgZszPqAaZYTE0mW80ufGBLEa0SSE/c8UeSnuianZelQpY4OfXuqKe21
	 QQbMj16z5cJrJcL6g7voIV2q4KK8BhrTRdaxYVqGNUyOqseTqtVM9eRE5IUR6awXnhJET
	 s78CkWQEHF9d5TTQzaMZ9fRG2Y1xIakJwSsyRDhiI7Nlnrm2Uv8uXARB5U1T+w2pn0F9z
	 17r1rdgpwQWJ6bIt8Idw62As+OeHsX6oocdw4fCQwzXOZCGH+CUcoKybz6kRMa0h+mSat
	 kvENeYIoHrWqGKKwqijiCL7Pz5W06cy0+dU5hW9S/+9mFmB9By+0cddgLAQVRjaOYrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
	b=GbtZo5mYnSC1b1v+MkCBzHhb43nhLjhvNBAvJ4WAazhMq7hxgT/6kxeiFPkiPGAmGzVq
	 toM+/QnTnquysY4PmMnsfLQMtIWts3nq+wbQsXe66xM15bA/MNyETnh3Y64uzfSV9njD6
	 ZbtDTU0H6BTb0RdQ8sa7xt2+rQdtPvYaznH8hwX2okOYWeJOnqBE3jcV5lJZTB8Zoi+7d
	 9BsYRtjr3Vtd84c013gLYUsxvCYjjWbeGUh/8/5RVsuVMXm/oIhIfsvAy16suYe6lADZx
	 DiuxKXXBOIDV1kegJ+2YBvo/egN4kM4fpyofW0eBe6yX9kUk84BmQtaAk5QjGN8rocw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5bz98ZZ;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3470E60A2616
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3470E60A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5bz98ZZ
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso887917a12.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914859; x=1797519659; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=P5bz98ZZJOdQkC2WsDMWVpXbKWJGjZ2aBvSNNuxtKWevWrWkhhX3BiHeediUH1xdqt
         hFJbAwI1ADfCl3dcsxZkbaA/LwkD6SvDQxwbcPW8jgoSc7Kxdrh5xLnkvCGtX2DNYaM+
         lbD4PpiIFxBS7UCFf7RFy0PdgTPlEUXj+0v/6EUqsvEE7WAZ4HoJsqI0Gq4J9NIM7x7B
         wzT7Mo1qh5Fyi9ZldwOcew5tRL/JxyyoAZG/eCXrOeKSSTEIxQC3Nnmw/VFxjS1jJ25c
         05jcvtLJLKgaoshd9BvhRNBYZDsoFrLNGWXSIgBaW/bNf3Hk+M8PSJEvDvIea44LEq7Y
         kh0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914859; x=1797519659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=0aBW3MeC7gNu86QuB71nvle34TlHgBpTfqk4spAMmQtjvboqCXSEu0HsV632w8z/xa
         R34AxMBBgFJZbH3AAwDn8Q1Y9lw4CPsqFn55ux40et+zba+7tJZ1sFM25eLJ7wO3eKio
         HbreK0GYqiCb6CknMpdIif4xKO39pMf5a8tjpD72KNOP2l/2aMeH/8f1lM2pmOS/4JTY
         ZdyAU5n8+AOvfgOV5gCXtIoYxrjPE/aV7uNy2zQqsHvD348xXpTdExmhSR37fJ4Z0S96
         m7poDcIW2Zoux/dkfS5T/YNjTN/LFay3hIsJgEx1Ot5U1wX7/lSTr4mE2lH/XDZH+mHI
         rj6g==
X-Gm-Message-State: AB4q+uGrh/APttYVxXYDddFEPqmEQNKKfPzE7s7wYyemm2pmTbNz2/6I
	l/YA2GRBObxcnHLYlzpCQ9SS8+MAjQkeg5idw1+E/obVVpAFNk5nmwHQ
X-Gm-Gg: AZFdTZehCQ3nIYnnvjcP5VOpCLKg0F+R+zhLiFTz39aovESWnrdkoPF/uDzsBlqhuFn
	YlRJYGTm4mCF3Hnnm+9CG2Fj5pG4+noqOWeRnv6F3LaexPkvpGBBSRpjlDHjMYJYM0Ktefc8esB
	B8/Jgyof5faZHdFHb6lR6WUr5RtiVmOsmFmNdlcZEmVmxxGbhFTRFVoRJujAbQT6My3twIuuAVT
	hl33NQFp3AxovK59o0z7M7n26nHIR4Xui5QHw+OTEAJJ3vF+ECismF76/+dvV3xepY1MIz/vT1u
	ax401N7qeVBG53Bct1x6PFXYiGD9lMpOf/d1Q4k7bHfIToyeZGD9B/s04zGzKfPu63lpd0YZMRY
	MPuiIJ0LJLoE9Qj2ByGfxQqXA/dvuGWK7qlVvVj0RkMoD1ZwMwjnX0+cUHIIS6ks4hGkyLV7jRV
	yBG+cYH/RLGYXeg3nplX9OzX83o+dzYS29uPGh0eafXobDxSDCZqwWv/SJyoB03vtgKSpXDlvOl
	J/evESIgKRgcOVUI4UfLNL01ku8LcjzVThtY8q+cP5bDTrySZ6M+OY6bDUtebg541W0eU0vGylz
	xbiuzUyZ6it+tq1CmpCmC6y+s7u6bQ1iHDa9kK921D7HxUNGPfDgSpZEg6eAMbJQLCUSJ4JR0pq
	8ontby+kXSH6vYeMXaQg=
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr6494920a91.65.1796914859096;
        Thu, 10 Dec 2026 07:00:59 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:58 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 8/8] regulator: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:03 +0800
Message-ID: <20261210150003.853955-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index aa5ebe3750c9..9817d861256a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -345,11 +345,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
