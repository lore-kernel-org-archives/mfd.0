Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697309;
	b=cg3I4AfImhonIZkQ2ohKWopKFnhxSKWRPNqYJfall1kIl+E49aD4T8giy8HPtPC/2FoS
	 cY6ff6uom1urqi5WHhIZz0aigacmd/xCfXdaFSYFHd3i9O8cIquosBuWdy46CFdrsL034
	 niQYvZ0iEvk/zaVJP6Fzcm/edtEkRtIcQnlykGDgTDk8M3VePgjgpDvXeEu1yrrvBoilX
	 vSBr85/5zDcKAkITuCoO61Kg5bGUQUdRd/jUaTnoD/GYbjdD8j+GUeAsiLyq93UUEch42
	 FDGdXIQo/xRYBICacbfzquvJD1MlCxq3AnuNMGolsQ+1kSqwhqCvAqjf4oCDb++gGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
	b=Bczx2ZODhXhEZ5m32fVyeU5ao2pUIZ2wNhqzkz2kenv3A9xMOBdfPFmVNYOqgZ8Em0eB
	 CDyXuYnsgkptieY7CZC5mwoTxloEXyPsfiaXH7YTpdSyvOKrRFgmdpYuJrj2Q47rooH//
	 Z7gr40Xphbc7Lq/xhtqscqQR3OHiIuR7DIgozk4eZdd1ir6eWt+F2Wc2w1ulMPuDg2UuA
	 GgBrcpTPiYZjeVYeoiIgN9eRY3HM0ovDfAh/pibgJho0L9KSWLuFe/B4hSty7DNo2jTTa
	 YfvMVMimG7+OGuixgyDhoHwv2wgjfAO8CEwWjR34b9fvGM3WF07U9xq4UFxfVQA6w4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDpfoPTA;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D7B606A339
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D7B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TDpfoPTA
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d2f3d65dso28089906d6.2
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697308; x=1798302108; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=TDpfoPTATmKYym4YiCEIXkr/eKQXlIu2u8kX6zTFqtcygf/aDK1ZZa1l9+e61vMrsR
         sM0INNY2bHOYPy6vVEOoli1Lm0RTzr5uYmZDTJomEZ/oMzvI+NEexzUkK6f4HQyynA8O
         vgaVZuqwPL2ix/TpLlxglOHm1JixEUOdMX+hKKYWwtYfo/1bMSJjgAsqs+i2o4NFMI1Z
         3YzQ8jZHx3faReCcZD42dp1uo06OrsnsRae3qdyumNnovSzjItS7DBT1RplsT36gW2Jg
         K/f0WeVo5vxPPekdmz1OvgOZuRk59HIl4xTQcTDxtFBtN7pC98FFVXjJSpqqTuvvbMn3
         gD7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697308; x=1798302108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wf4Y7G0FGHjVxmiJNu0NKENflgzDNMMmE8ly/zzSvJc=;
        b=QXpQHHDHFU8PsduszaPkZeWAEKx8y8/LmSRvOi1OJL8mAbXfF5RF5nmOW87R8IamkT
         1zFvphI2axzcDBvYSR3FU1RGLvfGFcF0JLnX7+kTtkl3VAOi1HXgS9BktFRTiHA12S6b
         qPRoadBsQVdq4d0nOUYNBvD1sCuMlSFd3sRVhF58nTr0jyiCL2Xsai7Xhxzj6SFwkpMT
         kHPl/M/BjqUmDswjcqRYE7gnhmnVT7Prld0zfF26KI4ddQN2x7jolFGR3Sz7Erx83zj+
         3XUI3/uGJ48BRaVBDMtqj/YPieoIUX3X/FzARHqnN/kXTyCjvhr5nN1HjfrBO4OnBeuQ
         FZhw==
X-Forwarded-Encrypted: i=1; AL+hErH1d1TvrtV+Q8qZVXAaNGu0aHFSooDskKugti8qCxYvCf7bAzLk6pOjcKOnrVfdHptexX8=@lists.linux.dev
X-Gm-Message-State: AB4q+uGadB4fakBZk7VUWzW/aTEBbDyi78c1LD6o2Dt1dYGSwCmF+ZIU
	lbXe9pxEqOoLX5T6B3MME30KblSK0Mz9h2wS+t773IC5fHxGyLkRQWEE
X-Gm-Gg: AZFdTZds3F/ffNTwxfphjnq5lk2ndttzE92aehz3B7XH8QIfvCY8ik3k5Z6QOptR753
	ohM1gyXTj4R4V8OwrvdpZq7bG52QN80+atIVuMFrtCzqcm8lUb5p1tCAtI2ZuxJHdsSAZTDBcel
	Id9tr+0fvtbMAXDAyIUpeuR1IgaaXAhADxQ92+A7jMDronwjkby/YDm+OAwTrc7+NPCwxxw4QuT
	I1DvSEl309yh1qB9Qfn4ntzCYZf+dyUozBnRkYZ7MlZYF1TRBT+3W1v+94jPtrLtEJ+VTKhHWji
	iqCgzNExlBYhkUt2TBcyaNFGt/5aUScpEv0Z+AsSv6tbvqNIDsU+ZfPsi1LNkfGCRwVdk9rbhPR
	Pdp/esz84n4GhLDKsLJxCfQlIPkAmvkKDWDN6XNZE9AeSR1xPy3fQVwfJQ2LHmbAK9gcveDpSJ2
	+0cPj67bSz2lJSkWY91oadmNoxQX6HfAG2tWgoUO0zt0xd//QzzFiK+276PW2i5vi7sj2u+UfVF
	9PL1AiuiEldOC1zLLecMiOybIgOxRJmDS7YcsXyFnDfkzeaiquUqf6THZJ8+yQ22k6w7LMsN6dy
	YyrFOtQ07tAmCpvtL9KcVPNVKBEXDCqKY7qB4UJnSBKvawgSs4mKwLU/bmshdB2cMKhx/dXVqOJ
	O
X-Received: by 2002:a05:620a:44d4:b0:94c:92aa:f9d8 with SMTP id af79cd13be357-951de27c94bmr372710385a.78.1797697308148;
        Sat, 19 Dec 2026 08:21:48 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:47 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/3] hwmon: register inputs as IIO channels
Date: Sat, 19 Dec 2026 16:21:01 +0000
Message-ID: <20261219162102.25791-3-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

There is no API for kernel drivers to read hardware monitoring sensors,
so a driver that needs one, such as an e-paper display driver needing
the panel temperature from its PMIC, has to look up a thermal zone by
name.

With CONFIG_HWMON_IIO, register the voltage, current, temperature and
humidity inputs of a device whose devicetree node has #io-channel-cells
as IIO channels, so that consumers can read them with the IIO consumer
API and reference them with io-channels. Using the property rather than
a driver flag lets a board use any hwmon driver without changing it.
These sensor types have the same units in both subsystems, and reads go
through the driver's read callback under the hwmon lock, as sysfs reads
do.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For hwmon.

 Documentation/hwmon/hwmon-kernel-api.rst |   7 ++
 drivers/hwmon/Kconfig                    |   9 ++
 drivers/hwmon/hwmon.c                    | 138 +++++++++++++++++++++++
 3 files changed, 154 insertions(+)

diff --git a/Documentation/hwmon/hwmon-kernel-api.rst b/Documentation/hwmon/hwmon-kernel-api.rst
index c3eb433a78f6..cc84ed4707f6 100644
--- a/Documentation/hwmon/hwmon-kernel-api.rst
+++ b/Documentation/hwmon/hwmon-kernel-api.rst
@@ -105,6 +105,13 @@ the sensor is attached to a thermal zone, it also notifies the thermal
 subsystem to update the thermal zone. hwmon_notify_event() returns 0 on
 success or a negative error code on failure.
 
+There is no API for other kernel drivers to read hardware monitoring
+attributes directly. With CONFIG_HWMON_IIO, if the devicetree node of the
+device has an ``#io-channel-cells`` property, its voltage, current,
+temperature and humidity inputs are also registered as processed IIO
+channels, in the order of the chip description, so that other drivers can
+read them with the IIO consumer API through an ``io-channels`` property.
+
 Using devm_hwmon_device_register_with_info()
 --------------------------------------------
 
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 247507a4ddde..8a550f106aba 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -36,6 +36,15 @@ config HWMON_DEBUG_CHIP
 	  a problem with I2C support and want to see more of what is going
 	  on.
 
+config HWMON_IIO
+	bool "Register hardware monitoring inputs as IIO channels"
+	depends on IIO=y || IIO=HWMON
+	help
+	  Say Y here to register the voltage, current, temperature and
+	  humidity inputs of a hardware monitoring device as IIO channels
+	  when its devicetree node has an #io-channel-cells property, so
+	  that other drivers can read them with the IIO consumer API.
+
 comment "Native drivers"
 
 config SENSORS_ABITUGURU
diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 73a818806d3d..9fad19a7e52e 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -16,10 +16,12 @@
 #include <linux/hwmon.h>
 #include <linux/i2c.h>
 #include <linux/idr.h>
+#include <linux/iio/iio.h>
 #include <linux/kstrtox.h>
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/pci.h>
 #include <linux/property.h>
 #include <linux/slab.h>
@@ -311,6 +313,133 @@ static void hwmon_thermal_notify(struct device *dev, int index)
 	}
 }
 
+/* IIO channel handling */
+
+#if IS_ENABLED(CONFIG_HWMON_IIO)
+
+/* sensor types whose input attribute has the same unit as the IIO channel */
+static const struct hwmon_iio_type {
+	enum hwmon_sensor_types type;
+	u32 input;
+	enum iio_chan_type iio_type;
+} hwmon_iio_types[] = {
+	{ hwmon_in, hwmon_in_input, IIO_VOLTAGE },
+	{ hwmon_curr, hwmon_curr_input, IIO_CURRENT },
+	{ hwmon_temp, hwmon_temp_input, IIO_TEMP },
+	{ hwmon_humidity, hwmon_humidity_input, IIO_HUMIDITYRELATIVE },
+};
+
+static const struct hwmon_iio_type *hwmon_iio_find_type(enum hwmon_sensor_types type)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(hwmon_iio_types); i++)
+		if (hwmon_iio_types[i].type == type)
+			return &hwmon_iio_types[i];
+
+	return NULL;
+}
+
+static int hwmon_iio_read_raw(struct iio_dev *indio_dev,
+			      struct iio_chan_spec const *chan,
+			      int *val, int *val2, long mask)
+{
+	struct device *hdev = iio_device_get_drvdata(indio_dev);
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_iio_type *t = &hwmon_iio_types[chan->address];
+	long v;
+	int ret;
+
+	if (mask != IIO_CHAN_INFO_PROCESSED)
+		return -EINVAL;
+
+	guard(mutex)(&hwdev->lock);
+
+	ret = hwdev->chip->ops->read(hdev, t->type, t->input, chan->channel, &v);
+	if (ret < 0)
+		return ret;
+
+	*val = v;
+
+	return IIO_VAL_INT;
+}
+
+static const struct iio_info hwmon_iio_info = {
+	.read_raw = hwmon_iio_read_raw,
+};
+
+/*
+ * Register an IIO channel for each visible input of the supported sensor
+ * types, in the order of the chip info, so that in-kernel consumers can
+ * read them with the IIO consumer API.
+ */
+static int hwmon_iio_register(struct device *hdev)
+{
+	struct hwmon_device *hwdev = to_hwmon_device(hdev);
+	const struct hwmon_channel_info * const *info = hwdev->chip->info;
+	const struct hwmon_ops *ops = hwdev->chip->ops;
+	void *drvdata = dev_get_drvdata(hdev);
+	struct iio_chan_spec *channels;
+	struct iio_dev *indio_dev;
+	int i, j, n = 0;
+
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++)
+			if ((info[i]->config[j] & BIT(t->input)) &&
+			    hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				n++;
+	}
+
+	if (!n)
+		return 0;
+
+	channels = devm_kcalloc(hdev, n, sizeof(*channels), GFP_KERNEL);
+	if (!channels)
+		return -ENOMEM;
+
+	n = 0;
+	for (i = 0; info[i]; i++) {
+		const struct hwmon_iio_type *t = hwmon_iio_find_type(info[i]->type);
+
+		for (j = 0; t && info[i]->config[j]; j++) {
+			if (!(info[i]->config[j] & BIT(t->input)) ||
+			    !hwmon_is_visible(ops, drvdata, t->type, t->input, j))
+				continue;
+
+			channels[n].type = t->iio_type;
+			channels[n].indexed = 1;
+			channels[n].channel = j;
+			channels[n].address = t - hwmon_iio_types;
+			channels[n].info_mask_separate = BIT(IIO_CHAN_INFO_PROCESSED);
+			n++;
+		}
+	}
+
+	indio_dev = devm_iio_device_alloc(hdev, 0);
+	if (!indio_dev)
+		return -ENOMEM;
+
+	indio_dev->name = hwdev->name;
+	indio_dev->info = &hwmon_iio_info;
+	indio_dev->modes = INDIO_DIRECT_MODE;
+	indio_dev->channels = channels;
+	indio_dev->num_channels = n;
+	iio_device_set_drvdata(indio_dev, hdev);
+
+	return devm_iio_device_register(hdev, indio_dev);
+}
+
+#else
+
+static int hwmon_iio_register(struct device *hdev)
+{
+	return 0;
+}
+
+#endif /* IS_ENABLED(CONFIG_HWMON_IIO) */
+
 static int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
@@ -1028,6 +1157,15 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 		}
 	}
 
+	if (chip && chip->ops->read &&
+	    of_property_present(hdev->of_node, "#io-channel-cells")) {
+		err = hwmon_iio_register(hdev);
+		if (err) {
+			device_unregister(hdev);
+			goto ida_remove;
+		}
+	}
+
 	return hdev;
 
 free_hwmon:
-- 
2.53.1

