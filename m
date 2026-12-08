Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742120;
	b=zat1USsK4xC76IGRvOCfZ9vR7PEEj446/DmfVLznABUEuc+NeQ+brJUOO2y+zJFFav3D
	 sGrJcKu9RGpFVdzvbjvDntNUdKKeatY05DJCK8VhszdVwlNlEMsoyOec12mVfgQPJt9I/
	 M+zQdhLQ/D8ZxYQLAncBJ9H49wgAN0JbweIunIpM0VoUB4aePcQ4rUdzB32nNoRo/iITx
	 qL4t+QwZ3IXiktRd0yP0t2sr1fiSSZ0deS1LQ3Zem6Hnr4oog5P6wc04CzWjVm1euUFQn
	 cfRS4r2JA/wmsrcoMhMyyfS9gepU0kw/N+2SKDlrihxHpWZl8KOzBvUrAKYkitlEfNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
	b=SkynHIJmmZWtyFh8sK4qXjAScNVF1TjKaVZx1iuw6dOVHyLDW/3CkN5gwrzp1bpWEYz0
	 rpltZ1ZFJDMmXmW/Hl70Lvd/Tscci81nY4nwVCVF8EmNDPK0i35h2x2tt79ESB62OEIjv
	 MpRXMLxr6q47e0mybQqZdQuI7sFgClPpa/R2R27m1ij6FxFgMk0EyvwWma1UouR/wpmaC
	 C4unOn6vpJTlCZxDOhmpmBetwFTi+HXAtmZ5axlDN+uWlRW0bVCne+P/Vs7H0g1NAjfe+
	 1IJX3voK7PbL3CF7Kpddbh/rA5u2g4TsdH3J6qbfYzI7KhpqYEMHKXkEnMEzJ90jALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npmplSeR;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF09606A31D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npmplSeR
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1594714b3a.0
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 07:02:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742120; x=1797346920; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=npmplSeRCRr0U3sU/YgLbGPt5CleK7iRYKevVSzTH8If8il3SZHuR8Pyp4pQ72cPlt
         3R/i32+Vl7dBJFIzIPaaKUpoTqaukwthXaaHamntfFRGIFWWpXKnlK94OLqf+y7Rj1Ap
         FPs8elKGVlqKvZUy4C79xIQcicmDCI0h5cXKNiK/ecQGWFQpDnmEFD7eIUv9ftVED5Bd
         hvj2fGNS/Vl4FHHc8UoS11VNgJj0YB1O854M4XtDVo18afAp681wTcd7o4CYSunNBN0i
         ixrv2H+mXC20BB5d55Q8rgC46W9VNB1TYPoNpBva+vCCWfCWgXFBg6sBB2sAAVBW8scv
         z7fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742120; x=1797346920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoGKakEK7WDosrAW4ssOg7Uyi4ynwony/Ca0/sf0wes=;
        b=RLodPoTSQX6u30IWxgcPrmYbXWEXmnXRCZInPP+1vT2RqwC52puzMDbeRE4eFeuV9R
         g9BCcO91OiPMyQcik7G5/3lVgDkRJdm5pXYV0VkVMc2QB7a7Rt9o98o/M/YnjSZ3n11n
         Q5LzXqBFUdiQiNTUNI/Tk/DSN6mJO3rF0w8wHUX9RAG3GYSObBxkOs1fvD5uI5nqRwyj
         sWcr4D/qb+xVgzd44uZuTh6XVvy2YkXBs5l2ROgBKDO7CDVjGe3ZWB4AHuOc+B9DLDSX
         vHDFUUj3ZwSgc/I/Ju19RghW3K51LH1wHvzVo/+b5YqUWvOyIZw3P9tCsdHQA66czyT2
         jdnw==
X-Gm-Message-State: APuU4Z/s7s9tTdVPkUCucR0am2X9savE1Av9diV+UOQG/6Z0IdBJ/2LU
	wlUe5Wnm/XH/2Cd5cpjl2vOFjliArCKQTjSAvBKyYtyo2xMKSg8dP0gK
X-Gm-Gg: AZFdTZeeyaGupcR5i2pEE0kj7Iz6554rhqZCTpV8DZuALEN4eUxeK+W9HeyQkez6BlS
	Jfo/KGX98zpRRt+XUO1Q/h7V+jMqPLkcpiP1GcxbNxaX/J7U+0FBykX5290+jjCx442pyA4jSU9
	r+MZVRuCcURPdanSpAGEkyiaVKiTjkIglM7sblsKHPbTVejOYbaCjxjHH1OK4Oju+okAmYX0Fci
	LgFL1sGNo1JyAALz5vclqyNX5pnT+qFtX9Ud2PgtB57nu6gA6moyXhYVzQot45UME6D5yQl4qgJ
	ZI0RnhpaxgL8Gt1d/F2nIoFJS49h4D+aBYD8YLQdMcfFXNAG/7Li6/MQQ4Da4n2MH/ZRgQY/FIe
	46uqTjYr3Q1k+LgwaGluiQNS2ZQJLI2eMH4BhgnkApnBlhwBoDVoyhAlXKKSFy3ijWUTru2z7Fy
	Xeb/pMN2R4QJq5rStQFPHBySh77QBogELQ0HJxZjjN2nTUFLDYX0XWUKbvxttU7nfl2bsEk2y2A
	zLpZQRpA32ms61geKJtTi53OTUMJfhLpaI3leb/IGbkbhdRihoFHtGKtMTJf90vrr3KiWpmPjt9
	bulPxZNCW5IXindlSyFgFYLkNhcZci6IkxpUcDKtn/DNSH2vNyFP52Kt25Swepp3dqVgQB0IGq5
	ch6l2Hyy+N3rUCQqSSuL6fsHAmDPFSp/+KLfbIfw=
X-Received: by 2002:a05:6a00:420c:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8e2b3923191mr5470559b3a.16.1796742118332;
        Tue, 08 Dec 2026 07:01:58 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.01.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:01:57 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Tue,  8 Dec 2026 23:01:39 +0800
Message-ID: <20261208150146.591931-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a0193e01486b 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1617,6 +1617,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
