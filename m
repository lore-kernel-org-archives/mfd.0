Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=Ks8yVZx7gdG6R/Q4IcvBCRblRCZhRyKhkQpY8OOfBU6pvzEk0LFamYQjPGc3GQl8tKEV
	 0ycdaUyY3jQfZcxI7+PhgQOTjOH4wZbbqTz3j5jBosLsQPK4bPgltvG96ZomdAhnztCGX
	 iAlpSKWbyGKxkd1FaAicPc9ZEqL9C8V6E+gxrkWAojrnYFsz4AqByXPLIGn7wvMYWc9NR
	 HHDv9yI7ISjtdkuCrFMCjwVEezI93KndXfP75AfabpukEzX9QoJ/jfjlSq2CNHICFqFYY
	 4xotAcgvXr3idnz85liFCUtS0boyZ3ldFb2y0SQrOaQif4O5xtN+2mQs6AnR6U0KMsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=N40HouySWUP10pyzj4ifSpKsSH6Y4r15aFlqIdLhndJUI5rkYA7kSDWT+tsXlH6gTBax
	 /G06qRlhfJyQ7Gh9x3tcsC3tca4kR+YZ8l4kDnMLGF9qS8U4wQbG3gWg8bqQuP94Q+Yqm
	 XKzWDFmDlRFwQ+aa9skFEXpZ/E4cYkomXkmbXcu1ER0MSILdP/jfAXTnjQgjhlUuyrWQI
	 QTr2OP2J+BMef5XWX6mhrs+EOzPrlob+doA0349Uug9IzYyklUKGa0SP7J62kxAAjx3wK
	 I28VWw14HPy9oOXNW9oC7xYq4SXJOuTALCATXHHA2108LD6YN1pKI8weJgh6BtDw+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1KmsswB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EAB606A330
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EAB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t1KmsswB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3874cf36e63so3351046eec.0
        for <mfd@lists.linux.dev>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=t1KmsswBq4kSK/YtoXfvCEpEj4q93TYztRoZhGxs/IGHsLoQKU+08dyisPAKv9PwkZ
         zz+IIt/AlEVqTD8uHeOhVUU9hpwyP1FY3ofgKnYMAJ1aTtNEK7mepgEwHvrBMQA3nYx6
         eCOE9xz9SEQEoIZbUBvmHkaHV2idL7IDv9OG5A1SNyqNu0bbGXfhzD5Hp97pLi93RL41
         AuF0eDh9/7h907jaJ3wnGmbcAkvLX++EScHsaIeCeevNo/tfoomtHgbrqeAHjvKjW372
         Cwu6cLDMZF112ukZBoH08x92akksYnwnjnUbzbOzolER5fn+G6eD8CBUXUOHi7k6PnTJ
         QSag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=ZVWme9N5VJw6hi1LxDXXb579t5kYE4oYJ5DEKyYgBJzU9V6lPaL3DAgEyeSF7pek2w
         UrlRJ2qHNbhbsBOjERcmJIJIgZ7o2mDRJR1FdlXKz6PVU3KI9fOpDjHh0eYk7k3OpfRN
         71wua2MBuOlGc0511Ew8RcNz4Y3mDfCIJ/3YL/DuHVwU3BpiWNGn7aj2/ZcSguPJst8a
         A7qu/CHLfdTou0mmrRVamdoW+/QuF1qYkVgobSvW66FxPNd45RDvCTMUAwWQTy+Ne7ra
         47cRACe2iNe3V5zG7RiP/iMMLX8TkD00rxNnLRGyS8sIWmFVaj2m/txtZqLrP38kKkkP
         5UmA==
X-Forwarded-Encrypted: i=1; AL+hErEPW/Qs5upkqhx5Obbm8/S7L5GCccboUzyPS8rSkK6zU5LvQVmigOZ+ORnKLgJI2BwDZF0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsZ16e9tqw7r4YZeiYtVWdATInFYyWM8/1x43C6Pe1AYQsq9vv
	Kz1AJgMlfgrLN47KO5Yls+dnF4U944gHFWWhDHzzXJpOndmwdcH2uct+
X-Gm-Gg: AZFdTZf2a7dpJHodRMY8o9UH/mV7fP9FSWgfJSVb9iMypA4BF/AmmLDNpkox3Fkfj7r
	98O4Da8FUztga8kdgfeGqgjcttFJI5/BNJ3ECaegjpHB1oRCYSPHasDR0JXG6Ldg468yfMiicSI
	0YCl6bR63bruGy8eGsHjL8uNL9hBbPj8/fLRgi3PxaNNaB9qUbZIK37jxp6P69Hr45Vnalmm79/
	wg2lk7/RdHg76QsQKYofZzt0/+z4cIoRuRTj1hDPfEMbqqaSjpIyLJpgV0+0F0qEOqhgNIHEsDw
	nf0rpWIZjfnTiCtf2JXm5ylc4Q3kUCCrMguxrHAWuchMso7SCg04dgXuNoGvmpPtdnoWGQHs3ex
	fTqEI7ICeONNo8BZAZRgqIBe4XvP+csstxzEETHKRotpmGmPrk7HC0lvLz/UbOyAbTw0ko/h/qu
	jYKuQ2f+uSDB2Uht41f0gcwmhdh/V7T8NqefhHe8vEV11dhQTb6c51OWJ7JpYjw0O895kiPFKqL
	pNO8hJvaEUZVpCYenQPGT63YZCKb0QJ35IXEQBfolQgNFDSGAxPa5cxwFD/PE0Ysdm+ylJrjC/5
	ZZ/Jhf0oLaWqcCTQdMv2KhE8FQhj38xuIC4qH5iK/rJuugSZKp3z/jLa3okduJeiwcYGIw==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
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
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry
