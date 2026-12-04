Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413410;
	b=khQEkOvAz2PKTzzSIxgJ3KM5WsgZlP8JuvPXLjLjt4opjdR5Kujw5i2uRvN8ValjVKlu
	 w+1NtXh2Yk6fmVdr2Fms/K+oiUMyORTD8m0mg09kjk3KfAW4s6BZ2QB/6vQCTq2FTez3g
	 Vy/SlbaRO35cYAGs4sgG4v4FXI9mUS1F7FMsm+jLuJbA5W2fUPJenhdW8I8OpDa6HCxh4
	 REH7DUpyoXrl6g1lCjjQsw5pmDI4FadPzlzftnSsxXb0iY28upov5+rWsTGNGtohBVhhn
	 WA9rkE7YRt7GpVDT1GLoaU6fMHYaI9KKk1zXZWE+oA0FRbdkgEW5KBFTIsP42g6zXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
	b=M0IoU5aCkzmjn4mRmqRsViynjjAdXKYLm+vqw09sxqgLb/GVRXhmWLthjqjWzL1taw0T
	 XQ6U2zQGkFaBeinMxJLw33Un8cWj633EGzgAflcSUwzVHly/Z9/yJCWglylkfr0EN3HWv
	 Jqm/dB7dLiX8CPT4gCkBJu8z7Ijl8Q8OM2Kh5y3Xo4+f/fSK4upUIgyxSRdXp4fKaGnnc
	 TuDxAi1FMOYhYsAMa4vItghQlBY2ysQ0WJvC8JoveNgL/u31H8AVJkwlaMnxKOzQdpDxU
	 hRY/xfQZBOoYgKBhEUXJeTQXCjjA0Gtrs1aDiYqykWaPqI7UMx23HyEfvqIskh46jXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzo1k09Q;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DDB606A6AF
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 19:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DDB606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fzo1k09Q
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387504e1934so1426255eec.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 11:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413409; x=1797018209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=Fzo1k09Qzhy7LjD3cQ31ZWDLiDFEcXIKQOk6tDM2AegUoqa+I3jHkpf7ELn900M27P
         6yLgsOl681HWKEtPvP+u/bUlY8ijqvMBJPRlxKNqECaGgPWaVPebzMy7F3oV/gfdGkTj
         j9YjDXINmas8Di76DALBgF2H8jx6cyyUvBnNbn/2+b3H640dVimwCf8ynK5BuYcViBPz
         dLYTXReR+bGlpklbivFINoOO5GQQ0oHUDEiErg4MY8T4I3E0QG7ROLx2PkGOiLlwUekZ
         VHAalWYaumguf2GtBYOfmNoqyKtkhpdt68NsjYq4AMQYEhjmk4UGhAwxBNgq3gIU+FMp
         e6Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413409; x=1797018209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=okqHludBJ6kvXXJCpgbRsMcpTkSl8dNcgnkQr4bHc9A=;
        b=xFNFCij8ot67D/zXsJ1Cr2Kwx+Z0jbo8KXLkSAtHyOxTqVwJSU9ukZyFZs1qt8sJV9
         8tAhGlpqgxCH6rc4KhZkbywzMCcMsYr7tF3DfAz8c3QvhWrvckU01YaK5eoh9r752I2I
         NT1/vFH9AdJp1Lh/iJSIau7RIS+q7htOcCMlV/ikUSyxyztM1AjkrpmdUAg0L1ZPHBBB
         2g/UfQ2wprOZJAu8pyRylgTYqFO2/Vb4hhz24q6eX2EpcVpvH9GkUgusHMuh0SAYnLr2
         jtauW/Ef/lZ9jSYYAKfhPISMpKaxUC28CLFuPIFylAo0OZ8YJ4qadbaVlWrSB9FJk7kL
         ck7A==
X-Forwarded-Encrypted: i=1; AL+hErGEft7R4Bp1QpmcLJtoq12waAMhNPD8g/FauQKMT+RTpgBfAPJOOu1Mhha95RRymz3jsso=@lists.linux.dev
X-Gm-Message-State: AB4q+uHGsL/WK4BX6qKJ3xujewEeDjd8WoR1hrXv0MUR70Iw5jfgRgZH
	aX1QYWpNcrtqsAybXiwM0TrCIe9rfQdTn6ZjUe1HDANXQyGDt7XvZ10=
X-Gm-Gg: AZFdTZd59yU+DuzvrDl3CIUUg43uYM3ECVoWwg8AM4TsvdThgqQXjajvXOk5UHpCp7Y
	ziW9mPkd5MJiu1vbfSbGT9aaiPU5KZx9jrb7V0DNV47iezGuOMfSFMPdNB3Zcr5yMMgISuYwIaX
	igPNcVSd7O1CruGwPcakzNWAQmj0Q1/xUyQyrw4yonOfLtgbCUnzjRPmy7gDQ+tNGhfoHJIENy/
	NYjdR1S6wgCuF1ANNYSLWgYaN3q5Lz/Rt6vPsEGP1wqlMj54Fp3I8HKpMEPp0vqv/1mDzDqP4/H
	t4jG8UcuFbZ0Jl/qCFt722o0HGB25W0DLTEG44GFHNbPOvzTYpEOhVJadufSj1gIzMyvhqkr/PZ
	EKMrJAEsmvQ1C2Sy2HAgTTqwHdetT6hatjB0z0TNDWxU8oH/UTZBii42SsVmN4cbCMt2GOxQTFn
	GbJ9NB+V/FpVMOkGk6rt1deRiVkkgco/ckWakKkdfBAhPoR8vJh0iSE7j6zapuCS0R24SE0Hnrf
	6d343HVL9cfRvbK1lSSW73iQ+GV3QVaKypx3vHrcNVtNbzGl6vw1FC963ap5oKYRSLnbt0uNC5P
	1v+M4cx+xfeMdf76ZpMhBmiqjaNitZ4Uej9ebbasLOAEAf8Hghz/DwPT1oK1Hw==
X-Received: by 2002:a05:7300:dc14:b0:386:d917:8d8a with SMTP id 5a478bee46e88-3875219719emr3538675eec.27.1796413409302;
        Fri, 04 Dec 2026 11:43:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm15679300eec.18.2026.12.04.11.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:43:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: k@chaosmail.tech
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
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
	jic23@kernel.org,
	jmorris@namei.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pm@vger.kernel.org,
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
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
Date: Fri,  4 Dec 2026 14:43:13 -0500
Message-ID: <20261204194313.2874-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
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

> This needs a key whitelist too, AS has read-sensitive keys.

If thats the case, i will just disable reading for AS, or if you can provide
the keys that are read-sensitive i can add a whitelist.

