Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413312;
	b=4x2unmcko0lhWcV/9tHpMmwscKOd3J6lthHLKkRdRVP2nxTKH2X7e1zggS8PNivxhTky
	 bSpRwWPsKAbMIqZEA/Bl5TxxU6I/7vCV0IEUkbxPhIdndhxfa3ySxfUrza48UJatWe0kN
	 EeF2+2KIZg9AMzLmiPnPRWwZFnfHirC4eRXFtIYEjKsvqAnhRj/bdAdis6Q/8/oS1w+w3
	 hqAgx3sL+rmsS9Wksve9ZW2udkqu92XgOpCA+Hs5JjAdSYZd65mUDVSi/OcFW6sURmSHh
	 nfkP0zsJFu+u9uwglRHBEYwzrriTmQKRSWZNzcIOn7O2cswpdNATLf6eTyJ8LZoIUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
	b=rfAFRSWc0qwFti8GiYPiAQtafGGg9yWh/q2zrvyLRJyiudFmV2OXKhPYBtgJkyiNnb8r
	 UHmV4rrPQ3OC7ekKz5H1rN2tTcB6Tn8OIHs1w2CNQWE+ZQXl0xugIa7BPDVW8Wk+fBsYW
	 IQUUL84G+OawRKHVQ8ZEY0DnAJ9qkFj6dcaI+SF9Tq2n5faFD9gohlhtRDPbu4Xo9HYjD
	 7mesjVthrvuz9afykxNgk8KgEIrn1Iu3yS/Kej4lUyoDOnYygd9YPhbwpyeDRTLiin5Rl
	 W+9ZotOLZ1Le6kpKGIgIRVWagL+UifFKqUmKtpiTUTurA26MgcdAHM2ewQXjeZ8zhOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMJ54LgS;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEEAD60A260D
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 19:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEEAD60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMJ54LgS
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so2994860eec.1
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 11:41:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413311; x=1797018111; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=bMJ54LgSH+OfbdlaHFP2iRgkOjeUpcdObWRv1/w27kXyA/JKIw/fhVk/9mLpMapTfW
         enZWy8v6SJtcUv0ny+jME/WrL/isOT1gxiNj3OfqT4ieuS2O2warZ9m4OyPstK1t5eNG
         qLF61JXoht1V6I7aIBvTj5N1FcVnhnjX74GR7vIyIQARFm9ZRCEhILVLL3ow3gPVYOxj
         dt7BhdgN1Smq+dS30PhsITuZ/pJC+gqayg140yG+LjKTFcHqaOe3cFGc5mcDsaNW1p6I
         RSDL1nAqG6DqJZxW2uReA3rYhFCzPskfqrDEjdbQYyo7i7+EfynlCxI2eol8bqf9jvir
         F1OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413311; x=1797018111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9htNsz4HYWT4EtAfbSPcSZWjhmwHm2qGXZMazKpuaB4=;
        b=Zl6fHHJph0agclwdEOW7MAsntTZvhSuZAM2EunE/+/QNZw4EMySa8SWVUIgmzvy+VX
         P172sYsdEQOsM7eD11vOepYAuGsu4t1vsWo8SoYu2fWXn8aG4xUDEt/q33w1nJQajieV
         y8qIqhYISafWOzKhWmF3YES6yFqqAd9zh7EEQjdqDpA9OJI4loWPMUVtHxIJAlUfN//A
         hzdu18pWVl5PIHKM7l3F5iOXV18p4gS4r2UzVwF/HJ7XftyfMWtU7w1CePJE3roleXka
         uaOi4TpaUPacsRudqbj+VvqGT6nd0omxVEn9aUBHiPKKgDrJSvTmvuc9g7CO1wianb5V
         O7sw==
X-Forwarded-Encrypted: i=1; AL+hErFkW/qfbyyZ8jzguuYxoQ7Q0myznN7cWftdMN8QBi/c9zpi6YdcG8EhIdiQsl+4XX0PWfY=@lists.linux.dev
X-Gm-Message-State: AB4q+uHj9PFe0fNzAHrLIEMjqs1XiSfU4EMKG1qS1tTtRd95n3I+4Ric
	ycAcS2vxl6SpPd/a7sWmBSwMrmXrLQy8EldNaJpshCdrZMch5lOHYCk=
X-Gm-Gg: AZFdTZfHVwUdQOZt6KuR1UP9ACfCtnwefrwplZPfiayuudQYgCAsK7fX96AvIr2UBWv
	fEeFukuZeFXS57tXAzoVDIzwBiJtLAWoLJzk5hnx4fBjkjwspKzlypTsgMAzPiRXxs0MUmXzwWO
	vtuyCOtGjulFFoN+FR4NRtlwBsEQkxMoDB/F2jd6EqjzO4SshAbr5J/He2sFsXJqXpmZz/Dp/i5
	9ydOEu/GjMgrDXz5GnDqJruJIIRS37aHRReqT4u8mZuq8SkCgTEB7ho9MPu3LX7bgogDLvxIT9C
	187Wr50JL/iEv7yHTnVK+YdTV13jD070EEF5T6dyxx8/eggpQPxXUQCiY5LqUeym8c0jyJvHXr2
	dm+aVU1v2/LQS+GBPz1acb68b2KvYYO00f+WkOUiTtX7SY5oxgZ3Ax8YxBIQUJ0SKzQfxjzuw05
	k43AiKDlFFZvqiOhKbvZrA1gf+6JpAtWodb8NfTwvurYw1TnM4LlSZ3IeDY3IvKck5xM85sD2+o
	OySYNI94JXRHdsyjrC2F011P5NG/fiE0l/+ATV8ZMcgWuOwwyB6dWctLdYxMXtcN4CyeceXpVTQ
	GL2ezVlqz6Ec+7Ko/Vg0jDdtAYFFl1wQ2TRU3x2RrLC1DuU/yZrHu7JZdcPQHQ==
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr2964192eec.11.1796413310765;
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm10733124eec.8.2026.12.04.11.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:41:50 -0800 (PST)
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
	dev@deq.rocks,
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
	linux-kernel@vger.kernel.org,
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
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 10/14] power/supply: add support for x86 macs in macsmc-power
Date: Fri,  4 Dec 2026 14:41:35 -0500
Message-ID: <20261204194135.2846-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
References: <F379E15F-8BD2-4F94-AF34-06FA7670B238@chaosmail.tech>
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

> I do not see a dependency on CONFIG_ACPI. And it should not have one
> anyway, AS does not need ACPI.

I agree that AS does not require ACPI for anything but
Intel macs require it for adapter interrupts so i will
just guard it using CONFIG_MACSMC_ACPI.

> Is Apple actually using every single one of those formats?

Yes, most of these formats are used by very old Intel Macs (pre-2015).

