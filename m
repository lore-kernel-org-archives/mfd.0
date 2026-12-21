Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860301;
	b=W3f58A8m2Qpqveifjrf9OuOD0inqFMfltSknVtyMgOcfwDmK5Fd6RKQe5ctGsO5BJu6A
	 77LMG7SbXASXuFnrte5J8o7ObNiaqsHVO+543h0NmTFlMUr9ppqYqhpaliSkk16c5ZW8b
	 Mog8+p+fRCrfwQ8SVW0yIQckK90iwi8SR/mm3qwV5ak/jFcipN6of/wyVb/Gv8BPFCYbS
	 go/oRMT5Sz11w1KVjPY2lNS8paGmBorqRRYQp8eXR/J+cRSTu95qJ/HFP/4BV0qlj44r3
	 FHu+evaTPPJk7Qt/mNOuCb+xoB4zLu2KOpefy+bdluIEVV8VoRStGh1fqp8QulvyK9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p+E8Xzce6RFGvUi6euYNDUgSuL9r+sJJ4Q6N3uZTpcg=;
	b=VMbcnBQAflRnlUXc8KSEMukNG/O+5Vw54ygvP+14BGhSqfFgOoQKu3RgKDI5p0o2H6P/
	 zRcz/kQzgsaZcyZtTWBt/b8jPovJN4LBA+XsnHIfkjtlQfwzlUsVyI4jHF6yiS1bGTSqH
	 YSFVOdWZAdP8HBZOmeMUdUmXIyZxkJb+3D/D6ZIv+Jo4RDBlQGzJvLH9pNAsVhi3QgiEz
	 rgwqE8X/fNWDkw4UDaNXpzG8c+8bYyWhuTqLlQ9VzUrsjCHVsLbMza5Yvv6ji10YzCmDg
	 NXDCUY2vJGBU8nYl5QRadnIUDbjbGtgTMppHZL06ixD9SoOpsFqCShwIeUnsAmJGQWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf98evrl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4407D606A6AD
	for <mfd@lists.linux.dev>; Mon, 21 Dec 2026 13:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vf98evrl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C81E31F000D9;
	Mon, 21 Dec 2026 13:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860300;
	bh=p+E8Xzce6RFGvUi6euYNDUgSuL9r+sJJ4Q6N3uZTpcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vf98evrlGYs519NbSicCOSHoSiczW07d8nJ0iw33xmEkMIzlbO5Z2grp3n59OwJ9c
	 ihMvt75GeBtF20ARwNoARDk/XxZBm66KiT8o+d2wsanuCY6k8im2ZHMzuJR07Ey91/
	 vP2zTUUDHyH+OCiRhdRG3LrPtfcBK+rYpbnpL8GSonfqBAH6oz7qz34A9lZ5S8TKnb
	 Uhy7GUo37k1lAV3QSZVLDn9w8jBkF+kokJ2CZuMkjM5w3PV8z+ToWkqRVbeJ5Qf2jt
	 tceqwT6IdBNXd+IW+OBFOQ0jSZ7N8aTtxWw8FJE4EOhq8aLNJdeYtm2gGtDm3JHVbI
	 P79s1ZjUrkpKw==
Message-ID: <sashiko-outbox-281719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] power: supply: max77843: Report wired charger
 state
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261221-power-supply-max77843-charger-v3-2-eb4a87daa112@gmail.com>
References: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
 <20261221-power-supply-max77843-charger-v3-2-eb4a87daa112@gmail.com>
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
Date: Mon, 21 Dec 2026 13:38:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: max77843: unmasked poll compare triggers spurious
  uevents
--

commit 6b6a66f642d8b715a7f0569bf680460a2b2d7d41
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

power: supply: max77843: Report wired charger state

This commit adds a read-only power supply driver for the Maxim MAX77843
battery charger that polls status registers on a freezable workqueue and
reports wired input status, battery health, and programmed current limits.

> diff --git a/drivers/power/supply/max77843-charger.c b/drivers/power/supp=
ly/max77843-charger.c
> new file mode 100644
> index 0000000000000..8bdb1d071c1f6
> --- /dev/null
> +++ b/drivers/power/supply/max77843-charger.c

[ ... ]

> +/* Sample mode separately to avoid reading unrelated registers. */
> +static int max77843_chg_read_state(struct max77843_charger *chg,
> +				   struct max77843_chg_state *state)
> +{
> +	int ret;
> +
> +	ret =3D regmap_bulk_read(chg->regmap, MAX77843_CHG_REG_CHG_INT_OK,
> +			       state->status, sizeof(state->status));
> +	if (ret)
> +		return ret;
> +
> +	return max77843_chg_get_otg(chg, &state->otg);
> +}
> +
> +static void max77843_chg_poll(struct work_struct *work)
> +{
> +	struct max77843_charger *chg =3D container_of(to_delayed_work(work),
> +						    struct max77843_charger, poll);
> +	struct max77843_chg_state state;
> +	int ret;
> +
> +	ret =3D max77843_chg_read_state(chg, &state);
> +	if (!ret && memcmp(&state, &chg->state, sizeof(state))) {
> +		chg->state =3D state;
> +		power_supply_changed(chg->psy);
> +	}

[Severity: Low]
Can this unmasked memcmp() on state->status trigger spurious
power_supply_changed() notifications?

max77843_chg_read_state() bulk-reads CHG_INT_OK, CHG_DTLS_00, and
CHG_DTLS_01 without masking out bits the driver ignores, such as
MAX77843_CHG_AICL_OK in CHG_INT_OK.

When adaptive input current limiting toggles during normal charging,
max77843_chg_poll() emits KOBJ_CHANGE uevents and forces uncached I2C
reads for all properties even though no reported value changed.

Masking state->status to the bits consumed by the property getters
would avoid these spurious notifications.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-power-supp=
ly-max77843-charger-v3-0-eb4a87daa112@gmail.com?part=3D2
