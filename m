Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=DLRbrDIySVbfRiAmaEujG5D78Z9Ka37OlLxe2MLjvl4lz8CubhwEfGs5nP12JPJrWWRH
	 O+l9E6+6VMODrpuH0wR53Ej65GAmLUeX6IKUyyVqxFfvVf9XscSxp+tDoGj9qwtvNNHQb
	 L2oMRafdWgV5xY+dpq/amC30MapcO+KW+mY69YKkZ+P/D1J01M/HX1eW0P/2TjRuXo/42
	 Z/oQrbYC0ClFEA/NEMEO/sfZhj95OFPcP+Frl1Uig0gKvv00gAkNTMkMqdDEURLZeZdMa
	 TLDqwF7hb+8ns4ZtiEzruu/apYG1leqHI1LPF1V21rmxHeJK+qig1ApubCTOR05es7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
	b=TTjv00yqh3vJeOc1Lbxn+9DjLgqHrAfTSbMoR+EPFILhMU6zBb1RXu5haWYAHp6MBIJX
	 A6+FydyhtKnp+QY9qEdia5shHdqn9RaLSbVfZ4ptGLoBfe6vjk753967gOAxjRlfv1MUs
	 riILBAktK7NYAewYRpS9dcEml/qmzZ+XAGUKYQTN5xqq9BBf/RJmBtu26elJIsmbkmkMb
	 O+uXJ7MhezQFUkb/N9m16plW6RaqhUwahJYSwqhbj8xILymyAfT44jtwItCF2HBdy7+BX
	 jNsh9g1d0CjRNUq3sSihHkJa5SnIii4Sy6p2y2PHVc5Zqzy7XhcOOKbYa8j/XglpmtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y+abdyRm;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8DA60A261D
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A8DA60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y+abdyRm
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c567956a12fso237905766b.2
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=Y+abdyRmY/Xdn7GpE2XUNPNrWa5EvEi0q6dEZpkdZMu1QHrmwpeSmVl9u2l0pgPTb7
         9UiRkVrnQz+jYTy61A/N9I0FrU1CqtEzYOSYU60zYm8Uf+N1u12rNFTexqqdN/e8vMtL
         o5lzyKllz9B68IxQcKFKT5ZxDGq3AJs5OP9KZPQXwAlcecTIfmw1nKiYgQMc/kXssAy9
         Gzs4CHCB7y1Mq5AMavqo3/BRbazONEfj7lUvtEacZk0CkqYdEqWlzl0u/Q/Gx+LD1olR
         m9byuYqs9bq15zaqUUkpNu8HU6o8RISypw8PdJLjvwxIuXj/ZsfD6HP9owqzg5Fw/sZi
         DRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=RLwHQwN7odOftcJvrK626rXDIssIPbMJNmFnRcqr2dj+0flgN5Ei7h9m10z49R+UOO
         yVnKceUdjGkr/HfJ/8Y6/SO1eJ2wZQtgOwtB0Z3VDBxnXDKGXPrt7FDf1ORedb9RigpU
         OBgHS1MJ8GfLbFww5roOBFV77PAZWqZH5fipU7tKhAusEpsDMQZ9s8znwLYvM6Keu3zA
         9jmmlScRgY+srPrynbO3Q0oT2wWHF5+6VpzPMPQamMbEzrWxtGSWObWwqe2tsehkYi98
         373j0F9HUkeUymSdhPC65hdBKaCe+RyeGpxnS6K28SlCaGdvsToVCilqB3yIj3yA1mGX
         Ar6A==
X-Forwarded-Encrypted: i=1; AL+hErHLU/Cj6sePKuUjpQlr8w+CuqwyIPdBa8TZFRlG+B9yckPFEgcUc2wgsksOz1zAYN3ZLeo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHX60iyhoYeuBWD7c5H5ZrqOQoTLlFPulOeih3PGKeco4WNnw3y
	HnpNb+U82xAe7Z5Dm8BpG1sxGTOF0C62E+7vamzHTdedE6pfPYBJb/tMEz1p6z5JEDo=
X-Gm-Gg: AZFdTZfPqdpq1dWxwL0EjTtA00OWJVhhwEVvKW2tscVZ/IivOPwNs8hkBCCuDh08VCY
	ruIphGRP1Skhh3B/fapRgPfyHdRL3M/XTDVgptdRbwN9C3Q1a5/wy+ipVA2RjrCuZfteeVQbToH
	WHQXOX0Y+o/1xxlggMuOkfkxZh3cjsroYN7kV5kfD4wltpqxFxIQgoWhANbSqS+BF1lsPownMuj
	Qr2mupO5MXIvFb5uvZC+b+CUqKykidc+PisMKWhdoG2SWALkJLX+ByWRmVpr6K4Yf/eH9ZTVPMa
	IX+XtJ0kp3VtQvhs79Hdu9tteDioBFnpETnQnsdaBSDVgXUJP+wmJhapGQ5GlqcFZ5TWC7ncxfn
	G2uKFQZWEq+M0Y0J2dNl3bvpImfODqYtYQDsHmlq8QBCKdcGi9aIR6jyTqm9eoCwhaNzcc4oni5
	MFHaCZG7k9bQxpF/iMMaWevCH/iJVYECfOOx2nNbKdatoKpP0yPsEJC6hIcbON9RL43euqB8XbN
	6naJOGwxr5qiWANCYn8efmvQbLVgqC+bQ1mJbJtcAp0IOopbjeX0YfRBoIi+qj99Bzh80VmwshP
	z8afCYFd8v5G9KFcWdJG26+iz211nzISXHPHXM4rEs+6ZqsMZRMKnch/uGHbvIWZT0fqj6+AQxF
	4srh9pg8IdtPxgmKzDFE9NMw4XzhkWHId4I+iqgo=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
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

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog

