Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=1aCMD1wq/NorS/ZntplJx2Bdyyukr7PSgIG3doIfLnl9CZEIgv3UsOy6VM7ahQ5TSXuY
	 aznwI4dzN7Zn7N7dbs7SgdNKHtVYpXooMPGmK4/sCAsdYxuvs98vC+I9+ZZQkiYdLlw/f
	 OFBg5FnK/24UNl5qFQsHnXGGhb1n3aJ37R+Mj5TldFN+RIAhKrAQ1L/e1PInqD7Q/afGK
	 aq4GnT6XWcesyGIURHL2BXKhgBKACYDXDImoS1WFy+8Wu7TOCu/0qiflwSXYyFwWimfFh
	 10xkBPakpZoPS7lRBBJ3wkbTyVzT7VCTZoWAa6rR8wKPszfYEqCLNSsAY8l9VoPn/uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
	b=a0mCFI25iVbHT5wDY0WkneB7Z8CB4Xpt1LdyWWkejUbrNliD0Uw+DcXZFLiN1b5u1oLw
	 9UW107q9ZrZoCvdPgsXZfk4qV8TinO24oRVUyxsCNWRoCxZdG57/6r4ybx0r8NH1Pqolb
	 oi75KdCCHfrSRIUsy65YguMuwpHbMj2vcSqc/f/PJt8CKX4dP/rq+J0Y2PXfmExk1tDMD
	 gVXRoIH0r5SB8GgKrrmHTiXtV/7X6AsY9PgrIZ5+68495ddjUtrh4tSVaKF2VHATBlIk9
	 rUtv711MLBgUzCalb3Petx7IGXZDCLG360PXIlVcyPCpXCWVuwWwsLvbQiTsZrMQ5XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gjTir0ba;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65988606A6A9
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65988606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gjTir0ba
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c554563b826so183060266b.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=gjTir0baa65xlzVpgKih4WYNA1tsWNCddgY09qk/cON5KZlBaJWK+jP+MMsw3JpOC8
         RjlWz2KI8Md1crUS6ALdw0hi8OW8jN8q2kzkP1SzSSbzTMebj3BgNC9qBzSvfp87byzY
         GkPmO9cvib1hXC5H0qUei+RGgGVbPyhitEtK38cVls8ya+MulwXO+UJYl3plSk4/sbUd
         GAVOIks+DhA0+pUnq8CS8SE7LDUD57GwgXXugsfuLHiTcsJreKMDeEz/4xjw4DyVQuhQ
         izR4TSteFbIbe7LnX0M/EsasSRE+mFmtGqGZjwwEHfRvft8CLbRb2u0y1dD72qwaVy3s
         udAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=wu6fMBqBWie3+qQkLGDRKmCD602Q/+QSTe1rtRDq85q/dx0ZSpsPf5EpbzkYqZoweN
         5U7MVyHgz9Z06n+VRXcOiX9O8pyx1pmN/JBrWTxcCnxA3y1F9aZ7K6+Xfoua7LkF+oID
         eShLkkVKs+tE8tSSyOmZhXq4Ia/3yDXQO0mPCBkhF+AmgCx/wQ7lW+LSOWq7cRMnWTEX
         ojyAqQ5fnsY/Nq8W7rXn0K2LhtsY8rTMOkKZlM+ITj9KQlbapwnHYuuFqdlL0BJryJKT
         htpZOhC9r67tlHETFMA56lYkD7BohKkt22iSPJlCcWrCK0u6ElS1OVgPBMOxUxkVzTur
         BWGQ==
X-Forwarded-Encrypted: i=1; AL+hErHjCryXvdC8fYjzOxzH+O3W48ZKiPdEyHbGbpAOHYxWyotw39KHsbNlOTKTXXZfCF3KKNA=@lists.linux.dev
X-Gm-Message-State: APuU4Z8JvwN8eMYUg+83yMJCwix71SPZr19Bw8mpzNpgGmaYKnKIL/O9
	4jb6ftGkWSZBDLLvscu4msCaBduAi/IMr62xNZ+daHxxgL0HK4A6ndmMkooP1jaBoWQ=
X-Gm-Gg: AZFdTZc/h58OtOCPHgaKkcrOW5aBECM5pHoTb1sHMt9Wf3mZN0NZges5pkc/p8bAhoN
	9wWNJd45qYl32aM9An5Uv3u3sWwBTkiYwMU/b8jSvdkdVgKaPbIuqh9aaiIy7lnJJ5CKvlb/2Xk
	Y34ZswB8338Q5rI4ddc3niGYt0GexcR+mzYTfP4zCttkWeHCug3TLbe59pLqEwvuuv+LegJCs12
	h8xw4AZJtg44KLE0/vmXYn6fiBhbjf2ouZ63eaA991JMHflNx/OjeQdZ74y8JDGGh7sags2Fmm2
	SmptHUI9YJUIdGNwEhwfxUmeqV+ILb+AE+qErvNylkE4Aj7/tmfO8q6yfJYjsQ2f15N6ItoEPp8
	3ysoLQj4LI164jty4xl5D/MTgO+QewwL2D/T3I8b0njv0QVGgegWU/tQagaHUPknSXv0ZrX+wK8
	ayYnoaFF6OFsxMt7JDW6/qYsjPpd/33fKCoWvOLSgg7r8bQkC70aNq/0x8BxKyKnI72Az5anZw/
	TwKhlp9TarUq5RKAKefuGhqtSHSvERiEEBUdpdXFdvFMpjfB46GXtpxNTD6sTx7TFmS1k0TazcJ
	jqvpNtaeOeKSXiAtN1glf4WkrDhKhsH2kmlK+Lnw+q7VVByG7sbmdaHreMu8Wm4ynoPQ0HnmDCt
	227THXXoRZwK0dxSxXEftjWvc1XnBSahVwyYAANg=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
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

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog

