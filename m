Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837207;
	b=gir6AAng7mxpb+VRThBsWpK22pjGjR3vzVUC49kFabmCB8Eihd2my5i0nv4S/OCAFgCt
	 pauI+Fg2nkenv7fCkP+h5xkpLp+i9LZROFqR4ZxlmmPTD0XngBZhXCOhKrIIfZUpX+x6e
	 2M8w6MgV1bGhlGN4JbJxqSCfCEmLSKGTLNi5f8IN/xS9GbtfhJONw1GFW+fAmj075TdPR
	 KFHNzrPZgRQ0k2xx5SzQcCAWQCUQ5BJR78qudCdPSlDyX/CygZ7O0vbaNQ/H/9JlTcCCj
	 YlaCXj3+N/ZPteESmawJBCx3GTTREa4Qui1VbmzZxnNhx3FoIr8Cu8Wn9Jpmv0Q4ICg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
	b=IWdJFRQ3MxOlGs/pfWnoriGuCtn8zugzDXfQckzW0sTNlwU0zfFgCWVnvMOtnG+XAo/P
	 wXiQm3eyPupkhU9epOswZ/ZhAjH8/tZ1J21zUiYJVn5Xs3yE8V9u+Xdp3ndqLDwzv5M9s
	 t7OznEx45hffHcuiXAs9bioUdDdP3lyHIGY9Bj/6luUquP5grve5yKp8pPtzsoUnflGas
	 cmOmjuuJlBHL74yQ8unEmG1TPp692CiEcZbwIYLr39kDKBSnPWLA+VwR7VkRizaep36mg
	 v0lE0Bn4nYqr8LOEk9c3XVbAmR9lArHwjOnTR+Ce0K3nGqlacoVOm3t6yLhi+fFh19A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q13imPZ+;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09B2F606A32F
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 17:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09B2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q13imPZ+
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-170135e43c7so2066889c88.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 09:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837206; x=1797442006; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
        b=q13imPZ+1UcBmdSh4nVUeTf4s6VxYAEQCOo1he2Jg3c7dQ2KArohPPa2ZW/KqZkLa/
         CHPCZ1+WHVNsQFJ8TxgtRAo1GRVPVJTnacdFq8ZaLNJsBhHBUCgcDvoPhUolPLqB+Xnp
         cMWmK8krQS+HM4hywz2uVKRGoru1AXhmkLDYfrCuVbD/yPBiMbNGI+WaAgs0MRRbVGiE
         Lpp70m15IU9pP+P+/i1urAx5a8KHOceaGlEnGa7FCU+y08aC4dKNwVp6MxVcDlopvz5m
         16Fae3s27CAejxbYlcEu95K9q2iFM3mNz8V6LqmLr+CzPaqUWymaioRXh8aoyGw+q7kF
         vxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837206; x=1797442006;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZfMhuoib5YKYDmQrYVomQgB7WkqoBx0P6vzIhG+IUc4=;
        b=uYXfLGBWSq2d0AkEhMCSpuBIp+2tqtCPHEdcLydhSPUMhZi3Atc9zJYg/F0oBL8h0g
         Q5sNZix4EW5uRncBmlIImDx1rxaRSFo7IrcPhuFVno6gD7DyRuD1bSHIpCtToXydK6Xj
         rru/snRjxVnbc2FwOWIcpyKuQCh1nfo/e1zYN7Fs/0vnTozR+0rmgk1QAOoeoGFATayL
         60TuRmrXslUN4kIpPHU80eAP/5QlZmzKOgOukMDG84zEML+TP2pap5ztxAY2oV5+sSiL
         JlL4aiXXZKVpeAByb0sUfJnIs7UPz893gxEc3HEmN4vLHjmRLOgA2aL9eo917LA2oEpy
         VtWg==
X-Forwarded-Encrypted: i=1; AL+hErElOvN6DXHqDYathoTIRfo1l+lRBGafBMcBHlfiwkCJFbdzzZr5pxLB0m85lNzUAms5V48=@lists.linux.dev
X-Gm-Message-State: APuU4Z/CiTpP28gwmQBj1IRvx+gnLkBcR1HLiMmYTnioOjeiGoGfAkWx
	taEmFKMCvahO06tFStNAFqXOoj2Bzwv1ZLWjJzAKh3hN0rPWm/ZZWzEi
X-Gm-Gg: AZFdTZep9rwMFbN3WoJj3ad0nQjJXFNQ3DU5brDlmHlpgu21Qev/a+Fog/MXFTTdREP
	kBs5K4uRguPWrDdyUcSF8RdQxFBcDqF2blfvNnU1O8lQ0L4lUOo1+IisEy0m72HpJDNg4U/rTKm
	RMSqp1uVW/RHeKKBMqehky5nWPp5Y/55OGA50VScsa8Fadyvw88q36ZJsIh3aPwSwdLcHYOyGIX
	kPydUZFaJVBwtHsG5xRwVypjimFWNFxL8HjWuO6XZ4DjjOulCoQOJNEo3T0C0yOsIVt1DOnmCn6
	fOev4l7+4EeszPUG6Rs9WhGGr5lFdoBQsYZyy8FihGZ2KyrrU1QEtwhGEg/u+bJxWoi9p27enEZ
	NzlrGYngSEzG4gjgIm8zHmH07MYqGo+tJMrv8tDuBWFaMBqb+GSA3+uaBh/E569pOIzr/317NnY
	8NcxDoaXex7oAIdhmkDsMQwRzyFokBLuRJ9wbtUGtRGxQ6jv5QOtEuJojqXMto9iVG8wNJRgtIm
	mgS2jOCuZGKG0iz6+KmMN03OtqdExAh/k+y86QJLSQmrh3srdZk1bdbX0+ORskYtxVm9j7f37K4
	Y+Yt4dMsfo7Ps8F65wEYVzTTaVeO33wT7/ilSsKr+JX4r3SOXElsos9iLcN69I+fptv9PHpD2BC
	WMLj2Z9g/c7ZtgNcrV1DI9w==
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr2702186c88.21.1796837205958;
        Wed, 09 Dec 2026 09:26:45 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:6177:ba5f:53a:f09f:9973])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66c8ffsm9402355c88.6.2026.12.09.09.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:26:45 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: lee@kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	mfd@lists.linux.dev,
	imx@lists.linux.dev,
	Frank.Li@nxp.com,
	Fabio Estevam <festevam@gmail.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v7 2/2] mfd: mxs-lradc: Convert to devm_clk_get_enabled()
Date: Wed,  9 Dec 2026 14:26:34 -0300
Message-ID: <20261209172634.330445-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209172634.330445-1-festevam@gmail.com>
References: <20261209172634.330445-1-festevam@gmail.com>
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

The LRADC clock is acquired with a managed helper but enabled and
disabled manually.

Acquire the LRADC clock with devm_clk_get_enabled() instead of a bare
devm_clk_get() followed by a manual clk_prepare_enable(), so it is
prepared/enabled for the device lifetime and released on unbind.

This conversion makes the code simpler.

Suggested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
Changes since v6:
- Rebased against 7.4-rc2

 drivers/mfd/mxs-lradc.c | 35 +++++++----------------------------
 1 file changed, 7 insertions(+), 28 deletions(-)

diff --git a/drivers/mfd/mxs-lradc.c b/drivers/mfd/mxs-lradc.c
index aa55f88399ef..c3dd2d80e7f1 100644
--- a/drivers/mfd/mxs-lradc.c
+++ b/drivers/mfd/mxs-lradc.c
@@ -160,17 +160,10 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 	if (IS_ERR(lradc->base))
 		return PTR_ERR(lradc->base);
 
-	lradc->clk = devm_clk_get(&pdev->dev, NULL);
-	if (IS_ERR(lradc->clk)) {
-		dev_err(dev, "Failed to get the delay unit clock\n");
-		return PTR_ERR(lradc->clk);
-	}
-
-	ret = clk_prepare_enable(lradc->clk);
-	if (ret) {
-		dev_err(dev, "Failed to enable the delay unit clock\n");
-		return ret;
-	}
+	lradc->clk = devm_clk_get_enabled(dev, NULL);
+	if (IS_ERR(lradc->clk))
+		return dev_err_probe(dev, PTR_ERR(lradc->clk),
+				     "Failed to get and enable the delay unit clock\n");
 
 	ret = of_property_read_u32(node, "fsl,lradc-touchscreen-wires",
 					 &ts_wires);
@@ -193,8 +186,7 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 			dev_err(&pdev->dev,
 				"Unsupported number of touchscreen wires (%d)\n"
 				, ts_wires);
-			ret = -EINVAL;
-			goto err_clk;
+			return -EINVAL;
 		}
 	} else {
 		lradc->buffer_vchans = BUFFER_VCHANS_ALL;
@@ -204,29 +196,17 @@ static int mxs_lradc_probe(struct platform_device *pdev)
 
 	ret = mxs_lradc_get_irqs(pdev, lradc, data);
 	if (ret)
-		goto err_clk;
+		return ret;
 
 	num_cells = lradc->touchscreen_wire ? ARRAY_SIZE(mxs_lradc_cells) : 1;
 	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_NONE,
 				   mxs_lradc_cells, num_cells, NULL, 0, NULL);
 	if (ret) {
 		dev_err(dev, "Failed to add subdevices\n");
-		goto err_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_clk:
-	clk_disable_unprepare(lradc->clk);
-
-	return ret;
-}
-
-static void mxs_lradc_remove(struct platform_device *pdev)
-{
-	struct mxs_lradc *lradc = platform_get_drvdata(pdev);
-
-	clk_disable_unprepare(lradc->clk);
 }
 
 static struct platform_driver mxs_lradc_driver = {
@@ -235,7 +215,6 @@ static struct platform_driver mxs_lradc_driver = {
 		.of_match_table = mxs_lradc_dt_ids,
 	},
 	.probe = mxs_lradc_probe,
-	.remove = mxs_lradc_remove,
 };
 module_platform_driver(mxs_lradc_driver);
 
-- 
2.43.0

