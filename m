Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839639;
	b=gyihJRxManZDWr2ff0fHAj7+QH9Qf4UzPboBmMvQ9WK1kQnB3pAeF39ftnNlieob7z11
	 JM8IabuBv8t6Rg3jJunzcj0epAR9NkDL/P5zKFe8RNGMzNhrfhwyHaCYWnIi+iRyiwaxt
	 WkWR1Ry1HGn+GK/PvgaAwPtgO2ymEnQvnE3Y5Wtp9IrRUTy91QB7LwcuYngtEWUkY7GUK
	 aWpI0+55CqINJv8/zfQHfFEthdXCz0Ig+xoDXGEbKqIJ1G0030fJEWW34jyNbZ+UOK7rO
	 zk9B3lM+1/BHuoKeIRWefCWT9OMhB73894d5IX5ROhcQatloTi4oX2f4VG4YHXADoyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
	b=2w39PbgYBd+7zHOIqA9KMZ8XM6sPY/JISxT/geROZzhR6wTeOAizXwInLj3b/YGClSi+
	 KRgBBfGOx4Tm0eKeyYIBakbcY8OkfeHYjMAu1VwI2g4Ggd0BydyqpkHcs5odSthWSxlOI
	 f8FSeOn9r+NpQNTOKbJIUK/axY5O9QNcXHCTEdSlnJgS+aArNrJdHfDqB6gy0C/MyuZjS
	 rTVXHxtMdyh2ee27+zW14dVX+2RN6KXGfqTWodW9wZSr6CgH7qNsRWzJtWjMH9+49fqBc
	 V81wcZ7P27OwuQY6b6SDUYhaaeGPH7u8gX28KnM1VDJQ0UvCq2D3UBSPW1RXiCeIT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYuFqmAF;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D2E606A325
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 18:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D2E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYuFqmAF
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so1743537a12.3
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 10:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796839637; x=1797444437; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
        b=pYuFqmAF8AF5rUUtFmSS8dfb3RaqaWfSRTSu4JBHo3eAJV2eaCqEF+/7iA8Nh0FqpL
         GAKZN2E5NkxTcjX8lj8rRg1bhNmF9oI6EzU99stbrkf2Z68TQQbv+0bOhc411xr+RDuZ
         tBIbsA8IdZIcJ0Ti8fgEcPtLBrc537S1RqDdumuv/0eDVs4gBwa04n55maCADp5Bfvpv
         nOR2o/G52TDqjEOAo7L5RR8sikdUcQewp6eXbC8fyEkuejKQ5n16WHdnv8uS0pQq8aqZ
         KJyFWzE5cHTWvVbSmH7LOnlQhuiyd3/TbO97ocNhubNFFy3fojbm+Et+TtwCG/+VxXZE
         yfLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796839637; x=1797444437;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7vVsaZnzQ9Q6x08IvDd7vErkuAVzkMhClMPZDL1YaE=;
        b=szmdSMKy1JVc+itgjMImr3r0ICc6ShnPNQOi16D8/wwguNnmYm1P1DnZqyEhLXAO1U
         YXsHMjC+wfJZr4TuEotVFz9ARG4UF+v/1SdJjKgjmE7Afc9mmP936/roz65/Mgr7j3pf
         GnQp/vu1Znxzcnv1/bJ7pG6iCCUgOAN317kYshgoyH23dGaj9azpCaDVXkR/pv8YYtXO
         Mc1iWoV+kIsJ30aeH37jtW3NHZp632/quW+XWb83bsj+CWtnwJXb3SIfhvvw+sUM6p7B
         NIl4AcLw+1b5HnwIOrSRjOSgX3C70hkbgeNp6MLIdhKTJtDkS1f6C4lsnJM/L3xNSAw7
         1F8Q==
X-Forwarded-Encrypted: i=1; AL+hErEE0anc2byf69FHrg4QRvgT7m91ihTAsiWgRSkmB1Vn5kQk3gAdSotoJWBK4mQLPaK1tME=@lists.linux.dev
X-Gm-Message-State: AB4q+uG2EQ6ZShng4jVlugnwtEuKWGkS5a05/u83TWWTVer/aY/3gTiu
	lQRNmshkoSFUqyVbhMOJJVYlRs5h1OTAs/wXYsCREkJFi2H8kGJDAQmx
X-Gm-Gg: AZFdTZcVR8rYKT2AO5/Th2RkAEosNsU9qKeA0DeMD5UhN9p6WTg4Wt1LoNcUgCjw7FS
	mQginVOoe1JKXoTJYa+qrB7k5utpF0rVacgTCJtgnQwU3PsWx7nkLAJnCsBOt8qj5hGxH9Oddnr
	Mc5a79462nwkTeXjerYXa/Af7/GxcD+M5LKFW4q28/8htpqR6aTJ7aSPrYYLhT8h/cSoFCwnoys
	B1shcRyv42FjNgngzZbyTJpJ+Rne0XimFPptRlopVnCSyNZ4hR3yyxXpbuUN8lAuVdmTGj2bcGZ
	KXa1e6X0a6vvai/6Qt8GvGXMMjgwHCVhqEOF1ah0AHSRFf23CbCtee2hUBNHJirNo1FlxlYYs+V
	wa3O8m4B4imiT2/YW3KBmArdg/7+3+vZTASQ6N9xFjVfuEDkrGG1neruYcT7+MtSswzvAfzseEI
	pCpsBjKPVgEmDT8G6M2IqlVzLE1QgnJlJlC0dhOdWvK0RYwUD97QmBG5ekZ4p878hR1L5ZzK7K1
	GpWfJCzNnQ1yg9R79Ti/u2AKX27qO0GzUreee8GShvjlEZpvCkin+e9iXewmkecfSixdUEDsOWA
	GCG3cuDBLxQ8TI559qREaNq3C8Hi0RCwBcFEAXQ/K6tWG1ybPe8KvOEYmQj9O5vOPHgBt7EVV7C
	mWSxMHEB05Q==
X-Received: by 2002:a05:6402:4506:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6be65e0e61amr2280869a12.26.1796839637079;
        Wed, 09 Dec 2026 10:07:17 -0800 (PST)
Received: from xeon ([188.163.112.66])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6665f7a8sm885245a12.24.2026.12.09.10.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:07:16 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v2 4/6] mfd: max8907: Add restart handler
Date: Wed,  9 Dec 2026 20:06:43 +0200
Message-ID: <20261209180645.22996-5-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209180645.22996-1-clamor95@gmail.com>
References: <20261209180645.22996-1-clamor95@gmail.com>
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

Add restart handler to reset hardware properly on system reboot.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/max8907.c       | 14 ++++++++++++++
 include/linux/mfd/max8907.h |  1 +
 2 files changed, 15 insertions(+)

diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
index 5ba28ab2f49c9..12f60b968cc63 100644
--- a/drivers/mfd/max8907.c
+++ b/drivers/mfd/max8907.c
@@ -185,6 +185,16 @@ static int max8907_power_off(struct sys_off_data *data)
 	return NOTIFY_DONE;
 }
 
+static int max8907_restart(struct sys_off_data *data)
+{
+	struct max8907 *max8907 = data->cb_data;
+
+	regmap_update_bits(max8907->regmap_gen, MAX8907_REG_RESET_CNFG,
+			   MAX8907_MASK_SOFT_RESET, MAX8907_MASK_SOFT_RESET);
+
+	return NOTIFY_DONE;
+}
+
 static int max8907_i2c_probe(struct i2c_client *i2c)
 {
 	struct device *dev = &i2c->dev;
@@ -244,6 +254,10 @@ static int max8907_i2c_probe(struct i2c_client *i2c)
 		ret = devm_register_power_off_handler(dev, max8907_power_off, max8907);
 		if (ret)
 			return dev_err_probe(dev, ret, "failed to register power-off handler\n");
+
+		ret = devm_register_restart_handler(dev, max8907_restart, max8907);
+		if (ret)
+			return dev_err_probe(dev, ret, "failed to register restart handler\n");
 	}
 
 	return 0;
diff --git a/include/linux/mfd/max8907.h b/include/linux/mfd/max8907.h
index 35b2ede54f856..9865ae52877fd 100644
--- a/include/linux/mfd/max8907.h
+++ b/include/linux/mfd/max8907.h
@@ -164,6 +164,7 @@
 #define MAX8907_MASK_OUT5V_VINEN	0x10
 #define MAX8907_MASK_OUT5V_ENSRC	0x0E
 #define MAX8907_MASK_OUT5V_EN		0x01
+#define MAX8907_MASK_SOFT_RESET		0x20
 #define MAX8907_MASK_POWER_OFF		0x40
 
 /* Regulator IDs */
-- 
2.53.0

