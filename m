Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797518323;
	b=aFCpFOKQ0+FiiGgW7hoNZ07Hw+m2HGT8Am/raHCq7z0NZEC+yQvl9sz100UyHGOR/Equ
	 eDAo9f96EoRzyPuYD9I/x4/5G8SKbL2JwBaM1mKC2NHgYSqDAef02MXpWR5aIalU25RTg
	 7mE6Hoexe6bPIcYnrdzPTTGW7q7m1GAinWavasntfBz5xPYQNeEG2VjUg058PuMZ7tTV7
	 PckaZfLi/P+F12Altwfn9TmDG5wR2giWElLUDOfyPSyURyio5c4Mmn96SzinnNpYg4PgU
	 oCpD0bDAz9GMmDPNpuY7v1Z9YtyQ5DCkjXdkU68zoyZWxY6yFQcgN8MWA3DTihC1mDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
	b=1pqGQgfesfKvGW9dEwxYBQH7KWfH8ZT1tiGNwE373vKP7AktdBF9sQUVTqjYge2zrbKS
	 T58plB2LeY6wbRHuHLwAqLR2qUvABLrbK5rGdzMeempev1JhqUKK0Vzzv3y7vmPRahXZC
	 +y1rT9e30JUbaK30PDVL5B7r76oKQ0YMqa7vBsDE+itBufJfanoFO9a4ZRo0dh24k9+1e
	 NBOLz9+N72xmyc26MRkXg9CfSBljU/VFIADPVuouEN7TaIpphpI2CGN8AAWfroq42jF4a
	 e9WHW+7X3IeIDMEtKNUOJCXti18VreBpuSWahTltyQm/oGO18Fk3gp+LhSZCkFpFdjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6dRH9gW;
	arc=fail smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F41E606A323
	for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 14:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F41E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6dRH9gW
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so883807a12.0
        for <mfd@lists.linux.dev>; Thu, 17 Dec 2026 06:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518322; cv=none;
        d=google.com; s=arc-20260327;
        b=NFZGV/+O8DgT2aZMkClaFcuTJBHt9xPwg4HCgnxH/MZT2DeBI3QM1cP3qJ8M6X3tvw
         HA7uZHnwhxY0QXnTL6TYsQPXaqhPuHZN1zj3At7JuFN9DJD8916rxawdKDb/JS8RG2Vk
         JOGM27TM5uGuwCWgByyweXoLRHedSgcODre16jhhEG+R5/M9jocgXpHTMtk+WPw1nwB4
         0dlD1ikxxY7x8tR2r4JTY0la8HyrRs1WrNyvy9lcINe0Ha/7+9+Dhbpz8fcadw4XI1Jp
         o6l21ZdQ1TZqjXaPoNorau5sTI5H1rzANGWxXBgP6PmUc7w98n338A27MxIoftDuqYak
         3pbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        fh=0AR3XkhKR0VZeoL2exjhDrBUDJ3p8KzmJvqX/9x1qVw=;
        b=Yc86YCxjcV9n+9ooucyTJflvlwUU2AO7Noytxc8xCavPQHWQ6yR8oz2+qk42d8CUed
         +aysN4TTngVzF5xZg1uGbZWbixTHCdTiLPsEJnmWcYAcpjRsZZXq29sqLryWZu7niWTA
         tWyYspzsfqza05IteqsIvykR4gU/nNGbgCU1InhJwjWxEqCZlJlJxx34V5oJBSSXpzB1
         ub8zqOfrqIxc4pUgl5zgqTX09qgWrW4+47tN3xJy1qguFT4bDgmCw7YetB8gfzDQkf4j
         rF333u99mmT8h6YrcLPRuruwG6H+02IUvuHsCveQqEELQcB0YZGFlOGxwJnWLqq4+l3M
         BPHA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797518322; x=1798123122; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=J6dRH9gWOvTo/gjeZ9PM6FcaOd5Op6U1Tx+D68C5jlbU4ZnTv9bTVTbbHsBtkMA0gU
         io/UP+lXOR9LporMeaoTxFalkRX9XfB09KJbVxhW8mV7b0cd4aolrlU3j/vkV2cZ1qka
         jwAt6imLdwn8B1bdPpU+A4LDIuqDjYqg6yBYyDLoWa2TTk09NNXvbvHbAR2Y0GAt5EQR
         YiRs8TMPXYUY3L0+yVJbXec1/+mk8foZOcbo9xieNXlqRe6S28LJ/BpfIBYqBlQk8B2Q
         +0IqeLmg4vAt6ON1eetUkx7wn7TNunU1M6Jr6RVtP5n9lzJP6CwU1rX+qDQRhqSqYB63
         P1GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518322; x=1798123122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o27fa28PCH20nxUPFh1PRR7suvXC8zd14Th3T1deN2Q=;
        b=gxFFBIsIhja4ErRyl9y48md+dK3+AOA1IiCuQseUCetWkm92JSxpmS6qNTSm7ZTR1k
         ZeIb7p4L6LoTy0wZZ1H0dDPNBLy6gpHlTjYweGBG0q2SqGaHEUZN3BG+D95dDDRWipwO
         sp1I1AchofvVcijvdl1n3362i0bSsqOyMQg2ug7Cn+FYdBJ+za/SEsC0VC+Y9TEaOYLp
         sBwcMT8svPAVYgGdWNWJAeM4aKObqHGAD8eiqkmu9u0KWYkUpj6GR0Oe9ouCNdj5HxPu
         Juvlf24CQxwlRdsRtmhWP+b1Y+wJ/zcnRYEXYfDlWQx02d0tgSXC6Le9q1bT6Zal0esJ
         8wmw==
X-Forwarded-Encrypted: i=1; AL+hErHzKHvxxTbOQUDnAMqZ+PoqRC4X6/6YVxGmLGqi72+DjyI34OUsE1A7jAOeKh8fpD5CsZE=@lists.linux.dev
X-Gm-Message-State: AB4q+uESOcyEwRC0f767yQaqNoqC1JxI/lcevHT65k2n4x/Y20Ta/ry0
	bLQkRJ2TouoqFQNUcMb7pXA+lB2lJZ3/oR+TC+Fc8tlz2wY0/5sNlExiVhYXuuG7GqTx72LIYQs
	GMg3cFWtSZ8chXLpOrHv26i5b7dDW07g=
X-Gm-Gg: AZFdTZdFeJ/tSIGd48SauSRwv74/IBLFiGjQSDvJQzAQ52w/4VEWkk8yyeQfFZTWtT5
	LQ00ltIkygJ8KJOyp4SIusbhdyCD+74MpsPJ2SefVFwQxgkJOxPO8rY8UHKVa2S/nEEBdBNMCP/
	VxHJi34yXsvfoDw1zGhxO2VCvJDew3nOwyFb5Zri8XaL/Af/HhS6k1L1cP4wD0GFbJZkbtHvq5g
	o/Jz6SGRiu40aJL/zowEJ6MHoog1DrPdlogBF0bDyV3zkyUX5Dq/zjUE3BqTBNoJsyKeiFtsaEz
	p5y7uSgfvOFlGhNorm+NRs3PJnfU5DWOlFxB9CArbNptN+4FpSjsNNOmdWRzGmUKqwPKTu2i9l4
	icsH7R9Y079Ddn1YjESBxPspvclxJJRvyhpwe53pwbckf0HtsjHW9aHJ0Av5LVupBk2YWISUBQ8
	z857KP0oaTVntARu63LCc=
X-Received: by 2002:a05:6402:270a:b0:6bb:d5d7:8c50 with SMTP id
 4fb4d7f45d1cf-6cb35866284mr1342919a12.7.1797518321290; Thu, 17 Dec 2026
 06:38:41 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
In-Reply-To: <20261215170405.2073856-1-weihong.guan@gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:38:28 +0800
X-Gm-Features: Aa3M54qBcpegJBxsfRih90nB2SqLDdmxsyc0YRQIqUO53MmQ32yGFRgn58yG-D8
Message-ID: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8816=
=E6=97=A5=E5=91=A8=E4=B8=89 01:04=E5=86=99=E9=81=93=EF=BC=9A
>
> On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > +
> > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > +            field * SC8886_OTG_VOLT_STEP_UV;
>
> Hi Jun,
>
> On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> microvolts reads 1.28 V (1280000).
>
> That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> minimum. What does the datasheet say the output is for OTG_VOLT values
> below the selected range's minimum? If it clamps, the getter could
> report that; if not, probe may want to program a valid value. I haven't
> enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> constraints.
>

You're correct. The SC8886 datasheet states:

    OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
    Any OTG voltage command which is not among 3000mV to 20800mV
    is ignored.

When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
we should return 0V in this case.

> Thanks,
> Weihong

Regards,
Jun
