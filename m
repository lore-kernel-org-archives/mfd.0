Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504958;
	b=5BQOva2hH3qn2KCJnRnRZOVL7RZXJSUSBEPBDCS8q9UEm1UiYWIL15Y1AoPvQAigfsnN
	 zsbfHNWykF2t0I5oOgnmiXsq3ql05ATuXG+Z8dBqgdJUO/u6ovHqYXlc9+/i57LZzLjO+
	 tQW+xwnx+1X0mj+kmB752zu9X/fkqPYKibUIdOZMbS/t7StRD4Y/GHO4rI7jHLxd6pReN
	 a6znbhSIKhJ/gBMDttyaq/1nrEAbhDv/1auuGLrweUgo/hBFpervEzb6M+NycJN7CJsIC
	 6PpS6+Bshzb8cbz4J8ZZuVx5RUbz4k9YlefajkDfogpPsSMuo4aI9VXe1abE73xN14Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
	b=xjGO0qaLwbXEGF5S+LypIk/SVMgHFCl026NFAn5GX1BI6WgRqz/430+Txfs4Js2/Z8KS
	 +crhzM+WIAAu8tZxgJdV/fSzTCFdTwYZSqKKIViMAwH06Sp9Rwa0nb2LU7/1y+n2DUDST
	 ks2zrBPeBhBy3yP2MYMVdVC5mz9NwOdOyu7gHPzNk+lD0KW+H5p2eOjd3t039Upj3Uo5V
	 y8vcnNjiiOcIoOOY/YiWxVGfHl1Ltc2KnF0jD8gbkVaev6CQsIIeIamtnL7SbhYeETMuE
	 XewmgtpDRIQRBnb+5AlIq8/A8UHH1YAOOKiBPsii4Cm/65kkfBZS78OkxLKrhPDI+sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcY6VE2x;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57FE606A32C
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 10:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AcY6VE2x
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so643943a12.1
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 02:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797504956; x=1798109756; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=AcY6VE2xDeAe82zQpdx4Yrf1ED+Azx6gYug4BBNI6wLpSwTyYzGqs1N19Lzyf8Gpok
         sA84GrDQG/bahNjcsjmwwvG6g2zEDhUxwOsjY6PBtP13An0qVehCg1opRZeNdin7E5/7
         J3OShtmshdG2KQKgbVg0JbIv7iO4wplxCz21602DO8NwqOW5SBLFxQdnev4qC1egieGj
         sGNj0Ug3RSjjotwPxVcFHb62SuQk65iqhYTYZuF2ccsyD98hOGEjqUHOQP68APuS/eW6
         ooS7FEq7GRnQfvXxWf2Oh/HW4+rgbLoCO/HEMnIuU75BKxSVP6XbJsyrf2y5QZpzoJLs
         F+nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504956; x=1798109756;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GopvQivV7aXkwiCw3A4lOUJsH0ptSWt4rM7+IoyYEjQ=;
        b=xB9aocSIy4yhKVw4WBRsoz89uaXYT0gnm6vAaQCaiaoEaQ62tP711hnElW1ejYJHd9
         4j4iEsk5GgpsvIEanoIY+N4d/WNLc+oQ0ahDkfHaXskns4gqhtUEki/gKyppWWOVIBTK
         5sIoP+WGLugVUHYqPqnqkkd/SzzvGv/5+fLXrwIpj13aF0YqU4BVi93HdWRz3Eh1QY4E
         AF1ZqXA21I90x7+v8k7AQIm3m7ll+0SemC9+pjbYKt5XjEXzX4YcJwQG6WazxvP5mX1o
         I+NljrTeOwWX4f8+A3zymA6G3Dn8D5PRXWbGE6COYygI8s7pbnzn3zdllmGGUgIJROqe
         JhJg==
X-Forwarded-Encrypted: i=1; AL+hErHHhnTVQhpCPc/vRGC9Opa8Lab2hwmmwLUKI++9wjsB7YGZAHT95j+PX+MBIY0IllAtynQ=@lists.linux.dev
X-Gm-Message-State: AB4q+uF6wCoOkjBnkc4hydH3D5OfqaZCryTNmDlzceSwNh+7cLzFZRu0
	gh27BsChN1qjq9//zI2jGoOL0DMprb0oN/IO91uZULkuVwICoMW3l8hq+odWnX/wZD4=
X-Gm-Gg: AZFdTZd1eYk1VDm9kG86sW7FNzxDsWUxCuDn9mIH6FmdJwRbpzAaET/NUjxQYVZ8TPE
	fZINdnONXPtCcoDbGqCm4zrg/y5gRjLi9MRNFBXBe9NuyejuglzPk7YY2os+8Q8ZQ8DMFxe+DcX
	1P14f1sW2YAw6myaHJ4XloHRA2/UC6Tp9PIHe7Gq9WKnQjxpomENTlP/5XO0FL1TzeAooi2AsAM
	7iwFdolX4eNZunC/lTStYuIlCzuuv0khgrQnMBWYiAEqRgbh0N8ZqsSL88PmtOGwkATQk3Yd8t7
	2QkPui7k3sLyCClDTstnZ4UwYu9u8IE0xvtcXrsP4VZF/+R61/URpbpHlEewNWtjl/5gWkW9srg
	LRMyCjZmN8+2bk/f2ELjYSDDoNLSznK7LhfEM95BF95Q5ObfHX1RonFh3HAKYXnHKdgWJMp/rKe
	ENDi3PcCPus7HE8nBamNYpEoFD7yaCAaJEWinla3s4xh/yERmyC6uNiK0czC/0hrrwAoswUAfGg
	Pgs/hkZWkde/GyQ9ckHs99vmeg8ngL39C+aCvqJnQ3KkqsEdfeHB5AOEBBmAA4oXWl1+bMwZCtF
	BpcesOUAygy99SO0B0av6OMsHv8hT3yB11L7aHRpNrAbPAdjd2En4WgJzCZbwu1j59gHm8pRwGQ
	/ldff24E8/6cLqED9pmJXX7wJxIH2nyq6Qxj4i88=
X-Received: by 2002:a05:6402:5d3:b0:6c7:56ba:4bae with SMTP id 4fb4d7f45d1cf-6cb354834d8mr850029a12.29.1797504956020;
        Thu, 17 Dec 2026 02:55:56 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb28ec5868sm559422a12.11.2026.12.17.02.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:55:55 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v3 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Thu, 17 Dec 2026 10:55:46 +0000
Message-Id: <20261217-sec-acpm-fixes-v3-0-4eb28709fbfa@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIALK/I2sC/3WMQQ7CIBBFr9LM2jF0VIiuvIfpAmFoJ9HSgCGah
 ruL3bt8/+e9FTIn4QyXboXERbLEucFh14Gb7Dwyim8MpEj31GvM7NC65YlB3pzRmPNds/LuxB6
 atCTejubchsaT5FdMn61f6Lf+TRVChTqQ8vroORh7fchsU9zHNMJQa/0C2JCMba0AAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

Fix two regmap cache issues in the Samsung S2MPG10/S2MPG11 ACPM MFD
driver found while developing the S2MPG10/S2MPG11 power meter driver:

  * Mark METER_CTRL2 as volatile so regmap does not cache the
    self-clearing ASYNC_RD and ONESHOT_RD bits.
  * Switch all seven s2mpg1x regmaps from REGCACHE_FLAT to
    REGCACHE_FLAT_S (and drop .num_reg_defaults_raw) so failed ACPM
    writes invalidate the cached entry instead of poisoning it, and
    unreadable register gaps return -ENOENT instead of warning and
    returning 0 in debugfs.

Both patches carry Fixes: tags and Cc: stable@vger.kernel.org.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v3:
- Collect Reviewed-by (Peter Griffin) on both patches.
- mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps: qualify Cc: stable
  with `# v6.19+`, since REGCACHE_FLAT_S was introduced in v6.19 while
  S2MPG10 support dates back to v6.16 (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org

Changes in v2:
- Split out from v1 of the S2MPG10/S2MPG11 power meter series into a
  standalone MFD fix series.
- Add patch switching all seven s2mpg1x regmaps to REGCACHE_FLAT_S and
  dropping .num_reg_defaults_raw.
- Link to v1: https://lore.kernel.org/r/20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org

---
André Draszik (2):
      mfd: sec: Mark s2mpg1x METER_CTRL2 as volatile
      mfd: sec: Use REGCACHE_FLAT_S for s2mpg1x regmaps

 drivers/mfd/sec-acpm.c | 39 +++++++++++++++++++++------------------
 1 file changed, 21 insertions(+), 18 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sec-acpm-fixes-779b6e0dc5ed

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

