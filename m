Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845736;
	b=EjBMY+bPLPsRqntifkCDO8V9gX9Zdl3d0KIX1lDWMOX6TzYs9/7QL9xCK/452JxZs654
	 NVooZZ9UXCRqZC8TQb6rtrEbteGIJuIXnPLyuwR2CfVqwR/VPKiYsgoITxkdmiWC8XRqv
	 vYj4J/j1i4zxdv+8sLa7qBp1bhyMsoE0tesy/fhiTFKqEXywi/JV/agAWanAvXH0Mp/4A
	 DjuVKxvkT6jLl/1t5VYA2cjPZpxhM35x3r4wa1edJuvtUMKzU1COJOWdq3Awy2Uu2hQPw
	 vO7heQ360hvOkFHQfwTgd20xlzlUFz9TivJHk45HdgfxscEVkHqdNHPYYEOMDKAssrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=itCFD/Q8YhvXbxl/JNyJbM020nsqHgt6WPNhojAkHtp6n21wB9mXgbFtCYN9ZMpHqiz1
	 ImMl5uiSfu119FzDS5KRsp8rAtFt1z7LQJ2Gco9CT59yVhCBnQkzdh0tIr8OK54COSW/k
	 cFbWC9cbeWE6gHJDr7gmKJXwS/BVp7tYLwyGlPAGaSOvHS2CpdoroxVn3nJQreXbnEo4i
	 aV89YuyzXM002M9FpoYuIf4Rtrai9dyjJbPw2LGt8Ha09Y9RKiXMP4qt3XpkKA2WHpikT
	 fiezR+G3ZzkEmt3ON6wv8ZIuJWAOr6OYuNaed6y5Gq4Wb/kAWNeZKeWGUKV2lJX4a3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlcN3yFw;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B45606A68F
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49B45606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OlcN3yFw
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b8ae479cfdso20433911fa.1
        for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=OlcN3yFwOJtdfmkvooSE/Aj+De05ZkdE1lvZZmWA7JJTGTg9/wF9HaOzm1R2dwHajq
         IH7WVxqIzEdjGm3433K2wQ4+cGjKA5XJYRyrkxhQ+Af3LNVV3OLjJGUpQ8RxmLbc2+eV
         42xRwOD3UvxX6lf110M3Y2jFkaqrRIAjWjEuKxT7q4xPdzljaU0Q+mbIzVWpw4ueK5Io
         28BBUOQWZlfUvFXBxKmKV3Bc0g23VxJjoXnnXST8rNSSWssCiVwj4P+hGAqLy3or2kEM
         kKxsV0vZuA6bnz7gexlawMYyMNDfx83YC3touLYZdSHz/az3HcwQ9n+eC/46qTQSZnxZ
         VzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=EnonThJGhwsduvB57bwNsXf1pcQ7qx0wxDHG/Oz7vnxMuIfIvmrhzlYPLL2Oi14e+K
         CdRFG4OyQZdupI/ajuJi1JlpItmDn5kYbG1VI5sKebutI3fqZ/41/Tr3xvG0UNZZshsh
         p9ooYabjhQlggdTOKutGsEpgSNnrqdZMDJ6KtLFFL3UwLC1/YFP3fQf9PW5fAes57+Jr
         YhRRZw/w+aXBT8RezYWOhPGWmj5IVT9dkcrD176z6Xc5nS/sCHaHUYh6ShDM9+N1kp9b
         mF6d+Qon/XUre7YuqRPVZbf/xBHG16YQaKEV5AQFCyugGiy4gD3lQepCgzY1tN7vxa9Z
         MP7g==
X-Forwarded-Encrypted: i=1; AL+hErFm9RWR6Tp5M1If4Gb4pNdkNE39i2uUTCCZhqWV3DQANeFsGLQ7u6WdXTfuuXwcXmhOHw4=@lists.linux.dev
X-Gm-Message-State: AB4q+uEayP8lxCoO68/geSzNrefq/146IB2cDfpVCk48JDBil1LrjIto
	cqTvTGLl0Aw3sjPJS7zcWp9hpBcTR63vJAqPARnZHFlUD/xweUTftLfy
X-Gm-Gg: AZFdTZffnsVDAa4qURt+Nt39+WYek0mCoSVOOIe02ww62YA9+BNije+68wNqJBjnfnD
	DM+qCRhxrE5bbXGMJVegpO1mNKyDCO7WF1GR3iLvuvqqNBF+i1CM/57U1LRtmjiJMkBX1ftZmQe
	O3Tf51zjDA4mfUjzHjz56xkrBlAjy244HEpPO0JMIf8aPwh5v9ycYMx0DJPlFAwXg/z9Y8NQHWK
	xZYOLQ9QomCCuw7AGbjyAKjPoFQXqJJgaHae5masFbn8AKlQG1Q3+Uik1SCuaoDsNwUZ8SEWwNV
	TwZAvlEDJpRr8IYbeBsmxiiSdfPFBjMpyagLrX2SF+Om6nEN1tdPTEEqUriEQ7xwuPnoQW83u3I
	LUxMlNMbJHnG3FCY/l0Hmzs/2WKQoGyiptH/0Q6csloqIg/D1rmTPpr3hro5IslXZPOQKUxxO9P
	Sr7nSo28mzqC1rUA0pFlN3P+TlFvEX9jJQQ2SSJTDatZKFWp1kc+Cfmnz895zDV8hie+JFkzmMm
	zVaBGUdAUB4sBmK1SCsj8V2zrWDt8UoNLHlQmfWxxaEOYf/4hs6ZPaTW1Fnwu6QKuj1jQ/1O4tl
	S/agfaT89YzltP1M6raIZuVa8e7N2voJJE7QQUvIFinDwXGBA4hjpTHvxukd3ahdSkDglRoTCIR
	Q9DpMSB7I7lYekqn8UOq0dNVEQAY12TSwgXoW+o93LBoQLavPYm4HY3ofKyfS7OOCMVNfNsJQEI
	sp1JvQGZRsDt01ihoE09liozTSp8AweXLNfmfAr2AVxZg9ArIwBuuwxGSGFcDgfC+7tgQMvzCQy
	Q==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

