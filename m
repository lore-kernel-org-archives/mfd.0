Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370194;
	b=QFSLVKTQbFDTpwvFQSH/Lgc8a3Mdl1GSkgmyX3lfQG0Bm29PS9OufOrABnP5iZuwWsry
	 1CK2JzgpyC8aXgrVhplghhEfQmt6A0Qr1DBBddPuubXinoV6yxkBuqUUKItBCXl2XsoG4
	 odGpVSCsDKHctg3Zb1b6375ED02CCax8tQB/Ylsxv+wUhuikpy8zdaCvAixlZGzFxNlkM
	 RXKXpUOoBWLlHMcvGxGqdh95jUMPJenvdeqRje9dPX5qPA8rAtibRvbItoG5D/klLqayM
	 3FG2LAGJOnlQq91OUb2nJf0l4PRrRuDgpxkwMvFiuW92Wou7sjoqB2SZUq8MO8hbpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=maj+G00/8GIi+TztnQID8dEjSk4qhCYMQZCietb0S14=;
	b=2XdL9q5WAHmXOClQRdvPn+WffI00nBMf4ziDEN7zVIIhQfs1+Uyh+cAPLIW0FIjNxTCM
	 jjEU7Bfda6XlwI+r05eKPxvP8pqad9nsHkB1Pj5zK0vvG1gz0ANELizHKVXIiP1EYmSg0
	 P6yvpntLa59m41yrUUN5IfdpgcbZQpR/QPTv9porjzgBL2gc8HLRFsvX4UbfA40UBLPM4
	 WXWWhakS/QCztYtCpsveDPVF9AuQeQSZkJzgC7Uxy7nlkm1r+PHrtW/V+AhzMbgDEPR37
	 b7zyG0wnv82COKd7vXh8FqRzRI19hCxQe6kRD0ZxlPWy2ZT6TgFPtsM1kA8qQIWI/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAqXPl5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C21CA60A261E
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 07:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAqXPl5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9081F000CE;
	Fri,  4 Dec 2026 07:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796370194;
	bh=maj+G00/8GIi+TztnQID8dEjSk4qhCYMQZCietb0S14=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mAqXPl5ceIVN0KqGBto9JRMbnoprNpWu4CjQpSsPb/VBPCkOXo6KJZINkFvHSGf7H
	 7q3ic7TQHUPOEFDpMR6nItRXATH5PA5uzszYXKpUlAfnFzNNF9ZkgZ0iA9wFxKCas/
	 KBleZtpseCEoRQuaJklhsR/6aNrugLZQVwpgB7KufQA5DWAiM9ZgG4rO4addFZ12u2
	 SXM2D8RLOk8RZo3VwIQ1kREloh8F2QbJDOugxhDdAWDSYn821BZ07g2+EkpIkHKSec
	 XDjBnqy1LLi5adBxb5IHc9jxvjZCTkMGzCeUMJcsCp22sP+KTslQRph5UDDmZ4NZvf
	 Xo6HtIr9Pr3yg==
Message-ID: <sashiko-outbox-249339@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] mfd: rk8xx-core: Don't stop RTC during RK809/RK817
 probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arash Golgol" <arash.golgol@gmail.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261204073756.13896-1-arash.golgol@gmail.com>
References: <20261204073756.13896-1-arash.golgol@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 07:43:13 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

> RK809 and RK817 have an internal RTC that is managed by the
> rtc-rk808 driver. During probe, rk8xx-core stops the RTC by setting
> RTC_STOP in RK817_RTC_CTRL_REG (via rk817_pre_init_reg), and
> rtc-rk808 later starts it again in its own probe function.
>=20
> This unnecessary stop/start cycle causes the RTC to lose time
> between the two probe functions. The duration depends on when
> rtc-rk808 is probed. When both drivers are built-in, the interval
> is short (about 20 ms in my test). However, when rtc-rk808 is
> built as a module, the RTC remains stopped until the module is
> loaded, resulting in a loss of about 1.9 seconds per boot on an
> ASUS Tinker Edge R.
>=20
> There is no need for rk8xx-core to stop the RTC, as its operation
> is managed by the rtc-rk808 driver. Remove the RTC_STOP entry
> from rk817_pre_init_reg.
>=20
> Tested on ASUS Tinker Edge R (RK3399Pro), which uses an RK809 PMIC.
>=20
> Fixes: 586c1b4125b3 ("mfd: rk808: Add RK817 and RK809 support")
> Signed-off-by: Arash Golgol <arash.golgol@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204073756.1389=
6-1-arash.golgol@gmail.com?part=3D1
