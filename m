Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351220;
	b=jG2iOCuL28XdNhiGiLV1qL6xbNcey46PQdXRm7GgCdo14/clwlVx7omCTdH9gQBOAZR7
	 M6z7LbQcnaYy4Bv+q/+rF25/XgA41e5nIILYQ1KtcoagDnR/P/bmLyDWBbRfIR3AyFdlj
	 8CUEO0suaSXprPap346hn0ruLQ/tmaNQGS7jsJxx7x56LhnThXpAJW3TAKnAl8HbBTwae
	 unym6vUEYzDgxi5uvtBtRgdUdrYI7EHQlNuoF41j8O9Lmx+zTi154RfFc/gmyg3tNutzt
	 mgP/wUEyZFqC1FE+jWtMr8Uk0xjGwi8SeHE/Vl49S4LhCawsfk0c071Yqo5WoVDs+6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
	b=J9SDtOOs9DxsyUUFg93e8WhGUo9cfq6GkHiPTXMHBrEgw1CQpgPTcJ1H61hDheMA7WGZ
	 P2QDNB1aH4PmzWH8njh+2/XwPXN5Z3u3wApERqdcYBl7ArSCtv8r4sT4Zm9TlUf+4L7Yk
	 uZ+Zb74aQ5LJEwRtNXwdwFty9cLBUvG/gd0SXrNffpvQ6VQVGRlIEubC03OWh77OsNaED
	 1pb2b+RsDYzM7kjCHOzEkNT1SbDtv6s1KCb8F199xVgQYqC4cKTc/SI0kA0TljJrgR4NH
	 5S0b+9SIPHQbtrjzX6vhhwDDz3eUPLYUqYcqwS0WKP1e6u0cxWXpJY9T+8/q/iZYNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOw9tZ3A;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B554F606A680
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 06:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B554F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HOw9tZ3A
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1d6231bbce7so1792842c88.0
        for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 22:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351219; x=1798956019; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=HOw9tZ3ATrOr7e3I7j1aeX+kkFiPZmBJ9VA/c39ME+8wavqfalAHbErzgmPw0i4yGT
         K41Sd4cGzne0Uzpbky7GyZOwgULFaWdev/xFdkWBMg71NgcoZIMLJJOlS4NZsls2T/oB
         yXwAnhdaB8gX/PiEp5Ffvr/xodyWPkHAEpjbNYl/GTjXnkRrfB4mYQKp3iSaC8+p3rmX
         g8ocZaHq8GXNTt4uO7HdeiiYucFLyusQWqVYU+If5zI1r158sk9bmOlhgqCdQF369s+q
         QKBp77gZz2VaQUQ13i61n+k/nUrMC5jJGmPDI2LFnMdnG296fPqN3b4xK68ucVw8d3MA
         2rBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351219; x=1798956019;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3+7o+vgA53fVdNkqKgUGwwNq07WioeWfBW3tMZdltHA=;
        b=OWch2JRvxn/FdPFbnVWacEYwWq9Si55mtjEXx81J4I94q7e7SPmgFX32Sck+Afw1H0
         unoQlQyBr5LN10vkWise09HnDhigXD7zh1CNnPL/uER9lVn33Jogn/miKU/aNJGD3i1w
         hJ3SgoKl22BzY9zilP2aaRz813WhJAdOCooFVMArTBUy6isu1rJl0hRSt6U4QPk+e0MO
         GkfBUWVLoh5eLGcr0RZqRhD03chAWImP2AWgUF1mgtlJga0yotNXQ9faFr1QGMhml5Tc
         lCaXL9UiYyOvojBIIUCaitKCw6XKgUMO1TtZd+mI3dgXHvdBiZ5ZK4V9nXTIFTdRWztk
         wQtQ==
X-Forwarded-Encrypted: i=1; AL+hErEcvVLvNbEcM7sZQr9u6A0EJfffOOsR5L9TrFRH6y1U+Ga8TzBebikq560QdZQCdxEcuqU=@lists.linux.dev
X-Gm-Message-State: AB4q+uGrSleItU1kT7zHqFPOsznmzvc9D7FqOUgmb50jref0l9Puaf1z
	1DZBiv2YqKuAxjWdBjtEMJDSDIjy/Bpi59/7/tQFDFUoHzGvM5pbR0oH
X-Gm-Gg: AZFdTZeW9YAWB/nY7v+Nfjq5P7ZTeB+8U/oYOSSzlzN8JPx1iSd2IqfvB35daUElyWq
	FuqpiKUjqvaNbSKHpIGP/4wH2lRDnU9jWT0Y3fylCYRJNsEi6Lx0IpBUs6pROFBTGIVpSzwgRpe
	/ZQEaGT2OK95sW1ghY8GEx8tvCgBmBlGoQ8NC0pmr9w/VWZkVMeUvsNc4AVKa7vfmc//3LIpjxc
	ik6h+mWOHazSs4ps6R8k+FgEfliyEnEiuA7btp1eDpF+l5fCXbtORnTowPkbf44u8mfIL+KnINQ
	WGcSNLGJWEygmp9HC8y5thqM2yyR5YIme9uwLzzkT6L5zsWk+wZmWhkWX69oNTbuJbtJbVvJGki
	shQMBrMCx2elNGhOgm+4zbC2bXZGuLo8yqA1sKnRZxJU6jCAvlIZHR0yiLs2M7i0LddG6GzzR+K
	iNCI7KGNVB0JmWbgLm7YtedPGVrYlLIg02puDTUUx8W+GjA3djq+YuVN0rqIkIBkirYs6O/p2M0
	7T7hYnGJp3DgBEgCpN+MNVjzDIZax+Q4CkCp2DkcWAWjls9NQzOudsvfAm8bWpweNQB/VvVWSJv
	R+0Xk4FVm7HEOPa0WZs8nXbw5Ftb0tIxrqueL1EO7LTmPAsmho1VMLyn8gNT5g1QPkPl20JjzB0
	kJYhiSoAUR+pvTJc=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr15812470c88.19.1798351217908;
        Sat, 26 Dec 2026 22:00:17 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:761a:7f50:ebf3:f0fd])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm74160311c88.5.2026.12.26.22.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:00:16 -0800 (PST)
Date: Sat, 26 Dec 2026 22:00:16 -0800
Message-ID: <f8c0b248c4b5740043911e91e8430d64@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno Sá <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sebastian Reichel <sre@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Nam Tran <trannamatk@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH RFC 22/48] Input: pm8941-pwrkey - support devices created by the PMIC driver
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com> <20261227-b4-spmi-pmic-flat-v1-22-b3488aad9392@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Dmitry,

On Sun, Dec 27, 2026 at 05:55:26AM +0200, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
>
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
...
> @@ -290,18 +292,28 @@ static int pm8941_pwrkey_probe(struct platform_device *pdev)
>  		}
>  	}
>  
> -	addr = of_get_address(regmap_node, 0, NULL, NULL);
> -	if (!addr) {
> -		dev_err(&pdev->dev, "reg property missing\n");
> -		return -EINVAL;
> -	}
> -	pwrkey->baseaddr = be32_to_cpup(addr);
> +	if (platform_get_resource(pdev, IORESOURCE_REG, 0)) {
> +		error = qcom_pmic_get_base(pdev, 0, &pwrkey->baseaddr);
> +		if (error)
> +			return error;
>  
> -	if (pwrkey->data->has_pon_pbs) {
>  		/* PON_PBS base address is optional */
> -		addr = of_get_address(regmap_node, 1, NULL, NULL);
> -		if (addr)
> -			pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		if (pwrkey->data->has_pon_pbs)
> +			qcom_pmic_get_base(pdev, 1, &pwrkey->pon_pbs_baseaddr);
> +	} else {
> +		addr = of_get_address(regmap_node, 0, NULL, NULL);
> +		if (!addr) {
> +			dev_err(&pdev->dev, "reg property missing\n");
> +			return -EINVAL;
> +		}
> +		pwrkey->baseaddr = be32_to_cpup(addr);
> +
> +		if (pwrkey->data->has_pon_pbs) {
> +			/* PON_PBS base address is optional */
> +			addr = of_get_address(regmap_node, 1, NULL, NULL);
> +			if (addr)
> +				pwrkey->pon_pbs_baseaddr = be32_to_cpup(addr);
> +		}
>  	}

Why go through qcom_pmic_get_base() if you are already calling
platform_get_resource() here? Saving the resource pointer and using
res->start directly avoids the duplicate lookup and lets us drop the
dependency on soc/qcom/qcom-spmi-pmic.h. Something like this:

	res = platform_get_resource(pdev, IORESOURCE_REG, 0);
	if (res) {
		pwrkey->baseaddr = res->start;

		if (pwrkey->data->has_pon_pbs) {
			/* PON_PBS base address is optional */
			res = platform_get_resource(pdev, IORESOURCE_REG, 1);
			if (res)
				pwrkey->pon_pbs_baseaddr = res->start;
		}
	} else {
		...
	}

Otherwise this looks good to me.

Thanks.

-- 
Dmitry
