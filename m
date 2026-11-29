Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944484;
	b=fZmAlzu/zAJ2WbfjOVFKEzJV/QwT4/yEserVIojf6lgc+8KM/Wmy/DBrAPG6/IJ/6sGh
	 ihPIHXuj1ZrWdMfdz47jbYqX2rF7uExAJOh6C5wLkXHkgqm0ddKbXh/37SQTdrN3UsyD7
	 oB8EzPA9G+iGe6lMZW1Z4z1AstU1tBPaG1BTbA06Ox8Gte4O1aZMi1d3nC7cxf8H7CubD
	 sWOhTTHA9dKMzp/TZV9XhvbH+aJg4+mXlmYX5E5jYRHwDjO1mQt0NyDaYmSXLnhjQH3VR
	 7Gm4fE98J6SsZTDXa/k80BNypjAXJCoTW0fSw1OBVoo3fcfWDH1EG3io/5HEswI8sYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944484;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=w+rYMMEpUcFptiCeDwvoHCwSJaYWBkdPte3mXkZzSbY=;
	b=UbqgAvTp46cYOUIOPnwbgjGfPJjZH2juNMZxygS9LkLjONdjX6wwGRDMWF1lcp5xIpR4
	 W3oE26q/QOU9DPna3nHIsLSUANnwWsDiLd6VOzwyatHMfVt3+Mm7QqdbRsxQGvzIIGGfq
	 OEMP+jO/sXS5gq4O95JonaF1Nrk5v32BFAzHq/bx71cMePa3kMaHqPYSQQZjk83QGe7T8
	 JQjgNM2z5Q7kBeP8owqLGI3SKc6UDwyHYXNxSutnIyjsEu/jYWvWgYu2cBGp7Z/QqKSg2
	 YgtapPf7Fq9Q3JdfGX/q8pP2oAEMXOu0rsNsEqrahUyisoo9QJd381212kGEeoVKELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoQdPQds;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD152606A31C
	for <mfd@lists.linux.dev>; Sun, 29 Nov 2026 09:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoQdPQds
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CE2E1F000C1;
	Sun, 29 Nov 2026 09:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795944484;
	bh=w+rYMMEpUcFptiCeDwvoHCwSJaYWBkdPte3mXkZzSbY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZoQdPQdsGMW/OMNhq3vlk54oFQnC1f9MBYXwYvoRao/y04u5iUI++Gt7pbrvGheW1
	 kE2kpQOG4B2Ag8yW6WxrbX738wIXvInJaIixtSUA6v//GUd/6Uk+Mn/KxZ6A6ln4fe
	 eQN+jNi1Imrd7OgTuEcO61qwXBtK2oGn88XDc68ShIwcQkKGXpYL1kY05DCtC6dGXO
	 sa0CViWsfk/J/321VNyX5AVJh+FGEWpSaPGyAkOESFBAnE5DL6VzQKzhDbmBLEy8co
	 fQBgEQN6syoIwPUuk99+Fz7t/Du8l+uiY+O0c779czMPx3wHHA0ODcTwkp9KT5U3GL
	 e8aYvMSUk7teQ==
Message-ID: <sashiko-outbox-239460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v23 0/5] Add support for NXP P3H2x4x I3C hub driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lakshay Piplani" <lakshay.piplani@nxp.com>, mfd@lists.linux.dev
Cc: lee@kernel.org
In-Reply-To: <20261129090506.101213-1-lakshay.piplani@nxp.com>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 09:28:03 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 5-patch series:

- Patches 2, 3, and 5: no issues found.
- Patch 1 ("i3c: hub: Fix downstream address reservations on par..."): 4
  potential issues (1 High, 3 Medium)
- Patch 4 ("i3c: hub: p3h2x4x: Add support for NXP P3H2x4x I3C h..."): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129090506.1012=
13-1-lakshay.piplani@nxp.com
