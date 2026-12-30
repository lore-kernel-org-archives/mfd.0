Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650203;
	b=z9AkWounA17ukshPsoccqH3auva3yRIxPyQLT5KYdPuibJ5aHbGpeIw0G0pNDB/xRDrT
	 CdjUj9aePDzAdzci4WyIdAYebGRerfmpqpmjggVE8bzpJvSrnIjzZxvkLN08KSUCMRR7Z
	 u0WcxYiOV4Qi1hzZwNCZooE2xySpZwXC/TfYtLCm8dMoG3ROEIi1al/D9LIrajeLD75qO
	 +rwXMdxV33yZQ1isLu5ScjZFTnXDELtbJKldX09Wo7woC7K0VIuOEzdpWil7dgvGe3n5y
	 P7WlPZ8CE77JGtWSwKV2bq9dD0BjJhbypnt46aqKRUT78t8EUa1AexCRKg3oqsUwk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tvOUaOuDotj9BUJJ+DmEpCRrqDLnvfILbWaTlnJcf54=;
	b=2YrzjzVx6cEozwW6q/KA5tKEoUfcshN9i2oQObDFJJo7+xBvIUMZkB1I9yPC9yMw+7au
	 oTwdAqFu0rGwLohYbwMvARYbpJD/tk4YZ3ZR0sWj7SsLPyp4L03ZFtmRCrK/JxJ3ellhy
	 9+GL38MpuE1rtN9NlrDD6IvQcA3xXLrCG95JjtbMU+gGbec10NhzMaCAFAsJwJox5rRW+
	 +IQ160xfFTeXzUWkVl36YL5xKVlK4cKE8wXg10ncfuKuJ4DlFarHh2U3pah5FSIOQHYPP
	 yYrX8sz7Erl+Qtuio8ZkJcxV9hBYBsaVKYQ5WjwS42kIiaBcorKyH8xub2MaPa7FFaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FO2klpuE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E46606A683
	for <mfd@lists.linux.dev>; Wed, 30 Dec 2026 17:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FO2klpuE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E3D1F000CE;
	Wed, 30 Dec 2026 17:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650202;
	bh=tvOUaOuDotj9BUJJ+DmEpCRrqDLnvfILbWaTlnJcf54=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FO2klpuElCDoKdAlsva/PwWeFwf+oadfOw5XwyQDKzrXYhjqSPGjJcmZicR+WddIu
	 Fn/FJ28AbZzzJoniAhd/g6W+cvCaDYltsArQ4vIB22PKUMfGWGkucrbXrR79VETGF3
	 O+EpTuG2ImfWxgAXqRoWBhdZUHhnxAfr6y4gQ+w/JlHgcUVgPUyIL3qaN1xJjxEGEl
	 6q8/szRnzYHVyMrvMWy0qjE7Q74gY1RavMB3W/1n7qVX3O1XWFEJdWlDfWBhp6xwMj
	 XT+UBtfIfiumpUW8hihUy3ni3t8sa0Zv17mWx58Yi+ZLJ7KWh1ZJdHVHyRl4Z3+GB2
	 AJvbMOiALkkLQ==
Message-ID: <sashiko-outbox-293123@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/8] Add RTSS IPC Device Tree groundwork for Lemans and
 Monaco Qualcomm SoCs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ram Sargar" <ram.sargar@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 17:03:22 +0000

Sashiko has finished reviewing this 8-patch series:

- Patches 2-4, 6, and 7: no issues found.
- Patch 1 ("dt-bindings: mfd: Add qcom,apsshm-shared-intu binding"): 3
  potential issues (1 Medium, 2 Low)
- Patch 5 ("arm64: dts: qcom: lemans: Add APSS shared interrupt..."): 1
  potential issue (1 Medium)
- Patch 8 ("arm64: dts: qcom: monaco: Add APSS shared interrupt..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 5, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230165239.3626=
774-1-ram.sargar@oss.qualcomm.com
