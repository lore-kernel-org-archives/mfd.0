Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586896;
	b=FBDw83+BsecJlGFRzm2TYw+t3xas6wpa9klBIK3bbY0qO0w4vk6Cd/z/yGj1MHrvHjhV
	 1Sged/qZWySYyhug2qAZW4EALl+EKSKwiHlZUdPVwMW7yqTW8p8yMqp8EDRZSeoHDFf7a
	 25hnoXEgrebUyMrzj9SDUjUlyp2z2nyNrCe6lJ7YbyvEQeaS56QxzQx5LdGB5Tyxog1fH
	 OgC4hbKLoxufoAls7OgjoihtFoyxKJBUSTLswQpg88Mswa6wrh/vmW2BpCcCaccv9D3ph
	 xdQXfDaeuFQxIlRXO/oDAMmkfB+c+inRCVrzC3QDw54j25f+rXcjTTUI0l5jgUj+kJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5g9fAxPRzwS7Rxvx9LJpfeg1xxWOnbgr+FSz3mFXE50=;
	b=LpbzY4OHMjHBrzDCSkzN3IlaSpI/19iajRPiGXs3n2qsH3Zslv0SOt3Af6kla6v/w5xB
	 pw0jXD0ng2jKghu2wjEE0aadhHBlkqg7srq2jUnLyoPhYOj5qs36qU75XO0VNo/EQDnjy
	 mDTmGvW2nOlNmUme8UAkOusM2krzwaWEju9wgDtmMGsLBPHUzFVlF5PfKZPPh9V6enswC
	 OuLi219wQ0A9dk/YC3tE1pYXYeHqPSohBHmsHPYP8NuuflFA4HFNyaCkDo//iZheW+ciQ
	 mhUkV7PO4tOzFIcEODvbXiBFcwjVVHxGzBgPdV85ECE2qq44LMTVCZcpWXcY+YEswSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k/zL6pLE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDFAA606A31F
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 19:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k/zL6pLE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A8E1F0092B;
	Sun,  6 Dec 2026 19:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586896;
	bh=5g9fAxPRzwS7Rxvx9LJpfeg1xxWOnbgr+FSz3mFXE50=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k/zL6pLEyV5d1gfzcyo8P9qgF8HEFpne7cv9/NoKVV7nHw5dgkGiD5qgM3yJ06bv3
	 o7kp1BDJe0bdURgbTYrEtDAAKMTmV872OU6K+1W+Ecjm86RNPSdYKx+V1Odg/GGgwo
	 3Iciqv/YH5ew88oEiPQ/qylGeIiUmR1hdclLVZY7WotJ4eSxVjyftYBY5sx/kayCBu
	 OL3dkBXWkUNs+dXlB1lkTuK8XKveVtLot6xsg/fTm/GTXCu7lepzieoQdRgVQneVRp
	 KlOvadOpcxbFk5VFNkM2WHrorNPL65Ve338vGw4RkGhulcvQW75XR9WdKnZuOIGgt1
	 34S1qIu4rdnjQ==
Message-ID: <sashiko-outbox-252823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] ARM: bcmbca: Add BCM47622 and ASUS RT-AX56U
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wadim Mueller" <wafgo01@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 19:54:55 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("dt-bindings: mfd: brcm,twd: Add BCM47622"): 1 potential
  issue (1 Low)
- Patch 4 ("ARM: dts: broadcom: Add ASUS RT-AX56U"): 1 potential issue
  (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206193528.1368=
38-1-wafgo01@gmail.com
