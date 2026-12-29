Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527655;
	b=tsoMgg7rmjVoidr0WUlhkGvBHU2M+yE5M328WB+8H1T2IY8Bn/0hxlg4rkezVd7Lads5
	 LE6izlG7D3HX37Hy0lQxF3BKQ5MroCWnFtw8FpoUGlc0dhQSCErMdMfNG3yaJl+zFGOj1
	 S3kwgLHmlUyJQ5JWDrYdiAVIEL0TEVGNuysbWTKbO49l6Bl/k0jgq/d80MwX1hqLxYMaS
	 Q9iUh1V3SV3q59M0dx641ccEGrBBGjnsriGJC/AqoNCXD7A+lQP+kg1saCxJsjaWorW65
	 qeNCICOWUZEcBnvMe1zJjiuBb3HOQFGwKonprKBKDy6x8qLIFf5jDxjIbE9fXflRu/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
	b=qsNNM3a3Z4z6qa1mJ+38g+7aqSn6rShbL0pYCBMK9N7KKiJu3r6/FjiwjjxIXQi4ySyk
	 irQ8rkw2/TAwBgnBTPg9VZR1m2XfeHeu+dNoc0kssBApPzCYjbW6KaW6D5b3+gts5XWp+
	 2SoW6MCZ9Qs8J3jc+HChQ87IOYECNpelCSPbmo6Tpy3HSMhKh5I/bfXh1a18p8gUmavFc
	 tFy8Cki9hqbR/Du00iPFY8xuo3YwT2c8+ZioKuTknoBDjNEznqCQVaq9d0ivbi6baHAj9
	 hSCW9e4Mmt1fSWnZkvwM6wux80AVckeKP65CCqknRUB31gU+4oiFu8oddfXWdvhFq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWytFBkv;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3040C606A335
	for <mfd@lists.linux.dev>; Tue, 29 Dec 2026 07:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3040C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JWytFBkv
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so5890069c88.0
        for <mfd@lists.linux.dev>; Mon, 28 Dec 2026 23:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527654; x=1799132454; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=JWytFBkvOoe2B1svh0F+J4ikrw37SCEPCjsNFU6/4qh/rgcSg1SYiKgGFgHMq5EHbo
         b4NU8ERmqDKGpPvlVbrHLKcoDe0u0EoTCv+tg7gEytEe2nL5Y3EpZn2rXgbbGr4DrwDw
         0FnylAmhCof5eoTSn/jBIeqJ/OnAIMnNE+lKhyV3xvWWDnB3PqBGz/oL884ptV3RTrY3
         /vHlUoW5NvvJlQoAU1OaoEmBLr2MGjg9+jaro6fo+UqLT440n0BS/19m0LESMD3YGoMK
         19o2TF4coW2ObulfIydbsSRIaW2HsmbTOVvNDDT4/n8BcngAgQkk/CYjD//N9te1uM9O
         jocg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527654; x=1799132454;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G/d9RSyk2IPiz6PlCrW16ZMr3cbaaPnSpg8XtJ0AhV0=;
        b=X0RYP7MLpDVMESwyXqen2iKnYSNZLd/uapvQf+Yqgq5OgIg4Cfzb0ixb9hxw5hKjjL
         mazP9DsD2RraIHoFqa4cPLVxJSJQ5mqyEqdkYqKUOV64paeLw8HL7ECbhnCp1N+kXEHM
         08X1W9FdijhXr0P6rt2yUHI9PtfQx+k+CVjk15GJ2jg9/nw6IQSM3PW769Xx9imnK8on
         z7NaALJwRy8ue99rzoM11x913ftTWmkKVKQbSa7YtBdJmTTZodVkyPzP4wkKODnwk12z
         bRPKSYkiwfX/cLbuwxSpaIqpzP/pXTFZSZxeWHyxcCRzTNNVEJijx2mOQcYQOsqeHCod
         Q3nA==
X-Forwarded-Encrypted: i=1; AL+hErHj1Xpk8J6aQiYlutp7dirS1lJwK7aAUpJHpnK5CigTFvEu8QENAOR69VQjXV/qk6+m0Ww=@lists.linux.dev
X-Gm-Message-State: AB4q+uGvLBQmTVtuHfWWl4kIqGODIfOuLwktjUZ2a64SC5fVZ/pY/ZtE
	1HHf7HPXyHYw5eKSmVeeZwODD1wI+4KygjYwteSWL1FBbn0fe2zvNIX8
X-Gm-Gg: AZFdTZdYAvz9avXl6PgAVpoPObzOc8hKL12OJQ3z2rEJ+kcW/RAyOwP6SEubnWy2MQT
	lrD+N3+rx931fe8kXQFKU6nGhAwheO+g7ZdeDVBW1W7SuaMP+poQ1Q2FBsi/Ki2Bez/PWa7T1+W
	k13HuPA72vIPeehzS0bjFNFVDDEzJX/NWiwAY0l4tXhUoQPMyFaB2+E0Ti2qlboqfH5RlgmIV/h
	3dTIuVaprn/2cqXdlWmnT/7GKditZ+yndpWNE6mzUQcxUSnOC2gX/H9EkFyFOMxx+phW2xOpXC8
	OdoCCFxqcqt0ple9uL/AlJISTvNpfOHWsh5y+rJeycI/9s1vnnQY/bjjj/pozHXJzGvPawmAqCD
	CsiFj+2E4J2e8p0PreUm4HZB0QARshc8JhjFbkM7uKTbW+WnDuJdPM8CJEoa1SFo2BeJFoIrz+Y
	BwqZs7om8GEXnWBj4rWDhvu/0ZsuQzJqwjZPPtFE27OppSqXZ/1R+Q1pYJ5UMk76QUIeQFHWsy+
	zZr56DD4iG5b6H0xmzZ6w47eTzMgZ+9t+Bbti5WZ6a51HdLpv/tP3YiOfzKmXzidxIretU3h823
	ejPY3HITvgMsXjzt3Od1SLZyEfv0izBEbPebrqJMz8clg9Zy+/ua9PI9Wm4R/Je54HYW
X-Received: by 2002:a05:7023:c9c8:20b0:1c6:3104:b9df with SMTP id a92af1059eb24-1c9b94db263mr22009562c88.27.1798527653847;
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:53 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kever Yang <kever.yang@rock-chips.com>
Subject: [PATCH v8 0/3] Fix poweroff restarting the board on Firefly-RK3399
Date: Tue, 29 Dec 2026 15:00:22 +0800
Message-ID: <20261229070025.647-1-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Firefly-RK3399, power-off can bring the board straight back up.
Release the board's power-hold lines in a sleepable power-off
prepare handler before the final RK808 shutdown write.

Changes since v7
----------------

Sashiko pointed out that v7 could leave GPIO1_B5 asserted when
pwm-backlight never binds. The Firefly-RK3399 rev. 1.0 schematic [1]
labels B5 as PWR_HOLD, A1 as BL_EN and D0 as CPU_DET. B5 feeds the
power-enable circuit. D0 goes to the board MCU.

Patch 3 moves the backlight enable to A1. The PMIC owns D0 and B5
and releases them in that order, followed by one 200 ms delay.
This follows the BSP sequence. The minimum delay has not been
measured. Patch 2 is unchanged from v7.

Patch 1 now limits power-hold-delay-ms to a single value for the
whole sequence. The driver reads only one value. The v7 schema
also accepted arrays such as <200 50>.

Testing
-------

On the board I used a 7.4-rc3 kernel with the same RK8xx changes and
the installed Armbian DTB with only two properties changed. I moved
backlight enable to A1 and added B5 after D0 in power-hold-gpios.

I booted twice with DC connected and USB Type-C unplugged. With
pwm_backlight_driver_init blacklisted, pwm-backlight did not register.
In the other run it bound and owned A1, which read low. No panel was
attached. In both runs RK808 was bound and D0 and B5 were high outputs
owned by power-hold at 2, 10 and 20 seconds after init started.

Both runs logged the power-off request at 20 seconds. The work LED
stayed off and no spontaneous restart was observed before manually
cycling DC. The LED driver can turn the LED off before the PMIC
callbacks. I did not measure the rails or capture the final shutdown
over UART.

A separate run with the candidate DTB produced no usable samples.
The installed tree differs in its CPU regulator settings [2] and
SD supplies. I have not isolated the cause.

On arm64 QEMU virt, I tested the RK8xx and pwm-backlight drivers
with simulated GPIO, PWM and I2C providers. I used the GPIO and
delay properties from the compiled Firefly DTBs, with B5 initially
high. With pwm-backlight disabled or its probe deferred, v7 left B5
high at the simulated RK808 shutdown write.

With v8, D0 went low before B5 with the backlight driver disabled,
deferred or bound. Both GPIO writes ran with IRQs enabled. In nine
runs the interval from the B5 write to a lower priority prepare
handler was 203-216 ms in guest time. The final transfer used the
I2C adapter's atomic path with IRQs disabled.

On ec4bfec84a86 I built an arm64 Image with CONFIG_DEBUG_ATOMIC_SLEEP
enabled and the Firefly DTB. I also compiled the RK8xx core, I2C,
SPI and PWM backlight objects with W=1. The binding examples and
targeted checks on the Firefly DTB passed. For all seven bindings,
the new constraint rejects two delay values and accepts a single
value. A full check of the Firefly DTB reported the same USB2 PHY
diagnostics as the unmodified tree.

Claude Code and OpenAI Codex assisted with the schematic review,
patches, commit messages and test tooling.

[1] https://github.com/armbian/armbian.github.io/blob/main/board-schematics/firefly-rk3399.pdf
[2] https://lore.kernel.org/all/20261211-rk3399-firefly-vdd-cpu-b-v1-1-1e2a3b277fa3@baylibre.com/
v7 discussion at https://lore.kernel.org/all/20261217041427.926-1-yaozhonguwl@gmail.com/

base-commit: 65e4fd942f72a9dba0e4e257290c4fa1aa756854
