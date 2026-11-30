Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=OkNZxvHANx+rQgFzts5T6zhLtUhFh0wo8dqcC58CGUYYBSD+aqQr+5q9cBR3JfQgscHT
	 tiCWIgxcrdVxrTb6xAGMhdTfpreiEPxkzTsD2W2c2tETzyOmvpvGfR5G3suBBUOG70Lg0
	 B3pVeAW0CuGQrtQZeqgwZ3GDRLFNIJcfFV+W+mKwmdreiPOd7K2ahdsSUxMybMbwOTDSJ
	 L32qFes1ohHX25/h71VgUDYehRPqjaik95iSwzwk4KaPIQzVJKqW5MtTgRjzZG3UvF4JA
	 br0umEXF7ByDAAVAA+4DxZRKucg6qY/L0DsMuuYe63jOf1EnhLRMUFAkyKdk5CGcxWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=IOyK89Ir0Jlg9XFMHhPQGvej5HT/d7bjwx6Ds5Jz5/nuLTqFpFGzCIeL+g4hpzd6ieoP
	 ih2sUiWj/a6HzzglJCW70MVIpAwbWUKCCHhHwNbVU/UYvTAxtJgx0srg8zmkqnJGr8DVQ
	 Rh8vmmSJZBj3It4/Bj/9w5LQJOwFNN7Rukz/J6oGGCoGoERd/MIoiNNJHgIHMWUiMDhZQ
	 ZLAlTO65r485aH2jGormceQ/bP2PDKg/N4rBCe6p0jn9L316lxNqRlzq7ATXrFiDRYE5g
	 wrHZTf8bufgRTs0gF5VYHKgQu6YY0WYr6LimmiPr3BDJOQ+q9v5kcYIy41GqhS58Bfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="flPBL/cW";
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A4E8606A329
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A4E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flPBL/cW
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3ab4354db11so105504251fa.1
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=flPBL/cW3E+6zweCvXL1rKNeYtRiDM7Ntd6DLufQspr+uWcoBtUVqOCYjVOT36DHhr
         OfIzJzbUS1o/P0iEBEb1+6/cT98EWeOUBTyP78U/MZl1vSEs3uoZ0x2Ba03nLDcwAvsm
         T8veg6FH0SGilFrub0ecvxCdusdBEhFQM9CeMf3e7lAhtyY6PmaQi6spDXO2iOGocz0O
         KL+n9e598ZvoxlovMQzpvg9oraIE4XjwElb8ct34z+c8J8q3c2NWRQm/UXAfu1xvz/DL
         mFyoTFoX40j2kucumaT0uMk+52BKFd5nscLSdHx7sfvYhxriFGcECq4AccHnj1Glwo94
         W7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=rgvnOlJEz9SxdslxMpPVV+IRXOvYvblULsvEqW3vBEttq6UeIT9DGO+Zl/rhUq4HdF
         tOntoUzXC0FYYwXseN8r6oKpQnTlx+hsIlRxcwuYUg+++A+yn7Oih59s0iuNt+f4l8Mn
         acXyhQXRPg+0iNqDkt16gFBaFM8axcQf+3FjdcsE4L5y9EIAKHhmtznLYU+/QqpwFW2M
         KA9Y8kKh2ibCE/Rn5WGsriYuNji7ccXenpjYAbsiRc9fpy4HILzyGktUCB37FkxBGdjT
         s7wPZoYoBgEbKIs7izzY4JUxXuZysXBTIm3ODReU9ekShze0QyiqD1cFGddVz2wLeKXP
         uddw==
X-Forwarded-Encrypted: i=1; AL+hErFhqZSyIoit4MAtWN03I2Jx/MYIZDMo1xkApdti1wMtTXVjfhjANdQ6L6PXFk9UbUket3c=@lists.linux.dev
X-Gm-Message-State: APuU4Z8xeRUeZlIX19oRrNtPPaAsdPtaD0kvL9gZUPd3rNDaAeuS6qeU
	geWctMLSSkUEdcmlYzBg+nUJ316pEbgiol3z1laDOXLxkbM4DqWuRWk0
X-Gm-Gg: AZFdTZfKGPVt1KJsJwkVewjawqLZFxwArk8/itWNdpw6vsF2CqIIfOZL8VUKwUgd52z
	1zl47dZez4uAfy16NsVv648U4HoAABzeanM4J6iYmYNuZvZQTO4ULCR1ZbIOuQi+s0kt1DA4+BD
	xLdjt5vcHQGcJT67mDA51/wOAqu1wUnS/AUkYicweJZiNYj5MENJd1f4uxVQdPnoiCN9H7uYEql
	mSOxQm31DqL+kV+yxeZyuTcTEKqdYqikPY3WwG8BPn6JqLj/QpLeg7zvgO9L4VEInMOtFZvQb/2
	AuU6FaLypduXFCZz2KDcgTz2AZ9Gzo3gD5KJJSdJkMBn/bPn03ZUWr3T0zaC2DaGGGtRnc2W1kC
	Q3+4OsMXteSlRkG7zoh8CCaTWfdcNmws8Mu7h+yzPTp9stbpJ8X687UBMQddakaKqDbQovuna0/
	u97bHthpq/27xzx24jOrqCJIehta8aoD2BFbuhVXpmqFtCPolmQO7KnUjBUBYCBHtk9+nDriR3E
	VHltNzBhi2pfv5Xbee0k8qwq5+RjzJJESCoHojdOIhD6hH97e2xn6tXuX2KoeBK8Ku8tXyCPIH8
	by1fl7dRYMWfph5XpuA9PbYoZa6X6PfnFCHS6EEfTq26aeLXMv1NXrRoh51xoSY1T0uwTBKP0NS
	+mCkZ93z6IwRYZwVK3HJB+71KkBnJmDnRmeNurcE1MrM5iHy+qhHuTZ0fi7n6+IbXLv8VPmKxs+
	2egd5RGWs7FZgA1baYikS/PbQMwAshHwc=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
