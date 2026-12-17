Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481497;
	b=4Ur9Cm+yfip0uxYhTLHVWPwXIh+9Dz15Wq11bUDVgJr2YUgd9cy1BdLbmZwNyIcIBfVM
	 xO90jccYUP760svDf2HEvSmc0S2a4tWAZqA00EVZ4MONb7R3iQuxzo5SNo+MEP2l9Wmyq
	 Gan7iE8Ga2j7RJOuiaEbSW01AeypLWvndD9Ht0XYWgeHxMzH8dZE3OX5Ob6ZvdK6qU9aB
	 VEyCHo30VKy9iR4BOnSWzKay19seaclweLeixZI+BxEX+FJ8yjAVtnesQCewt8EL770Mn
	 OIuaMDasJanEj0akPIq3HUUbvf3wcreXeWtCTxQvIIoRwRn7yP+pvLQQ/HMoi4e1Dow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XHOHLSMaLxNWHgQ4Hnp16aIWXOUc/Vc3fXqccUY39cU=;
	b=idoqQ3vsIGiR/RMRbCibBvww/PRCPKaNzq40/D5io5SiBqQtpiRWFRi4dTF7b91v2e33
	 MXJdRrEHHYsZ1mLpr6VexI51/nbYq9xFI5h5CFSy764G7X69K3iD5lYswTFCP6Y8a6vII
	 A6gCKruF9j8bH1NHGO0AF5v+iBT0k/UkLj65abT3GTXuO1TiBcZTU6D+Qi5Uuac60tAVj
	 JJCqP6EeUh+D55oGlMwh9DS1FYKnrfrACTI+1D4cZ+3SyCcOct++hNFUdgC8u/mhKGhN9
	 h1iPkpMNuGdE2BNAEMxz8X8BKcSuGx71fTubNbUsrJ/z6scDXi0ZUH1cEKF15PbFt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9DMpnx9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25606606A31D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 04:24:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9DMpnx9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF23F1F00936;
	Thu, 17 Dec 2026 04:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797481496;
	bh=XHOHLSMaLxNWHgQ4Hnp16aIWXOUc/Vc3fXqccUY39cU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k9DMpnx943rYEiZ2ew/i3o489jlBcfvcH+LunOPozUnorvrp3EuhmJJ3fNT93dwdg
	 FLyqMrBrfcSd23DicUT64X/ARqXJR1iSDPu9aoCGRorCJoRGIaQjotwf4lSSS/u9bK
	 y2CZ9jgYblL/sLfCW8gnLfsibFx6fVFLlVnFefhXaEoYQbnPj+x+fia594IugDSrlh
	 p8bQ3YiG/U5Im2dqk0R5o6F4II9q5UgQRNTly6Y3qZ6SeIhqlrfBaVXg0ChoHyZZzI
	 p+EhOaktkenVM52rUp+YCPOsd3s4sEaeTDwW9YEI1iy9w5MaNqLJ4gAn1+4ut0VZw3
	 7msHOwW3yqHsA==
Message-ID: <sashiko-outbox-274463@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/3] Fix poweroff restarting the board on
 Firefly-RK3399
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaozhong Li" <yaozhonguwl@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217041427.926-1-yaozhonguwl@gmail.com>
References: <20261217041427.926-1-yaozhonguwl@gmail.com>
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
Date: Thu, 17 Dec 2026 04:24:56 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("arm64: dts: rockchip: fix power-off on Firefly-RK3399"): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217041427.926-=
1-yaozhonguwl@gmail.com
