Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797081162;
	b=u/ZYOwBMC4qHrDJMz3ZgXprlOCrNtCyMTWBugw+A9mIpp+XQIrc51i513y9FxpW2v05G
	 j+svQeHbH5BbmcLzP2dCH2x0hNO/T2nBU4UBOe86CqMeqq/bhe/1N+5wTulG1oR4VmMLY
	 rc1YxLdK2zqYzOnQmuL2Cz+4cFL0t9uM/vyAZaIh+B3zPzjTOSXRDKsei2gbxCg6crP6A
	 BlyAmSDiujAw9h/LbV4NmeJExnm9rNeDof7+tMc0uFdQnpdW61m3UuCZkaB/OODJ9uzag
	 xNJve0mc5gN/7zS19ZaYgm5h0OIfm6i44t1NRsCwx455gvD/riWWys+sQU5Ze9ZP64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797081162;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O4I69qItsnttR1wrg497JKXqJ8uC8y/wJ4odCszq6k4=;
	b=IPuIGgCgNhY0xU3uXlKtNOwVLJaJkFJbHzqCx9BQ3WEbKk6yXw1fOk8I8o/hPjCy2l6E
	 uQ3ml69yOJ4wsX1uMRLm3m8+VRBKMKLnRlF+o2Tfgske+w1o9g507Ernu+eyYVXqB5eH6
	 kj6DCSUI0aTjdSPzHyonzhaL5dDCCMVG3Yulce7iHbEhiCBeeCKaxFEF865EcNDdCe470
	 BM9hF4eL790lEx+yBQKrutyQuiiaBI2DxSRF/fghox/46UNgsd12GbnniRw/V7YQ9i/Pc
	 qznDswU2JlBMhlAzP4b6SioXzuO1we6xX2sYTe1MLvslt3RTemyftt4D5AWaawyPcvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VheZYNxo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4A2606A31A;
	Sat, 12 Dec 2026 13:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VheZYNxo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8AC41F01568;
	Sat, 12 Dec 2026 13:12:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797081162;
	bh=O4I69qItsnttR1wrg497JKXqJ8uC8y/wJ4odCszq6k4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VheZYNxoOim3X+eA26N3x7wvJJmkRFA8i16WfzR66bmAhuxEWkh9BlqHkJ20cDMfc
	 dPvMgTw3rJX/hfdJLrELBNXU8wjZ5OP4hpsXSMFTUd2i0E+nMTMJ4GR1MH7iKy2BBL
	 qrvXO51c4Wzg+maJGBUHT13ab86gWuz+5wjOBk9EznjSnGEyPDUPjbNv/Wd7jR8Bl4
	 WThwd6xLUTKXajF5MSt/jpUAyIsN5ioxucx27fSIiaN8JiLVUmEgfYWe/kyWcz6Q4n
	 DWbRefv2h7jqCcFD5AlA2k2huFPSS+YHv6O/N+e1LzZ3Z6OV72HMEDxqaSLBYDk4bG
	 BJsGYuVK1Vmew==
Message-ID: <sashiko-outbox-265576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/3] ARM: dts: broadcom: bcm47622: Add watchdog and
 MDIO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261212125311.1494299-3-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
 <20261212125311.1494299-3-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 13:12:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ARM: dts: bcm47622: watchdog@480 has no restart handler in
  bcm7038_wdt
--

commit a18858ef364985bc6deb37b49939e1b346a8ea30
Author: Wadim Mueller <wafgo01@gmail.com>

ARM: dts: broadcom: bcm47622: Add watchdog and MDIO

This commit adds the MDIO controller and watchdog device tree nodes to
bcm47622.dtsi.

> diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts=
/broadcom/bcm47622.dtsi
> index 485863f9c4203..acaa19bc858d7 100644
> --- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
> +++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi

[ ... ]

> @@ -126,6 +134,11 @@ bus@ff800000 {
>  		#size-cells =3D <1>;
>  		ranges =3D <0 0xff800000 0x800000>;
> =20
> +		watchdog@480 {
> +			compatible =3D "brcm,bcm6345-wdt";
> +			reg =3D <0x480 0x10>;
> +		};
> +
>  		hsspi: spi@1000 {
>  			#address-cells =3D <1>;
>  			#size-cells =3D <0>;

[Severity: Medium]
Does watchdog@480 actually provide reboot support as stated in the commit
message?

drivers/watchdog/bcm7038_wdt.c is the only driver matching brcm,bcm6345-wdt.
Its bcm7038_wdt_ops omits .restart, and bcm7038_wdt_probe() calls
watchdog_stop_on_reboot() while exclusively mapping 0x480..0x48f, so
___watchdog_register_device() never registers a restart handler.

On non-PSCI boards, such as the ASUS RT-AX56U in commit "ARM: dts: broadcom:
Add ASUS RT-AX56U" which disables /psci, machine_restart() finds no restart
handler and halts with "Reboot failed -- System halted".  Either bcm7038_wdt
needs .restart support, or the commit message should drop the reboot claim.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212125311.1494=
299-1-wafgo01@gmail.com?part=3D2
