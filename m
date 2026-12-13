Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157711;
	b=fYvn3l8SfN5bRYiU0dyyU106TzFjD28dAJolsezjHkHupKww+rCuUymYotNIQBtvGeJS
	 gXWWlNpUjsWhRNpii2dgTCiNGOSYtKet+3jMO+Z3HWo6aMszgbjNkdKPbegykxSnvE+Oq
	 CW9J1xjQ/Tcd88JS2e8TGkHzR8qcuKPcgLCtq2Tim6VOP38GnXdXBvLINDbDaazC8llTX
	 XWhBmZMVOLEBcC1kmQfaiwvTl6duZulQ9JZiUFidEsOCrAWkl1qFXgPLvvvMDRGl0LU4A
	 KUYWCSMYRYi4XRUoM3JYpDInfwzaWqfLhF5dGOYP8wKfxaUSLm2zYaWD38vZ2i7g2Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157711;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3ovSzR/klcg2N5ZCWWbORHQaOhBvAcb/XZJQimbUO4=;
	b=Sk9W2ps6LKbtSSSHn8McWs6Bp7JHo69LbjLd3GfT1A3lXzxpGgdmYrNoGq9M3rUble2n
	 37nMCt970g/SBJ++sQta67abhkKAOR0O5gHYRZYJKBA0XoaYPYGD0iiEM0GO/VDc4onUU
	 OPTkrfuOY2kw8rZ+APwcC0arzYv8EuZsxiEh4mVGhF6P/5/Ogk+66rAM6P5iNkRLNgGjL
	 yllxf8EnfzwF48kxSiQ7EDl7Rbs0fYxAxXGhWnSX1NmaE8MlP0ffGmB/KKVbsHENTWBka
	 PcmNLcV75oiUPpT0RyGNWLehyMnVV3hb2SVqOkRhR75JFjz0bRUIXjoruJUxZ6qi9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdNSybGK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB47606A330
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 10:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdNSybGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216011F01565;
	Sun, 13 Dec 2026 10:28:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157711;
	bh=F3ovSzR/klcg2N5ZCWWbORHQaOhBvAcb/XZJQimbUO4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HdNSybGKgx/8pa1sMHTjVnP8anqm2zIOSbgWHPoOQJc6BjTy6n+yyz3ticqwC2fNp
	 c5xkIRQ2NT8ldJ7O7mlodbXgmippgZlwdX4Q27HpystlJb13/VgxfyCXG6M/Lk/TqR
	 A2sY214W0u1VKvQRKldzxFW8VivmRV0CUlePbwkxnI9SObdPTVMEp5yBV6zzgiQ6vn
	 fwY53yuFNehCPhRNpEvXe9XjDduIE3iE0znze/wfbNAZ7F0D+3S1o1C7n+fz0ArGWL
	 hRaSbpxv4Z6+G2p2izY67hx8o3ghuv6nomCzPlLJV0XfF3TxieDCT3Zm8gOrKlgjcT
	 lQVMjzEpJiHzg==
Message-ID: <sashiko-outbox-266635@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and
 Mali GPU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lucas Tanure" <tanure@linux.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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
Date: Sun, 13 Dec 2026 10:28:30 +0000

Sashiko has finished reviewing this 22-patch series:

- Patches 1-3, 7, 8, 10, and 19-21: no issues found.
- Patch 4 ("pmdomain: amlogic: t7: power the HDMI transmitter me..."): 3
  potential issues (2 Medium, 1 Low)
- Patch 5 ("dt-bindings: phy: add the Amlogic T7 HDMI TX PHY"): 1
  potential issue (1 Medium)
- Patch 6 ("phy: amlogic: add the T7 HDMI TX PHY driver"): 1 potential
  issue (1 Medium)
- Patch 9 ("clk: meson: t7: fix the HDMI PLL"): 5 potential issues (4
  Medium, 1 Low)
- Patch 11 ("clk: meson: vid-pll-div: add rate setting"): 2 potential
  issues (1 Medium, 1 Low)
- Patch 12 ("clk: meson: t7: add the video, VPU and HDMI TX clocks"): 3
  potential issues (1 High, 2 Medium)
- Patch 13 ("dt-bindings: display: amlogic: add the T7 VPU and HD..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 14 ("drm/meson: add a driver for the T7 VPU and HDMI TX"): 11
  potential issues (1 High, 9 Medium, 1 Low)
- Patch 15 ("drm/meson: t7: add a cursor plane"): 6 potential issues (2
  High, 2 Medium, 2 Low)
- Patch 16 ("arm64: dts: amlogic: t7: describe the video clocks o..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 17 ("arm64: dts: amlogic: t7: add the VPU and HDMI TX"): 4
  potential issues (3 Medium, 1 Low)
- Patch 18 ("arm64: dts: amlogic: t7: khadas-vim4: enable HDMI"): 1
  potential issue (1 Low)
- Patch 22 ("arm64: dts: amlogic: t7: khadas-vim4: enable the GPU"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 4-6, 9,
11-18, and 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com
