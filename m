Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977923;
	b=ocu9Uty7rqrxfPbyb68QN1peJ5n53oIrqeFFqrI9Y8pghm2y9SHSom0l8SDj3GY0JMcK
	 BmVAATVRrCnMjzTsliMbRXbUPCQuYgAHTN06jmT4KxTjuP/fy/W5Jfg/GzXmCh7KKTfUO
	 aKdzDzZbUnwCe/KCfwCRRUlh5gtCYx4PmeQmfLmD2/qMr0oLpvXt3jwzOE6dEpqL/3IN8
	 ZuXhQAmMUkWAXyYPBKC5C95gI84GJ6NyYm3Avi1gzYmTnFQRUCMBx0FyO8fOyvHGE02XM
	 N5z9VlGrjS+3HT7cPrt7Q6UFOOn7h+c4ZLu6g0vuPnWZMVQVbc7xo0ZzK43vkg1xjdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
	b=XskgWxRL+6KVxVHbnKt5DqIlphj4BpUkS0UQQKYkDzZkPUyQWu/6PIZ1Rx5sAml2uerU
	 aueStL5S0cJmUzE1lE33ogUqdg4JLg1v3P/qSRueC70VqEeF6TM/+DwLZWuJki8enTFx0
	 HjDFaazTxx/BJ26V73GfHpSN0IkYxMg09JpJZyJdsd2M2isvjaVKKfjNJhExYHDRKF3nX
	 l1tefEt4UVRGEkgfqHaofvSf69cK7XzM/Dfz2hlUwImYII8gSBFdxQpUoolIF6jIfFen7
	 833C0c8PiAh37VUJFb75CJt7q0QpxhVqHIl2auCf8UQUm5FOBFqoRPaGWt+LUIFAVQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxF7BlSI;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6705E606A327
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 18:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6705E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxF7BlSI
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso698862366b.2
        for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 10:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977922; x=1796582722; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
        b=GxF7BlSIVFmlztqn5RhO4Bzf6ZvwCU4YNtXyiE+3pGDqDqPBE7X6tvyBHUaeMO7Dvi
         qCvFAyvDuyXKu1iHZ3FvQdsThqetHNWakGD6KER+W+QPz1Er13apxscc8Y+4R371ivVs
         3RMuwH54BYJ1BR8DIXyL8Q9kXq3BIg1hViB/4SYWt2pJRRTjb6LYJnfOpL/ryBMXlEIk
         1xzfK5hvK47ISBiLZnb/v64BRvMyEDPStD+/ZqB/rcG3Uo+Yg9sfC4fPigFHO2QtSixh
         QH1oNFcT5V+ZSntn/2ZSNn06xsbpNe2xOvmo+EQhyqMYrFqnQL0i/Gix94iiSy/CW6jz
         oZmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977922; x=1796582722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YHoUwj9lV8ywpBo5dl82J/T1B/WICq7DNP+hXSjMF7E=;
        b=BcOpz82sf6r4a/4rWmP1A1rlPdGEez5GlXL6h2YxDIX+BmoN2ehqsnDiTzmtIhHYiy
         clwo5F5qJGZ6VP/hY4ttanGMO0KDBHpGpcWkt/rfDkYYMHMw8RD6pTkZWwr1VoXNvNsV
         Gs9g7CDFwKciyHYRLVRol/wC4K9FeA8WW/MYZqehWAqxdZJzMP2cYwl5oV+MdfK5LtNj
         n5Ts/cHHaVp1eCXPVwzl292OhzNx+3PSQ7HMFQOtcs2tIXhymOtwIc81yCqsMLumku7U
         byGMoHKDJYN3TNcVsTxguQMVVEkFbSn2tPZudw3L4y8YqanzexhKnIyM+asApTFPA1Nl
         1r1A==
X-Forwarded-Encrypted: i=1; AL+hErHNkHDLpRlIT5qlvJQgBaZK7j1y9E/Xx6lBEuB814aIKH7xqjdwVyU4GFF8IdOFjUn11bU=@lists.linux.dev
X-Gm-Message-State: APuU4Z/nkylZAH0rgD4gkpQPubBij3o6kTYI9ZaoClbwRyEcjHg4chUI
	+bLG0ER+l9OavW2+Q/EckzwwS1t2D3n/f3LIQu0hD3WYzUqiF4Galhyc
X-Gm-Gg: AZFdTZeOtrLOs/thwgdHpMhIQugSzFu+BOyBX3hfsZquy+VqPmhlQoFhaytNduwvlpq
	yfQQGzy4EWQgA0jpqBaYDYsp7cPN8MtzR1jnPnK/F2qdUerk+DfjBUXiV8gOwIV8vmNbXkQVJN7
	cWhbA7pJnHSix0/Fawhg3mhmUHw5ZV/MHc+8YJ3304lUmJXM5HTlC9W+7Hm/gGTJFT/WrfkYsRW
	mKGqbvvxO9bl/Q2PfrE2+8u/P3CP3xkeoNo411Va2Y8VovtdeBZQT4NAMGMPrXiA6kA1VSvwBiD
	3zany1LOkQjMh6z2nclAR7R5wZWrFvgmWTwjZNO1hzvIFgG/vFw69KPhhM3V23DxXO+1jBzm8vq
	qNiB0O1yNepV7XHt+vbxZa87mcLXZqpSn/6vHLMb26Lrl26dmTW7C+76MWRtDYHDhgOL8ojDbeO
	OinGNK+tClfErsExKJgII99LEnUzMQ9aBOYoa0i88qRfrY507dGVCkHzOW2JGLf5Ptkfo+gsUVw
	mGEFi3t/a3O7Xdt6oGCCxg145aHi/oC7yE+mV20hUlmCZwYKJ3EIIx7xSgYRpIsPdhsTMJL4DUs
	hmuXEqGgo93q+HZ40zQLHP9WYBILYNACEgha4Z4hmT7njWR9x98WuQUcSPE3vK47kVHYih+ZfeQ
	cahITkbP7MQ==
X-Received: by 2002:a17:907:7295:b0:c51:c6e1:3cf4 with SMTP id a640c23a62f3a-c51c6e14021mr953097166b.6.1795977921670;
        Sun, 29 Nov 2026 10:45:21 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:21 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 2/3] mfd: asus-transformer-ec: Add separate configuration for TF701T
Date: Sun, 29 Nov 2026 20:44:53 +0200
Message-ID: <20261129184454.183355-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

The TF701T has multimedia keys (the asus-transformer-ec-keys cell) handled
by the pad controller, so it needs a dedicated programming model. Add a
separate programming model for TF701T.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/asus-transformer-ec.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/mfd/asus-transformer-ec.c b/drivers/mfd/asus-transformer-ec.c
index 2f575ecb4f58b..e74c617e97668 100644
--- a/drivers/mfd/asus-transformer-ec.c
+++ b/drivers/mfd/asus-transformer-ec.c
@@ -31,6 +31,7 @@ enum asusec_variant {
 	ASUSEC_TF101_DOCK,
 	ASUSEC_TF201_PAD,
 	ASUSEC_TF600T_PAD,
+	ASUSEC_TF701T_PAD,
 	ASUSEC_MAX
 };
 
@@ -400,6 +401,13 @@ static const struct mfd_cell asus_ec_tf600t_pad_mfd_devices[] = {
 	MFD_CELL_NAME("asus-transformer-ec-led"),
 };
 
+static const struct mfd_cell asus_ec_tf701t_pad_mfd_devices[] = {
+	MFD_CELL_NAME("asus-transformer-ec-battery"),
+	MFD_CELL_NAME("asus-transformer-ec-charger"),
+	MFD_CELL_NAME("asus-transformer-ec-led"),
+	MFD_CELL_NAME("asus-transformer-ec-keys"),
+};
+
 static int asus_ec_probe(struct i2c_client *client)
 {
 	struct device *dev = &client->dev;
@@ -438,6 +446,10 @@ static int asus_ec_probe(struct i2c_client *client)
 		cells = asus_ec_tf600t_pad_mfd_devices;
 		num_cells = ARRAY_SIZE(asus_ec_tf600t_pad_mfd_devices);
 		break;
+	case ASUSEC_TF701T_PAD:
+		cells = asus_ec_tf701t_pad_mfd_devices;
+		num_cells = ARRAY_SIZE(asus_ec_tf701t_pad_mfd_devices);
+		break;
 	default:
 		return dev_err_probe(dev, -EINVAL, "Unknown device variant %d\n",
 				     ddata->info->variant);
@@ -518,6 +530,14 @@ static const struct asus_ec_chip_info asus_ec_tf600t_pad_data = {
 	.keyboard_mask = ASUSEC_KBC_MASK | ASUSEC_KEY_MASK,
 };
 
+static const struct asus_ec_chip_info asus_ec_tf701t_pad_data = {
+	.name = "pad",
+	.variant = ASUSEC_TF701T_PAD,
+	.fmode = ASUSEC_MODE_NORMAL,
+	.read_size = ASUSEC_ENTRY_SIZE,
+	.keyboard_mask = ASUSEC_KBC_MASK | ASUSEC_KEY_MASK,
+};
+
 static const struct of_device_id asus_ec_match[] = {
 	{
 		.compatible = "asus,sl101-ec-dock",
@@ -531,6 +551,9 @@ static const struct of_device_id asus_ec_match[] = {
 	}, {
 		.compatible = "asus,tf600t-ec-pad",
 		.data = &asus_ec_tf600t_pad_data,
+	}, {
+		.compatible = "asus,tf701t-ec-pad",
+		.data = &asus_ec_tf701t_pad_data,
 	},
 	{ /* sentinel */ }
 };
-- 
2.53.0

