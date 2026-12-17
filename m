Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546857;
	b=Jr6OBAoq0LMtvdOEfjwKwTaxcm5ftJxOsZ4yjEwlaJMfIGGTrrH4xfX3G0x02Yvty7xu
	 P83RhV0kbnxuZrJh+lCE17iScYR4tN5dPcEeqdOXqTFauwwd094zZh2eq3YAexPghwIfc
	 hmhjJhfft71Nm1Vifeh2tLrdsL61O9h2yWvd3bqYVBfkgkbTXcWRLD6Dyom0KXUoNXh5t
	 69qHmfylx4Krx5qkQnBdWvsrZXMteqgZC2KtsP/uCvgXhrDfe6/2+JhWku9WFhYvIHzZH
	 M+SfC9l2bFeA0yge1UK9UL0N1b0Q2e9u66Wi6QOK+nhYvvX1/1eqLPxPvLAvpagzMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
	b=jCAW+Pcta3btUkcdiEEgzaiHuShGHQfDhD6WmjHMDgwC/7anGnCVtZoO0SXHowCsujDG
	 25k2LX+kGEhjCRD1uzjCvkidlelS0dXP4hnYBYxE04ukBOo5PxUzD2Rs4DLUBCb43lqb/
	 s2bs1ghRH/J/MsEGdQ3vxNdHIEE66kLURF+U9Py1/2/qnpOvj/AZGdO3tfiQGRqopFNb6
	 9kwFbkvaljDtLoy/95J+F4T2blcNuocgbn1SZ/HVTbVA+Bsz6pef7KEKB0arUve0VBVTd
	 nkqHY3KaUIu8rETcXohckrGd1NsJnPxU923j1q3PfhF9rmZb1XBqdESW4W0sH7A9Q8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y0Yqo1yQ;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B7F60A2620
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B7F60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y0Yqo1yQ
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so1927043a12.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546855; x=1798151655; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=Y0Yqo1yQOz2FFRT/xPxaMjy0slYFz4FOYdoJ6E8jjbS25SOkJBcm5Fy2OczSA5Pgle
         ppQs6DOLhTCQusCFZw82oRnKrD6vQ44fnd1s15IzCZAB6MaNRQG0BWQfF4zE4mYdwlvI
         umRv94d14kwUtQZlRplcSd6OJlKtz6Z6mqVGjQQfT28XWnCGQW4uiGGOOq18X2SxdE64
         60C+3MRH5B041wV7tPkGlxEE+ZdiKjlDdzSq+Wok6FIJJC7mpXfgtVMEJiM8MB0e9V6n
         5n+zhmCAH5xnwOzYpfilGMtpZdWWuO0EW2qUoxJWChwgZ9tlfJ9dFbeqoT1U+hGOSX7x
         DwZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546855; x=1798151655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=EP89aLe9XKLEciW5Eao4xZh5H2b0DWjCgxlG4ENtOSgbP3CH3NMqqUijoqH8wFbe84
         JpSCLbz+6Nro2HDXzcec00Dvi8dCnpaBP/EfykiE5VWeJlFPZfPxtm72SESMNOjSziAU
         mULD8Qs/Ec+34Ts/pd9ysjAJJqG0UqeTnulLGBpYQ2QErglbyCURyUzWHSKGq39H6p9q
         egrOYbqpuY4GcysTxYZXz1WZj5YcFXrlTLOCsWsOpIbGujAb4wLpxkqotOwLXr32yK4X
         VoYS04p6JzgljKhNewETYchuslQyejMLhWWB24x95GC+UvORjpAa3yHNNTJaAJ+svb4a
         HKYA==
X-Forwarded-Encrypted: i=1; AL+hErEOvrzd4AzlgOfidLMZDj5+jU9s/rBgBAbD6OCg4PDUT3uuNOpSPXp7IqrPLrwy9FGYBvo=@lists.linux.dev
X-Gm-Message-State: AB4q+uGa2UsB9vQSybRFpQi37wo09bmeFbUVk4+/BUzFK6Ii2rLNr5p9
	Wnb3uJXnL9K0H/Vc4wL226xPpOK/xKEoI6OL/1qo/8uDDhzDIaUwxFMcW1qLMhJ4SXI=
X-Gm-Gg: AZFdTZdqNePx5MyY1wdyYcgY9ZMyUhKvN2djK6P/TtR3Wt5DDol0F2GeUPxPv7Txy2N
	fneQh617PmAFSoFVA5tpqejZOIr6ydbyXAzTbWznN5fBKmVPNuGlFiuIxJtfywtv5idpIIZQill
	l7v3VPP/88A5vAn5wjdBwx6VQN5UYEmRUWH3Jspfu/7CJ/eUmUCh0KMuQUCeYPw2Hk0+P+Y9OH5
	UBToV46NH/WMbeILu83b8btwkhjpG7xq16YoKFAUHDZolIC1oRSlN+eCFnYoURrB5TLL3puFQ1j
	YoxCrTfKbHY5DHYKmQm+2iIWS89fY+xlaLOfAP1CB9jZ2+cm3l2lW0yMC7fpjvtD1QG+vU62KR5
	K+9EDKs7a5eM4hoSd1ayQzEZaOkbDBUEDkF4aAc+D7fQdy3IXeZLQa6jsVUCLiPAoCt+39/GSb5
	j4EvucYwyePlEBLqX15sdOBfdyJ2mcDfTCruzqf1aJ6ETk7Y0nplp50E/fpG6Ej332/hLLLICsM
	cstECXvMDcrsKYnEDMUqKE2X5o17K3RBSE+90FANrARDvR1IQmoOvaJ0xGqmuWmXoTfPzJdJIYg
	iW2zz7a1tMaRBWyoDaaKwkgW9FOlVSes09yYAjwoXFLWyqGYQkdz7ztxH+jBNyyBepMHcHfxezv
	CF8P5vXInIl9SS+fM2et+65DAUqQyNi8JII0nZB0=
X-Received: by 2002:a17:906:a48f:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c56bf446014mr15426666b.1.1797546854980;
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:11 +0000
Subject: [PATCH v2 10/18] iio: adc: s2mpg10-meter: add triggered buffer
 support
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-s2mpg1x-odpm-v2-10-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Add triggered buffer capture for up to eight simultaneous power,
current or voltage inputs, using a triggered buffer because the PMIC
has no data-ready interrupt.

Power and current of the same rail are mutually exclusive because one
hardware slot reports only one of the two. Direct reads and sampling
frequency writes are rejected with -EBUSY while the buffer is active.
Timestamps are captured in the trigger handler after acquiring the lock
and checking that the meter is running, right before the LPF bus reads
(a top half such as iio_pollfunc_store_time() does not run for nested
triggers).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |   2 +
 drivers/iio/adc/s2mpg10-meter.c | 292 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 289 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3aec7bf9c8e6..704b5b892736 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1671,6 +1671,8 @@ config RZT2H_ADC
 config S2MPG10_METER
 	tristate "Samsung S2MPG10 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the power meter of the Samsung
 	  S2MPG10 PMIC. It measures the current and power of the PMIC's
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 1bed1bf27f90..eb75d273d805 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -10,6 +10,7 @@
 
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
@@ -18,6 +19,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/irqreturn.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math64.h>
@@ -37,7 +39,10 @@
 
 #include <asm/byteorder.h>
 
+#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
 
@@ -55,6 +60,11 @@
 #define S2MPG10_METER_NUM_SLOTS			8
 #define S2MPG10_METER_LPF_BYTES			3
 #define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
+/*
+ * The LPF registers are not latched, and the regmap bus transfers at most 8
+ * bytes at a time. Read whole samples per transfer, so that none is split.
+ */
+#define S2MPG10_METER_LPF_SLOTS_PER_READ	2
 
 /* Hardware MUXSEL register values */
 #define S2MPG10_METER_MUXSEL_BUCK_FIRST		0x01
@@ -126,16 +136,21 @@ struct s2mpg10_meter_rail {
 	u64 power_lsb_pw;
 	u8 id;
 	u8 muxsel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_volt {
 	const char *label;
 	u8 muxsel;
 	u8 channel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_slot {
 	u8 muxsel;
+	/* Index into s2mpg10_meter::volts if @volt, else into ::rails */
+	u8 idx;
+	bool volt;
 	bool lpf_current;
 };
 
@@ -146,14 +161,22 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and state below */
+	/*
+	 * Protects the hardware sequences and all members below.
+	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
+	 */
 	struct mutex lock;
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	unsigned int num_slots;
+	bool buffered;
+	bool running;	/* Written under @lock; read via READ_ONCE() */
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
+	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -534,9 +557,14 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
 		ret = s2mpg10_meter_read_single(st, chan, val);
 		return ret ?: IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_VOLTAGE:
@@ -616,6 +644,10 @@ static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
 	if (idx < 0)
 		return idx;
 
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
 	guard(mutex)(&st->lock);
 
 	if (ext)
@@ -669,6 +701,115 @@ static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 	return sysfs_emit(label, "%s\n", st->rails[chan->address].label);
 }
 
+/*
+ * Scan layout, scan_index == channel array index: power of all rails, current
+ * of all rails, all voltages, timestamp.
+ */
+static unsigned int s2mpg10_meter_cur_base(const struct s2mpg10_meter *st)
+{
+	return st->num_rails;
+}
+
+static unsigned int s2mpg10_meter_volt_base(const struct s2mpg10_meter *st)
+{
+	return 2 * st->num_rails;
+}
+
+/* Returns the number of slots needed, or -EINVAL. @slots may be NULL. */
+static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
+				      const unsigned long *mask,
+				      struct s2mpg10_meter_slot *slots)
+{
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
+	unsigned int num = 0;
+
+	for (unsigned int rail = 0; rail < st->num_rails; rail++) {
+		bool cur = test_bit(cbase + rail, mask);
+		bool power = test_bit(rail, mask);
+
+		if (!power && !cur)
+			continue;
+
+		/* One slot reports either the power or the current of a rail */
+		if (power && cur)
+			return -EINVAL;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->rails[rail].muxsel,
+				.idx = rail,
+				.lpf_current = cur,
+			};
+		num++;
+	}
+
+	for (unsigned int v = 0; v < st->num_volts; v++) {
+		if (!test_bit(vbase + v, mask))
+			continue;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->volts[v].muxsel,
+				.idx = v,
+				.volt = true,
+				.lpf_current = true,
+			};
+		num++;
+	}
+
+	return num;
+}
+
+static bool s2mpg10_meter_validate_scan_mask(struct iio_dev *indio_dev,
+					     const unsigned long *mask)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	return s2mpg10_meter_assign_slots(st, mask, NULL) >= 0;
+}
+
+static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
+					  const unsigned long *scan_mask)
+{
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int num;
+
+	/* The IIO core does not call validate_scan_mask on compound masks */
+	num = s2mpg10_meter_assign_slots(st, scan_mask, slots);
+	if (num < 0)
+		return num;
+
+	guard(mutex)(&st->lock);
+
+	memcpy(st->slots, slots, num * sizeof(*slots));
+	st->num_slots = num;
+
+	for (unsigned int i = 0; i < st->num_rails; i++)
+		st->rails[i].slot = -1;
+
+	for (unsigned int v = 0; v < st->num_volts; v++)
+		st->volts[v].slot = -1;
+
+	for (unsigned int s = 0; s < st->num_slots; s++) {
+		const struct s2mpg10_meter_slot *slot = &st->slots[s];
+
+		if (slot->volt)
+			st->volts[slot->idx].slot = s;
+		else
+			st->rails[slot->idx].slot = s;
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 				      const struct fwnode_reference_args *iiospec)
 {
@@ -708,9 +849,114 @@ static const struct iio_info s2mpg10_meter_iio_info = {
 	.write_raw_get_fmt = s2mpg10_meter_write_raw_get_fmt,
 	.read_avail = s2mpg10_meter_read_avail,
 	.read_label = s2mpg10_meter_read_label,
+	.update_scan_mode = s2mpg10_meter_update_scan_mode,
 	.fwnode_xlate = s2mpg10_meter_fwnode_xlate,
 };
 
+static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return -ESHUTDOWN;
+
+	ret = s2mpg10_meter_start(st, st->slots, st->num_slots);
+	if (ret)
+		return ret;
+
+	st->buffered = true;
+	WRITE_ONCE(st->running, true);
+	return 0;
+}
+
+static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return 0;
+
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
+	return s2mpg10_meter_stop(st);
+}
+
+static const struct iio_buffer_setup_ops s2mpg10_meter_buffer_ops = {
+	.postenable = s2mpg10_meter_postenable,
+	.predisable = s2mpg10_meter_predisable,
+	.validate_scan_mask = s2mpg10_meter_validate_scan_mask,
+};
+
+static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
+					 struct iio_dev *indio_dev)
+{
+	u8 lpf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_LPF_BYTES];
+	unsigned int bit, w = 0;
+	int ret;
+	s64 ts;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->running)
+		return;
+
+	/*
+	 * Capture right before the LPF reads so the timestamp aligns with the
+	 * bus read without lock-wait or transfer jitter.
+	 */
+	ts = iio_get_time_ns(indio_dev);
+
+	for (unsigned int slot = 0; slot < st->num_slots;
+	     slot += S2MPG10_METER_LPF_SLOTS_PER_READ) {
+		unsigned int n = min(st->num_slots - slot,
+				     S2MPG10_METER_LPF_SLOTS_PER_READ);
+
+		ret = regmap_bulk_read(st->regmap,
+				       S2MPG10_METER_LPF_DATA_CH0_1 +
+				       slot * S2MPG10_METER_LPF_BYTES,
+				       &lpf[slot * S2MPG10_METER_LPF_BYTES],
+				       n * S2MPG10_METER_LPF_BYTES);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to read slot %u: %d\n",
+					    slot, ret);
+			return;
+		}
+	}
+
+	memset(st->scan, 0, sizeof(st->scan));
+	iio_for_each_active_channel(indio_dev, bit) {
+		/* Array index == scan_index, see build_channels() */
+		const struct iio_chan_spec *chan = &indio_dev->channels[bit];
+		unsigned int slot = chan->type == IIO_VOLTAGE ?
+				    st->volts[chan->address].slot :
+				    st->rails[chan->address].slot;
+		const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
+
+		st->scan[w++] = get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
+	}
+
+	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
+}
+
+static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	if (READ_ONCE(st->running))
+		s2mpg10_meter_capture_sample(st, indio_dev);
+
+	iio_trigger_notify_done(indio_dev->trig);
+	return IRQ_HANDLED;
+}
+
 static int s2mpg10_meter_find_input_idx(u32 reg)
 {
 	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
@@ -748,6 +994,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
+	r->slot = -1;
 	r->label = s2mpg10_meter_ext_names[idx];
 
 	return 0;
@@ -772,6 +1019,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
 			.id = s2mpg10_meter_inputs[i].id,
 			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.slot = -1,
 		};
 	}
 	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
@@ -830,6 +1078,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 		.label = "vbat",
 		.muxsel = S2MPG10_METER_MUXSEL_VBAT,
 		.channel = S2MPG10_METER_VBAT,
+		.slot = -1,
 	};
 
 	for (unsigned int i = 0; i < S2MPG10_METER_NUM_EXT; i++) {
@@ -841,6 +1090,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.label = ext[i].label,
 			.muxsel = S2MPG10_METER_MUXSEL_VSENP_FIRST + i,
 			.channel = ext[i].id,
+			.slot = -1,
 		};
 		st->rails[st->num_rails++] = ext[i];
 	}
@@ -853,17 +1103,18 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 {
 	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
 		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
 	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
-	unsigned int vbase = 2 * st->num_rails;
-	unsigned int cbase = st->num_rails;
 	struct iio_chan_spec *chans;
 	unsigned int num_chans;
 
-	num_chans = vbase + st->num_volts;
+	num_chans = vbase + st->num_volts + 1;
 	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
 	if (!chans)
 		return -ENOMEM;
 
+	/* See s2mpg10_meter_cur_base() for the layout */
 	for (unsigned int i = 0; i < st->num_rails; i++) {
 		const struct s2mpg10_meter_rail *r = &st->rails[i];
 		bool ext = r->muxsel >= S2MPG10_METER_MUXSEL_EXT_FIRST;
@@ -873,6 +1124,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 21,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = ext ? 0 : freq_avail,
 		};
@@ -882,6 +1140,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = cbase + i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
@@ -893,11 +1158,20 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = st->volts[v].channel,
 			.address = v,
+			.scan_index = vbase + v,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
 	}
 
+	chans[num_chans - 1] = IIO_CHAN_SOFT_TIMESTAMP(num_chans - 1);
+
 	indio_dev->channels = chans;
 	indio_dev->num_channels = num_chans;
 
@@ -954,6 +1228,12 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
+					      s2mpg10_meter_trigger_handler,
+					      &s2mpg10_meter_buffer_ops);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, st);
 
 	return devm_iio_device_register(dev, indio_dev);
@@ -966,6 +1246,8 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 	guard(mutex)(&st->lock);
 
 	st->shutdown = true;
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
 	s2mpg10_meter_stop(st);
 	s2mpg10_meter_dsm_trim_restore(st);
 }

-- 
2.98.0.rc1.299.g237ac43ce3-goog

