Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154885;
	b=NZjuNTxbd2wSUF8UgJclGW+OEdmMOvdald8P1RLMFHymr/rebySpa3a7/pNOR53VgK8d
	 TjSci+q7tHLf9dAKeyJcJtCSH+KF9kNIUE/ldfs+soQ4HvblAVHvbFH6hJ8C6Qzru3Dqi
	 1535i++J85nhZwBb5NNe8TEK5PyPlT5y+oQWlk3F6f264jghQJG9ACnq0HuFBKyMubyf7
	 3Oo/hPV8q1ICXIukKxyzjzFIt0gJbsmWdilyH751zQtt5W8eLM7zvYM7F2KyMXfZjcCLf
	 S7MTjvIrY+uhCsNp2lzA92alNAyiJ7PvKqs0SoRlPB7Or7tHNyfjwoXOngg6S9Q3gKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
	b=fpx0KF5KMJT2SjypTi9bxs4bOfkWRk4e9LwkklEyB8Z000jSFgeqcoxxTwK9KS/9uYNj
	 9zDRFeYsL+DNEJ8ItkFrAtMPzCV9MSL5GWSyWeIHkkAWFHVfF6JTIxfNlPp+0YWy4Ttuo
	 xlKRZs9zyuU3z6RoszPFw9dt4kBJZhFcXWewohBANwx5+GXL/xS+57TnC9Z7JlklP0cqL
	 AC1Y+SOyl+AnXXcnixWuKMfwzsdNqPXZQ/UYrxBAS9cibnIrphTijAcqIDzpIs5dSu0eW
	 3QZ8CHCl08cw2BJWwQ0I1O2qnnlqaFCB3a9/rBl0SRAk2KQE8+QwS74aHo9x2Kcu//A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fdotc8+U;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DBD606A327
	for <mfd@lists.linux.dev>; Tue,  1 Dec 2026 19:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68DBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fdotc8+U
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso3371636c88.0
        for <mfd@lists.linux.dev>; Tue, 01 Dec 2026 11:54:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154884; x=1796759684; darn=lists.linux.dev;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
        b=Fdotc8+USSooce89ze3pXj0CXuj59eP0IuImb2knX6LL0uWKlvYKa1tkrZUumuEPl3
         JSZIVdLbuT/o/oN9F5lGngqE5J1Uvsq7cl30W9BhN6wWMbbGQl5KyoI4lkhDvjhcQXjK
         ARTNMs6ThCWHUU883p33VFIaj8iWBExOfXfeiMjoCIaZsF+vsxn3h6gy0l2rP8vmyIIt
         E4rKDW8IC6o450hVldeIK/4YhUDhrGClvaoFCV5FemMbK2yhc1n8gjJXCQnZ0KQVdVbi
         edTGx40/xwZyRHp8zOEyVuZNJSfcvrN9jRDkTmHLGEK5UITaLSzj26QC46109XVkz9UJ
         C60Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154884; x=1796759684;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KurDznjFDKWobbjn5O8kzlLersfyILSvIbP9rEI0hvA=;
        b=A0adp6Q5pEr24JxcH3S3SEGGYZv4Z1+mcRcPPGq26+r8OJJZtV037px9SkOc2xlyFK
         bAvuBL6h7dps0ncnjlucbDGhQzCmI+5O1qKXguznjv+8aPKmRWAI02ksDbJnyK2ckk4a
         +5dA9cqTilzru23lGYXqBJptYSpHUkjCZRBbo2mVluybYp3q4yirvDtoda2trU9nmcBg
         QoHf4bNSAabq2FE1PIT1Dt5bj3cVnHT3cX8lAMMGk8cgex30B0PHSOLKQcgEadpSGSXT
         JspXpvv7n879Nz+XUQETsi5ZBaURk7/S1TiAB0rtfXmAKsuDz5k0xBQ24Gg0xlosi6OM
         x3wQ==
X-Forwarded-Encrypted: i=1; AL+hErG8A9kgv68C4lK+9LRkfBMG+SNPWm9c4OH5iq6B+wONkYMlwiXqIT/PxrjfCuxgTbH/5VQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z9cs887gHpEnu5YrzDSkRtgYUWleMWjmYBOxPL2xSUNg5qOSnF7
	mceFfkIBtjcNR5nlUu190rguEeBo0T6msKFLxG8PlurEw+TiJLycOd0w
X-Gm-Gg: AZFdTZeARp0QZyhZfDN6ToACROXP32JPAM1+IOoQWy1aTF/uBaDD+vy7G5duK+hIhm+
	zyNvB4hff4umPBMFi3lGjak3Ek7TSik+gqpW4HIOT5NfVa+4CVAikrgRbkhy4pDLybeJz7Te9C2
	nRQrBbQlhyGHLCDG7aBZu/tGvDI4Oeu5POa/ufnLoWobWLsZ53WDeT+ccdv8nOSaCymY0luesp/
	GaPzCJeseoZ+7gM+pcckdeQaS6rr1bYp3whzcQyFRzUZcXFuxpV/3mvQEhgi7nFa7c2/9pbGSM/
	C4t3TTJTOaX++lfkIa23aupLNjldukFbPF+MWH9WQ8iCgxp6JfN5QJgrGyC/eSOBgi/mngoNQjP
	xBdLs1vPHkQTc90jtxbto4e3igNaTsxZpnY4fhvmzi2yQP02TiptDtSu2if3jRI085JKxGl0zhX
	kScWsg55+qFAlhuQNYz3H04PGvrQFL4vDZG7q3+N4+9QCRxURF9QFlo2PIYvgPFZRQO7vZR+le5
	oBtuw0hAkOBRNXK54VkFTyb0UcoEh3+nrKHm/zELRjBF1gqul7QSyi6sXrupWI9qA0C8n72THMC
	a1808eAvqwc0K8xzlaunXGUeVllBwnACCBmEysYTisVqRmEN1lN2vNbYhXoZWIlejiYd
X-Received: by 2002:a05:7022:698b:b0:168:3243:c91a with SMTP id a92af1059eb24-1b556865248mr52554872c88.13.1796154884360;
        Tue, 01 Dec 2026 11:54:44 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm137014709c88.14.2026.12.01.11.54.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:54:43 -0800 (PST)
Date: Tue, 01 Dec 2026 11:54:42 -0800
Message-ID: <a554467d03ce6d10b7da736c2e1332c6@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
In-Reply-To: <fc9d0000-5a7f-4b1e-8ec9-3cefd185350f@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <e2198b0a278df12f939c0264cdf6be2b@gmail.com> <fc9d0000-5a7f-4b1e-8ec9-3cefd185350f@ixit.cz>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Tue, Dec 01, 2026 at 10:57:47AM +0100, David Heidelberg wrote:
> On 01/12/2026 05:48, Dmitry Torokhov wrote:
> > The biggest issue here is that the driver grew to over 2000 lines mostly
> > because it uses input_ff_create() and implements its own asynchronous FF
> > scheduler (effect array, request queue, spinlock, and multiple work
> > items). Since this hardware has no autonomous effect memory or replay
> > timer, please switch to input_ff_create_memless() like the other
> > vibrator drivers in drivers/input/misc/. That gives proper handling of
> > replay.delay, repeat counts, FF_GAIN, envelopes, and effect combining,
> > avoids hand-rolling partial FF_SINE and FF_CONSTANT support, and drops
> > the custom queue and work races (including the work()/erase() race
> > Sashiko pointed out).
>
> Hi Dmitry.
>
> What about our waveform buffer the HW has, I wouldn't be able to utilize it with 
> ff-memless, if I'm correct. While I currently dislike the extra complexity, the 
> problem why I went with this approach was mostly because ff-memless couldn't do 
> much.

Right, the question is if we actually need to support this unless we
agree on and document what custom waveform means and whether there are
real users of it. If not, then I do not think it makes sense to keep the
custom effect scheduler that is also limited.

Also, why do we need qcom,play-mode in DT at all if the hardware can
switch modes per effect? Are there boards that can't use direct mode for
normal effects?

>
> > 
> > As a heads up, I am looking into reworking the FF core and ff-memless to
> > better handle suspend, resume, and "slow" (sleepable) memoryless
> > devices. There is no need to wait on that work, though: a slim driver
> > built on the existing input_ff_create_memless() with a single
> > work_struct will be straightforward to adapt once those changes land.
>
> If I go for the memless, are there planned at least some changes to, f.e. use 
> the waveform buffers, e.g. opposite of memless?

No, my changes are only about suspend/resume and sleepable playback for
memoryless devices which should simplify this driver quite a bit.
If we really need to support FF_CUSTOM then we'll have to stay with
input_ff_create() (or move over to it at a later time).

Thanks.

-- 
Dmitry
