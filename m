Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397450;
	b=riCQTb96QfeLp8xsCYAY5yaHvSejw5KcUTIkDi/W0kSKi/lKhMwHLU/StCEkAsTs5md6
	 nqlczFeZ9jmazGesQN1pUTixwHD6o2BVdpDyTXvnomyjDqL1DAqq0F06lXGNg+IJB6/jl
	 b7soBwEo3qU31xNmoJ/46gRFqQN/FeiTe6u3UyLx88e7xKwSVu/BJq2oTGLr+e/Ey5EsG
	 o3e6JC0UpmWDsTHlr0suxwLBAtHl1LuItDFHW6hpt/vak+QVAK1mpu5pi/t1ROm2aIqOx
	 7EZsGSaQgI1OUS9efxO87oKCPs0KD/ywiCmjB3Kk7RAbjHFBJ/NSUk/pnsyI+5NYKYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8/isYYoFnxQeumcX6GYyZO5hm2y7HjX2zTZK/dmetIk=;
	b=r/3IWt2KZ4wTk7YavXG53biKSqaBOb8sBm6CnOmXPry+8UE77Fv3gA91S5jHmvd+LMo6
	 faYpnaQa9uHVF9PTm/8BT/nbFFdFJiGYeKjrvUfpJ6LRX+FoDWl5xUcXxWrDT6p7y4Ynt
	 AruOG+xd9vtycfh5cD4a5Ed1ZmDMcdWy751symgh+8ra2FN7LfkpZm7kfi5j5btdH442M
	 wQYn9Oke4Ri+cCGuVId39PvuALzw4Em5KT2I4vAhJLqAg3eUddxwYjxq3s3VBhbvr+S+i
	 Fq9TA2eWLiZu+ObX3chX++ghsiEBPyLLIUJ1KgnYEgkU4/5EKJTMIAJbswHyoZywdNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAuS1ECr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAE7606A32F;
	Fri,  4 Dec 2026 15:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AAuS1ECr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BB041F00897;
	Fri,  4 Dec 2026 15:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796397450;
	bh=8/isYYoFnxQeumcX6GYyZO5hm2y7HjX2zTZK/dmetIk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AAuS1ECrMQUgwz2VTTAchIXwP/TlJ6VcgrA0X37AqfZXc6J/w+pXBWsl0rCMH7XMh
	 NRDmRJE9ovYaQtTrXwrU/BJQkAWw+6MBX/9lfezX0Nxf9r1OVkrZDofx5ucaKK8rFC
	 LneBEjO8oKLzvqxyhnwMtf5oMMxAxWeSNWfe4PbVyh5Gc4bH4/Hvp03OsVU8C8hqfI
	 qbWIuShKeozVJ5HoPsTI4ZnNMcDIZjm/Dly9UjbGsK2hPdR+3F1gSPzMlYeInzZLfD
	 zJmH1f5iBK1d8TWyZmHaEOlir5ywl7kyhgrFPxKXHhTb7MPqnxHVeoZskC/XDxyZFP
	 c/n3TIA6PIcDA==
Message-ID: <sashiko-outbox-250077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 5/6] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204151052.393800-6-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
 <20261204151052.393800-6-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:17:29 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: arm: bcmbca: missing brcm,bcm6755 compatible for
  RT-AX56U
--

commit 79436ce26fa97a2c5c6adb26746d0b4cae4fa489
Author: Wadim Mueller <wafgo01@gmail.com>

dt-bindings: arm: bcmbca: Add ASUS RT-AX56U

This commit adds the asus,rt-ax56u board compatible to the BCM47622
based boards list in the Broadcom BCMBCA binding.

> diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b=
/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> index 354bb1420cdd7..3d957de7446c5 100644
> --- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> +++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
> @@ -25,6 +25,7 @@ properties:
>        - description: BCM47622 based boards
>          items:
>            - enum:
> +              - asus,rt-ax56u
>                - brcm,bcm947622
>            - const: brcm,bcm47622
>            - const: brcm,bcmbca

[Severity: Medium]
Should asus,rt-ax56u have a SoC-specific brcm,bcm6755 compatible instead
of being listed directly under BCM47622 based boards?

Since RT-AX56U is based on BCM6755, omitting brcm,bcm6755 prevents the
kernel or firmware from distinguishing BCM6755-specific hardware
differences or quirks from BCM47622 without matching individual board
compatibles or changing the root compatible ABI later.

Following Documentation/devicetree/bindings/writing-bindings.rst and the
existing BCM4906 and BCM49408 entries in this file, a dedicated BCM6755
based boards entry (between BCM63178 and BCM6756) can list asus,rt-ax56u
followed by brcm,bcm6755, brcm,bcm47622, and brcm,bcmbca.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204151052.3938=
00-1-wafgo01@gmail.com?part=3D5
