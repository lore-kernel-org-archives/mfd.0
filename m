Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948633;
	b=rO5/wpXoHCZglw8qltNO5COikx3oCpyJH2I/AWOMtfplI3wbnBEU9UnJIv2Ix3gTj85Y
	 ecjKEfS4GDWNIGaLkjTeql/pC1k+iPI39tjx3T5h8AGDbomd96AVx/oqWe20TCOMV+ICa
	 HETHwaIDfu2Az5yzFOLYd37+2Bims0ct3bT5F61Xhs6zL921EgAxWqBUeoQgpcjDYjiPT
	 /DPnoy9ZmXhSg+V+mysO/xz++jeKXQIwmcWDTkaw8PzoD3wabFAjM/yixtIlGQ4DrlE7d
	 JsKtd9mGi4qahs89U62EFJa2D5MOqpQ4T1cPtlaoAkpXtK/MR8MadgvCtGn/nzVZxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
	b=UCimKr+0Ukj5TYgLhnS6CGtsFp2Sj2EgKVg9UXrRSsWOB0wVILt1sxskSnp90AxAevaE
	 pTbWT7cTkMs3/aQ+2fQCLusR2XW77nfh5evnOFPAA5Cf9IGoMmAjeczucodI79P1yDSFb
	 wlbAmyFGaXyFMyVp+WiAL/4ND5mqxq/eQ066z3xiKlIvKaRg1hTSEuJK4wqISEn9u6qwg
	 uA7sCGZS+yEo88CrjbTDtppTHi/ozNfp08AJGIUDVlLod5X15vG3m6MOULxvh87wysqL6
	 kAdtxxnnrfu2DjV0lvRZ6qSGl8uZUj1hX7hT+I9QIIxOfxFdrmuZkpZeAD6kcr51JvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsdatBEP;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABBD3606A327
	for <mfd@lists.linux.dev>; Fri, 11 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABBD3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsdatBEP
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so1632821fa.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796948631; x=1797553431; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=NsdatBEPT57u18st6sToweJW7vc6pd/pMk9Fs+G7En4NecTgnGHvq0fRrvjqv9pqDF
         cxVZt/psbVXIaOth2aqZ7zgWjwpu3X3/R02KM5594bLVjSV7vVm0W6bEyJ0kDTGs+owv
         bx55ae61rCd1aGYCNBegSuIk4kjimnauuxlF+Ka/+kIJcbBEC7nbKIHbO2dK1WKRzS5N
         5Ahy4pjTJOwJRSFQeOxmOTNjQXD27yL5El968/BzmrSgPBdgwfdFFb/BQaejbceiIJaG
         3AXOcGv/XxTLH8Xi2R/PiQUfZoGcxO667Xbb/bY44GHkJ19S4pF/qIm6CM4oKQ6GmnYo
         pyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948631; x=1797553431;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=70o3zHYf4fE3JGDxbJ9MBLw3mRsMrHJFDBkB9hIMBmU=;
        b=seOHerH9uRoJ9i0e6Y27l94RB5ZsYdYkCECnDi2Z17cWoAa+FOjUCPzkLbsJH6cDUv
         /rLcufSv5Fn56BfZ580Q7hjw8K0dagR5/EIe1bZfqT8AKzmmrfEq1SkJfAtSp7Svb1v6
         R2F6byAka/94L1XKH8VZb22DOFD4xrTJHxzLfDM57gtb28M2tWvMGVioO2PPpNbkBNoy
         HclHW9g6iOrit01VXsqY/uDPmG6pV+ZtwocGT8SE6E7Kh0fWoUpB0HkfHWw2dwXqbSiO
         9X21sh+0jqfEI9EMxs/yQaIJQOn43pIhl5EOiE9zMeBO67EtJsFk0qHDZJzzMkd5t08M
         DKjA==
X-Forwarded-Encrypted: i=1; AL+hErEOz/Ez6L/EdzgNrIZ4ySxdGRaydYoFhh18DaZ58dVDdgRlyL7xkrR0155zin6SVo3xXTY=@lists.linux.dev
X-Gm-Message-State: AB4q+uFuaIVPN1/X+2LK+rLSLCAPhRa7sUZUGLHHALv+4/dwUBBBE1O9
	k6YR8T0xfZLOMyfwmMklJbE7f1z/GCGYaurleOsEa6/7+KcDun/WsMh2
X-Gm-Gg: AZFdTZd0RjaQ4iJ1J4eQZnR2BI/Gl/VoaoTD2tRh4Frppsj4eqodtH2Q427NJY6I+nK
	5+uYZu5qBOq+b7iGKwsKeGjoDNZSW4O2+Riz3bKnVza2IH9SOk/CxHH810nED7NCYZf1LUTEqXr
	Li1XeqSqu8q7yOXN4DNS1lsjgx/+zUWCdTEdeldv4XrwfV1fZ7DfvXRrbCLs2TMgzwKNHN5YDDP
	MU6F2XxArsNoUYDDDWLLkdxY96JQQnCVn/wu4krAigUdHeodtOrO84EVFBZOx/09aAymHqci3Lf
	JKIgrM5xcpgyc08UicaZcdiAKqI8RLKj3EbKTQiNpv1I0L7Ubi7ZD3PVipflhj9eMSIQjtM8bkz
	El/ePrbkm6c/HzWD9IVlyWozQ1PTt0DXpfxMz4AA+AKy8J13MU1iWXoZHIAbsHkommdXzxZ+XHM
	aECb4y9mKNAhVvhLxxTt6x9jQL2RtB7yf3V+cyPW0fRM7y5+hOF/30cZiPFYaU/mQ6y7+GK98Fe
	wWAf6IvZtdiMdO9zEPx/nn5b5rcOix/xsxu3ZidfG9KHDBpMqR97oIaoFvAd/D8atJvWZudY9Cx
	JXqMNra6jMbu4cZNqrul8vS2OPHAHDDTrwPYwJKohHZqDFUN275t0pNH7sAiSE0znGRYt2M6rtX
	elOQCrCrQr8GYTrPNEsw+X1hlKwdMa33U3Xj0BI/+4ERolNqP3DxsrUz7gwNaHE7FUGzJBFIMVl
	ur9c0deID6CUt/3ww5vp0d7YfkyCpvDp0=
X-Received: by 2002:a05:651c:31ce:b0:3ab:40b1:c4a4 with SMTP id 38308e7fff4ca-3b3031bc872mr97971fa.14.1796948630534;
        Thu, 10 Dec 2026 16:23:50 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2930e2757sm1852271fa.34.2026.12.10.16.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:23:49 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Fri, 11 Dec 2026 02:23:34 +0200
Message-ID: <20261211002334.666238-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> This series adds basic USB Type-C support for 1st gen devices, covering
> configurations that do not require VBUS power (e.g. devices using
> externally powered docks).

I tested patches 1-7 on the Xiaomi Mi 9 SE (SDM712, PM660), on 7.3.7,
with a board DT of my own: sink only, data role device, sink PDOs of
5 V and 9 V at 3 A, and the PD PHY supplied from L7B as on the stock
firmware.

- With a PD charger offering 5-20 V at 3 A and PPS, TCPM requested the
  9 V 3 A PDO and reached SNK_READY within half a second, and the
  Discover Identity AMS completed. Sink PDOs of 9 V 2 A and 9 V 1.2 A
  gave contracts of 2 A and 1.2 A. Repeated plugging and unplugging
  over several hours of charger tests caused no trouble.
- On a PC port without PD, TCPM went through the soft and hard resets
  to SNK_READY at 5 V, and the USB peripheral kept working.
- On this board USBIN_ADAPTER_ALLOW_CFG already reads 5 V to 9 V
  (qcom_smbx doesn't write it), so the 9 V PDO needed no charger change.

Tested-by: Andrey Derkach <gabin278@gmail.com> # Xiaomi Mi 9 SE (PM660), patches 1-7

Two things I saw that may help with the qcom_smbx overlap discussed in
this thread:

The qcom_smbx init sequence clears the power role command bits of
TYPE_C_INTRPT_ENB_SOFTWARE_CTRL (0x1368), which the gen1 backend sets.
The built-in charger normally probes long before the port, but in my
setup it takes the port's power supply as its supplier (for the PD
contract's current), so it probed right after the port registered. Its
init then undid TCPM's CC open during the port reset: CC came back
100 ms into PORT_RESET_WAIT_OFF. TCPM recovered when it started
toggling, but it's one more reason to move that write to the Type-C
driver, as you suggested.

TCPM's port reset at registration opens CC (TYPEC_DISABLE_CMD) for about
a second, and the PM660 starts its BC1.2 detection (APSD) over on
re-attach: TYPE_C_CFG reads 0xc8 here, so APSD_START_ON_CC and
WAIT_FOR_APSD are set, though not by qcom_smbx. On a PC port a
detection then takes about 1.4 s. qcom_smbx reruns APSD every 1.3 s
while it isn't done, so when its status work runs in that window, as it
did when the charger probed right after the port, the detection never
finishes: usb_type returns -EAGAIN and the input current limit stays at
500 mA. That one is for qcom_smbx rather than this series.

Thanks,
Andrey
