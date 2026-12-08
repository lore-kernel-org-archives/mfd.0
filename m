Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744510;
	b=ZJRKg5GbY+SJAuwReuA5dTl1r7FbefVK8rVO7MTbl6pUNm7XYgMbVjgd//hOkG9w4I6T
	 rnVFj4V8PAvEsEXBo+dxgqPm6WOQZ11Q5I8Y288idS6bCmugE5rbTgCeiG+4BfnIUVWrW
	 4VjymfEH5vUJEB8MBRVTzVn+/Z2yT352VFZvFHLy7lmvl/uddFSmlDRRp34NxLvX43V4c
	 rnAB+JhpMN9WxIpY4u5RR7ouDY5X7Cuj6FcIz7ynqBXh6lIYMyXNPzF86d2KgPieffzIS
	 C5gf8JZwN6a+JDSUQ40N8/WAZgfrjGbK9pBmdGz7TQplwFoC7DtwUPdLIxPA7j7XIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744510;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ILj6nkUqJrnabp1DdFr4EpShoLRd3ICYQ9kNlrmXun4=;
	b=gxmaT49nO6ZSKo4WyCbB7Ye1OC1eLxI1hYkJEw3sdzlMJ0Y/eN/ZHmmzhqs89IyZUIuE
	 MZ3Bg8fMmXGW+FL4Py1WS7OLfBglKz05FTNqcG2otVdipv5u3mfQPSOnVtXq9RV7Qge4q
	 0UxdqZjmkeRLXuNmBJHLsaHtllSUxKya5MSWDLXfCI8M9MZrh3McuAf5kWyAphHvrycuY
	 HDVCVRTHziqgbVqZ4haOwW4Cgs1LNh6sA7BC/gOeNYsIMg+EpfOpwMHz0iaXtyVefb9Cm
	 c657ZSvMXxl1vEATl4P/88S/jneFXSerJzfQhKjKVLAb1myJ9kN277cItOweYG7pWcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3mCyJ4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74573606A688
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 15:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3mCyJ4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05BBF1F00A13;
	Tue,  8 Dec 2026 15:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744510;
	bh=ILj6nkUqJrnabp1DdFr4EpShoLRd3ICYQ9kNlrmXun4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k3mCyJ4M9Z6NKsIsREPF9fwaCCN2aNmt++eCUI/XG4btWtjiTaAHHqya8Jo5NoSoZ
	 7Qygc+6zhu7z9GvoeOONtjFMAb+D/Fjp2quIg130N6iXhbFTvW1LcgS6XqrWAWagvW
	 ic7tIuo6zZTLOg+PAeCyaDr20z0yAf1AvLTm3CNSuj6mGRvvmOBbuijb75lB6hVFC8
	 SosTgFOOuxDDm9YEs3UZSEG6wg5Lrdj8JceWukQD9jCbna32yDDPE/AhZ/7QbZJ9Nk
	 PHO2cf9Gxmz6fnWh6WmL3pScxs2ivHL7IjF60PhkMB4y1gslvhRccuI3wvlzdAwkg7
	 8QTaS7WogUa6A==
Message-ID: <sashiko-outbox-256928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] mfd: bq257xx: Add support for the Southchip SC8886S
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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
Date: Tue, 08 Dec 2026 15:41:49 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 1-4: no issues found.
- Patch 5 ("regulator: bq257xx: Add SC8886S OTG voltage range su..."): 2
  potential issues (1 High, 1 Medium) and 1 related pre-existing bug
- Patch 6 ("mfd: bq257xx: Add support for Southchip SC8886S"): 2
  potential issues (2 Medium)
- Patch 7 ("power: supply: bq257xx: Add platform device ID table"): 1
  potential issue (1 Low)
- Patch 8 ("regulator: bq257xx: Add platform device ID table"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 5-8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150146.5919=
31-1-jerrysteve1101@gmail.com
