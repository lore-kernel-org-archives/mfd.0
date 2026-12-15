Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351054;
	b=GUAn4h8e0VNVO+jOlYEkFqCUoEc1igpF7WwcRC6g2FGDW7XS3VaCdoMj2jn6OKJ8zr1l
	 xt/sFWbSvd/4HVD0Yf8z8JkIXtpedj9B0Tg+VNIHSUoBa9qFbm0W2zv49lFcrWglEuKjh
	 3881Ko8rU8c+FW0Uh5Rjfo2cPlQXUgJOzvCq+vcH7xKEMuUMV1OZij4EUnEpw75IRDSy7
	 lEJjllaqfX7YjmZCZpgPMQ8aRvARQWTdXP637qtf1BBYF38Se4R45Xx/IItczyVqGC62/
	 IDmgqZ5o66R3QFpqFhEK2Fy184DKBJw0H0CwVOw6te8/URaG/NgUURWwGWHj9y5V+Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
	b=jsp41RYm4C5dj2E50Bgxph7iYS7bC/0cPuVqajKNprVK8t22JspzvjHGw4StuLwIUz9x
	 iCQ+fviR5/FXQdDqwuZeS/sLxArnE3LYxrBtNlo8bab2KpVA/xrcncIs70cuCoMpQNWyG
	 to7dQcH7pS8bihrHcltsh/P9c7xWsJtumd1SXU5DXDSKWGXGUJpFOnpaiOc/YKjxJRptF
	 xxlkgImV85GTk5tepWe4G7fe0dNOFxV87wSJtfvRTdzgJRgq0bMpNMLMPshRUbiu5VTyK
	 ZoEdWE8aq5HZMPdGQRlf/w9KiVzE+WYE40g6z48n7tkOiElpURPuX32SrXuoUEIwnCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o99noHHA;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90377606A322
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90377606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o99noHHA
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so1866401eec.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351054; x=1797955854; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=o99noHHATSGZ5oLv88T71P6vLAPCl6AwuC2GBvygn5qs42aNXX3DHhtcxxq4YCAqoP
         qhMpY07sfKUIAMh9MY3KAMU8k6BafYCEMawrl7cDvYIVs9Mi43dMltgK0V1ktuZmPtvq
         G9ZFHX5BLO49dhZGtuYU58bVOCxRcaYz5Bn77/3GCC7HwkbgI64ukFEBiSfVT+Aq303J
         GCisz73T2ObiUl+uNGN2HP/2eUcxQgCn+EjlIW3FqMAWWbwshv0zhqseHX27JavwhNv+
         LlWj3FtuPnsnVHWvJW/X6oUlexNH6vjoDOAQo9dRmIHG7Hf4UCslaYLoRK6qOjCY+DEr
         dTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351054; x=1797955854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=f5Vq/lpnOaI9nVwa3K05oxvDEuh6eqgEJRsKAjyoE9NhFZ6t1s2axiGV4g80lxdI1o
         +Z6mOih3E8+DY3UMUjRl7x+7Zcnt2o+qSGKVbZt3FNxy6QK4SMalnDXIjTWEFzrCxLMI
         n/BKt5x8vKgKejg36RsmORpbksYLb9jPWTmvjCwDvW5dmqHa2HbS7C3HTRfNvrl02zIk
         Y+YrSahExBL+ZgUGqUqQlnwCZpbNerQ2BY0EDWUKNvLQ2ggbG0fZqAXRRkrHnEla6pjV
         niqvQyDm6PSH2onfs+sSnooKse8FwSX/NDd/2opRGVnIysiHnDuFrdp527PRnvVbIUUL
         4KDw==
X-Forwarded-Encrypted: i=1; AL+hErF6s3GajM2uvuZpj6uUp70clSRdSruRdzjHBjHqnkyQ26bOfYSdBto/zAs/3HPaZpxMka8=@lists.linux.dev
X-Gm-Message-State: AB4q+uF3jeI0jI5UyTz9kPTsclFPgT8HTKM53kAF+du2Tfar6cmu3Kta
	83Ejm4VRuaeAYDziWk6Jki+w5QdOQ5TkBHWA66Eh4R5UIGz4RhyP5Jva
X-Gm-Gg: AZFdTZe9mqhPSaQbK8HMH68yf3tMNa038slxCVtZW6i64d62DvRpeRIY3+PVf64/7JF
	9Hh3iE2EzL9KSepgP3yeZ/WCE6R/8tiyAMIl91RQmXLevk644olSgCBL4m5VgRUfQFtFwr8IoEk
	CLzWdKkJGKdgywX5I6QECFTAN8FwUGUIuiNOPO7jAnANdvbj2VbwTX8QunjhOtP0RyiD20BUDWn
	VFZAa8h7T5GnK7WJ9yH3EbGbU0TPCwydnGfcIRPrgG4a9+w/dr3L+DLAd1eXTrzc5r8i8Mq6LoR
	BGuoleruU/Gi3GiqMGWZsl6Uk6ASvQmTFAis6JOG87XBdXzT2v5LESZH7ZBGiOxM0GcmyY1PZm4
	RNF8y05Hm2V2fMYULBKoaKYGYvtJqgje6HfrYoktAqkePGSZlGe/KXhI5ayZqrvWCZ7vaznl50s
	pnhDiDLslKp1mljrLZjZRP2RWupAKg7mviC5n47Y/35nAm54T08WChCxtuB1vSQk7yF19Hm7kaO
	kI9AG0t04bjzQE3q6gSG7vu/La7DyPesaNAzmrkZljCSQWGZ9eP8FC2qub8bjojuhDUZ5dajw+A
	CQHVjouhwcfJOavr7HgehT2oHEtvxDPX807yzU9bIU5l6DhT98rWqG2qAEZGF8xk5uZVbvmXWdg
	=
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr3179090eec.31.1797351053506;
        Tue, 15 Dec 2026 08:10:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:41 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 16:10:17 +0000
Message-ID: <20261215161023.2055073-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-6-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com>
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

Hi Jun,

One thing from the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators
node, OTG never used): with nothing in Linux writing the OTG registers,
microvolts reads 1280000. OTG_VOLT (0x06) is 0x0000 and ChargeOption3
(0x34) is 0x0030, so the range bit is clear, and the getter returns the
high-range offset plus zero steps.

1.28 V is below both of the SC8886's ranges (minimums 3.00 V low,
4.28 V high). With "ti,bq25703a" the same register (0x0000) reads as
4.48 V, the bq25703a minimum. What does the datasheet say the output
is for OTG_VOLT values below the selected range's minimum? If it
clamps, the getter could report that; if not, probe may want to program
a valid value. I haven't enabled OTG to measure it. Here it only shows
in sysfs: no consumer, no constraints.

Nothing else to report on this patch: the regulator registers and
stays disabled.

Thanks,
Weihong
