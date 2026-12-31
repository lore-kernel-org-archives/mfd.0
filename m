Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722453;
	b=Q0M/4oLJXE/6F5GFwDLKlC0/IKW784i93dSvku0p3NJIqUYxDL3qCrHTwZh1eDXkyG60
	 qDuGpk4OkO8iVQ3h19LNalt0060apF2TGe80deYlWMAsjxmp9TRBHCWCuQMITB4demVEY
	 QivA2BHJq3dgINwT7Vwuhpevvx6TiMwleRYcOueYv0meJGniV0ZGp2k2OSetpkyulCmVX
	 CzWWA3Q7qTEt6TztS77hjm9lSJ1PHND5ZVZB5W3h0H2RvXDJUBWBFVLo2pgytUZlq7yl4
	 OzUaTlpyB7fuBMn00dVUOfuNIZbD+RNvJ9IYXF7OAlz6bCJJ8I334sjWAVz/lwrhjAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722453;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p4L9XFwmYh3lG1Z0seWzGj3RBr4UGVapHxwXDvlTMr0=;
	b=owoY8W+BLawSxKvsS2KrkocuaD7Yjpx39CCy+qtT4UzP7py0FL2ds8UMFYksSbZdQfKj
	 9q/JVcWd0ewUBk6wBIcQqCtj7hEKTX7p3Nj6iAslqc+PIbbR7HvOmNywskA6ik03BEoV4
	 C/5d3/hL6iR9sXx+TOf/HDlDWxcQ5KI6tXf3Bb+iOp9tFMLq0pr2uJmH8f4hUgjDBcDRE
	 RKGbAzDZqjiazjZ5ydFU1DoKJo3YseXH/R+uzk20AZNN3Hn+Qp9hZJCMWJBQrg3Hy+iNA
	 h/yuypewCWoEJ/zWofAqyCRXzZslf+q1pEjAaKy3fYFfOSazw4vPSW6aMh9sGzxqA6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3D8606A683
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 8D9F220221;
	Thu, 31 Dec 2026 13:07:24 +0000 (UTC)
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
Subject: Re: [PATCH 2/2] mfd: mt6370: Register the indicator only when described
Date: Thu, 31 Dec 2026 15:06:47 +0200
Message-ID: <20261231130658.16355-3-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <ac4f5ac471bff33a6f91b9b4ac86dd1ff454a8a9.1798619643.git.erik.inkinen@erikinkinen.fi> <20261231-fanatic-chowchow-of-perfection-de5ded@quoll>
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

> If your LED driver fails for some reason, that needs fixing, not
> MFD.

I agree. I will drop the MFD change. With the indicator node enabled
and no LED children, mt6370_leds_probe() returns -EINVAL before it
accesses the hardware. I reproduced this in UML both with and without
the proposed MFD change.

I propose fixing this in the RGB driver. When the controller is
described but has no available LED children, the driver would turn
off the unused outputs and return success without registering any
LED class devices.

One detail I will check before posting a patch is how to handle the
fourth channel. It can operate automatically as a charge indicator,
and the driver currently takes software control only when that
channel is explicitly described.

Best regards,
Erik Inkinen
