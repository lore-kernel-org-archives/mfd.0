Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914823;
	b=orFk1pvlJ1Fno3tuDuXVonrzxz7tvjvpLGIkyxXVLuPaG8HpM0zRZN41CCxKvPBDCr8M
	 PiQ3SBtkpFbpfvaV66rFnplWTdGXePUCowHntYvUJzoqznJe3Eid4LcuDk6hJ/WoXu8C3
	 w0mzBpZyZioLOh6SCRHXEu5HMYQZy4PdQzUbzzGDZ/ov9J2jdJ2s17oEi6CvPz36CMN48
	 d2q18CnLXCmGpTG2y8xtFIzxCfZrNVOW+VbrguljNPwrPh5p7jhS7sWaBszLflq4gzgYY
	 oRiRSgYJrmQmxvQ5/zwP6Q9QngJ5hahrZinMB0w9xDc6LSapEVJsBdYgQVMf1zneRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
	b=SOKu9uLjk5Hpn5NPvId1/La3UEMM2TFDc4qNAcM8VcLrsPuZT2LBJVTFJRM99Z0sUOW+
	 zbKpVCmGtND4ytTvIG59Rll/p36rLD2ZhW7YaSmk8UIfQK4TTK0gYUwM7fpC4/72+LxCO
	 BJyNwEnAei+iRVIwKBRXzs4WEGJprFPv7RHmrVwT08vk57zintAFnDdhD8q4SDYtEKdx+
	 S/NlktGUDwGiysTubjEu6+1xzBG8H4jE8STPWC8k+z5v2Uin9lOCbqikxn8puJflNPsvf
	 rVNQCjSHirYtnmlhusooWXK9wb3T39lIXrTlHs3CmdCtmxyQ1SIl7Y+sHrdHP0B9uGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVpN6x0m;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 160A5606A693
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 15:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 160A5606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fVpN6x0m
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ae1da332bcso366017a91.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 07:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914822; x=1797519622; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=fVpN6x0myB+8RZ2iGcBCjB31ux0MwMXQpqoYWp+tWSoX1Hy5fG+2MvFJooZBGZd2qu
         Fruc2Kc2c01j3jidog86861NHyCuDl6LAnIRPibuf/ewUWFaYD6ERtjE2yLAmhF/fgLa
         6P5B1DPVkRFCXyXzA3SCGUbBpff6HxorrcCNepk1NQJzPtqcZV92TfSgOPtnbDkBlpac
         alJjxpNUjY6B3flxjuzNQc+AdNY8d8z69wVzHCPIFXOmddph1IgcTICrotFtMDLcsuPu
         gwdZtI0haInPw+gfZhiig1BiS41XnUaW6wi1wpyJsRu/YvgvpUD+eAyZrs7rQyeLbq1S
         cqcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914822; x=1797519622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eF72eubuUu4XCLpYrbK0Ad6HdnFZIgELRMxUzbeuaCI=;
        b=J20BZUNE9q5C37OuAezj9l7dhE59CZhmhpdR+mt9IHDRDxJJMZHJ0+ckfO2dKOLYFr
         tQSgqP6HHTjki6GO57jKvabXlYOs811A97GpPJr9gbYYnJqUoLfgCBRLNX1iuCLClR3u
         puPFSrqh5bI/iJLh6ITUanVO6aLwYc8Vp8k5ZVyvIGAM+HRPVqKG6o6NaU3foeLI7BA7
         dTat6eWmICJiwLdbLoE89i0P/YeLZh3iPAocLYBEY622hO6xA5G8rdGUrGUXQSNRb3Nh
         YgZaUHUHY8+CswAQoVAvDmBF/iqMj6TvkqJgG/io9catN2p+4XZWey0skrEgBs/Cekl2
         cdtA==
X-Gm-Message-State: AB4q+uH5yjyM6eiDqiq51qjzD3W8bjGZKeezy7tM/pfFzL4sQHPHqJpj
	tMbXVeAvwY7wyS3PhG8roRSusLcHeFrTxpsfUQAVGXxNzHdXaUc0UfbE0RXiTA==
X-Gm-Gg: AZFdTZc+cWevz2uDhN2Bo+h3O5SQH9XBmWBn2Y+wIOw55H82LhttcflyUke6ysT5Xac
	3/1GWT5uw7iWXgl6UAAPhtR+krbRd8TWSK6BJVbDHm0fki3sbPh/QcgITVWjfeh2wggXH+NOHFr
	+e0AFZETdmwuv7pzQfzGK8YrDl+tPKB1zL+ZecfIzY5tkDGHtdvvcly/vbzI6slY06ORrUtE0el
	iCvR6noeE8bq3aP4axv/CybwgOm5EheUd8+X044qCb5wjTuKoZZ5moFTXXkxm50sBkxSy40rnLA
	RD+/zMOHgPzX672STccccGZD1lu5lDVD8qZpZw6BHcz94/qBcFWgmnrgp8PruQI9fvh97AVJyAs
	1f/nvgQp+WohvZOSq8HQB2AKucrxnrMpOqw64zwBbQlkls5nPGDsFYVbniG2IutN4/mEH7idi3e
	asngQpgaXcKuN9AuyPMjy4ydfHh2mw2+1ThPaLUTNkBbsHF7lE5gLqjqcmXOjsN8SKBhdu7kTCW
	c3O1CMhn6tp9LvPSI1lYJc2DSdU4v2QUl7cyZwfinAqp6jybUh3h01INq+cZ/DCXYpzXE8eYqBG
	SjU2S22yhSRL1BA8A/OUVUiE3A8bANjtaZhanS3fOX0MTkJkEK9s7TadkOqZRRyPA+cbyIIvd+N
	t7VlkCo4Sl50/y8H13TNjuIr6yEaQp5SB7NJXmLIY
X-Received: by 2002:a17:90b:2d4f:b0:3ad:6090:a189 with SMTP id 98e67ed59e1d1-3b86f73e64dmr6988424a91.45.1796914821610;
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:21 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v2 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Thu, 10 Dec 2026 22:59:56 +0800
Message-ID: <20261210150003.853955-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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
Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
