Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=wcoUDGTnhCxx4funWjll7hmUBzpXddN6II7e1Ua3CDLA3nzwBuIeXxdGAOOcPU3aBHbA
	 UhN+Bob3ypEU+7b/HWlO7ufAYLb9ldMpvnS6l0eKAs1HtG9NqOCnfqzygnAwx3lVMmQME
	 W1POGrEvmR/LyhNyPynTy0wmhvwCmkMNhPdqcjvCD46FeH7Cway0z9xTg9zDXiL2xQWyn
	 +x0jKIu7N9M2LMNQlZ+265mJkhBV/BD8lA11FIlVK2Tpot+45wdfQIwgX3waGggOeCzOt
	 F00WzQCi8ZtwKVWRMzc3MvsUmJLUdC9BR5Is+HYij79BRnxNM/T75lzrXJY0kqEUQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=gvQGtC+suEN5u3M8m90NiogBtcb74GKX31FkFX+bEahgf9v1v17fYH1/rAy1MJZOGHYu
	 FF1cZa0ZM4mtjmWkBwaJBIgVZ8LaRSKMzwxes6mWm3TeamEeQCsEHUI4se3ROmT9Jt8LE
	 PnLgJYiCAzHVtVTNG5TLFdicCzEU6sj+N57TuPYkuSAl7CTzD+BumIfyL2+w3ut8jRYMn
	 RBeK9BF61m9peGe4iOvoz7lCk0hVuw6d3Z2XqWrIn3FJenrIUm2iX7MAqOZX3tgErsiXk
	 S2Tx+sMGTxbjr6KLXXrO8sTXoaYhlprCrlNc2p5adUhmwh+qnOi3/o8IkWkhrOzROEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeDbDhOF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6499E606A32D
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6499E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeDbDhOF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-387486ad5abso7682475eec.0
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720130; x=1797324930; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=eeDbDhOFXTuUMnRSbw7KtndHRz2e0L+hWs51+CBOUcKh1KtWq4cVxY3st6g1S0nynV
         3+kZ3V+hYnRUlJTm5bDX29ZbKIxtDXFjOniXncih1SR9ERS/9oPxxJ984n+RrbEV23n4
         sZPMA0uvFPcrVZPhMB0N+uLSv0zfEp875M5nMzq96TQL/9iI2RbPRZe6zTd+Li32UATu
         gpd3jsrYHbVe87qK9bzaUOMftilPfrv72hiKoDv2qCjG0pzfKwM/D/twRjnaR9kGe/mc
         JFyjkFixssi6nO4mV+vXBuB2TJuPn+E7K7Zm6zmc/YcBZrZsp0SmKb4K0NnCcje+kaW/
         hnug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720130; x=1797324930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=WBEOUg/FufCmuD6JNvwjNpmsueX+snmjsdLgOvd7MNqCorKzAHpucr5hHeOp/sInHQ
         0j7v9W7YcVX2nrCM1ZzOK1GKFSfwfZ1L1R6nQREzZpdFV+p+V4mK1xFx14D/sFkN34HS
         JHgMaXFbTL4aZ5gprv2SHW52Thoa6GErVvNDbch47OPRadeWCUiumrHe5La4NIl1UWbf
         gfgIEFrBN56S7hfW89I7eD6S22sBBwsZL5DstD57YsdLJJJJcJ44J2Kq+TH9+pjJHkUQ
         Sw2b2b4daatZi2EB4kzKk08KCcdHFhHdiCSBJOfe6dKB4K9V1dbWPmd3vLM0YrzxBjRD
         aqTw==
X-Forwarded-Encrypted: i=1; AL+hErHeSTZdXkpTQ76apBbuwTyuHGXKDgqpLAMO1xaqRqrZrcAF7Rce9SvkrEwvGjMJ6c9uIYE=@lists.linux.dev
X-Gm-Message-State: AB4q+uFy3maxTckWp/I1AA8yN5tHZVW08lKoPxyXl/PmFOzNGLMk5wEK
	jkXBm/HuiN+LsQEdF180UXqmMh3KmFfso0lx1Bh/UeeG77jt+Jpd2YE=
X-Gm-Gg: AZFdTZdrGQ1pNkBhaNr0d8tG/8Tv0+m1NEEqmrV5d9/iTuEPLiu/gK35obKF4Yj1TDG
	1sb6DqUPaauCO77Q2dsjd51ZsldYDlcfZRVp02JONtw3lmgQakFP7CdOtRu+WJ5R9TvgfeXvgKH
	P1ApREEZyyvyRBmd8AnLDyV4GGRBwAVIDB6Feem2SGy58+YqXW8zn9rm51Io3kQyy7UR8o1eb/+
	58WsXOMH92a2K7QlwxR0ZPeMKN0ETy6TbTefsd9+NLnOV2Q+bsPlNfASfJ8Je7t7wljUPqh13r2
	XPbev4GsHtroe75U8G0DXPUeqYTG7ku8bUmX9R8KxQZXTsGYQXiSqpZS+T4f7PvZFr3VszRRJg2
	CS4Ihah7sLDN5KlfhK9PcXUpvX0JC4CXu9JYqMZl9VuYf59df60Z3Hw3uITSzjkaZPrEe7Czt+J
	+Fwl7Boga7awvhvZ0HqR7CtdjGjTtfKWun/DmpwdkfZJgBKHCu8WGI0A4ouEIfcf7lkLCjgoXrM
	ZafYEjxHppQkkDmeRceWccBfgPXsA+yuAh+LDzLRurGmrn4UZX9sSQYbdQI7GlopHBrUie1JWAw
	TioPzGZkLCZvuCUoD5gtx9713fnpE5qtSKU2JGqL+WtN0qAUTmVSrvupUlyPSwdFCg==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
