Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421801;
	b=4uupo59978UZjOb/SGUmgnq4MbwI1i+M6rlJGEXl3bSC98IC1J9qMOWaKd7RlsZlwqou
	 H6hwe82VnTMWJIndd5VXIGb0xu9Hstvub5xKuz41Hk6hIg6M4OPrZaKAppGNypMlVwmBQ
	 IwaMfu0goa0M9RSQ+hHOO7t3GPyMKTu1+gjI6z6467w/B1MhTnNcwRRM27l0ChWz2MOQ7
	 VVYpvDXoVJu2CscMwBx0oBlIIxlX+KgpqfAEF9VZ9OKodoNfKX6ZEvXQ+na+uieWHb+1E
	 bF+kkfSUxWsQmCS0ChYdPfAo+W/1QYyBlakxBBigu+SSyjaEKm7cnyjOqJuxRx8LlnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421801;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JoD7uVRvCtK0MSUlI7x9Ig401BVu4b2J1KkBbw57Ss=;
	b=L3RenpodcFjCDxjUG+g1w992Tgs4fvjApNkWpfpZ9YkGN6rG0C4aKcRn40LuPxLz0erl
	 3lqZrTYJjZTXOUqr9bz3IU2xfKQQ8haKEPEzDXHQcApYtcEgMtqyaqo/0uTa9vLLBFXNa
	 RGgTIssv3HJ1OlL1cQ5vdZks/ZGR743imZ8pfzfPnsxlXC6+weWNsRO1xh++h5PtdhF/E
	 QdBVBp9gBcJKXCuESNfBB2VLsNPiUT7PKjAadjdS9cArBWfa4aOJftQAVlvI4rJvwFRtX
	 P5LzCoyWShRCCzZohvC/QqwwcqNgzP2Y+WtiT0LVwNG1wPjn5ucx/p5jBABtOxrsWMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxwSj0ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E72606A31F;
	Mon, 28 Dec 2026 01:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxwSj0ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDA681F000D9;
	Mon, 28 Dec 2026 01:36:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798421801;
	bh=/JoD7uVRvCtK0MSUlI7x9Ig401BVu4b2J1KkBbw57Ss=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dxwSj0ca07nUOsIM2opTTKWcXnIuX5f9zpykh313SMmFTn1z/0HQkXp17Ep0iBs0g
	 rPZ2jKVWzUqMNxgoSNaPGy7TNZfq9dy8rnAJ1rb+ga5JA54RwparPmG7bUGjHjcDGP
	 G3Qwy0Qo87WXdR3cd5YanOp7PJMgJ5docMWqzEzWSwpyueokOb7IIapeXZTKsvNRcq
	 BRzY54bOEwpZbKZPM7Qhp/0X3VAHeh7gYJ4KpHzfIVtbJRPR8F9v1bpFF/Ck8D12sQ
	 1dbWsAJizJh0Cr6egj5jjN5ceDhcFkZVsUgXesDMi01wuir2tYsc3OOovVRzqulabg
	 GWfKo2D1jmZtg==
Message-ID: <sashiko-outbox-289915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2
 receiver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shuwei Wu" <shuwei.wu@mailbox.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, lee@kernel.org
In-Reply-To: <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
References: <20261228-sg2000-camera-v1-0-f5e7c5b5377e@mailbox.org>
 <20261228-sg2000-camera-v1-2-f5e7c5b5377e@mailbox.org>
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
Date: Mon, 28 Dec 2026 01:36:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: media: sophgo,vip-syscon phandle used solely for
  per-MAC resets
--

commit eea17bc11ecfcfef58ea98f3fd4f7e969e1b4cc3
Author: Shuwei Wu <shuwei.wu@mailbox.org>

dt-bindings: media: Add Sophgo SG2000 MIPI CSI-2 receiver

This commit adds the Devicetree binding schema for the Sophgo SG2000
dual-MAC MIPI CSI-2 receiver sharing a six-lane D-PHY.

> diff --git a/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.y=
aml b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> new file mode 100644
> index 0000000000000..ad99a71934d19
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/sophgo,sg2000-csi2.yaml
> @@ -0,0 +1,220 @@

[ ... ]

> +  resets:
> +    maxItems: 2
> +
> +  reset-names:
> +    items:
> +      - const: vip
> +      - const: cam0
> +
> +  sophgo,vip-syscon:
> +    $ref: /schemas/types.yaml#/definitions/phandle
> +    description:
> +      VIP system controller providing the per-MAC reset controls.

[Severity: Medium]
Should the per-MAC resets be described through the standard resets
property instead of a custom sophgo,vip-syscon phandle?

Making sophgo,vip-syscon a required property locks in a vendor-specific
DT ABI solely for resets and splits reset control across two interfaces.
It also couples the CSI-2 consumer to internal VIP syscon register
offsets and bypasses the reset framework for shared register access.

Per Documentation/devicetree/bindings/writing-bindings.rst, a system
controller node can directly expose #reset-cells as a reset provider
(as sophgo,sg2044-top-syscon.yaml does for #clock-cells), allowing this
binding to reference the per-MAC resets via resets and reset-names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-sg2000-cam=
era-v1-0-f5e7c5b5377e@mailbox.org?part=3D2
