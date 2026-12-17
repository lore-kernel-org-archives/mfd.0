Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503068;
	b=FaP4mP9YepVUxsQnMn2LfOgc65VdeoA4/FQbKCZ1NUZi6i3pMCg+iRi2GAYVBnTuMSI4
	 oqIfOsncnHfdsCowc0dzTlCTuAB18EVkarY/PYoqu472hei73aOhNtD8RNeoGR9WZFjYU
	 e/tcdOOs5tDREW0JvIPeF1V8uFTZSelaRMlHJMp6UF08wp5zr/EVrStIzd1u2+Y3i03k/
	 QpVUn5eo7ixRrEVd1V28nKpcC8ui5jl16MDVwHa9nlzVcJDrlAgRur82jmVLdtZY6Is0p
	 pFgFZis6bToxgeIbiTerrTC0rD8NUTN9QQ/jNCKLXGW/5sPeriZlZyuhn/toLbl8rYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503068;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=stAvT/0MyLI2+AF9Ng+2SHyZRpVz0e5sOJfPLO+lRyM=;
	b=4/JQpOukSyLtf7o/A+XaUB6lR1oLtcqvBOZ92S6PdlF7cho1a02Vu20PShVMhQEV/gtd
	 V4VGr2TUQDHSfBefXppsdNzPqpGkcYBlIIgzw6yCVLhZmgU6yptZb13jwNnJqQf+Fols+
	 siWSWAW07C7z1TUlzDL6kiDSbJuo9ftjtEk1uLXQX/ZPDpsocsBD9Ot+gebjsXGAG8Ath
	 AH9uqGvqnhXeacrZ9AKWl0KOLv7AzYOob+rTxEHTnCIYUngzsENUgfc85rt4ODYdz1uL7
	 qhfKxu/obY6eh1HEBC+I9FDjRsVptmbBkPzzE8dzqrXF1J27wBDpTBeKJFJAcERwLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk7KxvSA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512CF606A334
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wk7KxvSA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5DE1F00936;
	Thu, 17 Dec 2026 10:24:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797503068;
	bh=stAvT/0MyLI2+AF9Ng+2SHyZRpVz0e5sOJfPLO+lRyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Wk7KxvSA4AwrXUw9hxaOdBm/jeFXZULPjoSTf4SIFzfTQsiatlgL/CyTHav3ILUk/
	 3tbDLxWzb0BociLdytGyFaMpSrNwc7LlL8vhCGLpeY/Sk/C0rMIAIDGNOx6SARUqvA
	 WuCs+R5N5Utxqtd4o470NJMSyHvhjtHEULrqy9BYDNn0AH/9ieY4mvgbxAwB3bDyed
	 Rsjd26bYsYVRzUazSM2YhQ+51v4BDAwL3PElP6i6K1QX8EfaEsLGp9nM5ILHbyqPFv
	 fmNkTWIOo6X8ixUX7bj6cv1KQFq+dawUsaZXfTZl1sB8+I1IgnXJNz2l9hxuRfeIW2
	 /BzR3MKamVwBw==
Message-ID: <sashiko-outbox-275047@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/7] arm64: qcom: enable display card support on
 SM8150 HDK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:24:27 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 3-7: no issues found.
- Patch 1 ("backlight: qcom-wled: fix string detection brightnes..."): 1
  potential issue (1 Medium)
- Patch 2 ("regulator: qcom-lcdb: limit short-circuit restarts t..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sm8150-dis=
play-card-v3-0-19c16f1f2afe@oss.qualcomm.com
