Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207209;
	b=pqQ3BdKuu55m9UXgchBIGbHV6OeTywP8cxDoFbD9HHnjiEk6GQxBqizzKwIfcqcB7C0B
	 2IqzChvQsTVaoJ+zVNG9h25bGOM4XrQDWTG5+gPEXhFMFQgNxqumR6EckK6cS6Z52+6ZZ
	 lBKSJdOrWkSl4av669HLKMjL2eStvx4b18xC/I1JLAL+TfBG92u6/rktoYKYastrhLjoy
	 MJ7Egnirr2+GFrkyMcWQVIyZpzBQFGsu2Y4/VXsDqmSW1HiDMfgbOkHnNxPYTa+4EoB9O
	 J1ohqZXhIxSTamX3OJ84onMlv/xXi0coa0ZVtj2QsdJoVEzHsUNYwsPYJsPCyseYacg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207209;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=odtDkPPK7b6RZZnrPLVWGzUAY5P3mY4m3lU9XPKv+6o=;
	b=agR7ZPt1u/REE8aDv3KjAbSPzlmh6WmhVxCySxxjic4wTXXFMgG5rAWQOPa1JK8Rzhv8
	 CWQRqt0g2TXCd3o+WXyGPuOPg+M+BAJ4rP5JVQnTz+dAXpoD9ur86U9HOoRr0cADU+ab4
	 cakmfeB8MnMe+oCFimBtk76Gxy3mJg7tc9Xq0eM72t3/ZEkqRUVKwIj5nC84Wxv9lIBvm
	 +rR6oZ0PSwVU9bSYfukNwLfpGDgKLkZIAN36gs0I61LfD/TVCoA8s92D5KZ2xjS7hUKVa
	 3jEQEyLcn1OKyZtfCWqFq/W4XMygSAf/8NciDiZwMGi0a2yjuI7y0iJJOrn7Hj/yrDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KEeaYU14;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="4/p1hiNS";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C98606A31A
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 10:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KEeaYU14;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=4/p1hiNS
Date: Wed, 2 Dec 2026 11:26:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796207205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=odtDkPPK7b6RZZnrPLVWGzUAY5P3mY4m3lU9XPKv+6o=;
	b=KEeaYU14H2BJr8TU9bZKgwNpv/vv0ysUpqglXQ3Z8PByyAWY+znlIS7BIKSfzO6fNX2N03
	PWDrb+sa3XFeVxLX7jG3D31AChpoQKa+UrMHciKxwIxYejaEczCwQyS6XgcjQDh/eEJli1
	sDS6m5WsPTIh90gihmNLbS9KJc7JJ7paT/FuMfS40y6LptEzqsfOC/aELa2n4CBncVpdLr
	d8Pvg2NxXn3aHLdQf6jLcWJnGTuwGBdMcltfJcv6uRjOgmm5aB4PaSSWVWcgRltLH11BdF
	JnNX8vmvI9Ic8pQWBMANMBJfIox6pGIOV3h8GGPZm8vgkANBfOp07Zgd5mdTaA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796207205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=odtDkPPK7b6RZZnrPLVWGzUAY5P3mY4m3lU9XPKv+6o=;
	b=4/p1hiNSMrrYhziVSZ8uDXaoGCXXCoOiarCzltYuvYps5Z5v74PHABz4pdOBoA0YnJ0lKY
	ByHWNnF35VbRSJAg==
From: Benedikt Spranger <b.spranger@linutronix.de>
To: Rob Herring <robh@kernel.org>
Cc: Vasilij Strassheim <v.strassheim@linutronix.de>, Krzysztof Kozlowski
 <krzk@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
 <olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
 <horms@kernel.org>, Russell King <linux@armlinux.org.uk>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, Eric
 Dumazet <edumazet@kernel.org>, Lee Jones <lee@kernel.org>,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, mfd@lists.linux.dev, Martin Kaistra
 <martin.kaistra@linutronix.de>
Subject: Re: [PATCH net-next v5 4/9] dt-bindings: mfd: Add SoC-e SWIP parent
Message-ID: <20261202112644.483fd845@mitra>
In-Reply-To: <20261201224803.GA3882869-robh@kernel.org>
References: <20261120-devel-vstrassheim-soce-dsa-ml-v5-0-5de9225715e6@linutronix.de>
	<20261120-devel-vstrassheim-soce-dsa-ml-v5-4-5de9225715e6@linutronix.de>
	<20261121-lurking-bulky-crab-b9619f@quoll>
	<4d56bd92d27429c3ac2cbcefac74c0327b3b3af8.camel@linutronix.de>
	<20261201224803.GA3882869-robh@kernel.org>
Organization: Linutronix GmbH
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 1 Dec 2026 16:48:03 -0600
Rob Herring <robh@kernel.org> wrote:

> > I will describe the individual register regions for switch in the
> > next version:
> > 
> >     reg = <0x0 0x50>, <0xb00 0x1200>,
> >           <0x3000 0x14>, <0x3200 0x400>;
> >     reg-names = "global", "switch", "ports", "statistics";
> 
> I still don't think this is correct. Correct me if I'm wrong, but
> your MDIO controller/mux is not a separate h/w block from the switch.
Depends on the definition of "separate". If the question is: "Can I use
the MDIO controller standalone?" The answer is yes.

On the other hand, the MDIO controller, the switch-IP, the I2C
controller, etc. are behind the same address decoder and part of the
same FPGA bitstream blob. And these IP blocks can be separately switched
on and off by the FPGA build configuration, i.e. they can be compiled
in and out.

Our goal is to handle the different IPs inside the FPGA by there own to
be able to share as many driver code as we can.

> So again, "soce,swip" and "soce,swip-switch-00-04-0c-10" nodes should
> be merged. For mdio mux, either it can be a child of the switch or
> not in DT at all and instantiated from the switch driver.
OK. We can do that. And the I2C controller, the interrupt controler or
the future 507th incarnation of the D-CAN IP, which someone compiled in?

To enlighten this:
The board we are working with is a PLC. This PLC has an extension bus.
There are modules available for this extension bus, like analog
IO, digital IO, power measurement, PWM, and also some communication
modules. This bus is capable of transporting a CAN signal, so why not
add some glue logic and a transceiver in the module? The heavy stuff
can be done by putting a D-CAN IP in the FPGA behind the existing
addressdecoder. Should that D-CAN IP be part of the switch?

Hopefully this example makes clear that we can look at our FPGA like a
breadboard. The base part (MFD) simply contains an addressdecoder and
some configuration space to detect what is on our breadboard. The
"chips" on our breadboard are the different IPs, which can be
individually used in that bitstream.

Therefore: different "chip" (IP) -> different MFD cell

If that is not the intended view on how to deal with this kind of
hardware devices, please let us know.

Regards
    Benedikt Spranger
