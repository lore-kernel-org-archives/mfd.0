Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414121;
	b=R943zq52/p/IOR8VDXeDxhEtEecKzrNyVTimyaJoASk9XL02K2k8z3BUq444eh03mWnS
	 xsBGg7voEJ7wHh1rPOQCL6CfFqD85U42+F3iJxhszU0YtCzAH1wIzeo+5zFhLn/ioDNmY
	 ch9mRI19kVuk6r9kQF1jW1cy6RIp0MRJp1Xcq9QHyCtVGRhdu9PBsmYExm9ReVnNYXUqf
	 E37iQiQkvezEZKpW+yJzRTGIJkLO79xscEQw+PFjUzfU0CPtFWCG9+0KhnADC8/WNCmwt
	 JZMR1ocqP939ElHo/Xy/7Suni+oq3Fy1rxNQ9+A4s1QRAeW5eVkl7IWuZHJOBITy5KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ATMUcAn7q2RdS+itwXuD1M6y4eNcOLAZNcniQZqYtZY=;
	b=4e6YAUd0OCv05rm1C32u9UO/y6FUl0c7UyCEHbvh5Llia4jEaHJ6/sTW8pAalbgfCdwr
	 GgDgYqKMjdibk6nZJhmSXLlsPD+dKC4VM7Ac1Oz9Ut7P4pK76dzkahXD9+bdU1Zvai6Wk
	 kDxxn2XyX3lkJg/gt52O53V87UfaJjYkwaYT0OPMn4gVGGVRLagx9NFJQKLZXqH3seKOP
	 NpBvZsfmKmL8l8bQLtXcYqRT+IUX92eH+X+8SCeHHe8iaGXgrkimeFv2G9BUQusgLaC9m
	 BRwiQxKnDvt7ZJ0zt6fOQXETbGW5bi3wqscOWh1FTTU6mPnaWrMVWSVSVSRE7xE34iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEC75QKe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB51D606A322;
	Fri,  4 Dec 2026 19:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEC75QKe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3798E1F00936;
	Fri,  4 Dec 2026 19:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414121;
	bh=ATMUcAn7q2RdS+itwXuD1M6y4eNcOLAZNcniQZqYtZY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TEC75QKeHaDc+XfZ+2Uz09n4/qkI2yJA/CkRTS9uQ0U28lkGmohLdSR5pBguOq5Yx
	 AjjliI4Y7pXGiIwKEf4UIyJSVD0naFgwirmS3iYZWCg8IJga07X0mV4yWPpekyO2LS
	 xPTGgBX05YnHSMfGtfGz/YNz+xuDLI0vp9f5VjxDEzo8JL6pdkS/FDTmu7OcwTWDSs
	 vfUtbwss4GL2HOxImbu8QPVRhXJ5Uev36MDj2dkLdrF99DECDEH8wLyvPfJv3Fi/ti
	 84axYFxBNU9hiurb27BMtUL2z7e0gPnepfUeTjpm4+gowYB6JeNI1xlLEjcQiDwbb3
	 n51uCtOhrdXZw==
Message-ID: <sashiko-outbox-250574@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] pwm: airoha: add support for AN7589
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Crispin" <john@phrozen.org>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261204193857.3801624-4-john@phrozen.org>
References: <20261204193857.3801624-1-john@phrozen.org>
 <20261204193857.3801624-4-john@phrozen.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 19:55:20 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] pwm: airoha_pwm_disable() unconditionally clears SIPO
  register on AN7589
- [Medium] pwm: unchecked 4-bit bucket index in airoha_pwm_get_state()
  on AN7589
--

commit 9e34a67908ec87aef2e6fb0c34ba57a33ee1533c
Author: John Crispin <john@phrozen.org>

pwm: airoha: add support for AN7589

This commit adds SoC match data and a platform ID table to pwm-airoha to
support the 16-channel AN7589 PWM controller with a 4-bit set-id and a
separate flash enable register.

> diff --git a/drivers/pwm/pwm-airoha.c b/drivers/pwm/pwm-airoha.c
> index 0cf6b011520a2..85e17a9d69b6f 100644
> --- a/drivers/pwm/pwm-airoha.c
> +++ b/drivers/pwm/pwm-airoha.c

[ ... ]

> @@ -550,19 +595,23 @@ static int airoha_pwm_get_state(struct pwm_chip *ch=
ip, struct pwm_device *pwm,
>  	u32 addr, shift, val;
>  	u8 bucket;
> =20
> +	ret =3D airoha_pwm_flash_enabled(pc, hwpwm);
> +	if (ret < 0)
> +		return ret;
> +
> +	state->enabled =3D ret;
> +	if (!state->enabled)
> +		return 0;
> +
>  	airoha_pwm_get_flash_map_addr_and_shift(hwpwm, &addr, &shift);
> =20
>  	ret =3D regmap_read(pc->regmap, addr, &val);
>  	if (ret)
>  		return ret;
> =20
> -	state->enabled =3D FIELD_GET(AIROHA_PWM_GPIO_FLASH_EN, val >> shift);
> -	if (!state->enabled)
> -		return 0;
> -
>  	state->polarity =3D PWM_POLARITY_NORMAL;
> =20
> -	bucket =3D FIELD_GET(AIROHA_PWM_GPIO_FLASH_SET_ID, val >> shift);
> +	bucket =3D field_get(pc->soc->flash_set_id_mask, val >> shift);
>  	return airoha_pwm_get_bucket(pc, bucket, &state->period,
>  				     &state->duty_cycle);
>  }

[Severity: Medium]
Can bucket be >=3D AIROHA_PWM_NUM_BUCKETS (8) on AN7589 here?

With flash_set_id_mask widened to GENMASK(3, 0), field_get() can return
values 8..15 if firmware or hardware leaves an enabled channel programmed
with bit 3 set.  airoha_pwm_get_bucket() then reads past the 8 generator
registers (0x004c..0x0058 and 0x00a0..0x00a4) and reports bogus state.

Validating bucket < AIROHA_PWM_NUM_BUCKETS before calling
airoha_pwm_get_bucket() would prevent out-of-range register reads.

[ ... ]

> @@ -597,12 +659,37 @@ static int airoha_pwm_probe(struct platform_device =
*pdev)
>  	return 0;
>  }
> =20
> +static const struct airoha_pwm_soc_data en7581_pwm_soc_data =3D {
> +	.npwm =3D EN7581_PWM_NUM_CHANNELS,
> +	.flash_set_id_mask =3D AIROHA_PWM_GPIO_FLASH_SET_ID,
> +	.flash_en_reg =3D AIROHA_PWM_REG_GPIO_FLASH_MAP(0),
> +	.flash_en_mask =3D AIROHA_PWM_GPIO_FLASH_EN,
> +	.flash_en_stride =3D AIROHA_PWM_REG_GPIO_FLASH_MAP_SHIFT(1),
> +};
> +
> +static const struct airoha_pwm_soc_data an7589_pwm_soc_data =3D {
> +	.npwm =3D AN7589_PWM_NUM_CHANNELS,
> +	.flash_set_id_mask =3D AIROHA_PWM_GPIO_FLASH_SET_ID_WIDE,
> +	.flash_en_reg =3D AIROHA_PWM_REG_GPIO_FLASH_EN,
> +	.flash_en_mask =3D BIT(0),
> +	.flash_en_stride =3D 1,
> +};

[Severity: Medium]
Will disabling a PWM channel on AN7589 still clear
AIROHA_PWM_REG_SIPO_FLASH_MODE_CFG even though AN7589 has no SIPO
channels?

drivers/pwm/pwm-airoha.c:airoha_pwm_disable() {
    ...
	/* If no SIPO is used, disable the shift register chip */
	if (!bitmap_read(pc->initialized,
			 AIROHA_PWM_NUM_GPIO, AIROHA_PWM_NUM_SIPO))
		regmap_clear_bits(pc->regmap, AIROHA_PWM_REG_SIPO_FLASH_MODE_CFG,
				  AIROHA_PWM_SERIAL_GPIO_FLASH_MODE);
}

Because the SIPO bits of pc->initialized are never set on AN7589, this
condition is always true and every disable clears BIT(1) at offset 0x0030
in the shared GPIO syscon regmap, risking corruption of unrelated register
state.

Guarding this clear on pc->soc->npwm > AIROHA_PWM_NUM_GPIO would avoid
touching that register on AN7589.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204193857.3801=
624-1-john@phrozen.org?part=3D3
