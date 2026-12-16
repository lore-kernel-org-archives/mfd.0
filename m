Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430638;
	b=EN6b64sLitkhSxnxUVwjvJXfu3DpXwJgdHucwNZWquycTZ26pXLDzBsIAskUu86HEJ7n
	 BwsoTt/tVTiqm6cQC6unxHLMNAXMZlkGabQwI/66XI1/cFXnSdv85b6RMxrSZxj4Xp3e+
	 PzKljxxPk3P9x/Vg3YFFU/MRJAujgRzNbpJkrcRn2fd/VD5TJp8jg+Y+dtauj10d0gjSC
	 SorxF0Upb+OkxIODob1Ch4OAiWR+usebYJvbkv1JciSs4jL1ywXLwVc6Q4nVGG0KOeqJg
	 lkZUcZqfnquuED0Awy7rES438shnV+dQERKqdI1BZBF9tqictr6CDKBWKKwVw1LVsXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
	b=UDRlbEJ1m2Nye7LjYuN6H0dwjC4InZt2za8Dkb27/Pu8hAXwgbzxDdrcnv9m0bYx3gSW
	 AraFqsorYA2PU1GQDRgrH2D+CqKZVI7ayBevGjZ4Hrq1A/wVOxsi4LN1CwqmtR4Bvhcwa
	 fzCLv5gnQqelI5uwkDd8L1jw9lSTSywtmw4QGy683jLnhhAwJAPjnzDq1LyIlIsWjrrpU
	 q5DTEy3dDSAIHJeiPWUETfUN0bX8rRD5xrLYSMTsz8MVS4yBmiL/uyMZU1nVqzW8oqdJf
	 j0A7SpYC+U4LSAHkusuz6qIi4L7IJ1Z7PHKKMbrSlG3h0V4jh6gQsRA9O7QH7zSII4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kK12MXmo;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFFB606A32D
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFFB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kK12MXmo
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c521de65d01so171748866b.1
        for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 06:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797430636; x=1798035436; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=kK12MXmoRiFlYgkl2XRMaKSAN4RqV/ebtxkpXRfxSCRmWa5FQ3HBYkEAWFgGTaDyx3
         6B52IFEpxnvvGiLYqgc0F0+IDxzsh2LWo7koTpxrYv2qHCNTmdnJhTUJxnpMVMfVnFSR
         u5fDP2+f6E/Wpt43FTARD5CeyCj8ahYuCbXrUNowJYpdvjnH+hWBTiJxnqk7ed9oRNmx
         2gsCpDEiFvlv9/Mb5FJ3KY/HzPlLyFJYAxAkFo7g1CX6UZ1VR+im9PTg0S/NFwry0Plf
         sWhsjsNyH2zWTTUyZ4wTiiDy6URVJKgUm4GrL6jqVGe/brBXHppCbawtgu9iyPGdfQD/
         vryQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430636; x=1798035436;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tTFxPRlNN52I2Y5awgDILhf1icXIFxjKp/t2SOSnjtc=;
        b=tTkqmkAFmkVpPLz8I81kpC0ARBkhEC64MedERy6JkWed9Pshy8EEdXt3huS7Z5DSEH
         XBeWzIfjo16NI4/Y0oI+CgdKPpjkyaQaXVN0hlUdyawci9x4tccqDvmKjVWD0om02TMD
         fRXfYV0iOu7p77INCtio4e4XYci/TGbrUjLYXTfcoy5b1aPIws1y492BjzS9TfC9MpKX
         tI1+4Fr9Z3tFLyyrUVg8A0gCHlxcz1Tq8ddBTsH0ZzRXIZs39vJs7FTsjQH/74Kgg5JM
         tKZIDDf4cEMP15oZUvlZoPC9nkii8LBXgqcNNz/5w3PnExmtiqdtb2+i4wPnJLuzRf+6
         3H2Q==
X-Forwarded-Encrypted: i=1; AL+hErF/app3ekwEBqjMfu+PdP5POcKCeUPI0+r3Dok92/xvxYzUDPawLWhhB639tuHTdNcc7Uo=@lists.linux.dev
X-Gm-Message-State: AB4q+uHYI1E6rwgDTjOqYR0Q0MQFlSqYy2PqmzePDnXgzp32O3XjMgpF
	FWo634J8ZJh7NcDE4i0bNHDrKbniP/9d+kPxUiNLvcJe4CeQIeAH3aF1w7CYkLuQ07c=
X-Gm-Gg: AZFdTZfNxMcbgrTYRZxcqimH1VoG3Syc+nvVBjg5ogxl43PswndFRBsv52CpoW4Xp+I
	n4dTK46J22m7JeM7b8MgGOTjnwlIXIaHgh1uaUH4ciGc6/XyCuRviBxnDhy+o5Js/0HyWQ3nAMv
	w1Ks1j4XtQ9oVpxR4d8V/1fxOyC8iLxzBoYmplGikQ6d4nhB0hvJGX4BAdSJt39fBgbx+3F2rjE
	LLfj4mGx2q90lbagUeoSh44VLAPHxpaLn5THOQRV1rw9nMapphWOpeRYZ33SN+eupy5zGB2pPbm
	KylxJiQ+1PipjJTbKnmwSNJQgCgORqEju0pb2sMOGrtThlLC+w+F4peBfQd5n7l2/H2PyDMWiyR
	ZkRO81ln34wn2O31VaT7uv8lcE2itsjfDMSebq92wkvezj77QAYf0BcgjxylyuztFngSMN0YWWa
	5a38EesO0FozNrfNU9wzGbWNJoX6KpdTMnIIyXv8Hkut88EfAT38jZ/ttKDzwKmH+Dtj0zxBo3O
	5tX6wuCahlM3kZ6YEocRkgnuoogdpXvHFK1jQfrPoNNuoXuYx72fMnv5FfkzuPtqE+phtGGTz4/
	RDf542T2Ogo+IIb+tFRYSm4NO8CK5Wg3b9qeVwK9uzpTTh0DbT5UAo4OB3Y5RUIKTT6RbotlFtX
	X/9so554+1+aPV5ySXzs5txRR8w4dzG4jJfT7DQY=
X-Received: by 2002:a17:907:9603:b0:c54:db09:c7c6 with SMTP id a640c23a62f3a-c566e4ef2dcmr293281266b.9.1797430636075;
        Wed, 16 Dec 2026 06:17:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm85262166b.61.2026.12.16.06.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v2 0/2] mfd: sec: regmap cache fixes for s2mpg1x
Date: Wed, 16 Dec 2026 14:16:59 +0000
Message-Id: <20261216-sec-acpm-fixes-v2-0-6f20d64def7a@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAFudImsC/x3LSwqAMAxF0a1IxgZqwRbdijjQ9qkZ+KEBEYp7t
 zg8XG4mRRIo9VWmhFtUzqPA1hWFbTpWsMRissa6xjaOFYGncO28yANl77vZwcTQIlKZroQ/lGc
 Y3/cDfoH/vmAAAAA=
X-Change-ID: 20261216-sec-acpm-fixes-779b6e0dc5ed
To: Lee Jones <lee@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 mfd@lists.linux.dev, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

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

