Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679411;
	b=RqEzuUKeImjLw1G1Q6Q7+ZORRyTpKbZ4kSjbOlIGaL0bn9K3JEXZFD8dv6hilwJObX3G
	 YYQ3I+sJshAH/Zkfbn5ozBgneQZd684OZ+3MVTuCQkRktNxeuPmsTvoznC6cTzFaY3wO3
	 +pKi9IhZ0EULIKa+zoXm6vC+EAvOScx/g8zObfrOlLxkUOHrUtoqfSfi4Ypn9mbxcINwN
	 8vBjOdt9w2Qd20WhyKI5FBxiH5maFOpFGeecNaW31OT2PmnazTXk+RuwS1KUfzohFwHWO
	 aDZS7edhJ4cZaS6pfPoLS99FhknqBXzzLbNCLzSxAsVfTskC12BeaUmIDqD+WRPi06w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679411;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KUR0YEXpnM4V9dl0z/XlnQ7VXzIAMdqq+EEOYQ7DbVg=;
	b=HTYvggjwWKO2xzqLl95ewSaGYmiu4PLTLOGFTRDHBT1uT7nDzKu9HJLIG+7pMAJb0Hvd
	 6+rE0glXvpbhp2/n/NHB96YsAA/P9hfxwD10CfAv38JH9eO/9D00UA8K80Uf2vBBsb+fr
	 0TblDJFGlLTZKUnQbMs0K4Sgw8X3C81FOhjNL59HIB0DnQpvofGwpR0KKreDyl6armLMw
	 FM6cz2ACGIvLqBdCe04keZIs0OPX6KyzlF0RJzTxer5XQjZORIeYFXo3J5S16+MU8vGKH
	 mVCVKTd0H0HynJe5WQvUouZ9QNj2vKF4ONyNOVK+Qkjx1foZDBEbdi8iNKiXDXRYOtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHLzthGA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1C6606A32F
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 11:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHLzthGA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C11631F000D9;
	Sat, 19 Dec 2026 11:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797679410;
	bh=KUR0YEXpnM4V9dl0z/XlnQ7VXzIAMdqq+EEOYQ7DbVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QHLzthGAE+pls6L209SY+gFo/AwxhAbRJ1I3zyJl2C+W/uZIV3sjZpMbAgH3nhG9T
	 bZZVLK3YwZ0d70n7WpPoa1R+FxVe04p09HZ8Qgz3jw65RBwGqawJgsYu9WqQe758jI
	 W4hriTLn3ZxOl/VWlT7RVL9a9qASUXzG98ysOwkyGe9rlf0bxRh/4+74MJrFkZ+O0r
	 dopr7p7PC32gDV8lMG5segfes8lmA3Nv26rIyIFwn72p9ojTJAP0iRoMKj3jfeK4j9
	 j6VMa2kFaXfuInMp5fzj51oBZfbCC7THh1r+k7Nv+svvwHz/zPbXGYBhVOWf59Zngi
	 W17YWIW5Ce6Hg==
Message-ID: <sashiko-outbox-279392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/6] arm64: qcom: enable display card support on
 SM8150 HDK
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
Date: Sat, 19 Dec 2026 11:23:30 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("arm64: dts: qcom: sm8150-hdk: add display card overlay"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-sm8150-dis=
play-card-v4-0-693ea967f968@oss.qualcomm.com
