Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590290;
	b=hVIv+0rLLGdPXtFit9dU0li9hj00CIkDhoLZKfRutn62oIRw9CiYsqHBRoOFUGoPpgXL
	 mvIoET/E7fncZVMs0fjGBdoycE0sB9dCNtgvc8s4MzCT6cQP84fxEblwyrM4kD6mmNsEm
	 UZnSVmZ7AIUFu+0CR2R2Z/54CWLcmgV6WXNtgPzb4jD4JwTqnK5IlKTyGZXayWDvQaeMA
	 BGaRYGRsbmVAmQ5kBugh7khELMSvFvow3DaAR2LsBRfqanXj7GnDzvMWzLh3oyLQNQ011
	 F2rJCL+FH0PtOeaKSPNq0mgkCxjGswQhBABAHrxM9lJnS5GGW/PUxJqPLYQfrlHZfAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6seMh6H7R/lD5gkcYLmBmNqZEd2zlcTldFlydEB4yR4=;
	b=rAmXNviBn/7YVp56960WUHmqSiT89wTAvHyOkVTE3cV0Zng86DYzFlim1UtLLYiZy6RO
	 MBqslvkstf7qKa5W2yeTMg9dj2h3wzjbXTxy1Cbd0lmt4TYcMf1w9aAYBpOv31PExmTz/
	 iDzA9kCH2h8hX211zbauee3ZXHkSbaKC4vbzh0GmvOR1y/XoguQRJ7UFrKKOIaeLCOyxy
	 +BzazRPC3F1sdpCIvGwxJeuLtbKPUmcYuofA4/FQlT8rwh4LvVtTqw9itcUzO9JrbP4tr
	 hHHgs4ZQfRgnW+/L4KDu818F+zTlByyuLkTjh3wqRuFoJygs6h1uXe9UGiy3zMrBCww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbxea+vO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53105606A683
	for <mfd@lists.linux.dev>; Fri, 18 Dec 2026 10:38:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kbxea+vO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08F151F000E4;
	Fri, 18 Dec 2026 10:38:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797590290;
	bh=6seMh6H7R/lD5gkcYLmBmNqZEd2zlcTldFlydEB4yR4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kbxea+vOqMrThOHilCm7CvWTdrNrAFTbyrh6AZxthkjLbRWQagrHOJKAeSEQDxrJ1
	 45mO/+QOlGHmfhoJ+tA0HJQxU66mlNQFYW/kYxGFmt1DpV5e53MoiOo4Fa5F+Sw2SW
	 5LYFrH5sHL2wysc8hyfrdSQpHU7p4gjM8Qhw8xQW04qWOKInL1daSm4Mk+MaZ6X3J8
	 lYan7GrUIypycmHe/JZLjj6p8uiew+7Ke91Xdk+ckBZAOXkoMRV34Bjv7LV6eNr1/A
	 wTI8YJr7pckHq4mCjITW9r1PmljcFlDWzGERUO6j1V8mAF0mbs/gNIAxwD7VhMdQu/
	 j6GvVy/qO0JQg==
Message-ID: <sashiko-outbox-277342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/3] clk: qcom: tcsrcc-seca: fix the naming
 convention
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bartosz Golaszewski" <bartosz.golaszewski@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
References: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 10:38:09 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-seca-tcsrc=
c-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com
