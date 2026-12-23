Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034905;
	b=Mk/SB0aT8imDjmCHDM1ZvqgduMWaE5ZSvRUXO6W0LVjxGqwNVsY2k93nct9nKT8ddD0s
	 Bi2+26sDFZCX2rRwItGF1vQNILPs5WKEPXrRQYrlGAHASCPtJ50ehJqYe8LlUKoX1+Oes
	 cvI1Jofg8cL9oolrD//OpE5iehh5ytvPOW8ov/tTUBRZaKNvIT3h99xudlvugGWQw+hi/
	 oQp4emCNLjfyKuYx4gbLaH3/FvRruz/0cZpA9vCfYo2jErPWk99WC9UV7wpOfY1OYqs8g
	 KZ9Co/F/ykZjOljH1xYUkGNUiYSbxo0TpotY53AXVHKmu7oXhw+8goIPQ5wgIQWSRgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
	b=w4Iu7DX+RjXxl7KMbVZ9x5ZszvfjdCGTQqSB8/Q0Wkch8jjV/7divMXcQQ8HRNW2/fx0
	 S5kDxgyg13AkZe2+V0J8WtMMACdAGao5pUxmZ5SB5IZPcov8U4Puh13EP3ofzXxxvFWqt
	 7ywzMH+qwbapPdpT393V7Uuzo5MLJvj33lXuhD7pxT15hMRdfgfQb6LGScPrP52CYXblv
	 j+dcnCZnANOfD5VuqriW8UwJMRd9GPJ/8ZJRwkRRbdm/poctdrDqoZ5tRjlIU88bFPItP
	 rsMRS9c8/fVCN+g39tEJPJd7t8K4hpoVmA2m+Kr+qaI+s40SWmjeoltJMSNySBQWEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BdKfSiym;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AEEF606A31A
	for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AEEF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BdKfSiym
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13881015e9.0
        for <mfd@lists.linux.dev>; Wed, 23 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798034903; x=1798639703; darn=lists.linux.dev;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=BdKfSiymmBxlHLai7fjprvJ4ugtpGbi4cfDzfR0rlghH45D3RmiIZZeP1ryLSKzdvJ
         tneFxWeJc9tTpJ8k0VqkSpR33Yqx36U+De5YHOl5xl8325a7eLOk4/Yi4ZZcLmx1z2Rv
         ZDN/6EmPaCy0cXPP26IbuLGA4lEOaHJQxiPK6+3dQ7HyLew4F/eV2DOtbwV43Y8NzTUJ
         l4flub8udrgXs4Zb/gk4ls+ReLI8VN6Z4NgBNIHb6hP1TmNwIuGHdLKvvRycz8wUoTwQ
         tzO6Eipsi8cqN4SXqj+2Oy9f0ZW32ZTy5lg4y2BXj353Cqm9AHSv7f19A6a1S5F8KWoI
         wPkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034903; x=1798639703;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=Txd706UT/n2bTrHDzJnXU7ScFdlKwh6OJ2fYTURSgWZ8cJRCx5Emauv0Y0JJkxV2BL
         SZIyxFrWooTx36YTTBPoR+9I5YEwvHQuNGkA7CLKoCOqp8xSG/MaG8imN8M66T9ZoEcn
         AH6A2m3JLyAuPqSJ3WZ/UoCHEe5HvNTNKEOnmaW0zD1zhUmjuTxU9Au03WBolPUNg8z2
         Iz/BZK0eqCq9OGBD0Qywlq8yCd3DXzFm6XAX36o5K7gE0CSI29kxW4A4VGNs4R8p8mRf
         G4uORIWc2EEjiawoK7GPHW12a+OQXrJu5QH1Zl7h43Hx7cAUKNlGkVjlK8h3ZoNo5gmw
         USGA==
X-Forwarded-Encrypted: i=1; AL+hErFc4IiBBtI1DYJyz4xykd7M1Ni1L+0+GjAgN54b0m9WfOu+KhWfeNUh9pTnD9gmtmOXDNU=@lists.linux.dev
X-Gm-Message-State: AB4q+uHC87sllkWjQphU6C1u6Am9dq5m4OBE0ZrXPT7kbm0AoG+cXTz2
	k4IHu8eNJnVSnHRPzkUuQQyc4erpE2PmQn10XyFo59I++b0ivTJLYoaCFNNQF230xyw=
X-Gm-Gg: AZFdTZcBp+727DE82swxzbR1feTZM5SzEk4aZ2vd92AQEryNbqqOhnx1e/yMZotYRk+
	rCZcPglxK0iEfO/Cpw85COJ4XDht6GcwY3IdbsnXDlWSQjXCh/csdXYpXWRhcIvy+QeThirvk4F
	aFcIa1bQuyGfLEtSDGMubjoF/yIDi9qY2fiT+T4fbON0rUGjLGiUXduzp7VjPNLN1OQ8MhWzym7
	bkKhlrWiDIGCW7DJ0+mvd43YJVVSMRoBfzXajrf3Pvz/zpYr9FfJrU0ZMhVaoq/qrs09+PqugWH
	+pXZaz2GrGQVxmClNwF+5pPdWJxA/1l8KESH1wUumQ+dKq7vJ1rBfpvr+9xzRpqXwRCHV7/cN03
	jusluGwxoIuotHej8LXW9jq0z7i+SOONsaJ73XtdAlhQu32VICqZglRdiXJ+1wGmTsp8FDt5tNE
	yrbXysOoGWLVnEMtx/yfDqk7fpiw0UfFUrz22EX9qOnJ307nYLjlsS0DJtzzlWdFULQZhoEQlKb
	tSthE5Xd98PGPd1EKSQ0n5CUNMdjuu6/O+/z+ddyx78Y0LCiCJJ/BfCA8bO4q2AZ98M6Lbqg9re
	stDFMRg7Csi3njRuVxCxmBr+TALQ7LEwp9anruednKOBDwVSYu2kTEAO
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr74964775e9.28.1798034903492;
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm21902571f8f.6.2026.12.23.06.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Message-ID: <4f47f7c134e9184df8bc10056172a8804e83bed7.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Wed, 23 Dec 2026 14:09:10 +0000
In-Reply-To: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
			 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
		 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
		 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
	 <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
	 <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Wed, 2026-12-23 at 05:12 -0800, Jiang Tianyou wrote:
> One small detail: since INT1 is clear-on-read in Samsung's vendor
> driver (so ack_base is omitted), would you prefer setting
> .init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
> performs one initial read of INT1 to clear any bootloader-latched
> status, or keeping it omitted to match s2mpg10/s2mpg11?

Yes, setting .init_ack_masked =3D true makes sense - it avoids
a potential spurious IRQ_NONE during probe.

Cheers,
A.
