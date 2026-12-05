Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480480;
	b=U2ud/k2PX/o4ArHFK2/h71oS8fxF5Txdl5/Zt0KizAHN+TDegV8MNMrQ3w1l1u7RLIcZ
	 swSM5Zy0u3sSq47zPs/Zn8vuyjTGXplerPdWObRqZvQMKUYvLmghJR+e/E2F162muXIVr
	 yQMp2n+U6x36Ak0kC0eC14eXBbSqByJrksLeCBXBtuCF6FwnlcgNANX1T+YCv8EpGh1YG
	 GV30QYdmpr6yEvhb8mndaVk/uEB24X6F6++hdyIzCsuZnJXBnKarz6zOQCVpAl/KGnvwN
	 VR/lnwPskuyfNKFMk9s6VMzGFCaL/1D032V92PtaJiKnkZft3l0g6NfAHZbypLZnU6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480480;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MjWAL2C0sLFQPC3QI5JMZSc2CjhMF+jpZRItD4ub4Vw=;
	b=KUy2giMMCc1dlWixQyNdxW0Ru+KL/fWN1zy/FNJGwaq07XO9v8gH9E5l9UPurb3PDEzM
	 WbaaQuR9H0Exz1SQYTU+SyxdYvtbTIeZfTlhYQ60LcKamr+WcZNn1Q/sN2fpdbUN49M4c
	 VFkxSuhrP011M1cEFRFq+YRfhzOqwsJPNSdlzJaWQ+C6Er/77d482SHrJEkf7jLxTtHba
	 W/VAt7WIuyHFmKzfoYrg89UEhGZYavtBAJUkPHGDl2Hb0zV7BLzaZ8gJIVfy/WWE9qbZY
	 iOLBaIVHgEH2RzVUTNSNsmaj2/caqIdyPYtC/osZCxNupR2jesvb93xjPmzNuBQPF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gPwm/pFE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE2D606A32F;
	Sat,  5 Dec 2026 14:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPwm/pFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1EE1F0092B;
	Sat,  5 Dec 2026 14:21:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796480479;
	bh=MjWAL2C0sLFQPC3QI5JMZSc2CjhMF+jpZRItD4ub4Vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gPwm/pFE6LX3QY2x9I5NT/KhQyqnafeR1OPDtIUneWDPmjes4xES66X7q7fKNB2IL
	 gUVvelc6VLq/n7/H9/ksOlHZ697BQeFs/sXkI0ivx2lSYBkovnNKEMVZbfnLWqRvO/
	 9l6bJswSbn2bQZd3eErg2Pm1AxxeBWPkJOCjEk0EXB2fXajAUx4ONtem7kB8VJW6vq
	 XQ23Q3bb4ZA09XH1CKghVm4AwidxI9c8vdtrI5SxztQL+k311dbA5V6NbuFqeiLy7z
	 CUtEjrbJUdvBSxD8PFnnAenaY6/Py5J9GDBnVApqTDAmlZGEbYNFkLxn2yK8mPAzoH
	 TapqEG0z8v37Q==
Date: Sat, 5 Dec 2026 15:21:15 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Shaunak Datar <shaunakkdatar@gmail.com>
Cc: lee@kernel.org, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, nicolas.ferre@microchip.com, alexandre.belloni@bootlin.com, 
	claudiu.beznea@tuxon.dev, devicetree@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] dt-bindings: mfd: atmel,at91sam9260-smc: Convert to DT
 schema
Message-ID: <20261205-comical-adept-guan-2eaef7@quoll>
References: <20261204213115.366227-1-shaunakkdatar@gmail.com>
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
In-Reply-To: <20261204213115.366227-1-shaunakkdatar@gmail.com>

On Sat, Dec 05, 2026 at 03:01:15AM +0530, Shaunak Datar wrote:
> Convert the Atmel SMC binding to DT Schema format.
> 
> Changes during conversion:
> - Add the "atmel,at91sam9260-smc" fallback for sam9x60, as used in DTS
> - Add "simple-mfd", interrupts, clocks, #address-cells, #size-cells,
>   ranges and the ecc-engine child node, as used on sama5 SoCs
> 
> Signed-off-by: Shaunak Datar <shaunakkdatar@gmail.com>
> ---
>  .../bindings/mfd/atmel,at91sam9260-smc.yaml   | 105 ++++++++++++++++++
>  .../devicetree/bindings/mfd/atmel-smc.txt     |  22 ----
>  2 files changed, 105 insertions(+), 22 deletions(-)
>  create mode 100644 Documentation/devicetree/bindings/mfd/atmel,at91sam9260-smc.yaml
>  delete mode 100644 Documentation/devicetree/bindings/mfd/atmel-smc.txt
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

