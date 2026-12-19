Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=N6Idee99CwybxA7c7qaz5usTCLPmexf1Xefa4D5haee5K7ZgLKAlU4R7S7LPultXJARo
	 O2C0r6mSfiMPn+L5+gs46MO0PX7vRPFzReyelAicHKv1jRXw2C132PJhXCH/X6ufswZkW
	 wcKFU1GNgxlQlBHviak46IO1N6TfaZIe36ceY1hbFsTutjwIFw2Gub8g2gycud0P/RSo6
	 uILg0rMQCbhihctcO0/lbHnBwYjYlyOZtksOP+LOTcHVis6PHPG6IBSsFkpQ8d1U2Y74i
	 8ovA2oIUGDNzoMpWM63ou0pwHMp6c/OG6pFzRwMIkGOSWYs4cLh6cpAA1AtgOOYf5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=bz8KqFYCRF/yPrklddVY6l9q2Bdz22sPXcdhyftYNifHAP66qgewmiBnq7pxEzUNKL/J
	 7+rXHV/ZEeydzsmM9gTmGfFIWdtyN1cfCVW71W0Py89WZppOMpsNuZSVwgKcsA9tc95U5
	 HhRCkBHXDTNebSMuTWbPkHRfNKZGL/kO71PgTrQtrzK+XGxjd/L6UtRAd8oD9qaP71Y4u
	 ZUz2ESEATHJ9gQlAc0vGOgOOZ7plbbUFVnzHC/v5F2k+N9SrtxrhojynYQDZ59Rv296fg
	 141VdkYqOFDXzit+5WaPcsu5PJjWhSyl8y5gCK1u/rNyvsW6kwNCezzLIfggnnQIJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxsN5o9G;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCFA606A336
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCFA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sxsN5o9G
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f19d45cf4so32492641cf.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=sxsN5o9G1PUiDB999WTkkMvAuty9nS/BQQL9kueEStwIgIOTx4aw7xRmd73oq5u5x2
         RgdfNVLHFfpBV8p1asoiCS6pxfzuAXZ68vvtHT8+578uUlgsU/QincheFcogizFaoTmL
         MYY7nSUzLgkABX08rtSqNXHZPs4bXCXN+7CKzF4tWaqC8VQqjuxqJJISMgcPrD6Fd/IM
         /x+s5PvaeC5335Bj58YQHdLYrxo0qc4BWa+js/F2xK+A7sPWPbl3Z85GQ9CgFN5E5jdd
         fpvc7mjjcIUjq/VSz6vlyNx9MBIXf7+Z1xKYJLk047MahDbt0PcajeyH3qsPygjdBj+J
         s07A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=J+Gn+ctzASOI30SvMHkt0r7L6txqaaFU6iYqIFhBWUEyxNGZnYwH+S6wMTbTl1UsEb
         Bc992e/WcsyDLSD4wS1N2RPe6KiD4UoFZBrep80PzEXKzbcSMwDRsesmgRwvDic9DoC/
         oel1XTfrhUh6HK3/V1IlAvVMiTLhUeMvpJQIjEh7pHeNbCi4csmcTBnaxayb0ugT/B/2
         Y5wCjzj2TcpKLrvmcD/p8cQ72pjihkVRFn5Q+7b8UViqMUx3+gMdH4FRTIqSK2ORjL3v
         LjesrxS1AlaJisEiwR5B0+8/WzDZQSfhJ8PyayFo8MylNDWuzkVhJ7ALcvykhtPH3LrU
         z7wA==
X-Forwarded-Encrypted: i=1; AL+hErFVTPqRD87aTW+1zWaeWSbRkOsr5bpDympyNiUHWtEkArxCAzyhKDTEjKX3V3eU2RklEwk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGN+j+wCVAIEgLov00RZ+x4wwkC31Y8PlbnpXG5X9k/vStt/E6C
	5ob39qLnWcomC4J0SA06sFLuQ0t4Q5F/XwhhvfmQgIK7EBt8bsx/ai+Z
X-Gm-Gg: AZFdTZcPZnA5TR2O9al/iXqYC9bi13gH/9twqSGAO8mO02rk6nDQ76BwCSC7HMufsvp
	Z6bj7xU9nnIwwPfJ1aMYmeTQyYeKCn/Dt2eWNdTgiqMjFp7kCmJRrpSiKQhG98juYcXDKpayoMK
	2BaWLj29zXQXQTjE4Yf8WtW2FOiagXEEHpscZ60R+VL8f+AJlfJjSiuwp70zx9PIC/P47/t/hg9
	p8u21e7rn+ZQk9+RyJKbOuql3psIYsmGKIbaNCdY626ZetLaIjiB/U+ajPpTorhLv1czkexxqwB
	xF5Xf2HxqgFlCBsTyKiNpxAvr7TXA9oB8oqP9aW3wx0BsGc33k4xhkimXoLx+/lm5hBDP7nO7TS
	CdTgrLzLdeEPQwUx1mLWC3QYrwXkj8GCq2Tjr7r3C5tpsgDr86s3Y3uKwAEXrOdBCw6AZGep4ut
	0f4t9X1ffDlOVDJLJY1Da5I6kq1h8uslNr/zhLQItbUvfQiwIoJQv5dn7XdBTBZj0CXergEpzyt
	C6rM+TBLbmrQzBuQ0nZ7qgWQFtwzk087VSFJVUVjRhE0l4LhT7A30QEdbhQUGH1uUva/1k1vwkh
	RKeEoGAQyWSndJtDkCURBmpmIOeqsTOAsPzGfWlW5QnU8FZ4dxxpV2A1QoyZnM/DDSZJZv++d+L
	Y
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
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
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

