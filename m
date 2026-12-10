Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901073;
	b=aMeNJC+weEFUeaV9+phCYYqw2mpeziipA+K2SMW6YRv9+H9hYFcS0Ncp9VW83OKiVayH
	 ZvwHgascZysAqytb8OQfveHBHwB98Lnwn6ZZsJaURm86NWlbiKoP1xqK1BA6zyUhJr9Vb
	 nTcju11ztJVFWmg0FX8b8CH5y1SZ7DL2wcydLby4rQC9V2RrxtA9FJdFQJR3NT9lA5rZe
	 DS7fhOXtISYRV+u382qprjA+HPkRcg3wTbo3+kVUzOV+KXfrrVGB/af2RZMOS+xAkzlcJ
	 PVtWxptDKogFi+jU2hXQiIIB7jap3nUsIQ8j+BDVkq1k1Zndjxq37KI9r+KUS/NIUJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
	b=ocj4+YdikPgkknyGvQE5qFMLhxSUCdoL3CheAQhGSU6h+Z42N567wTZEyo+Hpdg4Vrhe
	 rIuUS30cKOloqXk5LSmf0kjfk/cL/Ieft9Vk+BigdVv+oMaUFKEub4FzPXvzT0KLDlPlY
	 0LZkqTiZTjmT51swudISWx47O5qXFjFre9KDhKT84a9xKuiBWxpxHLAW84tqM+FlXqXok
	 rJfAycQVpucYYxf6odyduxrFfWdtmVRjl3OVT6STW5iKsTaG0fEmdcgB2fzyWZ8eaWN4r
	 KpDO5zbS9Z2mEsltDMASbnuGxViCGLfabtpVC5jAGASa5M9qQiKP35Y39flMNvhwedg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2T3wSQw;
	arc=none smtp.remote-ip=209.85.208.199
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com [209.85.208.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DFE606A327
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 11:11:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4DFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=G2T3wSQw
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3b008731b89so9707521fa.1
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 03:11:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796901071; x=1797505871; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=G2T3wSQwsPb2eLTR/tFIGJrFdFiyMqV56YaYyudfzDnULW4TyE0PvRJ8lPR44Kc6+M
         gY2Q7Z5ioc/cXn76Zyw+CIEPWMFc+O0hiAZ6lOCLXSaxwQrjLqMOVVccB2CgLLDc5oKa
         xZU6tSbHyqiokbP2s8+rS0QhxKHdYWr6HUlB3CggA2adFL2P+ZTyBAoOEsRAUJ2e/csR
         8x1xvHVm8/Bo5dBx/6z63UbU1kVwBCbJduUrAg6UjaVJ70AH4wUTFJElMImYGL2Le6Jd
         cvvy8uWk5xE9hKHgLO11lOtuxOI25uCrn2aaPCQSnB5j/PvBsoxKEtH7nnxamCYdktHj
         Cx3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901071; x=1797505871;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77WBbeNxPSZLfGEW7vsgXX/PqES9lRKpbmPXiAzvqxk=;
        b=qpY0hevzM4IFHrs+Zh3q4vWjph9lWwzvIWY8kovwCuj5zt0FznQeMFfiUKMhI/K+XH
         7a5L10tYZZBZplMsH5N2FmeIIm7YqurrQ9jH4Tf0rurclduXWuy7ZMjI1WCny9h9aK89
         HNJEOaGC1lcrIB5NxivUiZw183nT38aTs7j4IQAqwZ4G4rO4fIAZ+KE7E7uu1OvPH47+
         sI9W7yt7jpsVub7r494UHVoRhAzFeA1agLDYv9h+wXxoyVWs4cSCOlU08nm5KtJsog3Y
         /riieLJ1Ze0WoOxqWmURl1oZo85Bg8wqV9hwbSToL7++QZ8DqDLrxMkqt+wZkIaJTG5Y
         wV+A==
X-Forwarded-Encrypted: i=1; AL+hErHTGn//7V72MF515a8tMbGNugU0DRVLNEarF2w+U079BXUh2jp8Nm0QjuEQrmg60Jdasgc=@lists.linux.dev
X-Gm-Message-State: AB4q+uEUH25jSgua/tHw6pAgWxHj8CW0Fwvo54BVvGvzZT4SDZQw0/1D
	yWmJhnJiF+dhz5A5ZYyC2XO2up5IwZjRTX0o4FPJk927v+vbfBedHrheM+hQmOTl00iL/TJIOUJ
	09a00RMupOg==
X-Received: from lfpm11.prod.google.com ([2002:ac2:4acb:0:b0:5c3:1975:229d])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:3193:b0:5c3:a59e:5f9c
 with SMTP id 2adb3069b0e04-5c3b4b33d53mr1298826e87.20.1796901070912; Thu, 10
 Dec 2026 03:11:10 -0800 (PST)
Date: Thu, 10 Dec 2026 11:11:06 +0000
In-Reply-To: <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com> <20261208115556.3427527-2-dbalint@google.com>
 <axk87KPkjKPdnHep@tzungbi-laptop>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210111106.1332754-1-dbalint@google.com>
Subject: Re: [PATCH v4 1/2] iio: adc: add cros_ec_pwrmon driver
From: Daniel Balint <dbalint@google.com>
To: Tzung-Bi Shih <tzungbi@kernel.org>, Jonathan Cameron <jic23@kernel.org>
Cc: Daniel Balint <dbalint@google.com>, Lee Jones <lee@kernel.org>, 
	Benson Leung <bleung@chromium.org>, Guenter Roeck <groeck@chromium.org>, 
	Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, linux-iio@vger.kernel.org, 
	chrome-platform@lists.linux.dev, mfd@lists.linux.dev, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 09, 2026 at 07:35:08PM +0800, Tzung-Bi Shih wrote:
> The patch looks good to me, but Sashiko raised [1] a few issues worth
> addressing:
>
> - [Medium] iio: adc: cros_ec_pwrmon: stale MKBP events corrupt subsequent
>   latches
>   - I'm not sure there is a good way to prevent delayed MKBP events from
>     corrupting subsequent latches given the current protocol.
>   - Skipping in cros_ec_pwrmon_notify() when queued_during_suspend is a way
>     to handle the suspend/resume case.
>
> - [Medium] iio: adc: cros_ec_pwrmon: PWRMON MKBP events trigger spurious
>   wakeups
>   - Avoid treating EC_MKBP_EVENT_PWRMON as a wakeup source.
>
> - [Medium] iio: adc: cros_ec_pwrmon: missing PM ops allows latch during
>   EC suspend
>   - Stop latching during system suspend.
>
> - [Low] iio: adc: cros_ec_pwrmon: timeout race discards complete latch
>   snapshot
>   - Check received < st->num_channels instead of !ret, in case the last
>     event arrives right at the timeout.

Hi Tzung-Bi and Jonathan,

Sashiko findings have some relevance, mostly when it comes to
userspace triggers tied to suspend events, which we don't implement yet,
but plan to. Since for both of you the driver looks good, should I
address these findings in a separate follow-up series and apply v4
as-is, or would you prefer these folded into a v5?

I was planning to send a dedicated suspend/resume-related follow-up at a
later date after the initial driver lands. This would keep the initial
series focused while cleanly covering wakeup filtering,
queued_during_suspend handling, device PM ops separately, and let us
test our userspace pre-suspend latch flow end-to-end.

Thanks,
Daniel
