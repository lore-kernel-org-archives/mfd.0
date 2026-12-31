Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722450;
	b=c/+fBUZdSKHGfE2/2A0mynASoagubok2RXZ+6Fu32bcvLkI0ggmbde+/2YYx/NP5DEtp
	 KxYG1o5Zt8j6prICF+Z3Pjpcv9FCOmchGSFVAP6j73cyhk6bH655S4Hp+j6Qrs3E+atvq
	 gFCOpESaeHFQdUpVBjIkhNgQPriJLlIOo0DLRp/DFf2QOagKV3g0xgEJAf20NcwUjJ3Du
	 v2jMTe2zuXmVElE0yrYzfvNCSriDf2TyhnuCKV5zu27Wa/N/pWgOsSePEzQwTlrVc9HVi
	 KBR+4RteWzfO1q4h2oeFTD1pGUjPrUsPLyzeHHpfD4KzVb34sYNhsNx9o/CuY6x3g9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722450;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9L/CwYa97dT9qJSlkDHhavZt5WEBT4H6p1y+2pI2WoU=;
	b=hKiTNsBXONnvCp/TtAgGYvDqIAgnUMyR+9gIDskYAIGqK0ql5exUyp+e0Vz3MhVsjkds
	 Y8duWk9qHoNMt8lmh1GQi43KM0U9Yr5I6ddklfpVRJuaff8LgERr2TFx6a5ENLtTD+sRZ
	 WyEQIZnuc0Cmjj7rd+R1XbnYuOZWqvsDR3EE5arLEBtdqUb0W+EPClnotL/r9+O7fPowf
	 g7K6MyfbkX4KS6nuchB/veFdZj3OTD2hREU1aemCxHCskdGQwiA0MjTK+b8feCth5jhaU
	 C7HcvEe1HWA0SqaTDYEJFvIVxxZrRrUTSGRZ6vm84b2c6hOglHf9/QSxhlOyqpE7R3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10136606A691
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10136606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 9807D200C7;
	Thu, 31 Dec 2026 13:07:22 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH 1/2] dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
Date: Thu, 31 Dec 2026 15:06:46 +0200
Message-ID: <20261231130658.16355-2-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-brown-cougar-of-painting-02cafd@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <393d7461b7cdc2d3d85d5c48e870bc937ab79643.1798619643.git.erik.inkinen@erikinkinen.fi> <20261231-brown-cougar-of-painting-02cafd@quoll>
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

Dear Krzysztof,

> The indicator device is still there, so I would expect node to be
> still present, so driver can probe and shut itself down.

Thank you for pointing this out. I checked both Volla board DTBs
with the indicator node present and enabled, but without any LED
children. Both passed validation against the existing MT6370 binding.

I will drop the binding change and keep the controller enabled so
that the RGB driver can probe and turn off the unused outputs.

Best regards,
Erik Inkinen
