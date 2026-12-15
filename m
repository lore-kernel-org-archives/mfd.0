Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351062;
	b=zunDYtZIf6XngydrBa5GYOQvx6GRiWMUeFy0xXgNaYDZ63N26kzUD3l34bQcqZG8/CZA
	 q6PPNO24hE6x/0Z9wJ9PSCqeaXClhfbyAXQ5pTkQN3Utzz3KnIDEt8srfWRoX8eiwN4bf
	 6hLmSijsJmAT2m9bisFAKGRqzMVQ8ziH46Teu7pftgFdTy4KhnPZKpFZ+OX+EcfwJqjsK
	 aBD0+C8vBmBxe7maLBfRB0Mob4y4NmpCG7tmRN5GkqQsmjgIhUeTc1ceJqvxk40idn9zj
	 zvSiY0LKds3NJlDcudBTKTu9M9jEWh2Dt2WpIHFHAgMZtSPdWP703+0gbHOjO3NUy0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
	b=hEkh2fZJnYfegAM0OCE8s2w0h/7i+1bCebqktSyzY0eMWGcahi9lS4Tngk9XVZTwWSvA
	 OixFwmIy/IKK7CzVffSY0n75ZLhtn8ay0Aeghn/wxSSYEVXQHCdJD6XgMm+6nXRpA3vKT
	 QvYHb6DYXOx2rBjZp4IHg1KO90+9tfUlkCP2op2PP9eWzlcWJyRiKBdwNiIBqiCikpcby
	 IXqEAYwsv2ts3B7/BrA3rsPYv47N/BasjGmA2vHbmn43jyfe1S8YRPu+vwV1llscxVgNn
	 UAP0/iB2FQo+sU0AqhGU82gVmfOHBtUYhElbCGMgWh34AOaLw3hZf+TzciaL7QcJUdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQxn6mZg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59242606A334
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 16:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59242606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQxn6mZg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so1306431eec.1
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 08:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351060; x=1797955860; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=rQxn6mZgY4or+a3exJyENgvULj1xisS2Ntm+FkgLcYBwkog1c232/EPDm2EUHZydEe
         RX8vprLa1Rj+jf6Gvh5OrJH3qs7CgoD7a9Up1EwNSmDLHzeHMp8LgVidlFdDw1OJFF9p
         rX5Q8r8uqGtm5GVC0pmlVOxgMiKLwIDNY+Es7OEM+682x4w/nhUC+vgeG8uiG6qxSW6F
         9qDJYru5WTzAvXe2TCAR7wk5IZKGd97fq6tbuf3X3wUZLDucT9qlepc0MAiFu8Edp44u
         YfdCZpvNSJecriDTg5Kdnz5Uurg36VpHaxyy+oIQNpjPiMSUvS1npiSACvpLQOsbm6A2
         A9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351060; x=1797955860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=VwkCZeIpo8vWFGg0Pm5Dkw6AMSaN/Wk/pBF34wgXKbuxrZtKftDKFQ1rwj3SDq/IyK
         CS3iYEGia0wDNrBxF2s5LYscuFD6HEISpNSRZcNkbU0v1WyvvIGocEOwtbcTd5irlV8W
         Z+XO0Sf13xec5qUPxaVqr03Ipph1DErgotCeNTD135kqr/J2t5SBsfv6jVk7UHZPS+ZP
         U0FYD7rlq0wUtwN5l7YvUNonAclU5U5UI9YRk6g3nfFWYvtxDxvxifbLJ75M+YpAezse
         IHrDHVZHJb/4TOG4vlL3Dil0t9mG+oQm/Dq9xq9NgdbaNXFzEAljmiNojvnwb1gueO0Q
         4lYA==
X-Forwarded-Encrypted: i=1; AL+hErFaolCMo7dmMftofZzmxWizL9ar9Vqb8/qYMdaWPVx9QqvfPOt3of6xjwKFcZ9QFNe6kvk=@lists.linux.dev
X-Gm-Message-State: AB4q+uHulCm9cxPuGujq8W8UGOvEICdeTFaHXT32Bn6hzNFO0r5+nzTX
	T0zKGBO1QDCNLMPmJdgfUAnMlnd/TmFoV2msQEZGWbNL7/2ntSQ1qaZV
X-Gm-Gg: AZFdTZctDUjZgy3hDPpj0o4qe3fIiIc3tZxvZSO8LmHUrHtsCabqLNlPQozzUtFPl3y
	1x1iAKdPMANTKY/qlEM6hx2Gd2LBXMfI1/w1R4WPATxP2/czJURVhfxr34y07/s4Uj7oA/a0JAw
	T5MgqVfAV+j6o7zrbh1FUig0O3td3rAtjqpcyxfLvYAf/24DjAO0ivyYe2totwhowFrJAc1QEra
	LP71o3p8P7uMCWF6k0/inHofvnC9OTny3eGgH0XLAA7EfgudSTDiEOGH0maYcK7GFZiNroqHj/c
	tuzP4On11PKJWtQLCVF/Ks94iSg9Aawltw3w4w0NyFnt6cUjFVNb7jGog4p2vfGS3FSwcw+silo
	WH1C24BqFhdCut+jaoF/ODMVJs+Z1KuwvqQhf5PWxz5pfotIkL+Av8L46upQMxcOISj8IRWpvNG
	yiss4JHSfXzZtoMxvqJlgfmx3KusaBulAj22Dfa969cXSMxKY5B1PzxO6HE+XBpuV+lRdDa6v9k
	T37zPg5TIkku55Opl0qIzMjsUslEebLjnKkTLC6Aatf0VpHsH/fhWpP3E/XEIt9pM1p6I64buRJ
	Ja4ocrePv1H0YGky4Aj3h5TT967IvtlD8HA5EWffSpNbryTPqizstYPN9U9J9+yw/aqRQn39NIk
	=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr14019120eec.21.1797351060483;
        Tue, 15 Dec 2026 08:11:00 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:57 -0800 (PST)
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
Subject: Re: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 16:10:18 +0000
Message-ID: <20261215161023.2055073-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-7-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-7-jerrysteve1101@gmail.com>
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

Tested v3 on the RK3588 laptop with the SC8886 (manufacturer ID 0x01,
device ID 0x66), on 7.4-rc6 plus the laptop's own patches. 6/8 needed
its context fixed by hand: 7.4-rc6 still has positional i2c_device_id
entries and {} terminators in both tables, where your base has
designated initializers and { }. Your + lines applied unchanged.
Our own module-alias patch for bq257xx_charger, which 7/8 replaces, was
reverted. REGULATOR_BQ257XX built as a module; the devicetree has no
regulators node.

With "southchip,sc8886":
- The new ID check passes (0x01/0x66), bq257xx binds, and the charger
  reports "Southchip Semiconductor".
- Charging works as before. Power came from a 5 V USB-C port (no PD
  contract) with the DC jack unplugged: online, Charging, 0.19-0.26 A
  into the battery. The limits read as before (2.496 A charge, 3 A
  input), but charging at those currents was not tried.
- The charge voltage register went from 0x21f0 to 0x21f8: 8696 mV,
  the nearest step below the battery's 8.70 V, where the bq25703a
  layout stopped at 8688 mV.
- The charger and regulator modules autoload.

With "ti,bq25703a" the charger reads the same values as before the
series (Texas Instruments, 8688 mV).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
