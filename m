Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245274;
	b=SJu8nc61a920rw00gVE/uz8Ef+cGkfmnLUMywEYnmgxfX8pFkvc0g3Qc2kU/2ubUycsS
	 HyRUdBT7wByFNiB/3Z1v5w3M+ksd9w8SkyKpWBLHKKLcqMlgwcxXzK65Ie1v3cx2arjo7
	 Iy+ANAEX00pECyvOq7FDurORky9vjuzpNyRGaaJ0MasBhQJ2+WQZ8s0X7y+bgygjedhlq
	 j9DOdXHSgmbYtQmlU9bConIaKuS9iMVMGpFJAWkiQbQswu/49JYJEfSnUz7ve2waAk4Kd
	 tX7/deGIovgxlnRV9cX8PGKaiB2AaJHX5SqFYPJJTVerlpOp6kfjxpIcGfn8MtPr/Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245274;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=29Ziq0TfQ28iPaWJizRU3ZxUl9oJUZ3uwhMmg/yev4U=;
	b=jyA3oaSxhcOWrN4pntprYGTiGabrUPEI2b0xgqnJ8wJtJwyJs65rJE+LmRcVn1O6FUDA
	 8P7QEd2D2Xz65bls8z5t9rgEgJKhHmHueSvOvCSIglLNdwajMvO2X/ESn4Cv3I+VvKa3z
	 mr0fuL8XZZ2ZINHsbe/+JBEB8ymvDU6/rIzTxwTjANjfF9US9KOOeL0Mo2XsObrb/CTaI
	 QCoZ4gNyzrSMSDE3ySmdPO2dR+c/LJEQ6UA5PMijGEc1HP0treMbefvNbxSFUGpLKrWCe
	 geRFq6Ad07ofpRlxfbXSXh9y3WIsLaagfJfCp+C6TkVanB9WxmaNnh4XDiUazHYErNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZdTydKr;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D25606A6AC
	for <mfd@lists.linux.dev>; Mon, 14 Dec 2026 10:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D25606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZZdTydKr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245273; x=1828781273;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=29Ziq0TfQ28iPaWJizRU3ZxUl9oJUZ3uwhMmg/yev4U=;
  b=ZZdTydKrHMO+OfkwPvbibZJylxcZGDpTFQfqLEl96lTjKY0IpBxXjjW9
   FdpKBTwzvZyCqd38H1aGbYdx6Y+UBv8WvV4kDCG1NaV+DaxTkfo07hWAQ
   BYYjyZg5W5aBjnn7jt7orTvmoxFba91q3jYop9/OdgbF/SNEflHRCXS1H
   Htg8wTrinq6ncdaoriu9C8yXqSNF1izkuaDbZGBBFDoV6XPlHYXUChoVc
   7pUd5K+wRTBMKeQaJ58szpvrzrq0dD8j4HEBrUCpPnRpVa8lJwV2K93H8
   +0eNZTD2A/PR2rk8tXAYCKdiKQShFjNWABnltLIh7w9Ilj+S9FrhXWs/C
   w==;
X-CSE-ConnectionGUID: NzvHP0TlRCms5kzfrwKseg==
X-CSE-MsgGUID: SaiUsmFnTwCiz/N3s9Ta3g==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6272959"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6272959"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:47:52 -0800
X-CSE-ConnectionGUID: WYhQkYvcR1Ch4SV6cephkA==
X-CSE-MsgGUID: 2eE02kCBQAOIYngzSgh1mQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16519812"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:47:47 -0800
Date: Mon, 14 Dec 2026 12:47:44 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 00/12] Add the MediaTek MT6375 subPMIC
Message-ID: <ax_JUGQk1zLVn8lR@ashevche-desk.local>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:20:51PM +0530, Venkat Yadlapati via B4 Relay wrote:
> The MT6375 is the charger and USB Type-C companion PMIC of MediaTek
> MT6983 boards such as the OnePlus Pad: buck charger, fuel gauge, ADC and
> TCPC with BC1.2 detection. Add bindings and drivers for them, the BC1.2
> detection submode of the MediaTek XS-PHY that the TCPC uses, and let
> TCPM run BC1.2 detection through the port controller.
> 
> On the OnePlus Pad the TCPC sits on an I2C bus whose controller has a
> vbus-supply child property for the connector. It needs Roman's patch
> "i2c: mediatek: fix probe when vbus supply exists in subnode":
> https://lore.kernel.org/r/20261121-6768-i2c-v1-1-98d51691fd8d@protonmail.com
> 
> Tested on the OnePlus Pad: charging from a PC (SDP, 500 mA) and from a
> wall charger (DCP, 1.5 A), the battery level and status, OTG host and
> gadget mode.
> 
> I used an LLM-based coding assistant to help write and split these
> patches. I reviewed every change and tested them on the OnePlus Pad.

> ---
> Changes in v2:
> - mfd: drop the OF dependency, only the of_device_id table is needed;
>   mod_devicetable.h instead of of.h, and include what is used (Andy).

No, this is wrong. You are not supposed to include mod_devicetable.h.
The respective bus header should bring it to you.

> - mfd: terminator, wrapping and error message fixes in the read and
>   write paths, irq_base 0, interrupts acked before they are unmasked
>   (Andy, Sashiko).
> - mfd: no regmap cache, with a comment why: most registers the function
>   drivers use are volatile (Type-C alert and status, ADC results, gauge
>   counters, interrupt status), and the few control registers are rarely
>   written, so a cache would mostly be a long volatile list over the six
>   banks (Andy). I can switch to a maple cache with a volatile table if
>   that is preferred.

This is up to you and others, I'm fine with the comment.

> - adc: includes fixed (array_size.h, device.h, dev_printk.h, errno.h,
>   mod_devicetable.h, types.h; fwnode.h instead of the unused

See about mod_devicetable.h above.

>   property.h), MILLI, Kconfig text (Andy).
> - adc: the VBAT monitor is read through its own enable bit and report
>   register instead of a one-shot conversion, and timeouts are returned
>   for all other channels. The ignored timeout came from the downstream
>   driver, where it returned stale results after a real timeout (Andy).
> - charger: OTG boost and online state under a lock, limits from the
>   monitored battery at registration, AICR updates from TCPM (Sashiko).
> - gauge: battery data set before registration, optional shunt resistor
>   with a 1.0 default, thermistor properties renamed
>   mediatek,thermistor-*-ohms, status refreshed when the charger input
>   changes (Sashiko, testing).
> - tcpci: VBUS from the connector vbus-supply; the workaround for the I2C
>   controller taking that regulator is dropped in favour of Roman's I2C
>   fix (see the dependency above) (Roman).
> - tcpci: ALERT_MASK cleared until the interrupt is requested and on
>   remove (Sashiko).
> - tcpm: BC1.2 result applied once PD is done or found absent.
> - New 9/12: "phy: mediatek: xsphy: Add a BC1.2 detection submode",
>   moved here from the MT6983 USB series (Sashiko).

-- 
With Best Regards,
Andy Shevchenko


