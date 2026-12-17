Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502597;
	b=0Z2HvNl6+THC95VGV/v1VuAwZMumEJsbKJydQelcoCmGiMtvFkaiP+582mLebl/TtCKi
	 /U59TzsixIYksVR/mb7L1KSBMs2Es2s7eOzwxW8TWXjSHVlBEEW61fka7vUM8vCeFkLec
	 Av9euNnQj2PvRCePMpTK7oVBtDiZqg5P9yZWSYVlL0Z7CXOle882mdcLmm0Wy3PuLOFpn
	 udkdsv4BnmOg3YGibq2S5QcK2+jQ8I9JR1O6UUc9osAQpvVqJIWSwXK5lY29ZmLfVhx1P
	 66npArBg2m3dKdx48t5R6NEpYaAfJKNenGaf8ln3Hy9EjjCeK3rWEsmnC61/z9NcH2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AeNGBOhfLuLsVbilb4JqcsK08QJ8LEzl38pCC9GpON0=;
	b=QyocbWzkg5RUAHholW9fmrPiIhHoHVPJqMGz236jLmVF4Rr7Y9P8tMCcUZpkGA0oak33
	 ydJtClbdJcmMxYlbUtVLkVXDxyjnGmWk2U2HujH47r0VlMrSP0dnux347oHh0RpccyYOd
	 ZRjt3k7kXm8KSWRpNfjMQrhhXc1TW3xTWpmnd+IaX+S4mC5YZIJaLRf8H8XJaCaLb3pGg
	 T6vNN6HQqVDL3j1eLTOqTWGRawTM1BljkvzBa6xEqcgwJx5prhpAd2EgH6g6LeF6LVw3Q
	 btMa7MGEQ5Rkiq0cgiMgNg+5zUJvYlSfRgRxQjhZmopNauq/iZiGgBE0PTDvWLEfHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVdrVNeB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8671606A31D;
	Thu, 17 Dec 2026 10:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XVdrVNeB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 717251F00936;
	Thu, 17 Dec 2026 10:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502597;
	bh=AeNGBOhfLuLsVbilb4JqcsK08QJ8LEzl38pCC9GpON0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XVdrVNeBMQS5roq8jO2QzKpIlaeKfA829wwyi4fJj+t1mG8p4B3uyMUKbrWiJuYqf
	 PihWeVBpTxXxB5NIxOL3LGthDJ9XsVpjwJhnGj992Egdza9Qgd2o0X+S0KQSaSN7bR
	 YyLFXNiI/WFr1plvrzvcFm7qVM5lnhDtKMzROzqjeX1P0+V6bIkyPrWSJFpZaa9/BG
	 5/Eh47nmYPmihPmZq20OJruUB7NozRrUUgrAXIUmVqgvIRgu3vudBUnuh+5I5p0IHu
	 sklclUiIPvxiY6/B7Utud9uMMiRnKtkK1EJbNqyuFnUvLHfi7ho53Lyw52qisJSY9s
	 fCOjT3VAjDbQQ==
Message-ID: <sashiko-outbox-274967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 10:16:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] regulator: qcom-lcdb: qcom_lcdb_handle_sc() leaves sc_time 0
  in first second
--

commit 61d68eff0698a27d61e13b6fb2f18d83b4231468
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

regulator: qcom-lcdb: limit short-circuit restarts to ten per second

This commit updates qcom_lcdb_handle_sc() to only advance the short-circuit
window timestamp when resetting the counter, and changes the restart limit
check from '>' to '>=3D' so the outputs are kept off after ten restarts.

> diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/=
qcom-lcdb-regulator.c
> index bb2d4ee23ad5c..f7731f4e7ba54 100644
> --- a/drivers/regulator/qcom-lcdb-regulator.c
> +++ b/drivers/regulator/qcom-lcdb-regulator.c
> @@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *l=
cdb)
> =20
>  	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_=
US) {
>  		lcdb->sc_count =3D 0;
> -	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
> +		lcdb->sc_time =3D ktime_get();
> +	} else if (lcdb->sc_count >=3D LCDB_SC_CNT_MAX) {
>  		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\=
n");
>  		lcdb->sc_disabled =3D true;
>  		return true;
>  	}
> =20
>  	lcdb->sc_count++;
> -	lcdb->sc_time =3D ktime_get();

[Severity: Medium]
Can this leave lcdb->sc_time at 0 if the first short-circuit fault occurs
within one second of boot?

qcom_lcdb_probe() zero-allocates lcdb, and qcom_lcdb_hw_init() sets
enabled_mask immediately when the bootloader left LCDB_MODULE_EN asserted.
If a fault arrives before uptime exceeds LCDB_SC_RESET_CNT_DLY_US, the
delta from 0 stays within the window and lcdb->sc_time remains 0.

Once uptime crosses one second, the next fault resets lcdb->sc_count
prematurely, allowing up to 20 restarts in under a second before
sc_disabled is set.  Checking !lcdb->sc_count alongside the delta using a
single ktime_get() snapshot would anchor the window on the first fault.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sm8150-dis=
play-card-v3-0-19c16f1f2afe@oss.qualcomm.com?part=3D2
