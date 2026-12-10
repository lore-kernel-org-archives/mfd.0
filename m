Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937020;
	b=FRx8LF1qx4g6Gw0Y0vm+6U3S1N0ET2ETMR3YDNRCFmpUVpd674ImhvbC2CrpCCZZ5U8/
	 GwgCrSNxyxkwzbAkQE4T6riRtDAD1toIogeJ4j4KC7DT5R5UND+5z0zt9fOQggTYClBUO
	 UJxc5jWRUK/l3t9mzRuXimmCpMjyuvNSD6Lkk+pxH7B+ltY9w7kJp/ArB7HNzxienJyW3
	 54GP8OWeQD7/R4hV9F04WJbFAYb4X8r/YjkAHJ1kPBwAZM21HctOHElneouGdPrj6PC+5
	 UEjcm+6UlRLlZmSOvhfkhxu3txGQ/a0mNovhgSsSNQ1Nw3RQWY6PolDgR6uDPvVB0KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
	b=R2mJLVb/MQYOZn2wL80MRO+gg4kdOYRLMTgP89cbwEt7rHQfPskb5OjQJy0KUiRSDDY7
	 q7gpX/sGgIcbx7WhKR4eWGUqHWo9Aqs8zLN1s1KjlpYPgik+o5g7Db1pcBSTfVbhzClY9
	 jGZL+AKLtpE49FK3sGENwphjqz9enVG6L/stRBVmrnaJiPQkfKKoXeKh1dkY0mVzPJCQC
	 WOetQhsjefT38T01IXXrYB9uOOs9ssnJhZn7QEbEvBrKK4Y5Wm85jZ44xfwXJKxXAjvvc
	 Sfd96o7slAnfJm4kH9W+s6L5ctB+dVsVMTEsCS9XZYvQcI1mH2eFUc9BUbP6jKTgcyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xHLu/bxX";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85138606A330
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85138606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHLu/bxX
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3ace304021eso314821fa.2
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 13:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937019; cv=none;
        d=google.com; s=arc-20260327;
        b=lcu0SGZytAzxKu8unCTKdXQS2WOG/kgWPad0KexRxD6Mnc66pIkJp0YZkBGFCOhSkH
         7YamJI93g270DkIXQxi57iN1bZhaUCj1dQzTpIrpUJM6q/xxwFWPTWGTSCegexZaJ8lk
         XEMosdlonURcqqCnHHSLKwyJ/Sg3ztL7Ne8qAt27Sf99HLGnUUmEjQ4+Va2ogv5PsCnQ
         /234zIXwBoRgXdswyaTzOxBCEDYPq7T+/YxYH/FKOHc+KF/dZVcM8RCljHhh9NejRugF
         7f9g/U0MgCXFgZX1tcD4dFJfxQgsIdRjKgjyPfgMREEhKpqvCmHAdAEo2cpiN7ijtLOA
         okDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        fh=0ZTwXzlE9OvPKWmaoY+Di/fNJz1mZejfmFq1dq8Fw0g=;
        b=gUxeEGHpd2yDlsPUeZMNet1ykmZ2MApO1tDBionrT/lA3upf6Gb77a9R7TzyC4vKnS
         LSFV+kEJa8SKw+5N5YKQGqTbCoMiJqR0RSIX/ru1IEzo6soJzxvkjLVFb2o7Eanru6Xl
         GQm3VWJcuDM5tvqe2M49OFY7lwi42FwY/hiJiKkHg2uHoLOhtXSwCdCAxLIBaT1rbrG7
         tqLugiSAgCMnDdhevF0nhx+6vlXfvyJpGTHhQnw/jtRtHNir/5sgTUecj3Jh1MSFkZmf
         Y4p+2udn4UdnP8lEBu9NH7l2dlw8sLUKLfcb5ru1wAN0tP/vlPg+uzy0q1JkTk6wyCdm
         LhOA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937019; x=1797541819; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=xHLu/bxXsMbToNhOjHN3DWU/zeFZcxy++9fR7IQmSYA3JIw6IQPdbhJI0ejan2LJeg
         7ynTusRznUlBYc9BL1BgHkLcKURTK7azC/dKt/TMv6HWcM+afOVvH6vZFzged18whdad
         r/MYPH5Ofk9JA42+MY5hdLS52SZ/qXqG0F6ZBPdWIGPZudmTHpJAC/XYpbWypshEazFV
         l7wFyQjLkC1ii+WsEpG/A1ZzjvlxGewwsGnDUXQ1yanTdYk8I0nOYBE2cblWFHvtWVnE
         4Ue8Ts/mXdDKXv04MzJI00xOHh6WThWio/UoRLmLWlL1yzh62nCZUKkNkskDgxRPY0I5
         TcYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937019; x=1797541819;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=jRPC/2vO6WD1LRNH7EryRNiT0CYrm4EInU0JkpUfMT9EFOeJ+x2fkSzNKu2GRGH8Me
         q9voTUnyot8VnRYuInwApYvk2mqmcbIx03+8c5Ej+5G02BBoJNGY+S9Wzye+5hLomP1H
         ujDC/rZ8+uOmjwcbrKVIZ6DRNJRt8QIjKdl1EL0Hly/Pq1Jxsde4FmUjDLqOICr6d3x4
         cx1/APknga6yxttRkofYMdLDYfMRvVWPmiE79MJo3DefFPjL/4YCde7MLHDjHFqbc+6L
         7bJLD+kHYPBWulFfrDXJogB9aDS4WfSQx6lZXq1trMyeq6kLAAcBZ+PdaI/CVTFZHlOJ
         cmEg==
X-Forwarded-Encrypted: i=1; AL+hErGLs7AeUfoHhB/2vUQ4o1VxWl2F2Aw0ASUje4BUR5EzkmBIY5vD1zCTbqhKC9qL1frgXc0=@lists.linux.dev
X-Gm-Message-State: AB4q+uED/Z7/Rw1KjOBtu5p6ifXjay/NUhzcODPkrO8J2G8NadNVMSK8
	NvsaD++m1eMHI3DiQlSIfurMI7UtYOS/3hyGrs5Zvdy+Xqphivuan5f+lRY11mIr6uMreQy5OH4
	Gn5qOT34Iz3iQmQ2KMB5DsPYT68SGp7g=
X-Gm-Gg: AZFdTZcEukGlat3t6hYXTCB/WHP1c7bFFLaPOr5vhqNVSlT4k5MtMQ9qwV0JPAhcF2o
	i9/GY1Lmes0ScmOb4kCoDbuYeoOTX9WNO0mcqGT9p8yWiZNIOQKyuVykwCjRv80+mMPv1H9XZvr
	e+Mc6SiPq0ZgExMcnErxIkiEe7KMVObjm2OZVTzWVStHtKXQVgWnt2VWfy9BqEdlhqiJEZ1AoON
	6mIDiBOGdS39R0uxdvb7DW2LW9uAscYxGe1lUh+EAk7ByLJDXpOmPOxJq+/VS/CHMinPt1P6/iX
	OltNvlXRL8fxCm4DFasGMdfBZuGtOGc3CHx5VITEb/GXxNW+1iXZNBBMw+wkxlmKzbYzBZWp4bf
	sb5rYrCK8d3YoVlvPGyf9LxVK5TWwccI1MLvlHnpL
X-Received: by 2002:a05:6512:6c6:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c505462de4mr106732e87.1.1796937018457; Thu, 10 Dec 2026
 13:10:18 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com> <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
In-Reply-To: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 10 Dec 2026 18:09:41 -0300
X-Gm-Features: Aa3M54r8Tz2TcJulIMqyhXRTDHR63FayAw9HAYODkPqjOKu9RUoD2ulBH7oQoTE
Message-ID: <CANxzQdEKDzRo8C2toWaWfQSXVPcqjy1knRrSRbt1Suv3sJKBfg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
	Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Are there any defines for that?

No. apq8096_init() in apq8096.c and sdm845_dai_init() in sdm845.c have
the same numbers as literals in their rx_ch[] and tx_ch[] arrays, 144
up and 128 up. I can add defines for the two bases in v3.

Thanks,
Fabricio
