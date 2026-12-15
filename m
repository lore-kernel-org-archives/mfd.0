Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350499;
	b=ZuEfK4KE5gJWmGD8GS5l5ud8sIVNfne5lpF6ua2briGqeSAtcUyNLu5XQfGEkhZYicpc
	 O0hoPv3MekO+1glOK63ZTPL9RnpIKS+8k/yRnu42f60x2YYqLJIYgw6ROyCCTXPXEo9VP
	 bAMhzOpz99u39F1Aq1+moZp7DZ8nt0ggL5hwd4/B6VIZiJdfMFszwOpEKV3OtAIdvtM2Q
	 obICthSO5uPUdgaxKYxcH/7OVLggWIv8vAP/IjQbLh3+JBZ47EkJgHK7c7qz+hYrCSg+0
	 +6066yTifKAXIPOaRjQXlVVx+mMyRhohg/44Rgib6xwV8IGt7pLvHXB89nHqc/CSA4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350499;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+1yfz7KrdxzGF2Cqg2ElxxCu4gQC3sgl9wf4jIwxuyA=;
	b=VMUZdXZjjwHIkX8eLb/zk0QDg8FGb2ite7spRDjZarwezOTwY/Y2qXVcf2e3VovWI3cI
	 0Ogf+XktsV4AICJo24fa0GN6Hg0H+j0ZbA3NVM3kpVRf5gqPVUuiOsJlAAKRnPn98M3BD
	 dgqyONqGskatN3KUYPiaSLIKQpz6ciS3V8qkeBqokp+hiuKS91Y4AsauVSJrb2TkHllgR
	 fnDGJ9mAvarJOsxKgavqMQZF3nbpRqI5V1pKJ717g6/P52n/+o1u7m+g3m8CB1aEPZwro
	 Xo5qRvGlThvnTZ3xkAixp5r3SHKRgUXq5Cw8IOpgp+LQ5+uUkz09JiqnmarrYYB7N6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd6EcS6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485C3606A68B;
	Tue, 15 Dec 2026 16:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fd6EcS6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7A361F01565;
	Tue, 15 Dec 2026 16:01:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350499;
	bh=+1yfz7KrdxzGF2Cqg2ElxxCu4gQC3sgl9wf4jIwxuyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Fd6EcS6p8IpbnsYmFvUUFpRVtPSGxyJZWpFexf3uz2nIRHueXYM1JRRe8dAw38k7s
	 B8dWi2VLsPX2C01+B16JglIE4PjVqSURzf2SvGZit+ZaRi4DRDa13RAYuenw7eubHt
	 gqv9/By6mt1y9YlakLmEnGakQVMuxD1lML7eAX9fcePDSYlVzvsnqK1VunUj+TvCyc
	 CaI0JXh+EVLf6usM0RltaHKMtwW48tvOa9Cv4NROOVin3gyLftT8u1zRnH8pvGX17q
	 mLHSV7upcmGq3RED9O2H9Qut4cn+nVckdyO4WNt/zDlX95iXpzdUeHk4I6aZlNJDAx
	 Kj1QD3E0tonaA==
Message-ID: <sashiko-outbox-271033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/11] iio: adc: add Samsung S2MPG10/S2MPG11 power meter
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5kcsOpIERyYXN6aWs=?= <andre.draszik@linaro.org>
Cc: mfd@lists.linux.dev, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, lee@kernel.org
In-Reply-To: <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
 <20261215-s2mpg1x-odpm-v1-7-4e28d6b77caf@linaro.org>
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
Date: Tue, 15 Dec 2026 16:01:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] iio: adc: s2mpg10-meter: missing platform_device_id match
  table
- [Medium] iio: adc: s2mpg10-meter: shutdown race allows restarting
  meter
--

commit dd94512f855297afe7a400d9e8e6b4680c55580d
Author: Andr=C3=A9 Draszik <andre.draszik@linaro.org>

iio: adc: add Samsung S2MPG10/S2MPG11 power meter

This commit adds an IIO driver for the power meters in the Samsung S2MPG10
and S2MPG11 PMICs, exposing regulator outputs, external shunt rails, and
voltage inputs for single-shot and triggered buffered capture.

> diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-me=
ter.c
> new file mode 100644
> index 0000000000000..08e5405bbce7b
> --- /dev/null
> +++ b/drivers/iio/adc/s2mpg10-meter.c

[ ... ]

> +static void s2mpg1x_meter_shutdown(struct platform_device *pdev)
> +{
> +	struct s2mpg1x_meter *st =3D platform_get_drvdata(pdev);
> +
> +	cancel_delayed_work_sync(&st->resume_work);
> +	cancel_delayed_work_sync(&st->refresh_work);
> +
> +	guard(mutex)(&st->lock);
> +
> +	st->buffered =3D false;
> +	WRITE_ONCE(st->running, false);
> +	s2mpg1x_meter_stop(st);
> +	s2mpg1x_meter_dsm_trim_restore(st);
> +}

[Severity: Medium]
Can concurrent or subsequent IIO operations restart the power meter after
s2mpg1x_meter_shutdown() stops it?

device_shutdown() only holds device_lock() and does not freeze userspace or
unregister indio_dev.  Because s2mpg1x_meter_shutdown() neither sets a
shutdown flag nor unregisters indio_dev, a buffer enable or direct read can
re-enable the hardware after shutdown returns:

CPU0                                CPU1
s2mpg1x_meter_shutdown()
  cancel_delayed_work_sync(...)
  guard(mutex)(&st->lock)
  st->running =3D false
  s2mpg1x_meter_stop(st)
  s2mpg1x_meter_dsm_trim_restore(st)
  /* releases st->lock */
                                    s2mpg1x_meter_postenable()
                                      guard(mutex)(&st->lock)
                                      s2mpg1x_meter_start(...)
                                      st->running =3D true
                                      schedule_delayed_work(
                                        &st->refresh_work, ...)
                                      <-- meter restarted after shutdown

s2mpg1x_meter_postenable() can also re-queue st->refresh_work in the window
between cancel_delayed_work_sync() and acquiring st->lock, and
s2mpg1x_meter_read_single() can similarly restart the meter and issue ACPM
regmap transfers during reboot or kexec.

Tracking a shutdown flag under st->lock (rejecting new starts and canceling
or disabling the delayed works afterward) or unregistering indio_dev on
shutdown would prevent this.

[ ... ]

> +static const struct of_device_id s2mpg1x_meter_of_match[] =3D {
> +	{ .compatible =3D "samsung,s2mpg10-meter", .data =3D &s2mpg10_meter_inf=
o },
> +	{ .compatible =3D "samsung,s2mpg11-meter", .data =3D &s2mpg11_meter_inf=
o },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, s2mpg1x_meter_of_match);
> +
> +static struct platform_driver s2mpg1x_meter_driver =3D {
> +	.driver =3D {
> +		.name =3D "s2mpg1x-meter",
> +		.of_match_table =3D s2mpg1x_meter_of_match,
> +		.pm =3D pm_sleep_ptr(&s2mpg1x_meter_pm_ops),
> +	},
> +	.probe =3D s2mpg1x_meter_probe,
> +	.shutdown =3D s2mpg1x_meter_shutdown,
> +};

[Severity: Medium]
Should s2mpg1x_meter_driver provide a platform_device_id table for
"s2mpg10-meter" and "s2mpg11-meter"?

In drivers/mfd/sec-common.c, the MFD cells are named "s2mpg10-meter" and
"s2mpg11-meter".  When a DTB omits the optional power-monitor subnode (such
as existing Pixel 6 DTBs), mfd_add_device() still registers these platform
devices with dev.of_node set to NULL.

Without a platform_device_id table, MODULE_DEVICE_TABLE(platform, ...), and
a fallback to platform_get_device_id(pdev)->driver_data in
s2mpg1x_meter_probe(), the driver fails to autoload and bind, leaving all
internal regulator channels and VBAT inaccessible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-s2mpg1x-od=
pm-v1-0-4e28d6b77caf@linaro.org?part=3D7
