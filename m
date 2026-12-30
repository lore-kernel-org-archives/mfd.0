Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650060;
	b=f58u5oFiicUKrZ3RCkepp1TqV6WzSNoBxC7gC5WcH63iKaG1hTUAfxJ/MaPFUr16kl1d
	 mXnJN81PqdmHFUqCvn/yp/YGP3ZDifmfoe6OEi+kVfGQsPO38gJeMgxwA4WJOJjw3/i1h
	 x8wNwRXnMnLfZYnU0p/AOzTDjHx6OnLVpBB+mdPYC3qfOFCb8fWCZ8Rn9M2XY4SGsoogQ
	 tpk0NeLSLug+0VgYZ7RnlUfRiYybWyJiCQguV7d40P2k/trn+Hy8X0CkDzqrybKmCXOcD
	 GHcpdcXJLOstMRwhnr2LFQYf1BopWqlFrZoGxiZcLvKoXJwOGH3IfGiENASK0dZQioQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650060;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tLj30bIO1obj67WtST41Y02Umv04iGFSh6Hjrl0HY98=;
	b=i69dwTUojfGlo8pzjAs20w5T8txYYgF4KD1mIhltxFTdsNkGEKHnLbQ1AozMY+eJV++j
	 cYqaevVGCqOik4THXWPFgjKHmlV6QZtw59JhLvEw/hJfGQtbFqymNQhMHnmAf3On7n93f
	 AjKYb4onxrFYE/yEiwH8K2Barp2ELm8rXK4fIkAUXD2gGQbDFURD1s5L0lTbRacNtnXac
	 mkN6pkjBqNiJr4aJ2o+uzjVh10OITgRq8wE0RJt3NOOfxU3zGTe9+n7pLaimHsjbb5hhJ
	 AX3a0601w1tY5BGN9pNyDMG/RSi+IYR3NLCIOq/UEYFEocrGBDvsl1gozzGDUL54AYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4rDMKaY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65341606A31F;
	Wed, 30 Dec 2026 17:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4rDMKaY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE6E1F000C2;
	Wed, 30 Dec 2026 17:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650060;
	bh=tLj30bIO1obj67WtST41Y02Umv04iGFSh6Hjrl0HY98=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m4rDMKaY7rYW0dledqy8zfv1JBjI4yeuq1pFAewd9s40IydyvMq2vlNwmi+OddGI8
	 IxQHpSDNqMPyVm2z/C7Ej5vkdGIba/kQGxsB+IvSh7z9Zz5V3DQiaHyZQXeeH5UkDO
	 b74/snbeBSu06rA+rELCcwSNn5WyBPsnpJnw+JuMyeDTgYeyIKDPN68slEmnUr0XFH
	 qGar6A7r25UbvVTrVkv40YYtTpHN531d8IiGpfWLjxYpYVttmmPAxhYhQ8pVD/U6mR
	 NWQNsX6WtB+zFBmnitseVnPnMKMf8buyUfo/gHSievrOOunbND7RPWnXG+OlngC+9t
	 4dpuNnadzkWUw==
Message-ID: <sashiko-outbox-293120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/8] arm64: dts: qcom: lemans: Add APSS shared interrupt
 unit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ram Sargar" <ram.sargar@oss.qualcomm.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-6-ram.sargar@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 17:00:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: lemans: model APSS doorbell unit as
  mailbox, not syscon
--

commit f4ed5a64f485966ffaff6759c46205c1295d0636
Author: Ram Sargar <ram.sargar@oss.qualcomm.com>

arm64: dts: qcom: lemans: Add APSS shared interrupt unit

This commit adds the apsshm_shared_intu syscon node at 0x17c00000 to
lemans.dtsi to describe the APSS Shared Memory Interrupt Notification
Unit register block.

> diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/q=
com/lemans.dtsi
> index e303c95517e70..a5ccdbab597e5 100644
> --- a/arch/arm64/boot/dts/qcom/lemans.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
> @@ -7092,6 +7092,11 @@ intc: interrupt-controller@17a00000 {
>  			redistributor-stride =3D <0x0 0x20000>;
>  		};
> =20
> +		apsshm_shared_intu: syscon@17c00000 {
> +			compatible =3D "qcom,sa8775p-apsshm-shared-intu", "syscon";
> +			reg =3D <0x0 0x17c00000 0x0 0x38>;
> +		};

[Severity: Medium]
Should apsshm_shared_intu be modeled as a mailbox controller rather than
a generic syscon node?

The 0x38-byte block at 0x17c00000 has a single cohesive role of
triggering doorbell notifications to other subsystems, whereas
syscon-common.yaml reserves syscon for miscellaneous registers that
cannot be represented as a specific device type.

Other Qualcomm SoCs such as talos.dtsi and sm8150.dtsi model the APSS
doorbell block at 0x17c00000 as mailbox@17c00000 with #mbox-cells =3D <1>.

Merging this as a syscon before any in-tree consumer exists locks in a
DT ABI exposing raw registers that cannot later be converted to a
mailbox controller without breaking compatibility.  Modeling it with
#mbox-cells instead would let consumers use the standard mboxes binding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230165239.3626=
774-1-ram.sargar@oss.qualcomm.com?part=3D5
