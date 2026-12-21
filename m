Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891069;
	b=KIDrOaFof+udbh3m25IiE7rJPZaDkdzR1Qjvek+UmMgOznkezoGAqLpYn1yYAmd38V8R
	 /9nb4rtFW3igxRKsaN6ARGix3e6ysNwCQLQxwQmDoAK2jTlDeP6BVoD3dtS+mGdZx47kR
	 wZVLVP0le19URnQdRR2XJL7xqCW3TQ9Ms9VasFuhmZaEnJwCZzRiEmgOkCecP3oFSNTQg
	 4JXPaczTxd+BhasXyf6oNDNTCnklHkC/CeBW6hK+j6RrTgu8j73WO85ffkz47X2mfVIyh
	 ZU2KvhUUABm5qv2Q/Op9wJCuP5XpTPE6guIZvNqwGAjdgmAMG7zApnNYf6JnY81zOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891069;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gk+3yfTVg+IyMdE3UclBZhcfmnM5x7LT6XwM6NlIMLw=;
	b=URCKnvcjg/qCqmLf64wsY7iRF7WPLFVMVyM4Yk1dfLLaX7ltht+L4xs9CJEf2bJalVxR
	 VyglbDefBAtPRfME716DkzIzrVWVU/rZvv5lJTLwfg73190lT2S1pf5BONOf9iVSpOVkY
	 xRVigzSzfg9TTCqE+90jiPkt81hwXcjkA88tQjm5qygi7kKLBR06SqnLpupJsFSoi09z/
	 gPUvaCLi3p8w8swGOz4sVoUraImM7wWAoMMWhMDA2iN/v1NsXGDVJ0NqdC7rPQ+qv5f6v
	 3Q/t8J/KWGyiA1ygWstj50TArmVWBCd45VKQ8gdfaFzU0UXUMIxjcnOWG1uWExvZuSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPwu66Uc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAC4606A333
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 22:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iPwu66Uc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B44BE1F000DA;
	Mon, 21 Dec 2026 22:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891068;
	bh=Gk+3yfTVg+IyMdE3UclBZhcfmnM5x7LT6XwM6NlIMLw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iPwu66Uc82buZRvNL47nz10xpPGgwJY5vWgH6vaz68RndEzlJTky4tZywPevYeGFB
	 HHYL1ZWBtAa/pmD1Ngs9SSshWakIpm8EU3synQjqS3yhlzgNjUh/wYIHhX2ad/mp34
	 zes7vJtGzFkzcwcYU3984chNmKC1j9GXvZP0xRzrmeFNG2+xUbJmEv9WdMyLB/29fh
	 zu+qj+dFiN55RZaqhFCHUrjjFeCLQoH+ZHtEsNguqcx/CH3mEnLlgUtnXYvRS8aoel
	 L4RLfyOGPlRgcKQdpVygW6Ae2Frg9sQkBXGW/oNPUeDe9XYt8wbNhHHIy3W67JN0Ep
	 JEyTyBu1slf7Q==
Message-ID: <sashiko-outbox-283387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/6] ZTE zx297520v3 USB support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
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
Date: Mon, 21 Dec 2026 22:11:08 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1 and 6: no issues found.
- Patch 2 ("mfd: zx297520v3: Add socsys to the mfd host driver"): 1
  potential issue (1 Low)
- Patch 3 ("pmdomain: zte: Add a zx297520v3 power domain driver"): 3
  potential issues (1 High, 1 Medium, 1 Low)
- Patch 4 ("phy: zte: Add a zx29 USB PHY driver."): 1 potential issue (1
  Medium)
- Patch 5 ("ARM: dts: zte: Declare nodes to enable the board's d..."): 2
  potential issues (2 Low)

Detailed reviews have been sent as separate replies to patches 2-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-zx29usb-v2=
-0-24b72874c3e5@gmail.com
