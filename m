Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730966;
	b=V3Il0JT72wEsilycYsgJoZ6gCD3MtsHU2R5LDkLzGVQqhKOzkPU/CG0wgIaue7XB+mRd
	 n+HpgOn5LSakJOM40ldF60PGrPl/9TaEPA38CbmI5JN/jQknaqUzGtldzjgAYYM6PI3+h
	 O6418KI/2ug8jgYVit+nD848RQIAAIUPU/4a66v6ggm2rTjkce63OcvRdY5f5HN1CN27t
	 s0Ny1Aw1+nd/eq2y9HCOKSYH7OnCE/aYfTpjuDYIQgJUD3r6DA+Ko/gx8FJX1WnRtoeN4
	 EbsZseeeBfNDJh51fDjCvIZqaoPh7kud1Pw2sgHXrcxyY4k46jmhxcvQSFaV9WzLigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
	b=L4RF9uPkIpEzBaIVhjXT04GuUe4RGGVeQLB2rUAbTOjeX4vLgQrwhYmdYUW/Vv0klE9s
	 io8m7LTO6XFGabQDjhCTOK4nwj7XMarvzTjXCjX56oD+yDZ57YODkeqNZ4DxgDdw/CUjC
	 qaBVef1EdYr9DLSW3L+/nExhsewTf2nD8dkssCa0pGb7BoITem0TyhYmEDblFf1KRNEun
	 ybNgUWN4DIm681g63IuaHKX0pJQkqrVtGim05qgYubKyFE4dWsOH7ntDpwdb2uGr4j8+O
	 jO+AxEiz3naHpyxdwmHfG6kNAmZhPXwLNNLMoy3+Lb7Z1MvppcJE/Zarh0XdxY71xJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MurYCBX2;
	arc=none smtp.remote-ip=209.85.167.71
Received: from mail-lf1-f71.google.com (mail-lf1-f71.google.com [209.85.167.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AC1606A68B
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69AC1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MurYCBX2
Received: by mail-lf1-f71.google.com with SMTP id 2adb3069b0e04-5c39cd145d2so1121291e87.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 03:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730964; x=1797335764; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=MurYCBX2Gt3rU25Uiw0EJbW6xGa2hVRxW0t+45Bs+ShX6z4VWm19A81bBmh9GQhdvo
         qfLcAwnB6Str5x08ShwGb6HZhvouRfWnrVOrJHqoRL9dOqfPLriatwKgKhDuv8/RPzye
         D0ZEYOHXANzWog9rV1s6RGMz+x8rCDjv5lPTSMXejKNhYdackju8SMPsoaYEv8p6mKt7
         y4ze3K/a18Kozl3xdjUi39tGXt6d0B6TSRNQsUmz6B3WmBSeBODeiRImCd3UwkqEgTZ5
         XjqrdjzJRrcQtw4QXtaaoRDwgDQHIj5NFrwZ3Pb1GBWae/8P8t5wpLfs1Y5yh893gKK9
         081g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730964; x=1797335764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=1YbB7/oBBtsoQGp722XKdf3FQrFZox0wBgFzwNp/yv2OHCuldik/hDsf/KoglxJ+6c
         /JqZZMoQF71uoXpL6MHyosYUWtRGpvSgv7hCQZ+nc+XzyHh7u3YPZ1mI4Ts1sH9sFl1Z
         cDbjTjl77cSWvbaCWNAP2CmOQNL6vHkwka/cg6Q6qnbPpP2wrZ14BeVHoX4AbMHsDhxo
         m4vUbr+iaMWkZNFsjDSBSidOUCsB9EuJiX04en8gYOUkfM1fSi1/Z9k3rIZQv+c1+ki2
         Ire+J/myD+jjt/vLOfoLnH8KNGdobN/7TKRT9oL3wxPKqTQmxJxcuQWi1vY0np//tODQ
         gJXA==
X-Forwarded-Encrypted: i=1; AL+hErEt0iLLjw9v3SmsIhCGG6Jcn2uDhmeHBeqIknSJ7CzIR9MkkptvwtD8TvW8S7XxdftuE2w=@lists.linux.dev
X-Gm-Message-State: AB4q+uGtYWLqzLNwu3SQ2p3nlpOcoh8uwSUPNeBSeOb6dgIHRyGK7R4O
	GTQRGh+4tRJ78fptb9tIqPZHSQcBjgytZVLKT9bwGJSuNwIjnh6Q5F7tezgm+droRnfCaHhPb3P
	pcTVapGMEDg==
X-Received: from ljgk7.prod.google.com ([2002:a2e:9207:0:b0:3b0:38fa:6bb2])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1112:b0:5c1:57b9:90cf
 with SMTP id 2adb3069b0e04-5c385f40d3dmr3289387e87.3.1796730963408; Tue, 08
 Dec 2026 03:56:03 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:56 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-3-dbalint@google.com>
Subject: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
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
2.56.1.987.g2ec0ab4260-goog

