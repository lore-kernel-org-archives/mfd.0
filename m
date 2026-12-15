Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=oaKLpsHCZdYHc8mCDudaOC6PL3Y/j4uE62++cVTxTBDb9L2PIobToS5+NnBkZWNd9HYv
	 B6AkwXWJ3DcbSdYMb5GaClYYwmlHp+aGf3xrE7emsc4NJDYIRhhtkCJDjNaOFthA6br9f
	 yACforD9XGDyAwFY+w6FgxwTNu6Yp+srD90zXLNMZZ2GywCbRoedsbfL5GppHgAU0x7nd
	 VZQjKFZGbBg0fT9n89R4g9lRJ5WroOBdzuFkV+PWqSYXeaBAdcNxrVpY1JNKaVmQi+OCz
	 8E7OopHoZMRTeNqVx37H+dVZV0kSLd1sFJWAVzKi175Ut2kAAruxSX5GAUUUXd7mGAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
	b=eMCwHQf5ksl2tXA7WMwKfUH38KZGmRxvscpyH99Ghd2YW8yypoYJo2sVR7oBRK4rGzTF
	 SGyrAUQAOXzYXCsCZDT6KR2BEYlxf8CS8TFiILGekd5Nr3Z2W93cq3+syObTvkxDmzAu1
	 4wiCTZtJ2hd6RMIqhfWFrwfWT/Pl9WQgElZ1B0Q50WHVgsOvq/61BMLJg5IMStmO7pdLV
	 uL+CSvf7VrK4dEpvpPSOzMmf+I/Aqks0TGZyMsWFpLY6ffW2CX3V8qc7B27SArsjMkkqn
	 DWjBE6T79mOyOCG5sCplwibTf9poKqBut3DEz0D5yyMu9mM3keV8+7ayNzFgBfxeNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ituzlzb/";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B02160A2605
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B02160A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ituzlzb/
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167174666b.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=Ituzlzb/B/xpj+K3iqd0kxRfjBxOJqaMscOwj7yd+SmycK7GM74cVLCy6KE4heG6ii
         0jj3hxKWiiPAaQu1D4AR7FJSFTJozQEO19fBgXRVfbWyZtaMSlMyBJtKSUNVMD2k5VEA
         tVNL22KEG6v0n5tUrqmKIoUkqfSQgYlvyF5/lXCsCo5+9ejzlGN79H/mIvi2ERWUNqyH
         IqttXCZturjBjs8Nm2F+XYpDOhjD3rnZb6sG4Lhaaz2s2dqJ3YKpx4VhUFRZO1/F1CNp
         LY7jxsSRkck7OCe4Pst+fcnkWIQ33DRXfGUtNR7xi8oFUHTA7zbl2Dmr0/Qi8VPt3F7s
         kStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=130cEYyrJTydQQX2/EkWqTePpNN26NZkCctaLDH+3X41pAD/3PCffiGnNtxBFB2Knv
         gqSNUWc3PhlWgMpVHYGoMjCztW6zqCy2SgCJOtFxHM+hJ9+v/GycIfXRApDzEGiZYVWV
         Rq1/5hC+g7jJu+p2JMr5aNoBckCCY15LZXzfem1xjqikOAiPx1D05OwCystnsjrVyRy2
         aIZ4/+v+1JBNtUgt4TrANKLCoOkZsF1TwqSd3qrru3myIEDJ8ZHHnxorOZy5IWjW9caN
         2BvF4c9ThdTKaX99kTBSEE2++/cbIeOE2bHksLXaQP/rRxjxEB82bF0DmcPrCagirKhR
         HeKw==
X-Forwarded-Encrypted: i=1; AL+hErFDp9XKPRZEm+UizX7FlNVj9MaqC/pj7BTomcelakH3+O5lu8cZMftUcAc0+u9oXuV//sI=@lists.linux.dev
X-Gm-Message-State: AB4q+uG9FODX0NwttfgdXAGTISKGaPt330MCHSQFTTAFzKBwuZZrFTZM
	4AehaoJ/xRQVBdgdw9xlZXwKEkgEMl8jfTrPZH0bA75kPlvPSU92EyVwOJG32CUfaGs=
X-Gm-Gg: AZFdTZfL6BPmz6J92wks7f2pLpuhJIMgIQLmWXeGaVXslquagx0gYfkYpC4aNt0mc15
	qG4ebJaYzpI8W9xpHxE3P9t4GsBA8yjruntSUi6GbJhyOlAJ4q3fABXbMUt942ryYMGG9lFyh/7
	xSRfSPHBTk0mMIBbQXvVPKkNuuki8Be6M4Jnv+STXkaaoGJDWgLCFtd4aqe0cPh/uneuVR3uAX4
	++yHW/+/WyJ2JfD2qm7LIq7k8ZlYP+uaEDcU42N7G2bl4S0uttJdQiiRsfylmIVlExe4HswVNZ6
	v4PdXLaiT0OOjtafMQmNflPGQR5tRSkZ8tOaa4lyTp8QMPvBkhk8QY2ofc9OG84WjhqjOQIprIR
	0pjKbtzYEEB095FzV3FnC+K2RR60b8o96fMzEaNt3hTtCHNzOLQFuIoQbSoQZBLJZeBy/VKs57x
	X80UFE2X/8LxahIQHbYkcD+kMEB1TQCzPmFPfpexCd29RafkMIxB2RnNJTQYGYPfIwLaibNUqBJ
	hN7yeEHZ3hDetVwJdCZEN93Fq8UZdalH54tzpRgVmjkEweD9udSyPJZ6rKusaaCpUDI1HPPDVMu
	vrAUcZsBODHgrfSnev/DAsodh0jFWCrH5z6dl7XmqJEBPVrxpzbNnP0JcKVWNXk+4wmo2K9HS/H
	ZWJshT3+lCurQwkOj3f2PctuhzNOqmRzluwjDJmA=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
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
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog

