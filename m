Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920510;
	b=0qnOIu6nU0PZwxUOaLJbysdYCmjcYxrK940x7HRHPk/LpKc3XCE7VqYk/R0TuEdbLKdg
	 uYND+uPJk4YJCJItxAqgmbGvBcJhB1CDjRwmQG1d7zGYPGpSQxoW1gyTApX7xxMS9G4K4
	 Vm+xgncfwYBi3V7cpvpbvhiQPpgQF7yjruxe2P7ghwAmnLIFbhRL74e0JXszP8aOOZFXD
	 M+h+NRgML4bju0O4FW+5GqK4DwFZxJTmJYBNHya/BwdjaO5AQwOzkK/BuYNGNQlVrh/qp
	 C8d0c60Zki+KhAxDITbqdkpkIPFofKsnLpfIkxHVrLPmrFqwmPG9AXgtSG3I6IJRybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
	b=yxSTUh5mrEw7Y58Ec7GyOLOS5rmLGAEhD+dF1WWknWYaJjlEn1n8uLFd0wDCH6rcIRKi
	 UvN8EHWs7gzu1YgrrpC3T7rGuTsqiatDGle6Kp9DaolkDLWHQyCPsfdPJdj8Nt043ODRz
	 8Satjk01iqDvndQYuq6TDhfd6kHL8E9pj9sufGGu6m6PCxUcUaB51XdkxqzagUPYDG5lg
	 xMGGq6S6XxUmVhEbHF+jIbg0s8XbowdO1q84gPg/4aTCdJnZwP/sar9SvmCOnZYphIAzN
	 QqaBoqfREBqj8BCTFkmXF/QgjVyXyVexZ5Bzx83bhrhmAHbFldtaslVZrSuGUza6ZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfNVY9ff;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2108606A33B
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2108606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfNVY9ff
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-389abda70cbso3150670eec.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 08:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920509; x=1797525309; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=OfNVY9ffue1Y9KJrc5OuPef/FKnz2C4LZXJ9v0lIhgB2q20/IwY4Oy4Ula6YVdWBFo
         ag/eRc5WS8hv7pHfibCZlmFFOXQ0NlCleUoW9xKgYRyd1fttrSdjD7UmNDw4FYw+yADT
         SHHARHm5RbCjLtjWjHlIoWnn/XvcQ4iDPZL4hd7bnEsDxS9tRcXg7bXAag3uPx3yAteC
         HyMwCfRvcbY37W61D9I4o+vQz+QfBqzSRxHg4i4iYDIMQsznngL0CtYiEg7SuPqhVMvG
         Qcrom7VXsbrQn6iHIgz1msBiOWYbm6NFQ20FWiB9V03t+SlPa5I7cJ5rpFqDW/IWLQIk
         /V/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920509; x=1797525309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=W3VLByn8ZDgSuoAZBhsib1y1hpM0jgWNdx9y5WaGLKpuGzjg/yA5y6fuNxlYd7u7LD
         O2xlCi7nPL+p9ChYpi73SUHs/OTvjxrnbPoYnjVIjRPl6J2e1CtuAtpgGA1CVpitDi9C
         ZU/k7LqoYZhmoezCQdDr5Re480w3rIQ8tUIW9VYuXv3RDT7O8qOpNXS+QZ/fowUePcN7
         EZ2oIcJzXG2jsGNTS0/zSd/bdy1D23Cie9J/2WiyuWxnMb400R4AQWCMheT01aXju/D2
         vELO/9h73SIBRnNcH2x2m4DcpANpEMm1pRJvnifBNDUzQHhdVMy5dORLKNz6WatHTwSS
         YTmA==
X-Forwarded-Encrypted: i=1; AL+hErHY8cPzbzUQBJDAHVINORjeUT52zQODmf9YzYKOC6y2ezSxvBa+LYqsEfMStu1wAunoaD0=@lists.linux.dev
X-Gm-Message-State: AB4q+uFLnji6GyVFr+qxkVxywnd5MnEbv/CxZCV/4VDxhgbVNBP1gOyo
	3Ywcl7IyZ38lZnhpLcY4uMeJElScU53FZ1HxTOQdr/qZrGherkw16/e6
X-Gm-Gg: AZFdTZcxGRBYSWr8NmpJZHGV/urVijGUqS/ONthVMwJu3Qjj0V00dl33C4N+a1aT30a
	OmLQrDlslt2e/x6+Op+uVHTOSj7Il9ddbMi3FxxWRpKF6qjE5YqJKOka8PqeQOw3NOuSmtyHpxk
	t1SZJTNE4fDMKqLcXJH19F1iFDKA+JlT4LYIo2wHH5oZ/H0To/7Hup19Fa61N8rLE/hARp8L+Tt
	CndxdvvWQ80wBS8NmJho9CzZxgiEquWjM6/z7SfqiwrLA5qkds/spUqfhEvyd9XXQ2K7ZaACON8
	UDuMdgyc0xln1g/kXDGc9tTo0lI+0zaLAtu6aTbkXJsgihbZdLMCk8MEb+Enj54x8N0qStrC47p
	Ig4KmCFdmYuB8wLvaaZYS4QME0331DoGd+GSFqQSmcdsp8sx5Y9Pi/Z08yOrrB4vfTTBzNgbFEn
	Z6Yp+htcXcC2CL+52E1yv9jBVT3AfgwxZMI80m5KG/IMxrRB6O9TxngKF0qVTi0NJtMQqDVHNY9
	8gd6PFvNDs1dcDqKTvyPOlHwh7JvR3N+5XYvh2IsuxQlae7AgQ1rQmPM9+MtyFiRj+bHg2+azd7
	GwsfsndvzNz4kgHU714s8H/nrbqLvkQCakcmQi31R9FRR9nrbsBjHM0TPDrra7Y425ESIL5wzog
	=
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr6375682eec.8.1796920508852;
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 16:34:48 +0000
Message-ID: <20261210163450.1573095-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-8-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-8-jerrysteve1101@gmail.com>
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

On Thursday, 10 December 2026, Jun Yan wrote:
> Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.

Tested on an RK3588 laptop whose charger is described as "ti,bq25703a"
(an SC8886, per its vendor device tree), on 7.4-rc6 with this series
and CONFIG_CHARGER_BQ257XX=m: the charger module loads by itself
through the platform:bq257xx-charger modalias, with nothing in
modules-load.d, and reports what it did before
(constant_charge_voltage_max 8688000, constant_charge_current_max
2496000, input_current_limit 3000000, charging). We had carried a
MODULE_ALIAS() patch for the same thing, as the module didn't load
without it; it is reverted for this test.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

8/8 isn't covered: CONFIG_REGULATOR_BQ257XX is not set in this config.

Thanks,
Weihong
