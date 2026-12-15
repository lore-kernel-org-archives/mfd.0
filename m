Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344843;
	b=jlSt+UI2porsNthUKy8CV2p0Ep5s5L2fkBe7ujuF87QmdnqEFHvoTd/sVWd/pZwIYlsG
	 T8u+GIxbY3aTyh5y6Q9uHo4PP0uoGjt+kCua8zZKjHnUAhKFkkYTErdaAfK7nNOGddHda
	 8lhs/afrd5ryG5CSsMlAaXqZ6UIxWM/uPHVQKjpUbCo1oTXlwsV48CNW3GuTaOgLLXMIb
	 RsE686EEzn0Gkiy8XAdtFlC7sZgI3PGUlCEyni4hQDdeOJxjSzfZTeCzK0tLqZzKIw8qK
	 jNOxz2rW/z8izIF+G7icWgjFPdo7U9xDMnOT4ch6wbaXVlRUEDwoPhtYbl3Y6C013TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344843;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FD2khbrZlcV3cHhn8oEINq4WciFJQ+wPQMljtg4iAZE=;
	b=SIOc/JiRVEAuKVi0BGuAqCGCeIWFJP8GsWWIweUPveqqO/t8QSeqPwOR8EUxj+dLztOE
	 D2lfiBl1cP7M84y+Gz87IHzy8v7hof1hXJkMK5/qTeaxDOWMLu4DgRWk8MVk4u/27t38b
	 AojNPx1vFZ1UsFkozijDoqyFWXvChOPGu89+T1Juzoffbmg9VlQ8FOM7K8+fF/IeNdEwy
	 Tfld9fJksRQ1Omcx38DtPQ+2h0Wf1nxS4XGg8oN3JbQuT5/LeBIKjoZn0VFEfHH7HKg3Q
	 NtgBOKDwQ5kB2KNxz7yev3UFaEGfrOCnVRHRStUfimfihnf6b3Gc0pJrMwiACucceAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbLVIBUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB204606A31D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 14:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbLVIBUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5600F1F00936;
	Tue, 15 Dec 2026 14:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344843;
	bh=FD2khbrZlcV3cHhn8oEINq4WciFJQ+wPQMljtg4iAZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbLVIBUt0zBc2Rw19JBUCAU5huzBnTCa/MwCe3SaTTi8S1YPOE1RZr89skQzf6jEG
	 exl0lbOFbzVpZoEN+nTogRjI56xNdHOOEPg+qB0L3T7vw1NOHnmbsUNYO4qhhbO05s
	 2g9beoIE0csha8yuNZHftHXgh/5V6ksOscBPFYHNiqqEN5I+NsK6Wx37UuJebVMQwQ
	 SCsjUXxFvAHPirnpS4f8CMxruFMF80h00Sa1EMwb/ItkekIAvyKIp2P8SxlQIfDBs+
	 a7dz+TRiLhVEPUamrWQDrmKhslY5OV0bPc2jduoAErCdcwiClTtPSf2PA4Si1CAJer
	 /U5YlccngS3gg==
Message-ID: <sashiko-outbox-270809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/8] mfd: bq257xx: Add support for the Southchip
 SC8886/SC8886S
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261215141210.617139-1-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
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
Date: Tue, 15 Dec 2026 14:27:22 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("regulator: bq257xx: Add SC8886/SC8886S OTG voltage r..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141210.6171=
39-1-jerrysteve1101@gmail.com
