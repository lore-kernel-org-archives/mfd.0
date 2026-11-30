Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069804;
	b=wzz34kaAdjmkwITarVgc6UicRD1cJJ1+c91VbBB8ki3rfRMn7CIUp0h8rVAenK1HY5e2
	 +s3jGTrHefnGPxTr3IYNre6WgbWkyel1QQeuw9DnZy7tKnl5NlSU9zd53j0H2vIN/tPIr
	 iC0d+ZiZOJIMZqWvb/Z1Xn1jeKZyerC7Jnm/Txi9SadHGkxCFEwr0rtLrJJ2OQPlfpvaA
	 ZGSjjNEZSp/GpZOBx+OWNp1t+ca4TOyfUTpgDfEa8EWovGkTXk7itSfhJ1Ucy8/PW58Ix
	 J3KqrX780jk3HTcqFSSNeZCAWQff3fuhk0CQiKyOtZdFVPkUOqU5il5wurgKw1XOP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
	b=u2L+QYwTznRNuoyNPxdnL8voRYfnScLT9wupezhfPD2XVS9tXCnPwEL3ArwedZkit57/
	 XH/DQOoGR6FHQ6d5M9rWLldItImXqg68jSTCUeReNQG8q4TB2dti1rYTq/MtRQq78Xc2c
	 iuVLXkCpC7VV/Y6RotUxOusipJJBaVeE/5v73WzJunKDvgvxhpH1xfhezWs9lae+XSORS
	 7/e0qtcIlKXqgh/8q1WrQtvc1USA1sBpwE01Y3l6/9EMewOc2N1HPvO3ATRYybKDb10ug
	 pq/4P+yK4IRx2FALpPR9qAG2c3bUN3TmEcFGwUK1VafiL7VJrANE4lTJYxd33Tj5IoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IvZ5Iw4V;
	arc=none smtp.remote-ip=209.85.167.71
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com [209.85.167.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57ADB606A337
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 20:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57ADB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IvZ5Iw4V
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c1ac335922so5542050e87.2
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 12:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796069802; x=1796674602; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=IvZ5Iw4Vbq/t+cTN8d9OTWc2eGsIkGs42v8AV7olRJ6SHv777spX0zHs/J47PsMQfI
         BETPt1RhdjLLAjHduKY2MQE580W1dCQK3FXapnggwLV77a6p2rm5m98bfOAKpfq8njBV
         MPIQZ4dt8BBna6qHQjFUxvXznl4yLJ9vtn09DKsUW7aIYHonlfKCHc32nPp88J82uj0l
         uSwEWfNLVlEh/wHVf7H6TCgw0F2JNseddIsev4d2XHhW9AnAmf5ZEeh0241JssWwK+5k
         i7pDOEVBeHSj5rWMOrVNEhrbl+gZztbV5cwUrj2QAtp1LFvP3fya2+YT3UjzOSeS+Vbr
         71oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796069802; x=1796674602;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOtDCrrAAWbVf2h0Fg3uTz3AouFVd6Gt9ta5M7MGBOw=;
        b=C39CVK2jUxu9QQGGRylRmTN5w2XmKQJW2eEdaf0FZphkz8I62lAsxK5/WUXrU6Tb6+
         kAx3eVDBM3XBysESQvid2D2MD2XZf8orWOBQjHJKxGpECYQZu01ZMhO4XG76GDc7D12B
         zG2RMwg7gv84YbbVsCfMZA8u3/ZUXvw0QTMIjfXTffmuRQWSoUpQEQ+U/q1KBDomsSew
         Gl4ydRThmqS5Y0xCXKP74pDOoj2S/aa7cVhfHHP80JMsKJW3qPs5wjHL023PltA050Tl
         pz6yrkXGJ/RUO+RJ0k1MJDodpUAHqczcfCgdl4zWbbAFWz8W6pTq/82m2xbZg0cNdbbI
         bFMA==
X-Forwarded-Encrypted: i=1; AL+hErGGYH/zqqTiooVFDRuCS8kpRVBSEB3H3DwWjtJfRh0rI4z4hbidPPp/FwmUAY7HRpFiAlY=@lists.linux.dev
X-Gm-Message-State: APuU4Z92tRMzsQXocsIG76VHSSWGzbvs8EpGsI/EXEhQYQrdmCHv93VW
	AQIjhOenze19BCRLm0/nFJCW3nf/O/+Xxplim6tlRUIBlhvreHX++/Ytl03CxmLjTWfR3A3f2eG
	yhi3mltpoXg==
X-Received: from ljhz10.prod.google.com ([2002:a2e:964a:0:b0:3ac:e261:f0bb])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3d0b:b0:5c1:5bc8:ddb9
 with SMTP id 2adb3069b0e04-5c1bc8215b4mr9646287e87.33.1796069802269; Mon, 30
 Nov 2026 12:16:42 -0800 (PST)
Date: Mon, 30 Nov 2026 20:16:35 +0000
In-Reply-To: <20261130201635.3600292-1-dbalint@google.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261130201635.3600292-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261130201635.3600292-3-dbalint@google.com>
Subject: [PATCH v3 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>
Cc: Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.911.g883d8bcb20-goog

