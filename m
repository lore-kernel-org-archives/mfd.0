Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588696;
	b=w9ZJkmrS98zW0x1jdyvHQbRO41i32q2aMdr4p2iMLpc+hm3ASrTCI0ycRB6pHDDYracM
	 a+QFMou5uZnrmJldosqI0SfdofFfkssnkfRt+AWjLBOuJpUCWaK5U5Ap1t3TEBo6mtfUF
	 xugiMMo+L1iZ2++/gxwtC+AQQ/gvHM18VVVqEAY+nvYM31sT4YBnNtV3ezMwm4P4yTiTX
	 r1SZJeH17qLt1a9rmvbbbZdfXXuJ4Penau+TB7HQIw6xG/Cn2VkU8icFhM4ePYC2Da3RB
	 K/Qs47W7Td8tzMjnuPmDG4iQb/eNNmWfN2YDGLI27vnsoA+sCaoIQozSojb9LGvdjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588696;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
	b=lf9wpB0+TpjJxI1xyiv19rIfGG+UkNMq8AS9p4A1k2Kw7In6ZckRpypj/EG8NIA8sabM
	 x10r6hsXBeGPV99GY+eGxM+mfRBydT0h2sXDL2H5zk/0wKxZf8fXmNVZcQHmNGtcmq7Z2
	 6nlW3OFcjhQJf9YpRBGE3Xj5Eqg6Q8LrZ+ZcCYlMCYwavlKGms2eV+HWt1PDPCxrMzdmH
	 xnjQ7rZAKlRb5sPgvAro98y9dv0Sw/UDWj5EqEmXo/6lXbOw9HZ8YNdJzaEEJWgS9fY03
	 /fERa2pDNAqN7GXIi9H8c22nN5F084SMtJDMouWq602EBl1+TF8QlcttkA33CYnfpWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E26606A685
	for <mfd@lists.linux.dev>; Sun,  6 Dec 2026 20:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E26606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0102a9f51so1403516e0c.3
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 12:24:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588695; x=1797193495;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=t/XtdlvN7Wa7mqy7M+UlrfGsH63zqeG7+7eIUq9g/vE=;
        b=a+BGwjtgsr1gnNShjnq6xWDj6Vk4wTvzDEukIMdfYh3yQZB4LZ5JqPJzQnusRwFE5r
         UNN48ooj+wtISh3bDiGL3mhzWhsYuwcKaLKBvBXThWVVrNX/+MSseFkGQKVUIKrHPPDA
         s947XOXZnVvT0IXvETdcMkGsc+0BgOCPRHBUtUglX9BN+Cf2gS57sNsLrbSPzK5UH8oo
         9v+Mg7/rp+9FXaNVljoQAxTscJLDuytVuHRtRSnwZHPVS6a6Z1fUkIRMKjjmGfmG/53E
         s5xs2u/HwktrGnEFJJn9slGcZuZ2nC1koDdrIry3GkcbKZHwysrD/u1P0xXGoIygeuOf
         86hQ==
X-Forwarded-Encrypted: i=1; AL+hErEe7U/XurzlfbvzgMovn31JO16TKVWaIKbprMih0Je1AXayB5lU62jDI/FgMjigCE7GIW0=@lists.linux.dev
X-Gm-Message-State: AB4q+uGJ16Xe8wQMPBA01rI6umrmc7NinFsYP8rhXjFkV/+q1/T2Crwc
	o7iFIzTENzNMbvuob6eDh/S67/+BBKdV07b0/NxI7jNOe4kvkPCs2hltTCl+gUxa
X-Gm-Gg: AZFdTZfAXeL4RNWi2TVwlI233ypNtDqad3fOuwrs6skw3xthy+21NETF9/AKg7zqzWy
	P1fzK4TtAT54mAqIrlAeA+U5ijQn/x+Yn63kDWQDVocOUgkq4l9D4QVqwefYExVUohsoqDbRLOq
	SaKGv7Dnut2NpH0EFcFTSbeoyQ7yw3/Q8k3OOWv04qMaM0tdVs2tDi9JKHjl75uPWSACEwxmXQ3
	B/+kMTwxdovzmepG2bbR/YIpzKYkPW80hsEIBu1YACbo1ZSqEL72zm4NoSQIBpCj1VD3k/9ASyX
	yFxjdt6UxxzHmRCEedPFvc6hlXasacMnLylI0Ylh89XfBH5hK0orgG6KE4kL71oG013euyN8rco
	+LL5pOg1j3PEWJLs0U/FWkIQ3zWKl19x14LV+k4EJ6V3igotjoPjwlHhviM0ylO1QHkqHfmDRfk
	4AG1B8G2KvdgzK8QjP+O5VszZk4TIBlivUndu0qrnYgg3SMKR9A2kTff/nHc1z3TBqTY6NN4V1D
	J0pc+1XX5Mzz/wHpiHp4yuUqha17N94PPozm4j0KFLEL9MXBt1iQX0GFxP3QDeXlumIpTl6sijB
	YN6bhYW6DM/dhGLD/QUy5DoQdDkHold7tche/bcPC7aBOlYZQm5czFZVQXiCUVaEoTis3g==
X-Received: by 2002:a05:6122:3121:b0:5ec:b6d7:9c86 with SMTP id 71dfb90a1353d-5f01d153c9fmr8232953e0c.18.1796588694664;
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a0ca311063sm3381907241.1.2026.12.06.12.24.54
        for <mfd@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:24:54 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f02042fd22so1237041e0c.2
        for <mfd@lists.linux.dev>; Sun, 06 Dec 2026 12:24:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFc3nBrV55Rz6cEo1nd2o4sA//BroQTePbgXP1p1xIDWFI0ECVxBsvBCu2OqX11TtsvhGw=@lists.linux.dev
X-Received: by 2002:a05:6122:431a:b0:5ea:9ec6:72b1 with SMTP id
 71dfb90a1353d-5f01d1756femr8243891e0c.23.1796588693875; Sun, 06 Dec 2026
 12:24:53 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261111163735.227286-1-p.pisati@gmail.com>
In-Reply-To: <20261111163735.227286-1-p.pisati@gmail.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:24:42 +0100
X-Gmail-Original-Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
X-Gm-Features: Aa3M54rK0EYgwdx2KmoQ4FAVKdyBdtDcGAzFLAurAdwFVOlFQPJeD33dgWAqjJ4
Message-ID: <CAMuHMdU8FDeKGPXT6npYPpZCMa+fwqVzE32TMYVjpuJFRTn_tA@mail.gmail.com>
Subject: Re: [PATCH v1 0/7] zorro: add a CS-Lab Warp 1260 MFD
To: Paolo Pisati <p.pisati@gmail.com>, Lee Jones <lee@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
	linux-m68k@lists.linux-m68k.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Paolo,

On Wed, 11 Nov 2026 at 17:37, Paolo Pisati <p.pisati@gmail.com> wrote:
> The CS-Lab Warp 1260 is an A1200 trapdoor multifunction accelerator: it
> contains a 68060, an FPGA, an ARM co-processor and several sub-devices
> hanging off them. The 68k drives the IDE interface and the RTG display
> controller directly, through the FPGA; the ARM owns most of the rest -
> USB, SD card, WiFi, audio, the Kickstart slots, the CPU clock, fan
> control and the board telemetry - and the 68k reaches it through a
> dual-port RAM mailbox.
>
> pata_cswarp, merged in 7.4-rc1, binds the board's Zorro device for the
> IDE window alone. This series puts an mfd parent on the device
> instead, hands the IDE window to pata_cswarp as a cell, and uses the
> mailbox for a first set of board functions, exposed as sysfs
> attributes on the Zorro device:
>
>   1-3  the mfd parent, pata_cswarp as its first cell, defconfig
>   4    the dual-port RAM command channel and the board identity
>   5-7  voltages and temperatures, fan duty cycle, Kickstart slot
>        selection
>
> The layout - an mfd parent in drivers/zorro/ handing cells to the
> function drivers - is modelled on Geert's Zorro MFD experiments [1],
> which were the inspiration for this series.

Thanks for your series!

> The RFC [2] got no replies, so its questions still stand:
>
> - Geert, does this fit where you wanted to take the Zorro MFD work?

Yes, looks nice.

>   Should the parent stay in drivers/zorro/, as in your experiments,
>   or move to drivers/mfd/? Lee, I have Cc'd you for this one.

I had expected drivers/mfd/, but apparently there are already lots
of "select MFD_CORE" outside that directory.

Lee?

> - Would you rather see the voltages, temperatures and fan in hwmon
>   than as plain sysfs attributes?

Yes please: sysfs is only a last resort. So please use hwmon or IIO.

> - Writing kickslot makes the ARM reset the machine on the spot. Is a
>   sysfs attribute acceptable for that?

Not really.

I haven't looked into the full details of the code yet, but perhaps
the mbox and remoteproc subsystems might be helpful?

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
