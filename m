Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867896;
	b=KJuaYaQhm4RibJN5d31SOzls0GzMh+PpTEoeU2NQnGHB7W1xfH0IxuaFByWm7WBgnNLm
	 WFQmybL+wiWfF4lj2U4JJkOvCq1hz/i5/3dMV9OtiB5V3PU07DBmDos05QVRa3fERBEGF
	 fO1/eYtwjPZiRJstl7q0OL/LkmjT1iCRjxjUyik8xzQBjNR9ikRoVLsfK+5+7kOwPxRdp
	 vdWvn8MH54JWqGsX9owKIjcpunvyq4O3305b1/h5Sf2vQBqiAjb1q6o2NX6ZCvPy6SPQ1
	 NGXY5NWpFgR2wzU6fu1CmsWouuvJeLrADikP+NOE2Tdd0zkXyb452+aZKF87JdRHiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZAMiLbS53SuRfO5VHbPiooy6mlsh+LM5ClbXrIjVv8o=;
	b=X2JTyW/i9DsGItaY4qNNyVQv54VLYNX+ZIvZdjcp9Vlf6YNeiPOIaopY/2GQ1jAhO2Jr
	 mS6rXYSUpBdUMH48Aw9tdfr6PX0fQAIcWSb8JkQz7GRQmlyPmila5EqhAwaUP5VUm0TPa
	 yBlDjpkj6mgyRKKeOwnOi70Hf12OgZX4rdF9RbKd00WOm2m32hyrndTpv+gBYaWp6dqWK
	 GGmDF0xiAAiJxR2xxCiBCb7fUjL0nVy4TvQrXvNNYjT94PBjqXEUdXgfq/WN/o02Ct9Ea
	 K6o75aepJahFSJCb/hCjI9b9/Gv1j363Mkhal1gl+KFhr8bCZCeg394+5PCxTDxzYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn+Zdg5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAF7606A31A
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 01:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tn+Zdg5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B4621F0092B;
	Thu, 10 Dec 2026 01:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796867896;
	bh=ZAMiLbS53SuRfO5VHbPiooy6mlsh+LM5ClbXrIjVv8o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tn+Zdg5aNCU1GpYZ/TQrzN2PFUVPhk78tD0ZVDYQZ9pYG979ut/7CuOexlZEx2owe
	 dEN/hPdxq8PSKiOPAteeR05NNvIwBfyitIusFSfnw+nijDRA6++cuuZ6djY87jBrl6
	 Odf/opOSnnly3ZEHpGRGwiRUMxJhSLe08T0vEji4djWio+FCN/Y9AAcAzQtOgRHWzI
	 cc7feUGD1Pmv/WGdbDVFAwcCO73TzzhEhXNyCi6w1H+r9mZTERLH53m/K4UjV1OD8W
	 iLEoJtHoelk5JeAKq+r/Ke87PqlJjwO6LPHnwYhvqclefz5cT7aTpLCaIuDZTPCd9y
	 e2qKlLR1s6kIg==
Message-ID: <sashiko-outbox-259976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the
 prepare stage
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weihong Guan" <weihong.guan@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261210014155.1436295-1-weihong.guan@gmail.com>
References: <20261210014155.1436295-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 01:58:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mfd: rk8xx: Fixes trailer cites non-ancestor commit a9c8cbec9f5d
--

commit 68559b4a34b1b9a0d3077901a0cfcdc3f84e05e2
Author: Weihong Guan <weihong.guan@gmail.com>

> mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
>
> Since commit a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in
> atomic phase") rk808_power_off() runs in the final power-off stage, with
> interrupts disabled and from an atomic notifier chain. That is right for
> the I2C PMICs, as the Rockchip I2C driver does atomic transfers, but the
> RK806 is on SPI, and the Rockchip SPI driver always sleeps on its
> transfer. Every power-off of an RK3588 board with an RK806 now warns:
>
>   reboot: Power down
>   Voluntary context switch within RCU read-side critical section!
>   WARNING: kernel/rcu/tree_plugin.h:330 at rcu_note_context_switch+0x39c/=
0x3e4, CPU#0: shutdown/1
>   Call trace:
>    rcu_note_context_switch+0x39c/0x3e4 (P)
>    __schedule+0x9c/0xddc
>    schedule+0x34/0xe0
>    schedule_timeout+0x80/0x104
>    wait_for_completion_timeout+0x74/0x154
>    spi_transfer_one_message+0x3c4/0x640
>    __spi_pump_transfer_message+0x1ac/0x480
>    __spi_sync+0x2a4/0x428
>    spi_write_then_read+0x11c/0x200
>    rk806_spi_bus_read+0x54/0x88
>    _regmap_raw_read+0xf4/0x174
>    _regmap_bus_read+0x44/0x9c
>    _regmap_read+0x60/0x108
>    _regmap_update_bits+0xfc/0x14c
>    regmap_update_bits_base+0x54/0x80
>    rk808_power_off+0x64/0xfc
>    sys_off_notify+0x40/0x6c
>    atomic_notifier_call_chain+0x5c/0x88
>    do_kernel_power_off+0x54/0x6c
>    machine_power_off+0x18/0x24
>    kernel_power_off+0x80/0x90
>
> Keep the I2C PMICs in the final stage, and register an SPI-attached
> one in the prepare stage, which may sleep, as it was before that
> commit. Sebastian Reichel proposed the same split in 2024 [1].
>
> Seen on a YourLand CodeBook (RK3588, RK806 on SPI).
>
> Link: https://lore.kernel.org/linux-rockchip/20240730180903.81688-1-sebas=
tian.reichel@collabora.com/ [1]
> Fixes: a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in atomic pha=
se")
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>

[Severity: Low]
Should both the commit message body and the Fixes: tag reference
128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic phase")
instead of a9c8cbec9f5d ("mfd: rk8xx: Register poweroff handler in atomic
phase")?

The cited commit is not an ancestor of the current tree, which breaks
automated stable backport tracking and history lookups.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210014155.1436=
295-1-weihong.guan@gmail.com?part=3D1
