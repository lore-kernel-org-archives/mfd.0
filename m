Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398457;
	b=V/bYX2fQrIOIlpulnlbERECtM2t3y9VSUtksDAq2RB2xSqCJJidT2Lgbq6Vl4Yo6RqM0
	 XRh4S0t/Q8r1jV9/9HUeCrzU4QSRj76KFg/mVY0s/29yPJFCMmCfI5wF3PnFK21Im5fIm
	 rG4GvogbiiQedk6GXVEhVG7oQaLhbrKmTV9VChMUSpf8/R0mdEgW5+yqMw+OfhZZscoWT
	 gZTucI8rPzIY3U3nYjJGSFFVhBAYQhboAFwMkuk9rDqzAkcw8pXTKLk27tSyEpd4mOqgT
	 rwVnTy8vM953tfUTq1/wNUI76mnV+SXFPrN1KCzWXKyDjXqXUd45ajSaVmrS/eHrXPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398457;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ogpiBu1Zm8qiLjqVf/LSvNj6AJ69LIsdV9a/9B5BZ4g=;
	b=nxFZefgeMipc498K/uxuI6K9HSzoB0ScwwLBvLNMwB1nwo2T1U5CYweKA57MjLQakVQq
	 62HR2OnO40COWirhEHyw/1i/kVYfTt1XtLD49XOSAVI+WKPtEN/yfhkqLJcpNjXgV1vQ5
	 TT2Gi2sLrQBT/iA/2/jm9F6E9XO+fd/Ux7FaVPJd7cVgXGrrdy0qQY6Hf+bHbVqGHJLJC
	 GAC9QzFaKm8Z8+zRcsuCaC8R9lfYHxldtw+/S5bWlhrPTkfNKD7RzkpoQjXU0UYfd9lsV
	 rJQXAKEyfHrjk+b76W8f4M5krlNCZNBiP5+3af8U/ia5k6AXIttTNOy99O9njDQqSig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Rat4q2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5D9606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 15:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0Rat4q2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AF8B1F000CE;
	Fri,  4 Dec 2026 15:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398457;
	bh=ogpiBu1Zm8qiLjqVf/LSvNj6AJ69LIsdV9a/9B5BZ4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e0Rat4q2M0zqSA+lwuf9fWdLvfRg+wJhCE5bKKNGwjFLZ5TaoFhkNgVkaZaY1Ey0g
	 T45Q0rzLxmQFRxbIeXjX/19mlHvxm253EL8Cr/mWrsrI3ISAPiatMlw79cbTy4gynq
	 7JZdKW84gScnWYtwtAwLQmohfHRIxdmB43l1JwBfIXvsSR/25zLCO8ySL+HB84V+XZ
	 KOG73WFdV7UCh96aocwiJ9pNc/vhzpf9DVwRDHefb+feVoIh7BOm8sqxUXEDxfTGpZ
	 OYtjKiCo5wgI54St/Ehh3ClbiiJXwnJLZiWd/vS7kFer3qYFx9NC37eLx9tUM/Dqtv
	 m2WTPDu9ZSTYQ==
Message-ID: <sashiko-outbox-250118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/6] ARM: bcmbca: Add BCM47622 SMP and ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 15:34:16 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 6-patch series:

- Patch 1: no issues found.
- Patch 2 ("ARM: bcm: Add brcm,bca-smp enable-method"): 7 potential
  issues (6 Medium, 1 Low)
- Patch 3 ("dt-bindings: mfd: brcm,twd: Add BCM47622"): 2 potential
  issues (2 Low)
- Patch 4 ("ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO..."): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("dt-bindings: arm: bcmbca: Add ASUS RT-AX56U"): 1 potential
  issue (1 Medium)
- Patch 6 ("ARM: dts: broadcom: Add ASUS RT-AX56U"): 3 potential issues
  (2 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204151052.3938=
00-1-wafgo01@gmail.com
