Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229886;
	b=2v+NzVEHrZYzjGWtyCBPWlRzwV6AZKL4scRuz8whRVWSc5rcR5JQCqTfZm2+m3ny1/ik
	 Phb1G4xo5a+QnJf7mhK4HGPK6hwodKl52TGOLgb9n8fKyB6Awve/Crdd6Ybux/TcKp35n
	 5XIOeIwATIuUZMGORPCcd9h8u2v8OFTyAnxv/ONrdCimeqXDIBX2HYjGACHukQJbimiZY
	 NVRNAChCAIysot39/ENgTbcnal8M3cR74YWw2t7+TC9iO5fMtfFwdD++R03HIlDekGSkD
	 iePMxe/ITbWM65RYbVmWrLKqwvLbnzWQqrrNPD5WYhVBvHWN37Zy7xAEVxo8pYAFbXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
	b=EchaOStprGBZyoVsFfog86+ap3tn5ku6nURQbOz/wBL/Z8AVvufML787Np7AsGucLHT7
	 QU7CG0JBKw+a91bl5JdzN/hP1v1Q5JAO0fvbglbXXvBf9h76XBXhzdOgbSTH7b6v+X+TK
	 1F4ay4VydpTQ8DCyyvLYzcE8xey7MPDdh9ve6A1v1LrbOO2TXDhQKOl4F+sU4Bfm95WNi
	 2Pat3UBdsMgPPNfkqutMs0V/KV0wBymk2+u+ODTA6BFC3q61FfZ6yK4PgyAHApCzfEAcF
	 MQoou/PQABNpgCb13qSvsrFnJ98nolOJDkPxEwAsjDoHfGN1HNjI/FCABDN5RlFyOdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqvlUl8V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64619606A325
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 16:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64619606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cqvlUl8V
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so22942375eec.1
        for <mfd@lists.linux.dev>; Wed, 02 Dec 2026 08:44:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229885; cv=none;
        d=google.com; s=arc-20260327;
        b=S/jSQe9FQYoXkh9zi34IeYY7UQcZPMKZ/YH3EdYfGmeI6s+XlbwwMLHbOTPEL4BnMI
         fC+Q/tg7InwGzHNhJ8rpWrxIK/TZF0bWCx1GzhrKDxVzuCzO/D2SA7giQSXT1L86Xj+0
         Ekfy3XBRmVCDbULZvH8v+pu9Xmg4ZpxT3N0L2Hx8mIPCvoPK6vnykuC3r4BPNYlv1jZ3
         qkqBozEZIo1mzY8IblMdymPAM4fyyXipHOIabOtdT2MF8SbBrBV/C297Vu5oe63I24ce
         0ZGDvB3Hc5R+Bia+bG94TOWCdfcxsaNst8ykrUTTKMdzVe/2iZX2Ju5sGSJzEM3Y+SgJ
         TzXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        fh=wkpmU3Pk8ZGz6nuSK6ivSvLn7D/vwGjD6dAuFYnvl5c=;
        b=VPJlvRtLMB0JvvYgsqVuRUf8l+FBrMeW32OtCAQY0XkRcnRXYK0AmBID/K+X2WojKd
         pwSmvlNWG3CfUKxfKIBM/796BbPB9Vxgjhb1BHx/pQiXgnn7j8h2ktxFm+DTCWwAey+v
         wZm3C7Ks5jRHiYF6PE1fDHxpvOfqoltZPNWzDQdpUDj9EVenMlKe5K/bZ7DwnBy+orFA
         c63TMqHHXub6N0s2WPX16wE+S0G7Zrllpa6MPZgp2Nfyi0c4VXeVIdXs07byck91QmwD
         9/9lr1fp3c8JJgYNbLgiDBG9+z1kp0slZioe/bg7DpL6bUhJ6CaWZcDlyTGQmJmOkFJU
         fSAQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229885; x=1796834685; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=cqvlUl8VHAKPHQ8bR0TKEF3y3Ry3PN15vKtnUn2Utau0rS9qnkWBwDdBHlU96dcKh/
         VxeFHanTo5LcTOD+Z1TuJhKhzR+mDcQz6FtdhBTZGMciGxh9yTnBLrF0MuT5jFCTH9gj
         lT8bQanqjdhLWURvdmIFgvIEUoUUJqzid7L2Glsjs+CYPsmyDutVYiuvxl2hIimLdRmt
         qTBQWgAg8qrVCkSFmxId0Tf/jRn1YVtCL2NwcDygF+C843BxFaM7/4vtCoVDpt1TH9ag
         Ilfu0prh4GshJJimuBZWnzv8lufNHyoqiy7SobsrSLaZ10cUwzLBfCuIWSHZT7OguSbD
         mmTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229885; x=1796834685;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=REl+8Rr2sfruQzsw8jG2CM0rqIERwEhw7FO1zJoTI0s=;
        b=cPuQwRRqeD0dTBGrZdISEwnZd1/E8TuJV8aTWbJm/iT2MjjzkCeRCxUBBUjYDotOQb
         H7WSTcWzT3D9q+o+HVHCPBm9+cwv3/briOoZW5kEJMjFuo/Vpw2J2zxPKPDCKQ5pAIxy
         3GACd4lZcIsCqSab/UZeY8dlH9NZLOKFZYF1ANNZn0u04MgLzOmxwDESZR9YtjEzGvQm
         W9RnWGOVaTELEoRIGEq4LXWWqHabxgIbrKqOJY3kFxXSdbrIQlotwIX96+N39oPFU69s
         Y/Vk6WPM8fcM+oe05gm8+iZf2D1u40Vj9ZvnAEO/q0QaIdr9wRVZR34mhJfarWlFWihG
         zWwA==
X-Forwarded-Encrypted: i=1; AL+hErHCwxjZoSYYEfg88+mENJeNSeqYRtKjkRyrGPn47aOjXa0ySPm55pQfFq/jV4IAXLBV7+s=@lists.linux.dev
X-Gm-Message-State: APuU4Z+mMrwGdnQPidZISIFRnEuvracz+bUbqm2ft/3jLL4ZEBfY4OgI
	fpuwM+r4kjKpFTKRSiygTY1hHJTubk2AMs++1pWD5LSex3xZ6QlLau4o001c0AzKVYZgoFXox7v
	2DFSYzSRfsjJlcUYx9ZRAWAuOhcBN8XQ=
X-Gm-Gg: AZFdTZehw25ssO3K481ZvUx6RClrc0jna7bDLgEDqyDeAIbkkJgpRghIhqJGUujlC9A
	jeMJGElTmaQWI520IL0Livi6HbKKyfuhlOpam9uOrJUwqOfFQK2bhjGym9UiOdnrZMk698WcLOn
	xILohg3nMjEquES5Qpzl6men8YZZorhEZHE2BXEZF9IaNxQPsPnauqu55jViiZh3xrPjeBGNiRD
	BFmfNQ+NeMb9If2bJHG7+zOMOVEvmfK5tl446g+l6zBvsvSTDRfNeR4SGvmpPcXV5I7/Jr492m0
	phYRgNij7971oNPTWlmdaY+HXt3Kqh3/wwvoRZmsgffWc5dQUESQeM5vIIJxjlcFvE2d5IkDGfj
	qLtkl0qIVwfRlvCb8uVAuX8bLeLgYMIBjxuBohCjrYhqTOu1mWfsCYJW3IPC+OPeVniN8rVRs85
	CYcLgy6WfPqcFXS35OmSLG3X6p+lk2Bw==
X-Received: by 2002:a05:7300:fb97:b0:381:6ac8:ef2e with SMTP id
 5a478bee46e88-3856ff5db0bmr55859574eec.25.1796229885332; Wed, 02 Dec 2026
 08:44:45 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123150224.199601-1-clamor95@gmail.com> <20261123150224.199601-5-clamor95@gmail.com>
 <sashiko-outbox-229503@kernel.org> <20261202164246.GN43081@kernel.org>
In-Reply-To: <20261202164246.GN43081@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Wed, 2 Dec 2026 18:44:33 +0200
X-Gm-Features: Aa3M54r-stY9--vJmOy4zup4uBrpQj0HVB53PFw80UOERiM-W0Hb3tt6SrRJxxw
Message-ID: <CAPVz0n0xfz56ok_5qZFCa8MSK=zf89_ZiPFZWh7m3Z78CJeL6Q@mail.gmail.com>
Subject: Re: [PATCH v6 4/5] mfd: max8907: Convert to use device managed
 poweroff handler
To: Lee Jones <lee@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, devicetree@vger.kernel.org, 
	mfd@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 2 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:42=
 Lee Jones <lee@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Mon, 23 Nov 2026, sashiko-bot@kernel.org wrote:
>
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] mfd: max8907: max8907_i2c_probe() drops
> >   maxim,system-power-controller check
> > --
> >
> > commit b8bc64d186feb8ec318721e193d4a0bf70c6eebf
> > Author: Svyatoslav Ryhel <clamor95@gmail.com>
> >
> > mfd: max8907: Convert to use device managed poweroff handler
> >
> > This commit replaces devm_register_sys_off_handler() with
> > devm_register_power_off_handler() and switches the DT check from
> > maxim,system-power-controller to of_device_is_system_power_controller()=
.
> >
> > > diff --git a/drivers/mfd/max8907.c b/drivers/mfd/max8907.c
> > > index f1cabb666d8ed..5d17971a8e9ab 100644
> > > --- a/drivers/mfd/max8907.c
> > > +++ b/drivers/mfd/max8907.c
> > > @@ -189,8 +189,6 @@ static int max8907_i2c_probe(struct i2c_client *i=
2c)
> > >     struct device *dev =3D &i2c->dev;
> > >     struct max8907 *max8907;
> > >     int ret;
> > > -   bool pm_off =3D of_property_read_bool(dev->of_node,
> > > -                                   "maxim,system-power-controller");
> > >
> > >     max8907 =3D devm_kzalloc_obj(dev, struct max8907);
> > >     if (!max8907)
> > > @@ -241,12 +239,10 @@ static int max8907_i2c_probe(struct i2c_client =
*i2c)
> > >     if (ret)
> > >             return dev_err_probe(dev, ret, "Failed to add MFD devices=
\n");
> > >
> > > -   if (pm_off) {
> > > -           ret =3D devm_register_sys_off_handler(dev, SYS_OFF_MODE_P=
OWER_OFF,
> > > -                                               SYS_OFF_PRIO_DEFAULT,
> > > -                                               max8907_power_off, ma=
x8907);
> > > +   if (of_device_is_system_power_controller(dev->of_node)) {
> > > +           ret =3D devm_register_power_off_handler(dev, max8907_powe=
r_off, max8907);
> > >             if (ret)
> > > -                   return dev_err_probe(dev, ret, "failed to registe=
r sys-off handler\n");
> > > +                   return dev_err_probe(dev, ret, "failed to registe=
r power-off handler\n");
> > >     }
> > >
> > >     return 0;
> >
> > [Severity: Medium]
> > Should max8907_i2c_probe() continue checking the legacy
> > maxim,system-power-controller property as a fallback alongside
> > of_device_is_system_power_controller()?
> >
> > of_device_is_system_power_controller() only checks the standard
> > system-power-controller property.  In commit "regulator: dt-bindings:
> > maxim,max8907: Convert to DT schema" earlier in this series,
> > Documentation/devicetree/bindings/regulator/maxim,max8907.yaml keeps
> > maxim,system-power-controller as a deprecated property rather than
> > removing it, and commit "mfd: max8907: Remove platform_data based probi=
ng"
> > notes that external DTBs may exist.  On a board booting with an existin=
g
> > DTB that uses maxim,system-power-controller, max8907_i2c_probe() will n=
ow
> > skip registering the power-off handler, leaving the system unable to po=
wer
> > off via the PMIC.
>
> Do I assume that your silence means that you do not agree?
>
> I usually like submitters to at least acknowledge the warning.
>

Literally in the commit message:

"There are no in-kernel users of maxim,system-power-controller property and
all new users will use generic system-power-controller so check for the
legacy property can be removed."

> --
> Lee Jones
