Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288141;
	b=yZtbdy+5G3ew2NrH9sho8gEGOqylfe+lLmt81zv2Wp1dy+0vgygZ9FAlcLfIrrd0KUrP
	 WlmSlgRFgJet+wT/y1+8drbJH1RhO4cdKJiOqCjhZ0enDbUPyn2h/3bNXjCnA88HgU1ZY
	 kBHywkMJy5TzdWH5jyuvgzC1s7MripeNd2+Fe08vnuE6Se21f1ZwCPeYIPCsq1+4k0mkf
	 s9OpkDlkQum6LtPtUm8dmI8e9ROAeOCsYsmdQAIBGoEF5LiW9Tmgc8bg1L9meyzegfpY/
	 5X0K7NEUEGrRrsetAeruKS3lWE1RhSo50OU20FoYna2egBv9s6iRGZnvS82ne1jExAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hQ3kk/v31kvb01ivboFbYtcmRdnR8HEdmmFyVSnCD8E=;
	b=TAV/kxQbJWrIkbrkrVyJmSd7HaN9s54+rVWIKh3xaAzeOdrOtWDC8+mrQra0PGvR9qPO
	 GwRkpM0TAFd5M6MxeAbhdkFQsOskSsGR+QIi2PBnHJW2ysfWecbGtbvDfA2QW6rD5nf0K
	 zdB6mcxoZE1FiUD5E0+Qd78P371Nn49g9MzCIaxlFADlrlbNXC72Wc9TxXdTjK1MmUhT0
	 Ddz4/3NuspEyrlMPc1OR4ATeXRQ7pCXcdmy3TWPaAgrrwEBEXgMclVytyDsba9UrbUmyu
	 WUuOLBYxc+SOFzfbKxgiW+4gFj85CbnZ53lXRNP77YiobQHuDN34dxj51V+WTclubYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHOJz983;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617D8606A31A
	for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 12:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHOJz983
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58681F000D9;
	Sat, 26 Dec 2026 12:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798288141;
	bh=hQ3kk/v31kvb01ivboFbYtcmRdnR8HEdmmFyVSnCD8E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PHOJz983HbZgHum3dsSz8z73ye4DD3baVIx0cfuuhLV/EybKtHHsZO+X9GTonZh+F
	 vtyp/RzkN4E9xkejE0giDdWHCsBMqHsZf6FX/kXxKy8LGTTRx7fGAquaz7wdOf6VFs
	 tPU4XTm+Gryql68qRhtF2J8+7D800+TH81gBSxypICZJFGsSeyqPraRiEItrpWNeQw
	 pxpBRASQBts0hvSxXIZpZYckdVMwvbdx8fSiVcc658Fdp0sOltGyTPEhKgkSju5j0d
	 w+sRayAvCAYwso+6xq2t5Nx+eS39o1V0OGi7t2eGUvsZVKJGOjsinSPx2Jwb/Xul7w
	 H4Q5Rii65Ksig==
Message-ID: <sashiko-outbox-288938@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/5] power: supply: Add Maxim MAX77843 wired charger
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
References: <20261226-power-supply-max77843-charger-v4-0-3ed918e7fe64@gmail.com>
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
Date: Sat, 26 Dec 2026 12:29:00 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 3-5: no issues found.
- Patch 2 ("mfd: max77843: Remove children before releasing the..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-power-supp=
ly-max77843-charger-v4-0-3ed918e7fe64@gmail.com
