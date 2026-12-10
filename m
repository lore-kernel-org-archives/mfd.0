Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892304;
	b=S+B6eQo/b9W8F9E6Gm9iwuqLndvATjgLePaHFRIvgatkpIwPwiRYy0PE6Wq7yI/PiZGE
	 tA5XkpVNlyUVPL5Z12RRV/ukXQ93nN0y9Sw93YX5xpJzhwGHXS096gAWppgKbYs0PAye5
	 bnWABldwJ6aec80fIx40RO105tW70JHmKsfgAaLS7WYiKczwbnK4C7f2kHTL6yPs8JZm9
	 PA1Kq68eBKxwnhtsJ58TwmQaq9vvJ4AEvU62RlnCrZrNGkHg4jvPyi+JG1QJPJMTX497X
	 o5f8iQEP0fzoB1YAjRpG4tT2a/VB2C9Aqn5MAqZnvHViwA4HRCL41UWBz21N6k6oBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892304;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=iiOa9ke833IFDwNFUr5AdDxL7zuFpIGjO1nZeAWArG8=;
	b=ASBUOMBteBEQf9AcIQ9CvJg9BtisGrretjvu8hswI7iP+5S8yq7MEJldGGzNHBcvEspl
	 PDRsO2RXXnBHPyOaPSCKwMNcUTeO4bJfsAmAkakXUR82uUNaw9GMJI8EGb+rmv4/PFAw3
	 nT5JjfgWNBMTomoUhW5CoENPk6MWimp4ywwV6yYReS9c9mud9t/djXpWn6+IJMIbnbdYL
	 V3algB7jJivKB7Swvm3iEecHLZtJLbW4MStTd4vGHpa8V28jzqGgRlsdaOkzYCe2EMqiq
	 wr2ER6fnK8/0Jf4bN3A20NEqmZyAgwOuqb2TU533ajNdhDTpz29GGQO46oKipTwIing==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVVx4OyA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B38606A338;
	Thu, 10 Dec 2026 08:45:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVVx4OyA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 490791F00936;
	Thu, 10 Dec 2026 08:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892304;
	bh=iiOa9ke833IFDwNFUr5AdDxL7zuFpIGjO1nZeAWArG8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVVx4OyAwlbGVmRi0jcszZpN6XxcWbDMCbwew3RLYRYdfAZ7M6YaYOsCh+CDuP6Ia
	 8L43b1uCkS0xm3IBknjbPSeAeU0N8wWiAkfQ2Vr1weKy5MVn/FIQUOYM17QvGHI9V0
	 csX6+jmV96gKP0Y6uayDtQ3vH32WJLa80veOn+CkxVsKx2rIKccD2dlOgrEx8y0/7w
	 gCAX7pkTTy/jMA8pMQUY9na+iLJ8Fr63bYBHye1ql6pyIgtPFICB2Z6Jhf25jgLTDD
	 xQkRMblCPQyKpb58dsEnd/rGysY/eY7WjshShbqLOA/XJ0v6zgmBxwsLqMKFsRnxEj
	 0Et38jRDvZz9A==
Date: Thu, 10 Dec 2026 09:45:00 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
	claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to
 DT schema
Message-ID: <20261210-secret-doberman-of-piety-bc2e81@quoll>
References: <20261207213950.415419-1-shaunakkdatar@gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207213950.415419-1-shaunakkdatar@gmail.com>

On Tue, Dec 08, 2026 at 03:09:50AM +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
> Changes in v2:
> - Drop the ecc-engine child from the example, its compatible is not yet
>   documented in DT Schema
> 
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 99 +++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     | 22 -----
>  2 files changed, 99 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

