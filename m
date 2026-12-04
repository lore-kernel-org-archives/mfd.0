Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364835;
	b=A69IjATPc+WaipJA64VAVBNkNz84Z/M9uhfHoCU3xmZ+Mci3iGhamd9P0mcSth+zzRi4
	 Rysrci0kw/j9wJ8tpviQ1NtzpZ8t+imQh8S0YIQn0i58JP/NsDeKCRuZqahq/wjnK0RGv
	 Y+YT8HcMVeif5yYdPTQpoUPU9Wuj955YH1VTIkNTPP0W51BWjT2xlzICJeiD4BIZ1iChr
	 lUMx1K4OP8O0SAEExSwT6Tw95lFTHyLw8SZGqwNK6EAKkhHvThxfOpbrtOv9OM69bP5ZT
	 0xky/4AxoqHNEalD8rGio0b6Ah2DHClDxXiay70cdTlsyrgjw0Y13h2EJiGLJbTc07A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364835;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FWJpBbRizNB6DRScvwOFwpfDx0YR2yfPIKCQRtB/21A=;
	b=L0xMGjlsq8SAZO81a3SqBznacF4awL6VXS1a3YPjnJCST+9oyjx8iVWX2KGDEhMYi0rq
	 cdIFA9AlARka96PJkZof2GUIuFfOS2mPAPbZxsQFOxFWHI0EtUr/OLfruJn2AbJTrGtn0
	 xVrxBAF+m92sS2XDEyTblrDcjWYMoPLn+YLvVm3LHKANSJOsoTp7/p/B3u5MIeJ6mWVYJ
	 KTW+xYG1/UHb3gOwPvp7oDz4N0IFuarrKNIRnLK3tZti343mznbxqA896wm2ksruF38oy
	 UZEwE+a3jKbUksfCJaxhRiY9coVylxayfcelaEDdZLOykGSM16YwTx3++SIfM5/JFaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3o5J7jf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B87606A332
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 06:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3o5J7jf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5631F000C2;
	Fri,  4 Dec 2026 06:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364835;
	bh=FWJpBbRizNB6DRScvwOFwpfDx0YR2yfPIKCQRtB/21A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y3o5J7jfUn+hFIK5kqj6vxDXegQPjw1a4Mp8VyLjh9Y3moBG24VQlHrd0sgj+vR5F
	 fET896ReKqdz/FtbvVVCUakgaaNmzyTS1KjobgozZB1GmFwsZQN006xqmkyMQzteUL
	 RZoyRpixjfSxddY+LhqYbB9lDgrijxMgvcCby4oy8NYaHbxD/n3wI3hA20fYHud9Qg
	 rVLRd1KO3R2cfqpBB4yueToIaqGIHOfzbCSKlaBEkPsPcmOo3O8/SsMGcur9seq2b1
	 HqUvOiw2IKv1FaoWGTHiEdwEjaFacmLeBwrzeg4DN7lVE+yfUjeZjvBx4M+fceUsSc
	 Q1qJwZfrRCIOw==
Message-ID: <sashiko-outbox-249193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/8] mfd: qcom-pm8008: Add support for PM8010 over
 I2C
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:13:54 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Sashiko has finished reviewing this 8-patch series:

- Patches 1, 2, 5, and 6: no issues found.
- Patch 3 ("dt-bindings: mfd: pm8008: Add mode constants for PM8..."): 1
  potential issue (1 Low)
- Patch 4 ("regulator: pm8008: Add mode voting support for PM8010"): 1
  potential issue (1 Low)
- Patch 7 ("dt-bindings: mfd: pm8008: Make interrupts optional"): 1
  potential issue (1 Medium)
- Patch 8 ("mfd: qcom-pm8008: Tolerate missing interrupt"): 1 potential
  issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 4, 7,
and 8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-pm8010_i2c=
_support-v6-0-55c4146e1bd4@oss.qualcomm.com
