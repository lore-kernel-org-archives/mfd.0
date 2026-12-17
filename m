Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504960;
	b=tKFVlHQ+9EQichJLYT0NREDCEdUJCWwFuXhq5qKltjYKoyqhtSZcJfcUtLm2owXpY9ai
	 K0XfDStP0gO18QjLEeaHEghzTLRMe8Y9Z0PfzR8dPBTwoVo5li/TtNHrINFflOd8lhNrG
	 mLEoZU8k46g/PPSUqY7GZf2Z1pkXV8mOrlPYPdLOeNbt7jrhwFRJDkTtX8gUi4Oa2cV2S
	 eg/3bx6Izrvj9xYynBJqCUkpMI/osHu3L+Q77RRsZ69Z5k50v4mdcwWL8TYpys8OhwXN4
	 knT9DMcMsXAhYF+TLLoXgpX0GmTt1vJ+HR8VtKLjLLchCRGtKsuzeUswnQe8vqRkMrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
	b=f5OjwkNuc4KKrC/UBxq1IsmIET0fGCCJEA9Mtl7gYXgyqLPxqJfBoRbwaBG2itPz1WXY
	 +fkpFAUcI17LxBlMGShV2c9Ur4Gxxv89SsRoSvYGurFuTFEchxlRqrAMZYYUD4nyrDEhN
	 cmxRPRrMexR3XqjkKTzZjWh+o+tBvbTn6UF4iKvErwJ3S8fuSn3ELFPFoqsoQ6WsnrXet
	 Zkf3qzW2YU5qaRT9htAyznueJuyYPRoW3qE2XnQzWxNZnB032G0YL6Jjj8P/OKBImCQg+
	 hdxdfmpeU7DaL2YUJBMgJLEKUe/CPtXvJUXZCwtgpnBBau+Rp185z0UgFHfW6jjDfGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bNarDFMi;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE52606A681
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE52606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bNarDFMi
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c94d1ef71fso576909a12.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:55:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504958; x=1798109758; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=bNarDFMir9SHzQn1AgiVnKP0gF/kfJ4ssIfwS85yK1J/8rcfVMY43/Bk/uLYZf/kFb
         0WqENkGEKnige40i4ycfl7pSgLzyfryDfEBv+ysXIPaymXvDDgvIj3QQvA+0X0Tuak4g
         ONK56vPK8k/GEj+y4INKfhqq14b+CGw8FQClcHElNx245cJFQQFNYjUOgBYjc0t8Uq/u
         c2vGLU+AVPafrjNrgh8vphSijamBjRAZa9Jp3oL9flgPthbULzbn7KCbbPQOGGfA0pS3
         UjQA2SVQZGy8UFbMWhYJsMF8SozUkNPx5yL1gLxv9NSphdfycRiZFLsdxO8mkc2P3gR5
         rpUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504958; x=1798109758;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkWnq4oOK+NMsF/YgSJFxr0woEd6ycmzc/ehHguD+NE=;
        b=A1f71dhci4i0PAzgIhlezr5+57LZMkgqBu62jWrtUtspDO94UdOHXAJ880PedhasCt
         5SkeFYejCgvrD4pwb34LX44XTaEuuz2+ViPQHOlE7bHnh1nginLsf/LKIVQwnb3CdT01
         cDPI6QfwpYpAzbKTSAdNm7Dy7op/vml736sjAnrMx3/IPNBNz0xbvqFvRxcmFL0tv3WE
         hv5a126YFQAiva9LNvXcDcCK3mUwC2Gzdv8Nt9yVigdG+/9faKS2iMgEmkW03LIyY8st
         fvZ7Nfm5yZ2Ub8GlKZMTYYAIXLBf3vpTXT9USlgCQqSbHqzRr0Zu1KF4pweCT7Q94JmD
         wMWw==
X-Forwarded-Encrypted: i=1; AL+hErGlq0HI7TXnsbbmB6BGzhYm4qOgpBhcjrHy0MM1rIzK3787h8tkA7gpdKeCYOGEQCl99Ro=@lists.linux.dev
X-Gm-Message-State: AB4q+uH4VWC95savXqdohB+wdz5lb+1b0ef1zFvT4E1XQu64zzIlF7G5
	iSXcpRl8aH4Uvd9EQPLNkiDkd1qzUJ+G3IFkniMOLJEA3JNkkpIC1WPzN+GU234gqJ4=
X-Gm-Gg: AZFdTZeJXlYRTslxOJPtjunoAUEw4+CjjvBPLARtmuW2WUqSkhmHuGeylaVxdIxfW/C
	Ux3oB6HjOtnDiwf5RjE7KFi8JXzHKGTaR+pvY7WsTThbK3Ct6SxqtzptRvMvQje6sPsLNRadfQl
	F6qQCODJOo16VplkYdv7cbMBMUxokQWcLyd0sf1JKFy4I6WFI31ES7OwBu8mL0Tk76vQLVpkK4P
	Ez+yNPX/H3SH3KSx/mpAtuXMNkLtMVQLJw7mhkIvPYnPlyDmYEgpJZfBhHBk88R4bQeg/JYMcoa
	aB4Rg+vbFork5mA3orJwfUBVxzP96d5CnL1g4LsaSU+4I7rceinTSjjucupSjfHlmjBksF7EGOB
	bb0V/pdYh++NbwBsRuWn6rd1VvWagH3vL4RAZXmTsJqLz0Qex2USkR9bx1nvgpgOtsIa9357e5o
	uSbfB2k2RToVxZcdUl0tbrvFZLl4v9MfeiYJPAUN6XPaxPzSxa9TEoMYYctgyJsKv79uL34FMHS
	FuhBFleB+wVmzmk+N3eLUQ/GleuP/zr0VYksrKqAeO/CzZLbwGt3bBte50GFdH1HvJMGhv8ayah
	4qW+bI+hxrzRpkGmjbAS2d9W07n0Jx/78A/MKJBivtz546LamYXugjfZIIgq2cweHFu+Qy1wIHo
	HitCh+oXM+c3JlquvyPqbaV3Hni1aXyZkrMCcWzY=
X-Received: by 2002:a05:6402:3717:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6cb35a51eaemr809451a12.37.1797504958349;
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 10:55:48 +0000
Subject: [PATCH v3 2/2] mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps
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
Message-Id: <20261217-sec-acpm-fixes-v3-2-4eb28709fbfa@linaro.org>
References: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
In-Reply-To: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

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
Cc: stable@vger.kernel.org # v6.19+
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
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

