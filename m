Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643645;
	b=msxqHx67G0uAF8bZFTE+HUfjoVUknwSZztNh2dsmLPYhUNJ14hU3vyJh8tFqcKbuSL5F
	 C0OZjNGr5T72x2gbnrEA4tnNcDozH5k9Uhe//ccyoj6JuLUImsJbeHZhiLJBYup/bC8Fv
	 sRAMnUXXoIoFzfmgqteVhZ3Hb0rgKiULN0RvXtqmh2LNY6dpCa6C+R0GGYiFUlB/jc3B/
	 UsV+WIONswI6QO0uU9FtMoJceeZvxxZ/6Nh6typtW7fyI38H/rOjumo722AKd3gKTPJzH
	 iJXaMgQNh/dofK+ik0yWAJ2CIrxIkU385h/K9P5buzobPzi2s4aWHQ0d24BeWtfuAsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643645;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XKONiuwVnRRu+F9xtRzZhvIDqbgL4iDxfKozc89gOAE=;
	b=bp0eVhBr7Qj9+hJe6hg6JhcDnrbZj0vPAb9DT6Rv9FVY9mDFRElbi4qeWNNVV/+vRHg2
	 0pG6Zo0OtMYQ8CqbOcrgoJ4fiZLFgqnm//wGRonhKPYoOSmtYwewibHYiVr60xJeGB9Tt
	 eKGV0U9EFrmxaagSGgKGSp5d+ih9U77iMgQgaVA53gjJzGOozbH1cO+uqPT4ieeqHqJYl
	 45W48cv4Hd+2h70/6MtS0QUJghmKMTv+tDoVPDtUXPSod8SdtnMgLPhk8maSwn/TAaGOM
	 RvNTXj/9MS33T45lTvp6vURKvccOMm0+x/Mkm+sWTQz4R3wZgr9Qq67awsI0Ii0VZQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22D5606A684
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 15:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22D5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 8FC7B20076;
	Wed, 30 Dec 2026 15:14:02 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Date: Wed, 30 Dec 2026 17:13:51 +0200
Message-ID: <20261230151352.19935-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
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

Dear Roman,

Thank you for reviewing the series. I included the Devicetree
maintainers and mailing list in Cc. Could you please clarify which
recipients you would expect in To for the binding patch?

> Are you sure the chip is physically present on the board?

Yes. On the Volla Phone, register 0x00 at I2C address 0x34 returned
0xe6 on five consecutive reads. The upper nibble identifies the MT6370.
I verified that flash channel 1 drives the rear LED on both phones.
On the Volla Phone X, I also tried all four indicator outputs. None
produced any visible light.

I should have been clearer about "downstream". I reproduced the probe
failure on both phones and tested the same driver change as patch 2/2
on both. The kernels were based on v7.4-rc7 for the Volla Phone and
next-20261218 for the Volla Phone X, with out-of-tree board support.
I tested the standalone series in User-Mode Linux (UML) with a
simulated I2C adapter. I had no board with indicator LEDs fitted.

> Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
> [...]

I agree that a separate check for each unused function would not scale.
I tried adding an indicator node with status = "disabled" and no LED
children to both board DTBs. That cleared the missing-indicator error
with the existing binding.

In UML with CONFIG_SYSFS=y, the unmodified MFD core skipped the
disabled indicator and the flash driver bound successfully.

I did find one exception. With CONFIG_SYSFS=n, CONFIG_OF_KOBJ is also
off, so the kernel drops disabled nodes when unflattening the tree.
In that configuration the MFD core registered the indicator device
and the RGB driver failed to probe, just as when the node was absent.

Both phones use CONFIG_SYSFS=y, so a shared mt6370.dtsi with the
indicator disabled by default looks sufficient for these boards.

Would the MFD and Devicetree maintainers prefer the shared .dtsi
approach, leaving the CONFIG_OF_KOBJ=n case to be addressed separately?

Best regards,
Erik Inkinen
