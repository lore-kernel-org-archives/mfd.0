Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797758694;
	b=qnQND2U90hDgAhHPzRmVn4AbteXXl9C94P/7KFRVL3qWxUtvJQ+5nFUvhYBZoBupqiC3
	 BM4gRfTrsvR8mDRQQFYy1r7sKwMNKSa2IoUHAf+LDRDBNfiLiCdnbWZFiBEvn3fWuOlly
	 ny5dklK67n+2ge5t+jHpJiGefQrVGwq1sGb2A3z7HdaWmu+Ye39ILNEMxd7OOQsWzBM8C
	 wZ1nQzas+OfNH8EuGsHbj5aCNy2YNFCG9u7nBuNPDaaievW61o2sO7AOc0dxfzh4RKnod
	 9ZSfrG2tNjboWnVN7G47B8X2XrMxlDvXhN3a6A3Db2FhbbA7d7zvveaQKg33xUtwE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797758694;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vo5XFjHchp+QCkHUc1IpMOdLMpr7eOmT2Ix4nyq06K8=;
	b=RDA8cw0c/avL9ZMA0GIWzFFjRjGccg4hGkrlO8LmPg96hmI92jnGaiL0n1q8CYvb+fux
	 OGe1cwnQUeyyExoTFPvqsKudHhQEeiUWxq7JQnzkOOjTV9EB1qN6sMNZRULgLAhsyfeOj
	 LEyrp3/LVExDGMr5rwgezHYMNsaK364auV9syeGU7Vk4VeHVbCM3HSTZFtHDCQM7pCz9e
	 5n7/D7Ntj03scmfexdeIezWFO376Q0ecCNb16QJiN5Ud4KwONfMuqrhdvaPif9RwMYD8g
	 nLZPc4Tot/isivnFPDFYIK8vyrfQkRiWxJhy9Har2Y3a42u4TsfzYsJODMQOgQkl2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Tqit5h/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF37B606A31A;
	Sun, 20 Dec 2026 09:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tqit5h/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BAF31F000D9;
	Sun, 20 Dec 2026 09:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797758694;
	bh=Vo5XFjHchp+QCkHUc1IpMOdLMpr7eOmT2Ix4nyq06K8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tqit5h/KtJ0wPbsSLj9tr9ykrCB3bNBY7XA1YFQ+7M6jT8m1IMk0FXtqBJ16OrAzt
	 /cjq6pdUIY9q7EuY34EuCY66EeqWGhkX6Jo9vzxTtT1PCa6qwaAeS5XkgyTpUQOjLr
	 Fhjfs1k2TFSwMeLV2B7pzv8Qo7WhZltPKoQGEtKe4kQGB1nTbRpqu681GWBygfAtWB
	 F3O/iAui6Bg5QNe9o7VWtke3KJ6wIIAybbaRZpFVNXoleAdk0L9ytvDkxulgoLUpis
	 tac/g+NeAxrMghRtnN2luUiZtfd/p2nx77enZgXvP4ZDAyIQv+rWOSgugkVw2tAmN8
	 BcGGX4hD/Y1Wg==
Message-ID: <sashiko-outbox-280221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] power: supply: max77843: Report wired charger state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261220-power-supply-max77843-charger-v1-2-693fe7c64583@gmail.com>
References: <20261220-power-supply-max77843-charger-v1-0-693fe7c64583@gmail.com>
 <20261220-power-supply-max77843-charger-v1-2-693fe7c64583@gmail.com>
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
Date: Sun, 20 Dec 2026 09:24:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] power: supply: max77843: max77843_chg_get_online() ignores
  OTG boost mode
--

commit 054384c85831fbcf46560527d1516b43dc9a54f5
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

power: supply: max77843: Report wired charger state

This commit adds a read-only battery charger power supply driver for the
Maxim MAX77843 PMIC that reports CHGIN status, battery health, charge
state, and programmed currents using the shared charger regmap.

> diff --git a/drivers/power/supply/max77843-charger.c b/drivers/power/supp=
ly/max77843-charger.c
> new file mode 100644
> index 0000000000000..94be5cb864651
> --- /dev/null
> +++ b/drivers/power/supply/max77843-charger.c

[ ... ]

> +static int max77843_chg_get_online(struct max77843_charger *chg, int *va=
l)
> +{
> +	unsigned int reg;
> +	int ret;
> +
> +	ret =3D regmap_read(chg->regmap, MAX77843_CHG_REG_CHG_DTLS_00, &reg);
> +	if (ret)
> +		return ret;
> +
> +	*val =3D FIELD_GET(MAX77843_CHG_CHGIN_DTLS_MASK, reg) =3D=3D
> +	       MAX77843_CHG_CHGIN_DTLS_VALID;
> +
> +	return 0;
> +}

[Severity: Medium]
Can max77843_chg_get_online() falsely report the charger as online when
OTG VBUS boost is active?

When a USB host cable is attached, max77843_charger_set_otg_vbus() in
drivers/extcon/extcon-max77843.c writes MAX77843_CHG_OTG_MASK |
MAX77843_CHG_BOOST_MASK to MAX77843_CHG_REG_CHG_CNFG_00 on the shared
charger regmap.

Because OTG boost drives 5V from the battery onto CHGIN/VBUS, checking
only CHGIN_DTLS can report online as 1 while the PMIC is discharging the
battery to power a USB peripheral.  The sibling max77759_charger.c
driver gates get_online() on buck mode for this reason.

Reading MAX77843_CHG_REG_CHG_CNFG_00 here and returning 0 when OTG or
boost mode is set would avoid false online reports while keeping the
driver read-only.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-power-supp=
ly-max77843-charger-v1-0-693fe7c64583@gmail.com?part=3D2
