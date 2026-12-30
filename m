Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620371;
	b=PqDV3dL4EBBbUyvu1n1A0HPWZNYxuaiHDkQVGQtB/C61bRwk94knxlTOx1MnmR1aQtBs
	 jwVWWESK/Sxtndhyhxaz2n3rqqBr4tyGaU6YZRBgWUyl8XUqjatb5BXlot07g3Q2zIThp
	 dy87X1LmyFfXyo2wEW1B45MoFFqhfxZg3UdZWIn6rf1gWMCkd4JnQXUie8tnUQxZGeE4q
	 N8fEqOWQHrFTKV3wzbB1bXga42BcfxLignLMaH+8ISq/Hv10g7zd2+rR7ddOdP3QTux6o
	 o91EUQ1VWHTi3k4SWhp5APBV53gr1Wo7+XyI4fqto/LSRcoWOkSe0+BPkuU80BqYkZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620371;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2HPtlRMhv6VTOrIkHsSerBrkz+uB/12ttrvN1/dDLE=;
	b=09Rsr27akWm0Yb8GvhrWSBofphYX7PxRw0yzzJl8BU8OJFmCGmpH7p69drKHm8ljXMbE
	 Y27iFi7llUj2lIwMtHmQLODxRZ6T8+xj2vRrceYPd0BiZVsdY7xatX1sXN7mnQFJBW8zF
	 +Z0wXcztUUhxxW25gDBqIZTbyVJuVCC/OVnZIGaGVrA0H8+kxp35HAW8XSMpOKk3lI2Nx
	 8AU/iaBHVYxFJmO1XYS5d0qw9WXyPc3RJDaNlR5rZMJTlZdl0wfMKempSTYFT4kc+Cc6N
	 jOhv4FMjWVHvSyBofOoCUFS5nZgzxAA8WSeSz19rAscYMjwi5gggU539Kj2yzxp61VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F59606A697
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 08:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F59606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 6E23020076;
	Wed, 30 Dec 2026 08:46:02 +0000 (UTC)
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
Subject: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 10:44:37 +0200
Message-ID: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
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

Dear Maintainers,

Please consider this two-patch series for inclusion in the MFD tree
following Devicetree review.

The Volla Phone and Volla Phone X use the MT6370 to drive the rear
camera flash. Neither board has LEDs connected to the separate
indicator outputs. Omitting the indicator node causes both device
trees to fail validation. At boot, the MFD core also registers an
indicator device without any LED outputs, causing the RGB driver to
fail with -EINVAL.

The first patch makes the indicator node optional. The second limits
registration to boards with an available, compatible child node.
Neither patch changes how the camera flash is registered.

The MT6370 binding passed dt_binding_check. The missing-indicator
diagnostic was resolved on both boards. Three unrelated charger
diagnostics on the Volla Phone remained unchanged. The MFD, RGB and
flash driver objects built without warnings with W=1 in both built-in
and modular configurations using Clang on arm64 and GCC on x86-64.

Testing under User-Mode Linux with a simulated I2C adapter reproduced
the probe failure before the fix. With the patches applied, the RGB
driver bound successfully when the indicator was present. No indicator
device was created when the node was absent or disabled. The flash
driver bound in all three cases.

Earlier testing on the Volla Phone confirmed that the rear flash
remained available with the same driver change in a downstream kernel.
Testing with indicator LEDs was limited to simulation.

Thank you for your time and consideration.

Yours sincerely,
Erik Inkinen

Erik Inkinen (2):
  dt-bindings: mfd: mediatek: Make the MT6370 indicator optional
  mfd: mt6370: Register the indicator only when described

 .../bindings/mfd/mediatek,mt6370.yaml         |  1 -
 drivers/mfd/mt6370.c                          | 25 ++++++++++++++-----
 2 files changed, 19 insertions(+), 7 deletions(-)


base-commit: 5a05cba5d4d4d5cd80e893bc0be7c36e3273c5b9
