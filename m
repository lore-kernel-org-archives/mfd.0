Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661012;
	b=adGsxmo8Oxd4a4UVcNt+VlJ6e67u7kzAGjWNT7s5VwRFAazvsr4+OXib4WFqS1Ret5fR
	 hYGjKFJ2KQyD+lUUguG4KVxjaOpt1AtCWLpmwkH165MLj/z7vs7xsXZRFqt5yY+n/O4fM
	 102JsQf4UJd3T8xo4eNwl5ny+vhUO7MaCBw6I8WTzcqXCM9qvwCQ+jt4NMIym/EWJ/z1z
	 bk6f78Yby/17YfAd0oqqOebKOkWC1lvCdudGH2xdgBTdaNTx26Ha7WtpVLLlr3DFShqQJ
	 22ADg2tvIRJTkNfwmuYihG/0YJwSHrDaYYzM3oj6yFG60r9mNbnJ+Ha+eoWjK2dYkjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=LHBskznf9T96FpC7sZpuQJV8egByQU3WS3xFcegaXSs=;
	b=nInFz3lTDVOYhlJ8/dZpUS1YqWOL+KmtxvMKG/O+DLiyD+zNnb9H9yPg71DsussD8QwG
	 mnQ2hgtGmU38df704foRGsCNumScvegGUwq+uEX2Ed4hLAcL9ygcWC9Ln+oAJomE2az3+
	 maUeB0YVu0KjpZD/VmHd5d8kWO0mZbJY96Z66Mow/TuV9kfu1CxKcyg4dO411w9wTrhP6
	 5tcLrRhuy2LxxaMUF/lQ/PQPRW1AUDXdMa7m8dONZmOdF8MNOLZ9ehwpmCFqO97/JeM3q
	 hZHwyh0ExzJ+Fd+3K46mR17JSbo6KW0BOLtv609Wd5bwwf0hglg0MlEwQUHHXXfANQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=WftQsEqU;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B3E0606A684
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 20:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B3E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=WftQsEqU
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id D438FE832E2;
	Wed, 30 Dec 2026 21:03:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798661010;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LHBskznf9T96FpC7sZpuQJV8egByQU3WS3xFcegaXSs=;
	b=WftQsEqUc4HE2twXtlsVWpjl1z4sP6zHq/wyMRcDPq0kT9bPco93+U9crVG4WNHfoNItU/
	wkD0ADowbubtJU0fl3qA/XRS6ZHJzFKa+Ik/tzqRAR0nGRn/3BaiVim0pYYpXZ/w3raIq3
	TFXz/gKLhct9GHSnxPsk0XyCocIfMXRS1LmjNDEKtj2u7Cp2TdNYhl5Z9WQqHht7AFA0n4
	Y4LaLZmhXBRd2CcEoEbKQjlI29MHhnyiXwk8cul4i1U5R8dGXNTs2EpkhzWklE2Q+b+D2Z
	t4r7H2zs9XK+r2CpMvg4gJ5zWuIU4TgfnwUVGlsxetxh2uVQIi/4xeyAYY6HTA==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 8lG-y0JGP729; Wed, 30 Dec 2026 21:03:30 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 21:03:29 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/5] dt-bindings: vendor-prefixes: Add Hasivo
Date: Wed, 30 Dec 2026 21:03:04 +0100
Message-ID: <20261230200308.1903379-2-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230200308.1903379-1-github@szelinsky.de>
References: <20261230200308.1903379-1-github@szelinsky.de>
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

Hasivo makes managed Ethernet switches, many of them with a Realtek
RTL930x or RTL931x SoC. Add a prefix for its devices.

Signed-off-by: Carlo Szelinsky <github@szelinsky.de>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 3dbc42c2ade9..4726e348c852 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -742,6 +742,8 @@ patternProperties:
     description: Haoyu Microelectronic Co. Ltd.
   "^hardkernel,.*":
     description: Hardkernel Co., Ltd
+  "^hasivo,.*":
+    description: Hasivo
   "^hce,.*":
     description: HCE Engineering SRL
   "^headacoustics,.*":
-- 
2.43.0

