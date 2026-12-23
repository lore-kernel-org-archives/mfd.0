Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043672;
	b=e+6hc5NGmLiyfW3Pbqc3CBs5Yc+Y6uIol+o+1rLo3Z+ekqPW7oZVtJFPFTbaU24V81FJ
	 BO5b0argvRjmOCbleCEzpj09OZfhnFc42wDO+YpAlETKHWgFEIrjOa40jmen2kZgTuHRE
	 aW73ki1eSUvurIOs1vrWy7MrH4NwkqOUHfF3k3cyha0Qd+mfIkT+LYxEenv64rrsctytr
	 CvqICxL69j6tusdxokD4bjB7UD7wIsZ5XETSokLROrt2SR/Cqa6cRboaeBjNA4JCQC01N
	 zYjLkzpwIdNRJJv5TtTQCaPee1vzMSyDNiH47CMUAYybfIuZsN9YwjdXsfNz07+rpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
	b=jzsHVAf/mOaKw0Pfzwm8qUW4b1r/XAuAZ6piXUlI/XiSRpdMDyNTn/4SmTj5HC0x+wIV
	 RpyrDYtuZNlvbFA6hkEJNAA/4uMaNt+wmBkSk9Cklby34TsCbJUCbVeJZ/wXQ/XFu1DE2
	 fw49vjdKBEBrQPK5GA78shTxs76jIlmhn6LaexcAMhTTOY1Qzw0bXn0hUm4VWk+cAaUNd
	 NNbiF89yAVFcLmzZI1nsuOwpUfFQwiMDtW3qgeYNF6LSQdFxaOrtp0EAYmjParoY7A2wa
	 A5La9ZUGLabpLLrqOZenTEb2Qo6zNYr21LRsP8J2Wv/eKRWysasnwocqTT/72qM4k0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ip7VAtXY;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F870606A31F
	for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 16:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F870606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ip7VAtXY
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so976968b3a.2
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 08:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798043672; x=1798648472; darn=lists.linux.dev;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=Ip7VAtXY70wUy0XCCN3ugA70qCSbp8wZ26Zk9OiRyO4GzahxFwL/eWPvsVD86OFplw
         7Eafvkq9ttRXOZsUi7V8GRfFR5ysomtn0O84JffppkeNEUywasDCVSjKY89INdBWdWbu
         T29IGtZBkGR5tlHrlUNM2xpRUSFHDF8lTVhzMkha7h1w8AgsrJ46eSUHEDulkcTv3WJ/
         sH2kR5cxuAMQwiGQpYLQB/3dOSeccnbpr8JFSwVdfdinfGQ7F98np3nH99vJ5eUBBKEy
         MTA5E2Py1Joo/p0C7CZPPmcFLXMJcjQa8hjCiXJa7NXjsEGI1EbPP2SpuhhfSfV8svuT
         7juA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043672; x=1798648472;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jHwIY/uHnqr9Ln0m5D2V+0XemHC5axZs022TO7OohUc=;
        b=ADhUT1K+fn4e6UaVYB4yrJH30C/qcnIPENu2JvlxK+GzD90jGP2Vj8QRhsoGh7Ro9P
         Xp8zkIlAsoY1XCa+jf+AmAGLeD4GBH/mzcbDOPMpk/fiT5g58F9UDVwtGVtI311oakDf
         KpHKRtHfXo8rTv1ONZ9Oj7BgVCGldB2u8jx6wAOP2nxB2HCig05DET+9YovLxJ3q9jgd
         FROzF2li5zvLGZ6zcivPtz/rRJKsC76PVE3hhWDXY/fNHt+YyuRIMPb9RDHkdtgPhB36
         MFR5D8QDGHFyt7LHsyqM6h69W/kUxbCtFb9Vr37nnPussUcAfSPF4F32Zm6A7K0F/Tiq
         X0ow==
X-Forwarded-Encrypted: i=1; AL+hErGaGb9xnddWiCSvhNMVtcfAyl7/+xcsJ9f+H3+Zfsc37zseEcyW23eekunjQHPmgP+KGro=@lists.linux.dev
X-Gm-Message-State: AB4q+uHiHp25lE5LQB8+Q6rXr/+4W7Yn5/f/9I9vZpB6hBB771g68N5q
	ahD9s6t1hyt5MOny/+h9+tOyyD3FYRuJfCzv63i3WN7Yz0VYwlirs13isc4lOQ==
X-Gm-Gg: AZFdTZeUMvBdh3pWfqXbF8BEAm58usmDtF2gwko+eBsSwT607Xy4Ar6Zc4Oo8PtySvm
	fgQNC+VqchGMj8sqhLYOnWv5X9blT7ujJa49igdMe4gPXqW5BASzzleFCjrTM1Jgou2Sh+3u7ca
	wIIEjF15KDolfQ5cjyH9tlife2zDESKHYdTrNX10XRXvamzwesrQsJoOMl4fTh4n43qrRxt1YIa
	gkNRFYh0EWCHLApIKvh8lnVsvN15GRQhU/vGzmrINxqEFoGBAeJSfmM9o7+lIiEIoY0hrAtQIYj
	wIwqav3rEOoJc4P18b0wcIL8UT0qQM7FgWhgVJVZOuQ5rK7fouQYb8JuP9bc3CJY6PmObJVMLpv
	pSH0UGdcy0dUQIBnjGoNcfQKH+0fKWLvcSSpQRTHRRsZJdfP0Wjz7qY8S4bSLHKYMnO36o7XLny
	pDqrDcqcilGJQRsTGnV0gUPz/6IqRu4n/82OmlOf4JN7ufvU8ijpJn/2zVpq57NFUEK4cCRtG+A
	79q+rKxYAJKGvRnGk2XAtzRz+lrLJ6+UA+8v06DDReM8vn/oKIEVqdLSzOhIaniaTCJ/sllexnd
	2qYoquwfdUPPfx22H/zraTRQSjIkgQKwDsPUTarxcXh9bJPZZQX4zCm5MoHSgN79v4icvU2L0uU
	p0XOe
X-Received: by 2002:a17:90a:f01:b0:3bb:fd77:b9ff with SMTP id 98e67ed59e1d1-3bbfd77be96mr412477a91.56.1798043671669;
        Wed, 23 Dec 2026 08:34:31 -0800 (PST)
Received: from [127.0.1.1] ([186.153.252.80])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm24832572a91.2.2026.12.23.08.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:34:30 -0800 (PST)
From: Javier MV <javiermv@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
 Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
 stable@vger.kernel.org, Mika Westerberg <mika.westerberg@linux.intel.com>,
 linux-i2c@vger.kernel.org, linux-gpio@vger.kernel.org,
 regressions@lists.linux.dev
Subject: Re: [PATCH v1 1/1] mfd: intel-lpss: Register dummy IRQ handler for
 =?utf-8?q?I=C2=B2C?= host controllers
Date: Wed, 23 Dec 2026 13:33:59 -0300
Message-ID: <179804363943.12974.15589846603640101168@gmail.com>
In-Reply-To: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> Work around this by registering a dummy shared IRQ handler for the LPSS
> I²C host controllers before adding the MFD child devices, so the line is
> never disabled.

This fixes the touchpad on a Lenovo ThinkBook 14 G4 IAP (21DH, BIOS
JFCN51WW, Alder Lake-P, FocalTech FTCS0038). I tested it on vanilla
7.3.8 plus this patch, without my local initramfs workaround.

Boot 1, stock Arch initramfs (intel_lpss and idma64 in it,
pinctrl_tigerlake and i2c_hid_acpi loaded from disk): the dummy handler
was registered at 1.010 s and i2c_hid_acpi bound at about 2.89 s. IRQ 27
took about 118,000 interrupts in between and was not disabled. The
touchpad works normally.

Boot 2, pinctrl_tigerlake in the initramfs and i2c_hid_acpi
blacklisted, so nothing clears the routing of the touchpad's pad: IRQ 27
kept firing at about 18,600/s and was never disabled. Loading
i2c_hid_acpi at 187 s cleared GPIROUTIOXAPIC on pad 82, the storm
stopped and the touchpad worked.

Tested-by: Javier MV <javiermv@gmail.com>

Two side effects I noticed, in case they matter:

- When no driver ever claims the pad (blacklisted or not installed), the
  storm never ends. In boot 2 it took about 65% of one core. Before, the
  kernel disabled the line instead.
- The handler stays registered after the consumer driver has bound, and
  claims every interrupt on its line. Here it was registered on IRQs 27,
  29 and 43 (00:15.0, 00:15.2 and 00:15.3), so a stuck interrupt on any
  of them would no longer be caught. Lines 29 and 43 saw no interrupts,
  even though pad 84 is also in Direct IRQ mode, to line 29.

Would it make sense to release the handler once the line has gone quiet,
or to limit it to the controllers that actually have a GpioInt() pad in
Direct IRQ mode on their line?

--
Javier MV
