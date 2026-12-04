Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=uZZh8p/sjeSr7I2MGrPtAtLUobehbVYPoZS5T1r53ANkdpzc1cuxaBdrIVBholRtnhHX
	 5y9WsltFBQz2JvXXZOvOw1H/JkbqqZnAtLLkd7VcLDCij3HiO/lMKFXLbOGd3aOdagfQn
	 zEnhxejyBGAVEiJXJVpENXYVCeE+Yk1BraquiVgkrDgwQlHY0A0Q6lQBAsLuGibTVQ/ry
	 Aj9D1zDfmHE/Eb77igNjbMczwE5I6gv92J5Zv8iJ2+pZ4EMs6Hkps04sRzukUFwQOvaAK
	 Wii9Nm0jtove143jxCKDPKYpFYvk2HdJOBpC9zhTMxNGO1dIxzJLYmJYd6gdqL03DhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=JH4fVVAsgXugBHljFxcdKbPHhE1C/ncMZUKaJ8bp6DK63ejw7bf7WSjVoacsjQ5L7TPk
	 qvn0ecGM40dRGztp1Zm2Pw1dPLz529+1BCBRWvBPRmislbuczkmzEqo8huTwZHK9jWtQ0
	 zWe6oH2apjLhlwfKdIK+JUEyiCETIwvG/YI5bQT8kt/pYps5Deqwh2xNK+zuH3kKIL/js
	 TfhA9eRYhLmJ2ogQXbWoLKYf2JFYi7xrGqP+tbnUZLEYWohr09jJEyXhk+lBfljhfMaTN
	 bJGU+CBTz+gq4PXDEF1jVCrOy8uxdDxznhqiIxaiuhOYkUvXLf9Fh3ce5/FSgbsD1lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpuvGiiu;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8CD606A322
	for <mfd@lists.linux.dev>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpuvGiiu
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso1723205eec.0
        for <mfd@lists.linux.dev>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=xpuvGiiuGQWoFE6dAbFmQsXHrhTyKd49MFyK2t1yqgVI3B9EcEVuL1g5IJqVVUYfJT
         TWif3vTsydacQxwMccO4HgiLSwfTPzBWkEZXiuD94W17aZf464C9QvRuQ+Cv5+KKk2If
         /aLAJf+ejZzFmPcWIgt3VxzR/Cmh5+tKpGyyhM2dtgUpodIMr6Y0FoV+PmAhGCiSG6pK
         zPvH9LFDEA0Hi4Dd2rW6Pa0TqK4qPTgzYcWpPqkyPkUZeTif1A0roM47HFqcPKdRCXo6
         wRR2ckHbuNVRJdmXTX3OxiIu4PVqOTF+FhY8/IPP3QNkZ6Db+MYx5wAtv9ysq58RV/Dr
         aMJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=WccS4IAE7iq8itaQebYcVvJJsWgDDxals1hIH1oOW7x6F5sUSK392AjjBj9mNRIC3f
         sDPBWjrrn7J77ZNJDrO1PDntWSmY3SnNsqU+rWRcLr+vAt57qvYOeETxNchFYkPwn71v
         vxd3o1KRVcPhkIpFIbE59l2TB3oB4jC14TJFeaenz8MllrfzgFvHPd7fQhcuFZJ8N6BE
         FD0yn3v1UP/COQP+uWGGwY905kIRVbRNQSa6RR/Cgrw/GgjWxGUTB3I7qW15LXonzPk0
         uOiwnGcZ5qlWHMUUWkAXMlyuoTnkcCIRX+Yq/hx8yUe0/3gk2pnbcVVJBPtxCHtiYuNe
         x1Cw==
X-Forwarded-Encrypted: i=1; AL+hErFdWMARl6LlJdDRLVT+QwLVHR0E/O1g0ixZry0utCg4iuP585qVsnLG2H/AcNAxlyeduw4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfCM69bXDLc42/FBjQQzpO4oaVfBLhkxijIXhRnkf2CR8JYH9S
	+xdoe1MGYr+4GyA9n/LjI3ohAFBhxmpUDN/3j5YE0gOTarMpR0PLFgU=
X-Gm-Gg: AZFdTZdOND4J+24q+ql08HxKqKDdS23EsiXvegAuKMJdeGPvHvWmDpMEZ+bwnfKqvX/
	CCR0j4kdhNn+tq5gZWkicq25Ex3eKemSzioMramckf0tdIsPFeebE2jcTgCSxYv1xwf5CTND7C/
	3LEZLRw6ELg/uid5OTNqcEpjXeskuuqvegVEhYF8MWc2tj+tomS8mi2goDnv5keoRgwWlRqdj8F
	wLZzSQGjBP9fseYooovgtibHNKkbW79WbiyDP8NenLygjwn6jCxMyB01pGiqKXlBeEX/k2oLcdj
	UAHpJAtGE44KU00ACHwrzFweTE2IfNl/uytH14V1fJ0AuvopM+x1imQD+KIIrXOfd0ny908Aj+h
	pTl1q7khghaOCrYNM4ToOGgvbEelS8FeL01AJNakOwY+i0zq7ih3rqink6ITaAAaLQf8Y66ajBX
	yX9Oj+Q8JhAsK0yNKozXJGxsk5GF9zJzAz3iCk6CAFDmuCAyCplhbJY6aIPeGnCkDSr4bqKJFiI
	1Zq6MDsAxdSI1jyOauCl5zsQtu/DXV5pmIuawDjlF/pHD8spJcAbslKnrfC8ie9MTKfau/VmPvj
	XGzGeGnAgbxbxbKfT94jUjPig60oSoLiX217NpPND64uJEIi217U+QQAeLdy/Q==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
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
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
