Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620378;
	b=p8aN5VQ7IK9J1kSYtfho14fRijz0k868E3b1jECUjgMHnCIXBBOmzk3mf6J5Usdpwx+0
	 SvEy7/q2VJbf4Ipw2Mbch0tt3FLLvpxTllKGG+we9NXQ+GZiFOQwThg40En9tztcS/8wt
	 U1QNn9KRN8PfUodC0KrnzUcDEjI5+lS5XIFt9XwxTnM6L8pVEf7hoHEx1cy1XKgiKQIkw
	 66kMq8XFf7uwGy5GuzZG2fx6nRn6aXtV+u30WlHU+85j9YfDR+xb/+smd/5Yt+5nVOKJn
	 O6+XVH+aAUEfYSctxLzTp+fdtlOOCDyruAnSPNewFLvSpMuRi4V5Yfq3zPfxet4hYgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620378;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IN0XLpWz/d89dm5SZvVfbqenjzubuqnHcXDomuU2UNE=;
	b=0yGm4OWyVSbhtI3mwcAeNZdBV86zCRfQLC0yUM274/la+NF7AxKZqWKPiKf+06sm85LX
	 lR1MO891GixQPeTSdFvaZ4VB344DOzEyuJgwKs2kS7uf8in9bKONZPgg1dwBkoIq7AnRZ
	 Dk4JYeV/+GklpQvsqRRLFKnHY2K38umEXtjl6bHZujARzgfUoLCUmBAILJcOf+xMTEUZN
	 LGL9RBxkIVNpRj2wUMnQqEMkxMdWggJyhEWKeJWHkDRO9uq6D6d06KMXw1Ly5HH1vs8ei
	 IfqrNiFYPQgaj4CrvB+SgNCRnZDlvlWcd/1L4mftO1N6E6yof6EdiUmh+njSgOxhYEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F46606A696
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F46606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 76AD2200C7;
	Wed, 30 Dec 2026 08:46:06 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Lee Jones <lee@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	ChiYuan Huang <cy_huang@richtek.com>,
	Andy Shevchenko <andy.shevchenko@gmail.com>,
	ChiaEn Wu <chiaen_wu@richtek.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
Date: Wed, 30 Dec 2026 10:44:38 +0200
Message-ID: <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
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

The Volla Phone and Volla Phone X use the MT6370 flashlight outputs
but have no LEDs connected to the indicator outputs. Requiring an
indicator node makes both device trees fail validation.

Allow boards to omit the indicator node. Keep the existing constraints
on the node when present and leave the flashlight requirement intact.

Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
index c9574b243046..abd498876f14 100644
--- a/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
+++ b/Documentation/devicetree/bindings/mfd/mediatek,mt6370.yaml
@@ -104,7 +104,6 @@ required:
   - regulators
   - adc
   - backlight
-  - indicator
   - tcpc
   - charger
   - flashlight
