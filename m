Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658474;
	b=EuRouLTGOkPrhfayn4M8tZfRpyO6rxUmuyVFbBKWOKdzD9Cl5pnfg7l1NRRZryAfPDOO
	 TUOFIeda58CrFJXAbfD03A/nLLe5NnS3cnwEhTsUi9lHxDyXk235Up6AhqQtVgeCsLxgX
	 sizx90fmj5rTldnC0eklzLZhQF/FsuAs3o0NJR2pgqEop6NpBtm5vCk+6XCCZILd0se+i
	 At6Id+1JZJHASk03wI/6RCVUy6C/ceXwIP2DDHYXuFxple/rMk748LgT1j5Me6/ry0Dl3
	 6ZL/7uL6Gj5ut42dbv1eqJ8QN/spOAVa6rq3cGuFxft/EIKleh3umSvyJDGWRh5mmmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658474;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=Iy6ukPeVfa+dNCADDTtK3pMnHpgqFsV1uaVGNCFui6U=;
	b=N7wV06dKcpLas42lQayraouOAbR+bnUE8Pcub02M14SzhnUcEgUwMNocJ/Hdn3+Fl09j
	 8CDFdrhDGtE+9hnexsi4s8YKtaUCKO7RQufQ9a+c6DGeaO8tNeF2aa9nCYLj/bTeFNxpg
	 1ERHVrGWmfhDXobhzPOMdus3pWbAQr7F4aGdURx9iU818Q3H2UVAvQd6WRnM7mRTakzw4
	 ajaD0WVS9HwUkw1x8cT/vbDdcedgUc9NaWPhflWmow4ziq/08zjU4m5VtBGIT5qubk/28
	 lTgd0Uv0GbBsFlV/YnLap2+u7nzWxYZXKJI8LB30KgYeqSVhVnFVuZV5/9s/usDH/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MMTKE+gV;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01034606A31F
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 15:47:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01034606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MMTKE+gV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796658474; x=1828194474;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=Iy6ukPeVfa+dNCADDTtK3pMnHpgqFsV1uaVGNCFui6U=;
  b=MMTKE+gVI8KmLJSV0SbSjlWhG8L/WLzWEuTk4MlF1KwjDWMpFoC3pK/d
   s7Idd9EhHFLawFoBCi7c6dlw0xNn3VdM9Zje/4VUlBgg2W+VuUiM15Rod
   y0sUDE8b4qfdu7MoHcA2OtPNw0/mjHUxxC9+IIG8YhwSDJx4KhKdand9o
   oUEKyjpvbOND/8Ghth31BMQ1D+QzoYNg+Rpb6PzFp5T1PEMBXmcCRO0Or
   75Ovh6rtZF1COHINjRGu6df3pMxfZ01ZDeRuvgWa0P2xy8ZMQ9xocRAun
   QIew5/M/g0ld92fBenwH0Gq21J3lf5AsnSX4NBcm6ZI2lbWMxoG8Y5lu2
   g==;
X-CSE-ConnectionGUID: GVhxxkyTRGOnF79Ag3Z5EQ==
X-CSE-MsgGUID: aoSKqFpKTjmeGrLf7bHuIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5578000"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5578000"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:47:53 -0800
X-CSE-ConnectionGUID: GVuZbny4RA2Lg+p+/TVyng==
X-CSE-MsgGUID: j/ePk1tsSm6T3T5cVh4RfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14523282"
Received: from carterle-desk.ger.corp.intel.com (HELO localhost) ([10.245.245.251])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 07:47:48 -0800
Date: Mon, 7 Dec 2026 17:47:45 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: r4nd3l8888@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	linux-input@vger.kernel.org, mfd@lists.linux.dev,
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>,
	Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v8 06/10] power: axp20x_battery: Support battery status
 without fuel gauge
Message-ID: <axbVIcer-mStKBp2@ashevche-desk.local>
References: <20261207-axp192-v8-0-26fc6a4890b4@gmail.com>
 <20261207-axp192-v8-6-26fc6a4890b4@gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-axp192-v8-6-26fc6a4890b4@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 07, 2026 at 01:39:26PM +0100, Molnár Máté via B4 Relay wrote:

> Add a "has_fg" flag to indicate that the chip has a fuel gauge.
> Report battery full status on chips with no fuel gauge using the
> battery voltage, unless charging is disabled or there is no battery.

> Signed-off-by: Aidan MacDonald <aidanmacdonald.0x0@gmail.com>
> [Molnár Máté: rebased onto the current driver, which now has per-variant
>  descriptors and callbacks; dropped the review tags because of the rework;
>  move the check into a helper, check the charger enable and battery
>  presence bits, use MICROVOLT_PER_MILLIVOLT, set has_fg on the AXP717]

Instead of polluting each patch, just make the summary in the cover letter,
more review rounds more changes more pollution here.

...

> +/*
> + * Without a fuel gauge, report a battery as full when its voltage is at least
> + * the recharge threshold. According to the AXP192 datasheet, charging restarts
> + * when the battery voltage drops below V_rch = V_tgt - 0.1 V.
> + */
> +static int axp20x_battery_status_no_fg(struct axp20x_batt_ps *axp20x_batt,
> +				       int *status)
> +{
> +	unsigned int reg;
> +	int max_uv, bat_uv;
> +	int ret;

Keep it in reversed xmas tree order. Also I would distinguish mV and µV and use
SI suffices

	int max_uV, bat_mv, bat_uV;
	unsigned int reg;
	int ret;

> +	ret = regmap_read(axp20x_batt->regmap, AXP20X_PWR_OP_MODE, &reg);
> +	if (ret)
> +		return ret;
> +
> +	if (!(reg & AXP20X_PWR_OP_BATT_PRESENT)) {
> +		*status = POWER_SUPPLY_STATUS_UNKNOWN;
> +		return 0;
> +	}
> +
> +	ret = regmap_read(axp20x_batt->regmap, AXP20X_CHRG_CTRL1, &reg);
> +	if (ret)
> +		return ret;
> +
> +	if (!(reg & AXP20X_CHRG_CTRL1_ENABLE)) {
> +		*status = POWER_SUPPLY_STATUS_NOT_CHARGING;
> +		return 0;
> +	}
> +
> +	ret = axp20x_batt->data->get_max_voltage(axp20x_batt, &max_uv);
> +	if (ret)
> +		return ret;
> +
> +	/* IIO reports the battery voltage in mV */
> +	ret = iio_read_channel_processed(axp20x_batt->batt_v, &bat_uv);

	ret = iio_read_channel_processed(axp20x_batt->batt_v, &bat_mV);

> +	if (ret)
> +		return ret;

> +	bat_uv *= MICROVOLT_PER_MILLIVOLT;

	bat_uV = bat_mV * MICROVOLT_PER_MILLIVOLT;

> +

Drop redundant blank line as the below related to the above assignment.

> +	if (bat_uv >= max_uv - 100000)

100 * MICROVOLT_PER_MILLIVOLT ?

	if (bat_uV >= max_uV - 100 * MICROVOLT_PER_MILLIVOLT)

> +		*status = POWER_SUPPLY_STATUS_FULL;
> +	else
> +		*status = POWER_SUPPLY_STATUS_NOT_CHARGING;
> +
> +	return 0;
> +}

-- 
With Best Regards,
Andy Shevchenko


