Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232652;
	b=bnugxFgP03SUhxpJDArnNmLHNI3iyKpZr0U8iusHpMoOV16URsH/kTHBPY4scaoM20iA
	 9AAlGo3aJ4A5cYVIqkMiz++3250DnID1F541J/n5oXGAf1BY9i/EQV+g7Q+Fsq13suR+F
	 mgyrIakATABcudGX+zu5y0HCQo9vUB+93jtGiY5UaIq/vfxDFo/UEPMrr05CY0St5vRA6
	 zElbaWmr94+NcNtNJc+RAMERMxKDdhIVOmqECt4q8wgnQKptK/LDAzgFCskULcjTxjnGV
	 732gbaui5Eks01W7DRyRKEcBqfuw4QbtkjREq5RIZAenlHV37WPxi4ifhAxra6FCppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232652;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=Xk/D/0eSfM87un2ekTf3qvMJtPyVB67JFsNPVR3wmZs=;
	b=Lu2ouQtyKd4tqelVjSY3mkUVUWy6MLbYdXU8at41Z4v4s+bU2eaQE2ji7hzoH0gAp/SZ
	 kjfW2k9CuKXBBtCl23g58BbeLiwypb2qQqgvKDrbO/rl95mB8aBK24gUd9OhJxJnPbvEj
	 Ror1HgVwanPRfFXICMaOydpojnmd76Me1osROcrSoCxR9Gl5aPgfvVrttwJGB5BYMfSiV
	 lXpFlc1LFWDApGe3iV2DIM8nnOON8xPRbpkv85oa9PhjRUsznz4OO1r/iygC1awAate2d
	 CeQtRb6CyJmDMofky6W6zKw1Q6GgFe2rt8BaUM3+8ZcalTq+4I6muKIXJzowTz+m5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrispinetinega.com;
	spf=pass smtp.mailfrom=chrispinetinega.com;
	dkim=pass header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=KlfzNJ1s;
	arc=none smtp.remote-ip=104.207.68.34
Received: from out-93wp-a34.jellyfish.systems (out-93wp-a34.jellyfish.systems [104.207.68.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A84FB606A337
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 17:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A84FB606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrispinetinega.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=chrispinetinega.com header.i=@chrispinetinega.com header.a=rsa-sha256 header.s=default header.b=KlfzNJ1s
Received: from mail.privateemail.com (unknown [62.8.90.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.privateemail.com (Postfix) with ESMTPSA id 4jflC82JPdz8sWP;
	Wed, 02 Dec 2026 17:30:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chrispinetinega.com;
	s=default; t=1796232637;
	bh=Xk/D/0eSfM87un2ekTf3qvMJtPyVB67JFsNPVR3wmZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=KlfzNJ1sU9hvEycpDciuiF2CXRhDWHy56iT29O0xRZyy5uFXMPrr3eg5x3LB+Xk+Z
	 sp4wlN098F0v3fRUDQCKuqjHI/D7iBuZnbMccMfyMBFqVqnuBEUuJb/RQFXdiaLA8X
	 X4sOPAbBV/05sDpcxyIrC/MwKMvyuX8yjmYEEdidj7lF5dtP4dBaEUZp08SjQRTo/8
	 ZxlG6rcOBrNm1RF2nvMA93h8zvErax87vSFkO8jYphqtGXJenklK+GHHWE9kxYdTrx
	 FUlxpCruDhHKuMoCg57YDIRpdEO1WZcDPefP3vBQoREgkrXTsqC+krg6lr2KywZV1B
	 TWVPWJNqWd/ow==
From: Chrispine Tinega <dev@chrispinetinega.com>
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Jerome Neanne <jerome.neanne@baylibre.com>,
	Markus Schneider-Pargmann <msp@baylibre.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-omap@vger.kernel.org,
	mfd@lists.linux.dev,
	Chrispine Tinega <dev@chrispinetinega.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v3 2/3] regulator: dt-bindings: ti,tps65219: Add ti,no-warm-shutdown
Date: Wed,  2 Dec 2026 20:29:34 +0300
Message-ID: <20261202172935.1641341-3-dev@chrispinetinega.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202172935.1641341-1-dev@chrispinetinega.com>
References: <20261202172935.1641341-1-dev@chrispinetinega.com>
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
X-Envelope-From: dev@chrispinetinega.com

The TPS65219 has four die temperature sensors, each with a warm and a
hot threshold. A sensor whose warm warning is not masked makes the PMIC
sequence all its outputs down at the warm threshold, 110 to 130 C.
Masked, the warning is only reported, and the PMIC powers off at the hot
threshold, 130 to 150 C. Whether a board can run past the warm threshold
depends on its thermal design, so the board's devicetree has to say so.

Add ti,no-warm-shutdown for that. It is allowed on the TPS65219 only:
the masks are not described here for the TPS65214 and TPS65215.

Signed-off-by: Chrispine Tinega <dev@chrispinetinega.com>
Reviewed-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
Changes in v3:
- Drop unnecessary '|' on description. (Krzysztof)
- Add Krzysztof's Reviewed-by.

Changes in v2:
- Drop the sentence saying the operating system decides how to react.
- Add Mark's Reviewed-by.

 .../devicetree/bindings/regulator/ti,tps65219.yaml     | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml b/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
index 7c64e588a8b5..124b2e0f1490 100644
--- a/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
+++ b/Documentation/devicetree/bindings/regulator/ti,tps65219.yaml
@@ -62,6 +62,15 @@ properties:
       where the board has a button wired to the pin and triggers
       an interrupt on pressing it.
 
+  ti,no-warm-shutdown:
+    type: boolean
+    description:
+      Keep the PMIC running when one of its die temperature sensors passes
+      its warm threshold. By default, a sensor whose warm warning is not
+      masked makes the PMIC sequence all its outputs down at that
+      threshold. With this property the warning is only reported, and the
+      PMIC powers off at its hot threshold instead.
+
   regulators:
     type: object
     description: |
@@ -111,6 +120,7 @@ allOf:
               - ti,tps65215
     then:
       properties:
+        ti,no-warm-shutdown: false
         regulators:
           patternProperties:
             "^ldo[3-4]$": false
-- 
2.53.0

