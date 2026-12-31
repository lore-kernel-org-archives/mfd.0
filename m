Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723957;
	b=RA1hEQesukzkY4cBL3byf+p7hFC4pekBjwUxO93zITJpYhnqeXz/zRUGC6FpJFlbX9l3
	 MNoCZWuLvlxxqwSHMK9wGzlYliGPdMwG/qJaLxpCClYFEO+uXupMhKafS+0mfK8NPXLK0
	 EKz4fmB5IaQ95Avku+5wbCbm4NVstBQpizkyzqMFRatAmXBp7Nqe7khzo7A8kktOmIxMI
	 t/ZA+5I2itNLwfeIm3ak6q61tFO7L7VuYMq5vbeVzmH8D020iJWhpmn0b0lWJMzO18azK
	 Jw+H2WvwalyucluSo5Rn8mZ02ppZb0e4NXtb1LIUiB34T5bMwEEFm++bXAqIOeUHOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Hjb9FgoAIibpbgAynk0tK6d4rPqTswVK5pKD9kB3At4=;
	b=OXT9+q7yZJyVLvz3pg02hEA3Vtn2WUa2cHzLG/9IKGr9vmxhV0osIiArxj6UaXCnLdIY
	 SnlxSzbD/cnL+dta3hKy4y4hpb07lh1sXp4TvOVcb+nKR0aWxTSERYJG9imhnqWesE9Nt
	 KoepZ1AO2OKyXP3LMMQdyzDTbrPVU0dd4BUudRxHMjn7SV4DVLfslc0WNS3jAOwP9yCY8
	 GZ/pgHdZLokC309JeyjKjEkJkb6Wl8b+uv/w8H9js8XkhJX5vGjtHDnguIR7glUNunPr4
	 6/51/b/7SxjDfuKHjHbVyuvJRJxZvNln2hpBu4aWA0EMKn3AJiYRoqOG2hF3OdPXO+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDAOFCpB;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A9B606A683
	for <mfd@lists.linux.dev>; Thu, 31 Dec 2026 13:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A9B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=EDAOFCpB
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 13E50E83507;
	Thu, 31 Dec 2026 14:32:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798723949;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Hjb9FgoAIibpbgAynk0tK6d4rPqTswVK5pKD9kB3At4=;
	b=EDAOFCpBi01ArsVwZZ1gfdEAMHZ94ew3hfiBXlP7t27RZ9cfentr7MlrVlrAs92MDLqpol
	AyLsSy4MmgqZ7fBqDhkKCd1dco1j6wUgbWG9Mnm7bvu2fu7SdFN+u+CW0TbAcRSIHaFOtS
	UBo8ut4A1VKEudrnfZXsuJAccPv3vabVHgq53S0o9f59KVgwGyKErXvUZFxFJPq/oN7d1s
	ikKPIOLsLgJs8+2gMa+R46GrXj6ziX2Or5pCy9G1716vnVRkQ+s/F1ti9UC2S2Sme48+80
	Ms8PdDlwNFaCyKUyylwr4lkUDAvp5tVL/fZ1haZn9ApaxHk664InlASaz7uEOQ==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id vUPA_NCrM2Oz; Thu, 31 Dec 2026 14:32:29 +0100 (CET)
Received: from p14sgen5.lanhh (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Thu, 31 Dec 2026 14:32:28 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Lee Jones <lee@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Manuel Stocker <mensi@mensi.ch>,
	Bevan Weiss <bevan.weiss@gmail.com>,
	Markus Stockhausen <markus.stockhausen@gmx.de>,
	Jonas Jelonek <jelonek.jonas@gmail.com>,
	mfd@lists.linux.dev,
	linux-watchdog@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: vendor-prefixes: Add Hasivo
Date: Thu, 31 Dec 2026 14:32:22 +0100
Message-ID: <20261231133222.2074014-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231-famous-fictional-rhino-6d0eb3@quoll>
References: <20261231-famous-fictional-rhino-6d0eb3@quoll>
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

On Thu, Dec 31, 2026 at 11:38:33AM +0100, Krzysztof Kozlowski wrote:
> It seems there are multiple Hasivo entities, so which one is this? Also
> multiple domains like u-hasivo.com, hasivo.com etc...

It is Sichuan Hasivo Electronics Co., Ltd. hasivo.com, u-hasivo.com and
hasivopoe.com all belong to this one company. I will use the full name
in v2 and say so in the commit message.

Carlo
