Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832290;
	b=mB5u821qmb66dFQAYuCSfNoQi+dopaUWsYQKd3/Yghwspfo8poFgUARWHZF7LrLsZ+H/
	 dSXVouG/hIS7HHC31ZVmKwbZLcTmTZhwwhakosh000HSxtVeGfGki5uSZypqTW8JrUjsB
	 1T9nlOBKmXz0c+lNB8F5fH2VveYoZBVcxOxbgNPmIsv9Mgy35CMrRcjp5DIJrraJEGeu3
	 oBh9WwYwQ9QArxZ4hnLJ7Za7xsbsIe/h+LKlopGXVPdBQNhZq8dhaEXF1V8RR7YBj6S0a
	 92z0L7JwgaPE/3KbfeAfof4mj58IKxhYpOrbdjjI6jF2k2rdmFVxxbMcvuomYMPrkOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
	b=hPu7rIr0t5FKenO8gvBx7E3VUxd8F1iTlvTFSTM+963bxpq5iB/JLUoQTGuqU6iCTCRb
	 9CJmeFPg6ckho0DGmPc67JhRM3HV0cbil+EBTciqXuNhLqguUIPBCQSpVD0jUdmAPN/G7
	 /eenvQs7Z+52o/aozGmPqGo+7A24Yyt1TJWfJT5s7SsyunBdfFBWoyT+NPkt1ruAGS/VH
	 RgzxZgCvANyvD3BHOOcBhK5+6yHODExqeOzIzyHWSsajjjJ2/M8MnoZ+0Nw3efd6v5qJQ
	 DjWlb0cJiBJd/WYDdOg5zDxYFCkYrPfKEHCZGceAQJT0+u0ENT5RIi8RLQHB6q7GcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAGzelkP;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4105606A32F
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 16:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4105606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zAGzelkP
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d28f75d62so148220266b.0
        for <mfd@lists.linux.dev>; Wed, 09 Dec 2026 08:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832288; x=1797437088; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
        b=zAGzelkPyChxTUpZuURSF6SmAup6TFlV69PZl4gTU50Bk0r7R5qce0gEUoIAYnhXBX
         pAY7USn4AzEgVJB+EBwUPcLJ1AtugYo7qVcIn1IJtEyyVawpllawxKzTk3vqVi6b1GLH
         XxXX1zRR08kpWQ4OQxNai1t5dbctnaqVRl50KivTt5LeD2BU1ESDvn6ezp0OPZpFAcmC
         mGFeoodhx/8Mh8aQmXKYB7sSfi0a8rpI8rZ8vX2az2muMtEE42ubN4IuV4LE4Q6slp2g
         /zqothx4e+tqYr/Wkvp+9X7hJX3tpRfRzXissDD7bKKxQDl8uYmFAKbWhb9IIAkTaH8+
         8dJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832288; x=1797437088;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PndgAeKe4qRs3Re/7gc8qmwjVJg/fKP5nXxCKIzf3Ks=;
        b=Wt/OxtQRN3uFckd+UN6G6Ck8AFhMNip7I6R2PYYLmYk5E5NMGjESQGLRzbC1YYkVdv
         FfaybopcO1yUa9FMa/JcuROPap6tFZvTKIRh9JJXXlc45YeyBSGWNgYqWLV2F/joi3rW
         +ZvS1gbDsgpBRG3voi4Z4deEoz7g9xYQefcalX7L7qm/V7SiL2JOOZbgY5WTRyvp5aSK
         UwCc11+vkKixKuDI1gIyZJ+UiLLt9QPRy9/1gwG4kgqPyRLlPitXcEaRUloqwxhaflZW
         OA72/2jQxlJo1YzSmLhFlOADmmhGMGsMZwjyxY8M15K3q304DbtOkAHXPfnDAZs1xM4i
         1YUA==
X-Forwarded-Encrypted: i=1; AL+hErFOYZj1sU3a3IdbZBQxxEp9PzdTBX/YERlB7qpGrc+jraZwWtjQ326DO3F92LGfNKkp0vA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9O4x0HXmbRs5d0nNNztTSe2rAMTxFSLQvzYC8a7goOgebVDo56
	wNWIspQt8QNUd1t/86RtAmHM4w4rF6JS9KLF0YIXYHz5ByeyVIswkAsH
X-Gm-Gg: AZFdTZfHW/oGThHZbG1cdPezhiZB8DkBpDMK1jr2mbyP+DoUtSVfb/gWxM84/03x2gF
	2NrUINAi/nFtFV54pl9hHeDuK5AJPVFvgxykI2iOIMN2sHitVw2DP0Fw0BzvcBvdnrNszcMudnK
	r1+NNYtpSL/qoMkfFi6xKC1QeEMUaRiahGZdlejBw18Ykz1VvIFzeMncFgX0+/0DaMBYWxz5Ry2
	v+JMD/3PtE5qc/aDXruR5v3KFlK5HJbmAqF7Kae9exfZoEHbWy21c88S9D095xtjVaEOgFiTfzO
	Z6eQslLPfAHaCivgB5E3fjoNHixqY+KV6kn4URfsUOtqVOkojSOi7HkcgYE6YCoH7yHz7ys/IAM
	aiuiULSVk0ACrvTKZyaj5TYB2HHe85jlHp0c/FcwxdGg2KrC5I6A87/+utjBBh447NRhvP89yf4
	7QvD1FtjIltzD5dZOJ/NMW0LloQoJUtTvHL3ljTbSHilGM9hwjyBKQaP0ZsctKCo29xgZrzspUK
	hXFqnHfDMiIxGRgWsu9vSROUsgqnT1bgMQhnekAe8i2mn6+joYNLO2iEZL37R+F0opshbJIPoGK
	HuyTvd+CI8XfRkYTWOA534tJE9CNLh+N8ky4wHNs7fEkeu7BeoB+TCt8GhGK49YVnizz7HdSCMC
	QCmEVXoo/lYOsPiKXF/RIvNVAdk55fw==
X-Received: by 2002:a17:907:7f88:b0:c49:8fa2:4a22 with SMTP id a640c23a62f3a-c55965d1cdfmr248056266b.41.1796832287867;
        Wed, 09 Dec 2026 08:04:47 -0800 (PST)
Received: from ehlo.thunderbird.net ([178.137.12.150])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7dc6sm91972166b.36.2026.12.09.08.04.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:04:47 -0800 (PST)
Date: Wed, 09 Dec 2026 18:04:42 +0200
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Lee Jones <lee@kernel.org>
CC: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v1 0/6] mfd: max8907: for Lee
User-Agent: K-9 Mail for Android
In-Reply-To: <20261209151852.GL12361@kernel.org>
References: <20261127164044.285910-1-clamor95@gmail.com> <20261209151852.GL12361@kernel.org>
Message-ID: <7A07CF6E-2914-4BDB-9B84-9CED991139F7@gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

9 =D0=B3=D1=80=D1=83=D0=B4=D0=BD=D1=8F 2026=E2=80=AF=D1=80=2E 17:18:52 GMT+=
02:00, Lee Jones <lee@kernel=2Eorg> =D0=BF=D0=B8=D1=88=D0=B5:
>On Fri, 27 Nov 2026, Svyatoslav Ryhel wrote:
>
>> These are all MFD related patches collected from my MAX8907 related
>> patchsets=2E
>>=20
>> Svyatoslav Ryhel (6):
>>   mfd: max8907: Remove platform_data based probing
>>   mfd: max8907: Switch to resource-managed versions of helpers
>>   mfd: max8907: Convert to use device managed poweroff handler
>>   mfd: max8907: Add restart handler
>>   mfd: max8907: Add ADC client support
>>   mfd: max8907: Add ADC cell
>>=20
>>  drivers/mfd/max8907=2Ec                 | 243 +++++++++++++++---------=
--
>>  drivers/regulator/max8907-regulator=2Ec |   8 +-
>>  include/linux/mfd/max8907=2Eh           |  57 +++++-
>>  3 files changed, 193 insertions(+), 115 deletions(-)
>
>Contains a Regulator commit and still does not apply to my tree=2E
>

"Regulator commit" is a build dependency, hence it cannot be separated and=
 picked independently (if Mark pickes commit removing pdata for regulator a=
fter you pick mfd change, missing pdata will cause kernel build to fail)=2E

Send a link to the tree you are going to apply, I will rebase and adjust e=
verything to that branch specifically=2E

>Why separate the Lee/Mark sets if you're still going cross sub-system?
>

