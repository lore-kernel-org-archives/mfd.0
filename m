Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722448;
	b=TpQrv9F5Jqz4Tsww2pxOFwnaV6gsxyUEHpQGFxNp/aui4hqbiNqmL1uNs9RZNSFnkuWg
	 AReWB599WDTUo1W1zG7QZQqCNeZpAO214LrehFaMCtRCMLABOL7SYGbZTNjxxRTvkqyn+
	 ytgYxyaQ/aLKn5nwQgLbUvP70syE6n9pYhasP+PDteopBEZe8dIBkd8scV/HweucWVaH6
	 AxDWFmwuKiw4Z9+2vXjFx1RQMCa2J5BJgkFfmL+yQKoaYP+7zBlp+ZwCNvTAEljdxQ+pZ
	 a4ZQAuLpznLzhGJ9+5b3xNXCRsIndy2LgzRBTSwH5dk/3Pe34xX4KA2bnbOk7EfcdqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722448;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vqQKe7anz89H1k7yA7HMlG5i6HosL4sp6/i0Z/kZVXU=;
	b=0UpC3to2YXZ7QhJBEt0MhKCB4ESCVk1mhCpjFLh6UY8FXBU24V3MbQrJAU3EERNtOB9t
	 zapM5LwgZdHudAz+CoE7RcK2LhmE/Eov2zuhk0wAq5q+qTWoO+nDLabW2Dne29+ur9cIp
	 8d/UOSj7s0FHcJaT0CmeMZ7W7K+wvwdTmc3rG5EPLiu8evflCQ1biQUJ6Jt8ZVobJQEK7
	 ag+ZrjjnIydl3N4ivbcgzvBd0Kb06J72RANuhHj1+io8wJ0ZCekZUQFY4DiNe6bmMqauN
	 YvOj7ajJtd3YQKCb08a3/TNDSDfeHIUZmsddjGa1FwCXN5voVXa+nWLw0vRRaY0HMSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 473BD606A31F
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 473BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id C745720076;
	Thu, 31 Dec 2026 13:07:20 +0000 (UTC)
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
Date: Thu, 31 Dec 2026 15:06:45 +0200
Message-ID: <20261231130658.16355-1-erik.inkinen@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi> <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com> <20261230151352.19935-1-erik.inkinen@erikinkinen.fi> <4EQNE6RgNIP748DOVLnCMX2k67ws6Ce52yqOsUV2hz3gNpehttSaKCz3seEdfN1HflKJWZj8ekbTvdrewZrbQ5arWOcufSM7DCOcaNfZr4E=@protonmail.com>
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

Thank you for clarifying. I used scripts/get_maintainer.pl and put
ChiYuan Huang and the Devicetree maintainers in Cc. I understand your
point about addressing the binding patch to them directly. The
phones were indeed running our staging kernels.

> If I understand correctly,
> the indicator driver failure shouldn't prevent other parts of PMIC
> working?

Correct. In the UML test, the MT6370 parent and the flash driver both
remained bound when the indicator probe failed with -EINVAL.

Krzysztof pointed out that the controller is present even when no
LEDs are connected. I propose keeping the indicator node enabled with
no LED children and handling that case in the RGB driver. That way,
we no longer depend on the kernel retaining disabled nodes.

Best regards,
Erik Inkinen
