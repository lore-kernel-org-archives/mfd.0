Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=HTguq0PuYAZb9QwVeR2YVjEmH5Tw2QX1sXzhq6vdWTSVSH+HZuIJNO+4TC2ed0cMa4NW
	 sWW+QXeO9oSEdEHnlNgfMx7goJsL0l0SzvkwN2KTKGO0nROMaRazp2U8S3TYeInXe9+Il
	 vCpwuJT3Lla5uxUmdrZh80FuhKrzl0Bg664AB6TVA/F4voz5zcGD9hy9KI5rSMnnbSaqF
	 U8DshbDDeYzYfgfbMLWUyLVLDa18j8klG4RgvbaBiNAa+zykBqHk+Wr2F9ZUzzpyFvLpU
	 I2NYMmrEheHadYYINRbut0UpTE0hWiDc2YO4ZvygOjMXnYNSeOIAbDq1J3eFN3X5U3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=oinBewm0XFzjNRJT9GttUgkeuoSmQCCvL3Z3nH4SGoT9YihTxVvyKptAm/6eyJUUATTY
	 x3ojc96bHDkm+oC8yAxqIWIeTPziU2GnRPY5nXHPi/FSBRn2JvKzjge2FDbgIu3Z5rz32
	 9Hpm2SUnVpf9hu9/EHpHuO6TLDF6PTfLPotSc9yNe6hecja9iii8PVktQgMZiOjmk858E
	 RpOOrnT6sTPQ1/FCmHS+WcNdiQv+uefRWs4XxmCE+AKO33Qd08uvnpL8yZvhoTGEN3XmA
	 OfQElkNXwYnJU1jC1CMcweFtvxRmCaeciqfPzTaUikqBCKSBAsCYYY+OuaGGMqAb9Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VlOl4Art;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7D2606A337
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C7D2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VlOl4Art
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso29840695e9.2
        for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=VlOl4Artu+NHobms5biblWQ87SOFKiouehj7f/eP+1toVWdHaNHSW5eeAzw5GuKZOT
         WbpJgwRYu9sTNn07pmJYxGHra04PtfALuuFedU6LUrsbwejNWvOuNNMKZRaOTxvHMV3N
         TWtRxVaNZADrYtdvmnfshTTWZHkk/RCKR8/xlA6obiFnbhlEK2vBxWCkPvTFH3vHp4Pf
         e9TijUYsy5WNAAvNXgjtNJGcGBaxU6evBMzUYO6RGmgpaDake7eLKxBVs9avomjBBg4h
         9ABEluCnH8SD+i4qKXke44d/pQKdOMyMmdQb2PfqgM8Sp0PxW9c5j0MGG9re/HGkBHCA
         J3SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=ufMaGg6XfFCYskWPL0pEnwYz+7ezGYPsBr8cABpSWTQ7Ts0mAgIyBL2Bsvid8MPfaL
         VEmFi50AnEipB85zWHP5ObrT2OH68ZmV6aqKSVRoscYRN2T62VE4v/i9G4BjSdeyp4NZ
         /pcTDB9jP4fWrFQdmZ34tGbemZPNKxXZCi/U4D8l7KDW9PlM9fwz/1wL80tY80ahD1hT
         rEsKuwsTmSueRRDLoM6pl7yAjKtEW/1sn/HOXckZuCikm3pgj0sdbOqjksk+5JURKL4C
         l6WPj/Bj7arhK79j0v1fPjaCxz/lSN55XpP+joLozYTaJW7YbyyyQYVIJFFQhjMS7lA1
         YjnQ==
X-Forwarded-Encrypted: i=1; AL+hErHfMgDlnojkNX+TRjaS/5jjk+WRmHEXlMjypqnx5Q75hYnbhteVfAfc83d6POAemIHnccc=@lists.linux.dev
X-Gm-Message-State: AB4q+uHidBftYIHENo1XZxw8UNjbsWAret0Jq4jhqpGyb4du7Gm/BxJG
	uGzZcxYaxC/2mh4lA4s94J8jgSJZp+dVLqa3rTsLPZCO51LaOedcQoqE+EnachYRb8Q=
X-Gm-Gg: AZFdTZe3QkeYZz6Mek9+UkFLtmtvuHAHWB+vpTzD+tHyRHXtJXprJz9dWyZWjstyWCV
	asCMRUGNkttyV+2A7a/hWT5lE+ryQA6ZP0dgLb/alHFT8bQNpLo09+ohC/tkswEZ7eP1RxFxwpm
	hmAIefD+QLM2fxebpEB3uUzPhHEI2SUAV9s0G3vvIejsW3t1swxJrWsNibuZZJnxeoxcrgPjeDQ
	1dbIdTXHDLGvFGm82XnffxzzVNj4Q4h9Tm9wrduQjNX49nSoW43EnFYGoenCIVY/gJioeZYWjtk
	l7FiSef/Ch2sfnMlFyEOFy/99M8i+HL89AzcJS7hTbmbvfbvo6DgElP64xPK8jGqMSpG0N51J4O
	1MjjsFg+Qq3hluXwd6u6+7TUJLRdJ+rD+e5yv0QeNvMDKPG9jzVHRptILUDV1vX5+/Xl3Ap8AMe
	5vwSVg/L8KXAxUE8W0i6TyCa11iPVK9ic/fX7EzfNwOnKwirIDnIK+szqKxCOTMC/AW/wDfUdO+
	UW2Q4TFueiUQq+BybJqtuKpFwOSnxvY07dEJTf2OghSJqZ4UmaTx6npO3TZdkdK+qYzdAEh4+mz
	s1qSOWC+BDylJRH7CMBlft+nZC/iNkA5C/mJKhvEcXGWPwOfU0kSk6vLzsLFkw==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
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
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
