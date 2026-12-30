Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650170;
	b=aZRaoYldgjRL4ePAf46+585AUm93Czinxnpf0S0+gPmD8d2B4QLInRTX1zka0C3BFile
	 lorPYm6CU05lOeE/YYElv+a/pvHrfAm0a807f4x0iLzRsp+HCjPNu4NAT+w47mU4yqK8g
	 9AnMHNzcCySl1YM3P602JCCjSsLT7k1W07mecaQ2eztCv1A1/lER7UquiyQ+iqA8+Ff5K
	 6VfE4+sAgqVo5jmt71KYMMDTY+M+F+1j1em/I1nguY5kVz1oJ1enDk/4fIUmALaTxCut4
	 9NhYuDjFBOUwp6SRDEQ4Xyla1izle953ElCOojWrp7GVnhtN8goR+ljLl/w3uefOpfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O9+X2Zz1wbvY6NdR1g1m6GfEc7Z11vOE8ioEdFDbEDs=;
	b=WlM11PyPxGRR7wrdHEGEp15Sr6ey+iMbcYHIlYUoX+bzISl9oy1+qtOvtUFqD8dbQFUK
	 SZ8e9TI7CTQZiZR2fPB+a69wfxuizq8tCEYpcS/udwx0RYaLOvnjstpX1ysF3GoEGtTl2
	 sVdX5KhjoGKV4dSa6Qec1M+7eKOrN9qXZuZ0HBoRM4gfi6LQ2NV4lTq+liw3YUMTaXait
	 xoPOPZTR0jViSbN4wB9jCtl/frzG+sDyT3neN/U5rmfA3PXTyWvVL74gPoJClo7pvYQfL
	 qmIOUNp8n2PqJM/F4VIURvo3yZ9SiMvbnbE+pKeNfsMKnaXvqiny2t/PQpiXPERcEqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBAJ4gMA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEAA606A686;
	Wed, 30 Dec 2026 17:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBAJ4gMA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 201E41F000C2;
	Wed, 30 Dec 2026 17:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650170;
	bh=O9+X2Zz1wbvY6NdR1g1m6GfEc7Z11vOE8ioEdFDbEDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TBAJ4gMA9Edto1EuTEcrhAkYMhErSUq2Y/xl+fgThIxRlgoBkwe40j9/rxIflCu5G
	 eJl7KfpzPAShE+K87Z9WMlGtYc+j/lca0MVyf1HNcmeZb3QGO/aobulebAdpA3ckq6
	 slL5pp+PzmfYjqztmEZFKPnMzzJZzmpWubAZzlYKBcxvhtOP3Y6qqV4Bb4P0CVG6OI
	 NgfyUC5vJFXeO4kJklimKyxSJQ+f4iBm7U8vbiLRTMdsSQintmAXBFLpNpnBJ/GQ1e
	 aCJmO9EcRjXIMBfyYvPpv/t2G+pdekthl7VirqeT+yWNA6RYlTuBapSVj6z4/OhHIT
	 6zoVepxdBpTBw==
Message-ID: <sashiko-outbox-293121@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/8] arm64: dts: qcom: monaco: Add APSS shared interrupt
 unit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ram Sargar" <ram.sargar@oss.qualcomm.com>, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-9-ram.sargar@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 17:02:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: model APSS shared doorbell unit as mailbox,
  not syscon
--

commit 32595d62924dea0cdfb3a62672fdc1528c5a852e
Author: Ram Sargar <ram.sargar@oss.qualcomm.com>

arm64: dts: qcom: monaco: Add APSS shared interrupt unit

This commit adds the APSS Shared Memory Interrupt Notification Unit node
at 0x17c00000 to monaco.dtsi as a syscon.

> diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/q=
com/monaco.dtsi
> index 00d3573444d39..244f31090889f 100644
> --- a/arch/arm64/boot/dts/qcom/monaco.dtsi
> +++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
> @@ -7451,6 +7451,11 @@ intc: interrupt-controller@17a00000 {
>  			#address-cells =3D <0>;
>  		};
> =20
> +		apsshm_shared_intu: syscon@17c00000 {
> +			compatible =3D "qcom,qcs8300-apsshm-shared-intu", "syscon";
> +			reg =3D <0x0 0x17c00000 0x0 0x38>;
> +		};

[Severity: Medium]
Should apsshm_shared_intu be modeled as a mailbox controller instead of
a syscon?

syscon.yaml restricts syscon to miscellaneous register regions that are
not cohesive enough to represent as a specific device type, whereas this
0x38-byte block is a dedicated inter-subsystem doorbell unit.

Existing Qualcomm DTSIs such as talos.dtsi model the APSS shared
doorbell block at 0x17c00000 as apss_shared: mailbox@17c00000 with
#mbox-cells =3D <1>, used by drivers/mailbox/qcom-apcs-ipc-mailbox.c at
offset 0xc.

Merging this node as a bare syscon with no in-tree consumers locks in a
non-standard Devicetree ABI without #mbox-cells, forcing future
consumers to hardcode register offsets via regmap and preventing a later
switch to a mailbox controller without breaking DT compatibility.

If the register interface matches qcom,sdm845-apss-shared, this node can
reuse the existing qcom,apcs-kpss-global mailbox binding; otherwise, it
should still be modeled as a mailbox controller with #mbox-cells
alongside its consumer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230165239.3626=
774-1-ram.sargar@oss.qualcomm.com?part=3D8
