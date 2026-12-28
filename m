Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421157;
	b=f3BbcKF9K0sMZhZ75UZFTT0q8SJF/9E5eQpYFl+nT9koXX38Znap4YOhBIChc5/LLnt6
	 nnfo2yXJF6mxHDbD9sO5CSjH9LQNcWUB3R9qaMGvlKZiEFEEZsMhCpS+7j76ss1Gv5gMh
	 215cOJvHpp4zCsAsmsl7H85QOg5PW8Lu5cfLjHZRs4m5suVFpZHQzY46tRtNDIsdR6j61
	 sAL/5z8h4SZPSZoX3VoX9AqKCmDspuCKpyvJDjC2rXuzX0OtR4pnXiiA1PexbI1yCvoua
	 6LZbQpn9dbnRmRd9Rtu8nbTaKy8Hz9fTeE3SU0mJ0zAHnq5xa6kH8gsJdIvGoZqGFUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421157;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=Br3IrQqPE/WlYyCiKDhI/0n6gx7uRjOjoMUHjzTmIWA=;
	b=sUttJjfM0Sn1DTp8Y1RDmvtryBE4xJuSlLCb4TanR5gGQ1kVsL8GGr+7du9Le5PGcxKI
	 S312RkPavYaz/7VvMwLC28DJjOOylfxpWNG3zciDw0RXzK9tI51XnMgA5Z0kebsLDf+KS
	 BTFRvkrRFWmBq2e2neXrmlITTs9FBBs6yn6+zn5l75tp0i0sLAM2DUricJo9PdaAPhm9W
	 ltChZnPs0I/IV5uyzFw+TwCQoQnotpCoz+cOA+zejrUE9JsiheqTjtDWS25c/jN0CNLfZ
	 bY4nEY0HC11NYfqSF4X2G2HCr+r7vjstvM4YNVAYMm0wPoRhcWsO/bRalE12sF278/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=S3hw8N0d;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367C6606A32C;
	Mon, 28 Dec 2026 01:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367C6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=S3hw8N0d
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jyJZ84HdMzMlGp;
	Mon, 28 Dec 2026 02:25:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798421152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Br3IrQqPE/WlYyCiKDhI/0n6gx7uRjOjoMUHjzTmIWA=;
	b=S3hw8N0dQZvZTD6nLQh3lBht6FQTDaQkyWgyCy94xGeoVVOu68+qR+rcmttab+4lAL0u0l
	+uVcncEoFrNC1YGSaxsqLl2Ekn2D2HRfnCA4qOWRNuIrkEmnTdyqDiDc2+fxaEWA73lhcJ
	gVfOC7tmK/gVbjoH+OVSjrT2stsNqRy5p3wTS2hRrESCI0FraCRHCy+vIifhVoYkNSydIw
	/HcUdEbShhVmrq0Wkydl7+pK6xqAT5SEskRs+yJHZZlASHRkqf4b/Pl53B6EOZLYnY+tHw
	Q1V/PHAPNnho38TFV/xDLHXP/aX+WpYg+T35snHQLQlGl2cqZkGsMV8gCW7moQ==
From: Shuwei Wu <shuwei.wu@mailbox.org>
Date: Mon, 28 Dec 2026 09:24:56 +0800
Subject: [PATCH 1/7] dt-bindings: mfd: syscon: Add Sophgo SG2000 VIP syscon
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
Message-Id: <20261228-sg2000-camera-v1-1-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
In-Reply-To: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, sophgo@lists.linux.dev, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, Shuwei Wu <shuwei.wu@mailbox.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798421138; l=880;
 i=shuwei.wu@mailbox.org; s=20251125; h=from:subject:message-id;
 bh=U1hK7qiS7N9k2XH9GCtrvK8cLR6n/VMsqxR+J2vzZiw=;
 b=Wy01aEbYAl8w0PF8udM5QJ/rHK+XKa02L2Bt/rtpVwKhEGeTEMhqdfjjjjbZz6NtcvUVDWxhM
 RUWVKwnWdobCyuF7+KluiRYtwmwv7e0ivydu+9/GXPg6eTToqmXIal+
X-Developer-Key: i=shuwei.wu@mailbox.org; a=ed25519;
 pk=qZs6i2UZnXkmjUrwO5HJxcfpCvgSNrR4dcU5cjtfTSk=
X-MBO-RS-META: 3w3s8xr5cguyar4bueparydpnfxz63fs
X-MBO-RS-ID: 954c735baed0f46a502

Allow sophgo,sg2000-vip-sys as a syscon for the shared video subsystem
control registers on SG2000, including the per-MAC CSI-2 resets.

Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
---
 Documentation/devicetree/bindings/mfd/syscon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/syscon.yaml b/Documentation/devicetree/bindings/mfd/syscon.yaml
index 80ff0e1caca2..af5bc012f156 100644
--- a/Documentation/devicetree/bindings/mfd/syscon.yaml
+++ b/Documentation/devicetree/bindings/mfd/syscon.yaml
@@ -123,6 +123,7 @@ properties:
               - rockchip,rk3576-qos
               - rockchip,rk3588-qos
               - rockchip,rv1126-qos
+              - sophgo,sg2000-vip-sys
               - st,spear1340-misc
               - stericsson,nomadik-pmu
               - starfive,jh7100-sysmain

-- 
2.55.0

