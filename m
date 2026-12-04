Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385773;
	b=Lz/QfrkGQbdNweeDYBj/I1smLM5lZlV4bU3N2hrcjmDDInhx/7VGXqL/HjicJudRmbmG
	 QMFEgkx3NorkRMt5cIjXzmtxexUcW0UEQEL/tH8GLEhWuN8Kwi6XcnOzq9ItYy0DcYrQp
	 Utea66PD3fSDvaS9/nD4g0IhhcMLN33Hvky29Yj4Hf49EuO4s0V2S7ZtmF+moYwm7kA4h
	 nkY0FFTFjrqYYcf0XhFWwVUcN7v1Dc1ryZ46nkRl5c0WwYSV57cwS+Gv6YUDi5Sik/ECF
	 2mPH9n9bAMmgoHVwxpqCYZU5gls41VIf6Btg7PahaV6mMBc3qFKmKK1BDX9zyx6JfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385773;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:References:In-Reply-To:To:CC:X-Mailer;
	bh=K/3Xjli8UsonY+T3TvAhA3oSmEPOwjyuxgyN+HvydMw=;
	b=oPK5Xz3K9LHRcXbGTXYOoxxlJIbmqyYi7cesZZ7xj6NXIaXmPVjwfUXFdclN2KzbzaeL
	 e9U57dyIrLqAZEueezS2lMdKl0fAtDfJ+Hv/zQ2oGYFmh+szUY00wokfi0I4cSmW44rW3
	 F9qFzRU2iv8NxFWHov4/7X5jAIJMxkrnKh1DxcowBqttd7NAm1gfrHevxY/xkxaD4KTsJ
	 C9kx6MXL/gCwVZCqqQgvbONHBj94qVsGB1YK0ccjKM6GJMRERT8wMJCHtv2RrfgyrDSj0
	 GdT4xzgBxnviCD2w+M5BLaZZyTo+0m9pWAB5l6uP4XdgIa/vxbbqdKDvQvXUka2G1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=FhzkSD2+;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE23606A332
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 12:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE23606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=FhzkSD2+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796385773; x=1827921773;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=MnUFcoSCKPnfutbpUp3ADcY/vlwYFPTU56/xPsmPea0=;
  b=FhzkSD2+0laZ+xOwAI0KaKf7mMaIsmgK+CH0188tNPqHou33zVQRLhG3
   domuJ/Hfc5nvkHBE+Wb2pGL2qjfWsqqDW9s3sUfu5V30N/OCI5921M1Wo
   ELKcS5GLX/gBHz7SUG6my+RQqWr9KNmBjtl6lMeqXaXRckplRPneU+p5g
   oolDeJ12BnWM+6tQTFvBwBLKqb2X3asj1yPVAtuU3wcNIeICQNYoIuAc7
   7g0fYVYX0o0MzyQNwQl3yVglS8Mx8IeNgNKI/nBXbTpzKsAk6zuJgjzgh
   OX4vvZWIKldMZJU1CFFHmCJ4mdBOlFNAC3+sVvN4juNgSJxl3et2EQyY+
   g==;
X-CSE-ConnectionGUID: oTWf7fj7TzOGN0/3z08x+w==
X-CSE-MsgGUID: OwEUY8vmTDmKJB+Nz2/wQw==
X-IronPort-AV: E=Sophos;i="6.29,78,1794898800"; 
   d="scan'208";a="67465222"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa3.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:02:52 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Fri, 4 Dec 2026 05:02:51 -0700
Received: from [127.0.0.1] (10.10.85.11) by chn-vm-ex04.mchp-main.com
 (10.10.85.152) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.58 via Frontend
 Transport; Fri, 4 Dec 2026 05:02:49 -0700
From: =?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
Date: Fri, 4 Dec 2026 13:02:36 +0100
Subject: [PATCH v2 1/5] mfd: ocelot: Define the VSC7512 cells with the
 MFD_CELL_* macros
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
Message-ID: <20261204-mfd-ocelot-add-lan9645x-support-v2-1-d0b811aebfbf@microchip.com>
References: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
In-Reply-To: <20261204-mfd-ocelot-add-lan9645x-support-v2-0-d0b811aebfbf@microchip.com>
To: Colin Foster <colin.foster@in-advantage.com>, Lee Jones <lee@kernel.org>,
	<UNGLinuxDriver@microchip.com>, Rob Herring <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, "Richard
 Cochran" <richardcochran@gmail.com>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<netdev@vger.kernel.org>, <devicetree@vger.kernel.org>,
	=?utf-8?q?Jens_Emil_Schulz_=C3=98stergaard?=
	<jensemil.schulzostergaard@microchip.com>
X-Mailer: b4 0.15-dev

Define the VSC7512 child devices with MFD_CELL_OF() and
MFD_CELL_OF_REG(), which also derive the number of resources from the
resource arrays.

No functional change.

Signed-off-by: Jens Emil Schulz Østergaard <jensemil.schulzostergaard@microchip.com>
---
Changes in v2:
- New patch
---
 drivers/mfd/ocelot-core.c | 47 ++++++++++++-----------------------------------
 1 file changed, 12 insertions(+), 35 deletions(-)

diff --git a/drivers/mfd/ocelot-core.c b/drivers/mfd/ocelot-core.c
index 41aff2708854..7adf357e8bbd 100644
--- a/drivers/mfd/ocelot-core.c
+++ b/drivers/mfd/ocelot-core.c
@@ -160,41 +160,18 @@ static const struct resource vsc7512_switch_resources[] = {
 };
 
 static const struct mfd_cell vsc7512_devs[] = {
-	{
-		.name = "ocelot-pinctrl",
-		.of_compatible = "mscc,ocelot-pinctrl",
-		.num_resources = ARRAY_SIZE(vsc7512_pinctrl_resources),
-		.resources = vsc7512_pinctrl_resources,
-	}, {
-		.name = "ocelot-sgpio",
-		.of_compatible = "mscc,ocelot-sgpio",
-		.num_resources = ARRAY_SIZE(vsc7512_sgpio_resources),
-		.resources = vsc7512_sgpio_resources,
-	}, {
-		.name = "ocelot-miim0",
-		.of_compatible = "mscc,ocelot-miim",
-		.of_reg = VSC7512_MIIM0_RES_START,
-		.use_of_reg = true,
-		.num_resources = ARRAY_SIZE(vsc7512_miim0_resources),
-		.resources = vsc7512_miim0_resources,
-	}, {
-		.name = "ocelot-miim1",
-		.of_compatible = "mscc,ocelot-miim",
-		.of_reg = VSC7512_MIIM1_RES_START,
-		.use_of_reg = true,
-		.num_resources = ARRAY_SIZE(vsc7512_miim1_resources),
-		.resources = vsc7512_miim1_resources,
-	}, {
-		.name = "ocelot-serdes",
-		.of_compatible = "mscc,vsc7514-serdes",
-		.num_resources = ARRAY_SIZE(vsc7512_serdes_resources),
-		.resources = vsc7512_serdes_resources,
-	}, {
-		.name = "ocelot-ext-switch",
-		.of_compatible = "mscc,vsc7512-switch",
-		.num_resources = ARRAY_SIZE(vsc7512_switch_resources),
-		.resources = vsc7512_switch_resources,
-	},
+	MFD_CELL_OF("ocelot-pinctrl", vsc7512_pinctrl_resources, NULL, 0, 0,
+		    "mscc,ocelot-pinctrl"),
+	MFD_CELL_OF("ocelot-sgpio", vsc7512_sgpio_resources, NULL, 0, 0,
+		    "mscc,ocelot-sgpio"),
+	MFD_CELL_OF_REG("ocelot-miim0", vsc7512_miim0_resources, NULL, 0, 0,
+			"mscc,ocelot-miim", VSC7512_MIIM0_RES_START),
+	MFD_CELL_OF_REG("ocelot-miim1", vsc7512_miim1_resources, NULL, 0, 0,
+			"mscc,ocelot-miim", VSC7512_MIIM1_RES_START),
+	MFD_CELL_OF("ocelot-serdes", vsc7512_serdes_resources, NULL, 0, 0,
+		    "mscc,vsc7514-serdes"),
+	MFD_CELL_OF("ocelot-ext-switch", vsc7512_switch_resources, NULL, 0, 0,
+		    "mscc,vsc7512-switch"),
 };
 
 static void ocelot_core_try_add_regmap(struct device *dev,

-- 
2.52.0

