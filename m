Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696379;
	b=CRjvdMvLsnIDOv00AKSZR3wAVqc6yKKSVrufPnZcw6k9yBFftEFW0THv0MPqEG5v5H1z
	 GlfaHmoJmM2BiFmJns5IprdiITtCkRKt2AS9T2MO0RUvvtD/lJ79VJ8hHDI6lgM9HSgii
	 7F9Fi4ToZOgHSVT8XCZ/6XlKdnYwi9c87kDcnMvyK/XEhVvvfeRaWBuwdv4X20awVD/LQ
	 deVfwBTOe7INg09AoOi/pC5rAn5pNRDvLc9rDlSPGFoXpvznx1EpEtJpJpJxr6tOnS3v3
	 wTfOMk1k1izsnO/B3Y0BRCscEJ2qVJfC1w+NehnTWrFBu7eEiGhvQbeLlNmbY5Kyw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
	b=ZVo/3O3N+CiiJKs916ZCgb1hUYfE/RHayKYGe+NiEUTFsgsY1PPnOmQ8/iy1hyZCZzqQ
	 FfMgqNHd69z+BO/RnG+2uFLmnB+i3fauCmcUVyuz2gOsC0iqlb7acrGt1h1pSBF82RSjw
	 RCyfQZ8Xanr7apCby7gSwhx44Q6xiP3ubZHKXfUhDCYmQ1ODY8W0FzI0fXKbJeL+aiEP5
	 UwzVThRCZlLPsnc92JpZ8WV2c1IpzLu0HmiCkgWN78N9lzjtmKdsGSGudS6gO01PZPfhK
	 sZYikcJfNx5CNI/9ynI8XC+NRzYn8RlCBcoBJQinqHEGr2cyyJVuFsfnT5EwrrrI48A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zINTICvk;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C11606A68B
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C11606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zINTICvk
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso325328eec.1
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696378; x=1798301178; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=zINTICvkJ2fG4twXyAc2URVryVUUNsPSVKY+pa+Gf5cengQ+ynFbor2uYZJgDAuoru
         aybmeZb9zbiULk+nsdpcqgRI2Gfuk2JJNOiP13NMcCVes5JhWLQFlRq8yr9PyzSKdiw0
         RgYw/XHrqih0b6BXnKD7nnYQs+1GAkqF0VQR1mnUY8nIbg8aaCJmNSDcWGa2Ci6isimx
         w/UVwI6qV/LJFcE8WKBHWUlV/KjSu17YEIC5lOLmVQIBf+zqB76UnNK1lRA4uyF3qzPa
         yXsYMKsoE7wGBDZ4ziYKQYEOumYEyH7XtJyLCyTx5PErmXqki4ghRNRb4vdA6feQ0Cue
         wf1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696378; x=1798301178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsVq+Eh77gXZs9EGrB4a/gJVK0cW8ZT8plxqQtbJFxY=;
        b=dIkGjY4h93dltyIieVTozGdxhzNqnLHrXjsfHt/bIsW4mpNj5T0dL5aHpq6ll+b5Go
         5l4zscdV3s7M95GJkT2khvWvUho09Z6r3ms2IfnW0oOFZQnqA5mv9xeWx919lq2qyWBb
         XrCeqHUxnV2M3FfrJNdP7hX6lNoCt3scLb7waJS9G7ltU1DpboTYOmxYwc/Xaw0v+4t3
         rU2KviIHTe8W1ATttPn1lXcOXa0hJqCHEYOboD/WhD2/K1prZ0QZVcEXHyQDl+l1wvUu
         U70NYVhDNWyRMa34fx0bOlh3xf1li1QJrguIZngX2yYNur0OR5B4TFEfwZad0MVLYfbz
         BjkA==
X-Forwarded-Encrypted: i=1; AL+hErHQr1FrZgOmqLILcf2Xr3GNNz0Wz0kqMVLoS0sV04Hm3huDTsyVGhqs0q9krfUk5fce+Qw=@lists.linux.dev
X-Gm-Message-State: AB4q+uGNGieUSlRUZrxEuLHw8Xq/QeCsrG1WASFtLGxuFJYvpz5q4+vb
	+xHcaohg9Y/7M/orrY8yMZkSLHOQmJaFlB0O1X0Ftji7w/rlGUCcLILZ
X-Gm-Gg: AZFdTZf8ziBKmXWUYCwRwHzqqQ5Mfh1ubGeMuSqYQsaBmIq5igRm+Xy9VFWCFtF+n67
	EfaRXJIrV4dsak5XDwdBIjzSATCkubXVg+fJ3BQVrSGvZINXnGnL1Y5H3hVMAQoPpC5blWrWJyg
	o8qlyNjsR24VPZx5rPwDK0PLyMt1g0OeG2OaE+/TOq04Dkac51b76c5xHFz+zQWQCLEHzdf5EeL
	OPje0mEklA1JdR4B4Jv4YtjYBgpV1kKZgxYZClWNiI6XChBj/Ip7E+QglNPCUcaQ5wxZb4QohZo
	x0FO1jzZZTahmVzDU7dEY322zsS2tWronFnRKJAKVyypqBIS+JzhlHYACPp3FvXzGEi0xthnqs2
	ZyImmLetVDWnn2PRzvGD2nenAgdeVxn9gI1CdLDhGTCREcy2EAeM0+XeSibkCP+1mxtIQnKARTA
	jlpfhZ5LR7Sqdmb7kZh1gM/18CBcKfaGgyOo2BPe+qnpXWgHon3iy5USIYtGqyZMS29CUXCehtg
	9uqbh+IEZzyLSrYVDtV+So5jYoqPgtnUvu1TDAdAVdvEe2CSoUgjOFhD3CKOUgcSbyhgS0S/alo
	ShI8mXnAd/xmxrMax3U+BdRC3+e/9fuwtHD5b9WAB+WvXJDTruxhmm8eXEcymEQu2T33SX39lU3
	rz0oY/+xOeh9XUwJJW5Ei
X-Received: by 2002:a05:7301:2f8a:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38a9a024e3amr2992400eec.2.1797696378156;
        Sat, 19 Dec 2026 08:06:18 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 0/4] Suspend-to-RAM fixes for RK3588 + SPI-connected RK806 PMIC, enable PMIC sleep on RK3588 Tiger
Date: Sat, 19 Dec 2026 16:05:48 +0000
Message-ID: <20261219160550.2496966-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de>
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

Hi Jakob,

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Patches 1-3 apply to all boards with an RK806 PMIC
> connected via SPI, which includes most RK3588 boards.

Results from another such board: the YourLand CodeBook, an RK3588
laptop with two RK806s on SPI (its device tree is in review on
linux-rockchip). v7.4-rc6 plus the board's DT and driver patches, with
patches 1-3, Sebastian's dw-rockchip system PM v9 and inno-usb2 v5;
mainline U-Boot v2027.01-rc4 plus board patches; upstream TF-A
v2.16.0, no Rockchip BL31. For the NVMe, the PCIe SMMU is disabled in
the DT and the kernel runs with pcie_aspm=off.

With `rtcwake -m mem -s 180`, 5 of 5 cycles slept about 2.5 min each
and were woken by the RTC (HYM8563), the NVMe came back every time; the
power key wakes it as well, and its press is reported after resume
without "Failed to ack" or "Failed to read IRQ status". CPUs 4-7 were
offline for these runs, see below. Tested-by sent on 2/4 and 3/4.
Resumes also log "xHC error in resume, USBSTS 0x401, Reinit" for one
idle xHCI controller, which I don't think is related.

No tag on patch 1: the power key does wake the board, but
/sys/power/pm_wakeup_irq stays empty after it. Mainline BL31 enables
every GPIO0 interrupt as a wake source (WAKEUP_GPIO0_INT_EN), and the
RK806 interrupt is on GPIO0, so the key wakes the SoC whether or not
Linux armed it; these runs don't show anything about patch 1. Happy to
test its v2.

> 1) Upstream TF-A does not complete suspend-to-RAM on this board yet, so the
> tests used Rockchip's BL31 (rkbin v1.47), configured through a small
> out-of-tree driver. The plan is to get suspend working in TF-A instead.

Upstream TF-A v2.16.0 does complete it here, with one catch. Since
d2d6928641 ("feat(rk3588): report actual measured PVTPLL clocks", in
v2.15.0 and later) the SCMI CPU clocks return the measured PVTPLL rate,
which is never on the OPP table. At resume, the first A76 CPU (CPU4
here) starts its cpufreq policy again before the SPI controller has
resumed; the cpufreq core's initial-frequency check (cpufreq-dt sets
CPUFREQ_NEED_INITIAL_FREQ_CHECK) moves it to a table rate, which needs
the RK806, and fails:

  CPU4: Booted secondary processor 0x0000000400 [0x414fd0b0]
  rk8xx-spi spi2.1: Attempted to sync while suspend
  cpu cpu4: _set_opp_voltage: failed to set voltage (725000 725000 1000000 mV): -108
  cpu cpu4: Failed to set regulator voltages: -108
  cpufreq: __target_index: Failed to change cpu frequency: -108
  kernel BUG at drivers/cpufreq/cpufreq.c:1536!

Taking CPUs 4-7 offline before the suspend avoids it. With the four
CPU/DSU get_rate hunks of d2d6928641 reverted, 6 of 6 cycles resumed
with all CPUs online. Reported to TF-A:
https://github.com/TrustedFirmware-A/trusted-firmware-a/issues/203

The warning is the SPI core's check for a suspended controller, and the
CPUs come back before the noirq resume phase, so I'd expect your
spi-rockchip runtime PM change not to cover this case (not tried).

> 3) The GPU and NPU domain supplies were kept always-on. genpd powers
> these domains on in the noirq resume phase, when their regulators (on
> I2C/SPI) cannot be reached yet. I'm not sure what to do here, yet.

Same here: four "spi_master spi2: Failed to power device: -13" at every
resume, with this stack:

  genpd_resume_noirq -> rockchip_pd_power_on -> regulator_enable
  -> regulator_balance_voltage -> rk8xx_is_enabled_wmsk_regmap
  -> regmap_read -> rk806_spi_bus_read -> __spi_sync

The reads come from regulator_balance_voltage(), which the regulator
core runs on every enable of a coupled regulator. Here that is
vdd_gpu_s0, coupled with vdd_gpu_mem_s0, both already
regulator-always-on, so always-on alone doesn't avoid them; vdd_npu_s0
(always-on, not coupled) shouldn't reach the bus at all, from my
reading of the code. Nothing breaks here; the GPU renders after resume.

Thanks,
Weihong
