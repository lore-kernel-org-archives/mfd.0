Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704853;
	b=WGxDnUWLfaLzrhiIDJpRW6BVfFYTMPb8jJ23pLwwt5rBTMBgCbadGKv+yz6qzepOWfx7
	 W0YLNmeU1Cwmw9ANxHtaIiEM0ItVTb6z+bqm08NFfEqiM2jHXMEBOm7Yc/TuzUQuY6aaV
	 BYQj8nsstLRbeO22q6ot6Vk4M//ru5MXVMvdyBTaTVOSkKpaSoCkejAIud/P4fTnxBNWB
	 pFUdMavD4tpRrW5fCUGIAtBNZ8UQdkHFDSaiBU/aIJmUBp043LVY8Zd2l5vjpJAVE2tcv
	 SH+GEKrAisdK1QSCq2/BzZ4OgYU9QiHCDlpKU78tCpitr14fEddskj5CCA/FRqZ6c0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
	b=N4IswU7HXrMWfaXOl+n2JFawtGcDWPRrAWQxcDhA/T+mOPsgiMo0iFeTAeVee6/6Ho7A
	 08A72BL5hKgwrqvk5U5r+K9i2dxE9/9+nzen2QWHI2+DctYFGWJU7FDKO2pFQ3SlczTAK
	 tkrJ6sGSemETbohK2k+n+SRupZK/l3XNFE4B1pQj3dQF+uxz8pSMGWNtT6IPyrpQprS81
	 K2KYXswekaJHKUiwA5ah8AZ3pFLe5HcxLgy5qYiGTN874tSmEg76JfWcFUzzGwFEzw5LR
	 xBg6rHSTbYmKg0kKm0zseVcAQo/Stx6oX9Ujl8IRXUtCicbDWeIwh574QsLJPlSe5sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=oc3UaPov;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BC9606A687
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BC9606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=oc3UaPov
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso6745261a12.3
        for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1798704851; x=1799309651; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=oc3UaPovJRJtL6vOpLh62Ld5hygiskvO/47dTn4pgdZnu4EhtZhtMpOwcgMFbc/HtB
         2c3WU2Fd0Uis3H6+6gwDZsG11Q1nzqpEJTb8ARZ9k2qOeYNgKMn5MXjsDx/6JrW7RyRD
         cdjola7gCknVrxuVNKLWw0x8wN/M/j305dqCe3Rvji3bkyHkbv6UhxiQwDSyYSBBKHLM
         14Fz9BdAG+RH4qC89zMIEsa1ygxpZ7DFLbfbS1SSQXoVOt+/8xJo3tsdfi4o3jpTRvyM
         PMxjCW0JkQ8OUWgYdA3sbYuyLTsgUafk14fg9HeVLmtRyjWcX8BR/QVYzubyn11w13QX
         8mYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798704851; x=1799309651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOSx2s2hX7yE0Q01WOGtjdaQWdte8nKceDAzuhNwxDE=;
        b=BwX4ATeCIkelUHn9xPfhjDvLCtI0ao9mBys/Wq4dWWjEDo0zxTXEqAgxA3jQZMHs9g
         /vFcdVVQ4kCiqp3WAJEukROJKgztP2mcqWC0CUfv4NnbwqnD2H5LJzIPag93fctyCmpP
         2zJfUn7iOW66ciZzitjjoPh3WyLVGC6b59DcnoMbiB30WV/56zJev90/N3+yVpGXG3bG
         iZDuQnvA4cwx9nPh9Oy7gz4uixSzt6vT42ADpfGMY2dA3jRV8savxmpFrZdd8AU+Idfv
         hB9W1J7+TjSzIc+dj3deKoUMFMnmyStg5paF/e5Fr3mWn05a41YiOIEpOsD/w59qrJlq
         j3Zw==
X-Forwarded-Encrypted: i=1; AL+hErHt0QapYutp6ht0gJcK35yg3VP3rXPdquCb3jFCDpQhR2oxvkqjJjxFvS9Z0oF7N4McWY0=@lists.linux.dev
X-Gm-Message-State: AB4q+uF4E713bm3Se8uK1PovTUkWvNlhyUW1k8g6UbUwQ6Qe1ULbUHZS
	jMekTXrew+ZhNQXEwiveQ5WjCmftmqcAwewRLQYSBIRHWqx/XKUklPjzWgWwfa2b2s4=
X-Gm-Gg: AZFdTZekN7NyEwGJGdv6jNYJr9YzKpbjxvY4oUtSDEG8WkYfOTZs4kNHrbIcSS9x6xZ
	2oj4+H9u4NdC9pKo7BamDQEDCaiwCfDn8WIoebRBuc0T+47WMtJwoRzE/eWM4Zq5l0Sl7FlJNcD
	+Hsu1nTqGF19+58389V4AXKCT4C0ZC1SEjpUQDUqZGKLUO5xfEiY3fiw/+Cvmym8xDHdOEy7IzN
	FjIWMHCO77ENvjSQVve170yAGQ/1J7uNy4NavpzJDKYrahRNcUnbmnBn7UqdjLlJ0GWxFI69vpg
	UAfS0ux6rna/Sez8fOCfmYrfTKgzbzdI2ymVgZyuidRHYGqJ5jE0llgQdm/5eGOA2QTv0M4umCM
	pKamuQTAtnd3HW6moPOboKpht0ghfV2x74Ji6SINfZpX4G6KIgTtCeEfZCCIOocxukss7Zl8iBR
	jNTNgMmb1evhMn8KqMbhsQ6KJdYwu9cI3LjnBUCMdrHJAfSiOGZfJCUp+OsHjZ86e0umX9zBWqV
	BRfO6uElTFf67bVmQPxX4TC54aJcfYHlmmWX5rjJieGAsz3QQEnpuXxClvV+YWoEldi/BNwBfCA
	YUlfb6gz4pkcs4YhdEbbFIYw9g/k8MLGDgslhgNeL7X4W6inEVm6yyVNwGCQo9oCYsDxO67TgLI
	JZTztwPDIedtigkAeYrkL7kH0slclE6QAq1y+zmRSCehKcooQWNFZ+y+XG2FL1zd1eywzKd7kB3
	PLSrg2q1uxIe3s9qrU
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr11416278a12.2.1798704850964;
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
Received: from [192.168.178.182] (2001-1c00-e691-6100-6de1-3f75-7d2d-c7a9.cable.dynamic.v6.ziggo.nl. [2001:1c00:e691:6100:6de1:3f75:7d2d:c7a9])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm7944469a12.22.2026.12.31.00.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:14:10 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Thu, 31 Dec 2026 09:14:01 +0100
Subject: [PATCH v3 3/8] dt-bindings: vendor-prefixes: Add Pixelworks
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-px8618-v3-3-6d62359c07c0@fairphone.com>
References: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
In-Reply-To: <20261231-px8618-v3-0-6d62359c07c0@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798704844; l=888;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=vEtV52/8F2sIlj/b6nF2o5Ncaqw2YKh3e4tsnIC+U1I=;
 b=L4SGe7MI7fpp9dvhgpWfnG3T1dLx/2fZOA7tk+kQagjzh1VxUTgQNDVbT4FPnzAGjbDd3XA1e
 O48CzvwgrdjB/TahtDNCDvDcKgODOjTKsUnf3YJn/I4/sg+GnVbJT+E
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add Pixelworks, Inc. to the vendor prefixes.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..ab4b09c75538 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1363,6 +1363,8 @@ patternProperties:
     description: Shenzhen PineRiver Designs Co., Ltd.
   "^pixcir,.*":
     description: PIXCIR MICROELECTRONICS Co., Ltd
+  "^pixelworks,.*":
+    description: Pixelworks, Inc.
   "^plantower,.*":
     description: Plantower Co., Ltd
   "^plathome,.*":

-- 
2.98.0

