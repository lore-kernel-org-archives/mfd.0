Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415156;
	b=F09UZHUqlYu8dsivSjzjZZV8frEXoR8tM9b6BbGQN0Qa3DbVj/rYV/iKtXYoWCGmzVAc
	 DTTaGTOAI4ACznZNzjL/MNSh7JpGKY5A/M/zrR278yvm4sRHGuddlkN5QfZeoVvIobCAl
	 Jo52GO01nELlNH6KVVjn8dMZG5U+ncKPVvQKkbkUnk2pd6pszBkEjx7rUtjKIM+xvDzC0
	 GxU0n3LPc02C+S8X/AsakWkul/+aB6z0x91zPwbUDzG9HdDApiYJyl6f/6sIudb2Ps8KR
	 4mgJHEK5n3dFdXyRHoVfgq3UD45QQZplvfwxzFvDVVfq1plNxcsD9ft6RvqmloQevnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=dKQ4SBgfRlZDQ0qaAO3WB5v5iO5cPGdFt2XS16Kap5iYVbgn532Jq9a6fPndEMstxRMw
	 Md3Y2gHrZBjy2wvefGe4AoGESbLu+G9RxaAwcCpeXbhLG/ABzeByNejwr5jbS165BEYxv
	 WwGjUmkylKRlePLaI4jIO/7bhSTGJyfvci5brOjpwTKwdsn6h5iT/SZqjuT7pVyqHF2Ip
	 FeOvbQN1NDlohEADEzuBK8RmyGqtY104PK0fvRgb4OV5V3dE/j666D3bVhJJC7FgpMpz5
	 E73RWHSQoL28AiH73zzkxp6JwIHKsrmriSkXRe1jpztSIGqC9uzgaB5kFn1PjI3TlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rOJqyYFr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09339606A32C
	for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09339606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rOJqyYFr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso1245759f8f.3
        for <mfd@lists.linux.dev>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=rOJqyYFrfgv/9dYF6K2UpYXbT01cvmpOhp7TXMNd3LNoBrtUkT8jBo+yotbeoMOpsy
         zkzDWJmkb08BqI1aRDnweTLvjVkNQQuiCaBLTxerTauhLnBbbp+RLHH1FRwQUzItn3iV
         vNvPIoUISe0wy5o+Sib72yXId30zdOs5c0wB0xKTXaDorchZ5aF9ZXwKtZi2uWswEBiG
         eV+sC+/9GkgEqqUViWNA6ugB9jSyCyyzz5hLCw3EylTDznwPC/xDovekpv98cR5MfoAY
         k79gOYRpFPfOhmxHOnp/nuLSC81I1hxEkyA0PYBO+3tflUi3N2mzqqigxP1oRCwDwOtQ
         nIlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=ncVjfg4d+8315sEgFXzhzlMxkNsFSsxLywkFTgJ5myrvLn01xavStgUI7bJSSIGHY4
         vWjboxXIqRhZDN+xH+NgnT5x0fWAP/3yx2laGv0olgNyp8selxDBdq0S74s8qEcc3a5m
         Lr2xKvVTwgUzxbE8/avBatya4DfXpHLQjH8loq2VEKoyBAI23zwkP2IZ2sUJjbp5itYs
         CotbnESgr0oTm0qSP0BrhQ+bZ1USZBx8MIsl+PqHs5KsmXHvzN/R93fyKcQqugef7p28
         K9rOxa1SnaFjJEwgEcirnAg+FYNyYg2Tpj47Pkx4A503r+pt+q4kYRevTJEDeZm2sP5Z
         RDqA==
X-Forwarded-Encrypted: i=1; AL+hErHsagGnbTZvUHoESw0jtabTeUIeUybfR1FRe0AOsh0wgVfY8iZ2a3DnfsCTKC27drb4Y58=@lists.linux.dev
X-Gm-Message-State: AB4q+uEmvKmrvUK+0YLofkbgrFjOMwDAsaZied/DX0mTmSkEhc5L4HBU
	UW+McpicSu5JA3sCP+/VYxqjs0rhcVwLzDRaMFYGfGyx44KUClEZzKvwck8E17lCSjU=
X-Gm-Gg: AZFdTZfjEjznXxbSfPVRpdeNGP37R8WUa83PJM1kxydOShHnzdN/PZ7n3YJKBoALIhU
	AIEVhvOcYidW+3mANlXAU1vEX8UGWvZdKlsuc6DCQZ7l2Hsg/cdmEVCm6KWzmFCbXNeOD0pV87y
	iHNxNK03e+2DYvyQcMmxZRv8i9TCgJJ7y7T1CTzrPADQ9/XNZ4u9uHbxjiMVzE0pzVFurLkvL2w
	/yf+NUIqRr47sg69OIZSeSFz1AjutQ2scXtZ2zACH6O3d7JoWv5VScZIUIdzAjUjjjbNYewjcfE
	g+xmVkcyokIVy/CuF1PpaA9iIL0LC9+iH/IzV86B0ewfrmwQHIX3JM2qQUKOhDX5QypsEUPsXXA
	kVT6P8otjicaS56gIQoMljRSxpQ1BtLGnKXWZhRGGFwbf8Q2F7fHC25X/MXRaylSlJoxETBCjs2
	YTyOvnt8Qc0rsCB6+Yjz+ceA3hNahTBB18dsK684ItmsrHwx0afJvXwbsFYMRLu8a8h+lQkNSrp
	4AH52hRVyJiy8Kt8DYO95laUIN+FcPqmvONIv7PwVuQ1Wa549OU/DgnPRjHUSq9KcRwTmNePZAL
	ITaj/4VxPU73FKDP18owL7ji/flYq0u3Ei2JQ/B0E3yhj94UXtee5k9EDEfioQ==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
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
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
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
