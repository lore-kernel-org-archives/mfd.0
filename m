Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430639;
	b=CBkUt1xODCyC6JhIsbv63bcM3Nhk5TgAdAyOZfmNjGcpczOeAbrYgnD9vsxqY1BhDfRj
	 cE0PiIVQIEEb/dIlU6e0VICIfJXjj1mPhYi8NZBdW9g+LUhgxxTYEWoycIXjjrlLA+rzu
	 zWzVFgQTNk59fXH6Fgo0aZuLg7tEQmxD/yFkBtCMcaLV3s1RpEKO6OhBCrCOTkCWYY6uV
	 COHyAsYv4f2QyPmxePZibAdhTLXnNnV3bg/jGiYxrgRKMcBIdbtsJhmv2ZFy9YUUp0ODy
	 oUHjy+nAgMUyqTEAdp82KSoJ0sFDpj9cFBBSHGBPZ1sA/lqwr3dVUAim7LViyRxl/zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
	b=OfFj+iWJUzoO3gReD2CdpbaGE6q/1cm/X1MHdAjwlGRR+pK7B+7T7KpuGtmjkxvqoYpd
	 agW/QifKbSvHofUsTxW0nUFIIT/J8W1lFdz3REddR4AOXxrANoKGhGpHaWBYyrqMJWOoq
	 4PcwZxvkBTSLE6kAre2C2338Gbb1Qr55EKPrdYIp0rjHgmBUwgfRZMTzVFLuw+l5o1dbw
	 8/KT/FGjxTy05mFVKNohEeqI/GI/zxmh9t2x+H+OqaYdYFz+FfkLTEgTb471aUxdhE6kf
	 aavFVYtS2UwVeBYoqBvt+wHRHz5fYqq3M6tbtl6VRVW1fV5aQSTHVXAGBM9eZOyEMkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HKhhdKJY;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DE1606A32C
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DE1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HKhhdKJY
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so315701766b.2
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 06:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430637; x=1798035437; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=HKhhdKJYEdqVP3jcRkoXiQauWa4Y2Uom4Rg68gHewK9Js/wLfMK73nXePOwkN9nWcy
         RwVQYq6/0GEMRHokACZR/+zJZ1oaFEVnJjC5a5jbSE+9u5Pt0D1QEHTm8+FmuYt0Fzuc
         BXPZIygL8+4445fJom/QYmiybdRn0mZu5Imu9K2lMUpazLdhYpIyyvV/nAmy8YawfBhK
         YR5S1Nt46EK7w2FHRjbGrGtOkxiQAlUYrlUM66ySOqa/n9flj0j3khgzDEyDQKjd7t1m
         XCfkky8ci8BFB3j1NfB8Xuw4VkBUdVTId6XoEY0sRMXDyhWQj8m4Tc2CCF/zx5uxQvMc
         ZtOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430637; x=1798035437;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mb7rwjo9iSJJbOPovW7cF7v7Jvzd0jwh/mGQfgwiyQk=;
        b=FASZYN7K4TTUpliLrrwdquZaVL+Gt+TnzFYyNtgqGSXc3u7nD8S6msAEoaq0Njsc7Q
         dCs+IDDvv0d8QZVG2ND2Gd3134kW9t1TJAyxbSINLVcy/F/KTG/V+oguoAtk87G61pmW
         xfu9j7KFl+251UnwmKJYdoP5CVyu8qE5dW0s/OZkZ4jww0NXwhYhx5htaeZDcALglbS8
         azEWoWp/vzVu5LFCqoI0/iegNnLofLAzRqnLqRw3BGqAr7Wi1AoIZhuhUHkoy1a7QILX
         +y7LVk12xz0cdD63kmiyvTlCf1oTVb33bs0k/9q0X54HnpgPClY41QK+Yx4BJf0/3W8D
         I0vw==
X-Forwarded-Encrypted: i=1; AL+hErEmiAgoNaVsyWzlOR8r9rw0dI/jN0cDue5S4SPqM+vkNb/BQ4VRlk0E4+XVknFYC3Q87TM=@lists.linux.dev
X-Gm-Message-State: AB4q+uHQyb/X6E4LsRwWharrkUjIRP1GFiGcJBSdW/Asl+ZY5cel6pGs
	7GaWS4OgYh927UZhVHGKzIkqMt0iPeVom2ZGTbookY1C8I1RAY7olRuBLXi0Lsvo948=
X-Gm-Gg: AZFdTZe5eoOM27TYTqUm5I+DofLigRcccf4Z6ETM9GhW2g2yyD4guclGrEqs/PpAbTB
	VBJsbDEwsh8FDUFyY8JWL1bS3A/VXcXkHwcuw/FH1QXqVivU9AgQrM3CLsIkwMFzxNxQpMllAWF
	En09/3Oy8oNASlYqqVyYD+IEmS2456zgylkfmmWAEt6LEiCX3DZrmGQtKAf6rtiWQp9+9o2X+V2
	Ggv1UHxHLdrmkR6bZZhyXgUU4XPJWrZUSa1IsKsPw0GY56hcmg4ASkTdfNwY8TMntSP0o/83CQ2
	BbWeGkQ4dSAPr5ZNkNs+XjyWDdPa6L24rD5iCjce0N/ANjpexFjQC5zSIESURVuyQlX2OXfw3hu
	Thc2AqslL5u7RlBwJFz2xg1XTW0pa2kFJZHoqKubN1Ki+ohQ/8/5r/Bx0uHD1KWoyQuSNiVceeK
	HuY8BWV9Omj8jl2X52IySZJrKTqWuvKwxDRyz+ihPph+hQbyg6GlYqltmiUwPt062cT+dNM7P1Y
	NcqITDNdWK4PybdIpOR1iUN3IXbNA4a9TUIa0WVIi5DhI+DhpDkBwIid0s2FvdnNcss/b34AKKg
	rVSlsCA6tDWnyjp2wDP5YGfvAePV8iHnTs8/gBUzNEx9A0zWqZK3qQ2iJiNnYb6J1A9eMouyFH4
	m4vVi3Sv8/K63uG5Sf+wNYvvACbX5mgEFXH113io=
X-Received: by 2002:a17:907:2d9e:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56905527b4mr26660366b.15.1797430637155;
        Wed, 16 Dec 2026 06:17:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 16 Dec 2026 14:17:01 +0000
Subject: [PATCH v2 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-sec-acpm-fixes-v2-2-6f20d64def7a@linaro.org>
References: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
In-Reply-To: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

All S2MPG10 and S2MPG11 regmaps in sec-acpm use REGCACHE_FLAT with
.num_reg_defaults_raw. This causes two problems:

  * REGCACHE_FLAT does not implement .drop, so when an ACPM write to a
    non-volatile register fails, regmap cannot invalidate the cached
    entry and subsequent reads return the failed write's value instead
    of hardware state.
  * The common and meter regmaps on both PMICs, as well as the S2MPG11
    PMIC regmap, have unreadable register gaps left invalid in the cache
    bitmap by regcache_hw_init(). When debugfs inspects those gaps,
    regcache_flat_read() warns about a zero-initialized flat cache and
    returns 0.

Switch all seven s2mpg1x regmap configs to REGCACHE_FLAT_S so failed
writes drop their cache entry and unpopulated entries return -ENOENT.
Also drop .num_reg_defaults_raw so cacheable registers are populated
from hardware on demand instead of triggering eager probe-time ACPM
reads.

Fixes: 5338709089b7 ("mfd: sec: Add support for S2MPG10 PMIC")
Fixes: 3a17ba6557e2 ("mfd: sec: Add support for S2MPG11 PMIC via ACPM")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-acpm.c | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/drivers/mfd/sec-acpm.c b/drivers/mfd/sec-acpm.c
index b62372235a88..dbf0fa7bd2df 100644
--- a/drivers/mfd/sec-acpm.c
+++ b/drivers/mfd/sec-acpm.c
@@ -89,8 +89,7 @@ static const struct regmap_config s2mpg10_regmap_config_common = {
 	.rd_table = &s2mpg10_common_rd_table,
 	.volatile_table = &s2mpg10_common_volatile_table,
 	.precious_table = &s2mpg10_common_precious_table,
-	.num_reg_defaults_raw = S2MPG10_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_pmic_registers[] = {
@@ -142,8 +141,7 @@ static const struct regmap_config s2mpg10_regmap_config_pmic = {
 	.rd_table = &s2mpg10_pmic_rd_table,
 	.volatile_table = &s2mpg10_pmic_volatile_table,
 	.precious_table = &s2mpg10_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG10_PMIC_LDO_SENSE4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_rtc_registers[] = {
@@ -172,8 +170,7 @@ static const struct regmap_config s2mpg10_regmap_config_rtc = {
 	.max_register = S2MPG10_RTC_OSC_CTRL,
 	.rd_table = &s2mpg10_rtc_rd_table,
 	.volatile_table = &s2mpg10_rtc_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_RTC_OSC_CTRL + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg10_meter_registers[] = {
@@ -217,8 +214,7 @@ static const struct regmap_config s2mpg10_regmap_config_meter = {
 	.wr_table = &s2mpg10_meter_wr_table,
 	.rd_table = &s2mpg10_meter_rd_table,
 	.volatile_table = &s2mpg10_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG10_METER_BUCK_METER_TRIM3 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_common_registers[] = {
@@ -273,8 +269,7 @@ static const struct regmap_config s2mpg11_regmap_config_common = {
 	.rd_table = &s2mpg11_common_rd_table,
 	.volatile_table = &s2mpg11_common_volatile_table,
 	.precious_table = &s2mpg11_common_precious_table,
-	.num_reg_defaults_raw = S2MPG11_COMMON_SPD_DEBUG4 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_pmic_registers[] = {
@@ -327,8 +322,7 @@ static const struct regmap_config s2mpg11_regmap_config_pmic = {
 	.rd_table = &s2mpg11_pmic_rd_table,
 	.volatile_table = &s2mpg11_pmic_volatile_table,
 	.precious_table = &s2mpg11_pmic_precious_table,
-	.num_reg_defaults_raw = S2MPG11_PMIC_LDO_SENSE2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 static const struct regmap_range s2mpg11_meter_registers[] = {
@@ -371,8 +365,7 @@ static const struct regmap_config s2mpg11_regmap_config_meter = {
 	.wr_table = &s2mpg11_meter_wr_table,
 	.rd_table = &s2mpg11_meter_rd_table,
 	.volatile_table = &s2mpg11_meter_volatile_table,
-	.num_reg_defaults_raw = S2MPG11_METER_LPF_DATA_NTC7_2 + 1,
-	.cache_type = REGCACHE_FLAT,
+	.cache_type = REGCACHE_FLAT_S,
 };
 
 struct sec_pmic_acpm_shared_bus_context {

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

