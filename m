Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743623;
	b=DUxIPQq30s8wtRALC4NE0mtma78y4HBRY9XMSfUTUHN1R9d6zCkH3l6PMy8w3450huxc
	 15EppggQCkhMbmbWhqyGAnDbKauHDCDGIw1Kd0FW7pwMyn4UVKvSlIRqfQ++t/rgAt2e3
	 9XU7XnFbGR+63JUvxkKNFUeviqdWnAkVviVAntHcGG3N1EP6KxIvpUkJzU9soy4c4MfB1
	 qufzqi+0dR190LW84OMz2qoON3T0Pyyzm/i1EIhFTsE5+MgDvpS1KMkvMuRGqM5rcuTd7
	 CN0/38T9SccNoAz8yj4sNSmNTqhU3g7BKz9jdAaR4ZzzYZ/OfIHyyX/s8AmtgfgnJzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GRIAyT6q3vvYJeAWe95YGUO1jlNld6eNMxZCcYBh2EE=;
	b=ZbOZnYEWR1pdhlKB61lSqc9SUL2AbZsbw2XPFuPVa7Pe/WCe3tirqbYFEFF9cMEwC9c9
	 VNHJfgJdJmcPEBlMXE7dQD+yjRn4Ls0ke2TC7zOK72J+8gOBCayaA6dE4yAmPOY+m4q7F
	 Zunhy/LuS4r6D9jOKSywbp3qY9gxJsl1rieUS3whQVCyn5390mh/xpsaWthfW8E1fQE3m
	 qX26g/TyX1L+SThG/CPsdZRCXX41CbgZs4gIXoL9gzkM16sSH1gkwJdnKI1si8vXXcEoa
	 2hPPDOQGXW/MYoknvUDTD97kTIVUrnUsNXRekKw5vMHS62j7oS9GFKUmtybx5J/DvAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFrJ0ztD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE96606A32D;
	Tue,  8 Dec 2026 15:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFrJ0ztD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62E321F00936;
	Tue,  8 Dec 2026 15:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743622;
	bh=GRIAyT6q3vvYJeAWe95YGUO1jlNld6eNMxZCcYBh2EE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SFrJ0ztDB0vWxUZGHiNrh48rOFt8njbyOOroQiCwC1IfnE384i9503u0Ae670RUbM
	 Ft3j9NP7qmCL+8eQMh8ZdHlzH9GhPDzko6dYY3afVsxWeL/tvI5OVZzN9fy+dsgEyy
	 QwL3p0wMI5qVyKIaqV1KU2ECHt5xBLzcbTUI57Zz3yaoFh8i78W/1lkQlgRTa8Arho
	 YsK3WGbBaLh0cl8hPyU7vPeiH6WVBnryM6YwGKOCAImLxmarLF8t+aqUSgF50pvZf6
	 YUa9sG/3+xlWgD5880Rkmb8bgAC4pEsNlvstmfy/CRz0r0G9PrXQUOxLSVX+/Qzite
	 0o7pTepSM0Zbg==
Message-ID: <sashiko-outbox-256892@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jun Yan" <jerrysteve1101@gmail.com>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261208150146.591931-7-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
 <20261208150146.591931-7-jerrysteve1101@gmail.com>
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
Date: Tue, 08 Dec 2026 15:27:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] regulator: bq257xx: unclamped DAC selector in
  sc8886s_vbus_get_voltage_sel()
- [Medium] regulator: bq257xx: bad range ordering in
  sc8886s_vbus_set_voltage_sel()
--

commit c820d5739563a46e2c8a8b3b65af6eee570df3dc
Author: Jun Yan <jerrysteve1101@gmail.com>

mfd: bq257xx: Add support for Southchip SC8886S

This commit registers the Southchip SC8886S in the bq257xx MFD driver
using the bq25703 regmap configuration, and verifies the manufacturer
and device ID registers during probe.

> diff --git a/drivers/mfd/bq257xx.c b/drivers/mfd/bq257xx.c
> index 80811890ad838..d5d80bdbcd2e0 100644
> --- a/drivers/mfd/bq257xx.c
> +++ b/drivers/mfd/bq257xx.c

[ ... ]

> @@ -119,6 +155,10 @@ static int bq257xx_probe(struct i2c_client *client)
> =20
>  	i2c_set_clientdata(client, ddata);
> =20
> +	ret =3D bq257xx_check_dev_id(ddata);
> +	if (ret)
> +		return ret;
> +
>  	ret =3D devm_mfd_add_devices(&client->dev, PLATFORM_DEVID_AUTO,
>  				   cells, ARRAY_SIZE(cells), NULL, 0, NULL);

[Severity: Medium]
Now that SC8886S registers the bq257xx-regulator child, can
sc8886s_vbus_get_voltage_sel() return a bogus negative error code or an
out-of-range selector when BQ25703_OTG_VOLT is outside the active DAC
window?

In commit "regulator: bq257xx: Add SC8886S OTG voltage range support",
sc8886s_vbus_get_voltage_sel() subtracts the minimum DAC step count from
the 12-bit unsigned field without bounds checking:

drivers/regulator/bq257xx-regulator.c:sc8886s_vbus_get_voltage_sel() {
    ...
	if (range_low)
		return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV;
	return field - SC8886S_OTG_VOLT_MIN_UV / SC8886S_OTG_VOLT_STEP_UV
		    + SC8886S_OTG_VOLT_OFFSET_UV / SC8886S_OTG_VOLT_STEP_UV;
}

If power-on reset or firmware leaves BQ25703_OTG_VOLT at a low value such
as 0x0000, the subtraction wraps to a negative non-errno int (down to
-375).  regulator_get_voltage_rdev() propagates that directly, which makes
machine_constraints_voltage() abort probe when apply_uV is set.

Values above the active range similarly return selectors >=3D 2626, which
regulator_desc_list_voltage_linear() rejects with -EINVAL.

[Severity: Medium]
Can sc8886s_vbus_set_voltage_sel() cause a transient 1.28 V VBUS spike or
drop when crossing the 22.72 V range boundary while OTG is enabled?

sc8886s_vbus_set_voltage_sel() always updates SC8886S_OTG_RANGE_LOW in
BQ25703_CHARGE_OPTION_3 before writing the new DAC code to BQ25703_OTG_VOLT:

drivers/regulator/bq257xx-regulator.c:sc8886s_vbus_set_voltage_sel() {
    ...
	ret =3D regmap_update_bits(regmap, BQ25703_CHARGE_OPTION_3,
				 SC8886S_OTG_RANGE_LOW,
				 range_low ? SC8886S_OTG_RANGE_LOW : 0);
	if (ret)
		return ret;
    ...
	return regmap_update_bits(regmap, BQ25703_OTG_VOLT,
				  SC8886S_OTG_VOLT_MASK,
				  FIELD_PREP(SC8886S_OTG_VOLT_MASK, field));
}

Moving from low range (22.72 V, code 2840) to high range (22.728 V, code
2681) clears SC8886S_OTG_RANGE_LOW first, adding 1.28 V to the old DAC code
(24.00 V) until the second write completes, risking overvoltage stress on
attached sink devices.

If the second regmap_update_bits() fails, SC8886S_OTG_RANGE_LOW is also
left modified without rollback, keeping VBUS shifted by 1.28 V while
returning an error.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208150146.5919=
31-1-jerrysteve1101@gmail.com?part=3D6
