Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598746;
	b=IA+Zx5CjJNcna2g6DJYCtpyVRzyjlByw1n1dmWTwLx43EWUTKG7Z08ifiKps14dnySaF
	 meeZM8U/jPwoNAQ0w6vm3CSbM1V+qIZB+Lmj+P0B3kJsy1bv4T+z7PzQDGhsyrg/9w/jb
	 xTfVFjhaTXSBIOZjUrpsG4hd7SNYCEbfSxFxZL6/JOtWoZVNNiKHxAX6zFmQomgIW4wva
	 1I8pOxE7/aS3jSYq01G7rJ6AU6hqOVaBnkNOOY3KO214zY69opfGuZVAzudb8Zxtn/lGP
	 K8TACCuLqRfl4ky1n+ntAg2rHzlarSlTmbZj2D/RNrXPzPP4OoifFX1MRoY8w4o4HgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=GKYG1oqk8qssKBgRgWeukDp/iU4ycpmOVlcZnbzeanc=;
	b=nGoJPLiwcozff+hZTe21mQFdLXHN0jdWC9xGnP2pDOD6b5kzl2AjbKE07JjeFqHBa3ub
	 HuUonsj8z6Vva4nHEQUYwhij6e1H/yyUuGhgJ/06YNrBTFc7A0B9OqmLREP6sRRPxa+Ul
	 ysc4M+uJBkJi1iyz/Iqb3BeLpjlbKI/r513Vdk+aNwtFgsyE5EaRKmWsFRT/8g7mvlSmG
	 2Bubv8+LDZU+cpBeCkALt9J+7VezR16eZoGQhjoFg4Bw07cOKiOnqf6682pJiXiE1W6mR
	 duW8m7NriIvUKT+fEfbb3wqddmb8dfKTJfWju6l3HRNKp9oCKruiqNge71/uGi2O4+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKVQOJ67;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD699606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 23:12:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kKVQOJ67
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65B4F1F0092B;
	Sun,  6 Dec 2026 23:12:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796598746;
	bh=GKYG1oqk8qssKBgRgWeukDp/iU4ycpmOVlcZnbzeanc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kKVQOJ67txyvVBpw8Twkb4hPyatq47qT8Nfo4lHGoD0NCArIuPrQ0NLXNK29c9ZIR
	 2U/qfL76gVwfVz5Tgxy9PW51v2G30PjHV4nM8hCGMilF2dUCK2GhyptQIpEKvbui+K
	 j9R/MFvdreMiE0HUIE1qF6f0WOtI+WC8+kvBozIg7WhpfPD8JXi+T/96GL5wGRP2g+
	 9DFwQBNuUPsuDtkAT0Ezquhc9CBJFOkfe8HrAgqdJbtd3OXaX+ebqY6viINNQa1guC
	 ldQVgZp4BDGLPea/LMENOsVKxhNJtnOY0KilgV+tK0RVMneVfYVVoDBOPrerd7+6e6
	 IYLHNBD/fOehg==
Message-ID: <sashiko-outbox-253004@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: remove unused tps65911 comparator driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julian Braha" <julianbraha@gmail.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261206230239.3574694-1-julianbraha@gmail.com>
References: <20261206230239.3574694-1-julianbraha@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 23:12:26 +0000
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
- [Low] mfd: commit subject does not follow MFD prefix and
  capitalization format
--

commit c8ebf0ecd4eec011ad8fba8fcf269ad0f3dc11f8
Author: Julian Braha <julianbraha@gmail.com>

mfd: remove unused tps65911 comparator driver

This commit removes the unused tps65911-comparator driver along with its
Kconfig entry, Makefile entry, and associated platform data fields.

Link: https://lore.kernel.org/all/BANLkTik7kNzrCs9yv2DxTZykWGLw_QDDnw@mail.=
gmail.com/ [1]

> mfd: remove unused tps65911 comparator driver

[Severity: Low]
This isn't a bug, but MFD commit subjects follow the format
"mfd: <driver>: <Capitalized description>", with the driver name prefix
and a capitalized description (such as "mfd: tps65911-comparator: Remove
unused driver").

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206230239.3574=
694-1-julianbraha@gmail.com?part=3D1
