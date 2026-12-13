Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797139025;
	b=Klb4+7M9nukWypVDjI+zwvC4aJ4Ltv19nDpmultJzMGSa9W2YV+hCjsMDn19SiGbjJLA
	 L8qvI3lK32M1bg5K5bkv85MXUu5vfoB8T/f7BCzyh5ch8h3Z8OaIPQ1CSXhCuTrWZ7e6h
	 BBQq+YXKqDOz8Sac69Vv2FXz4w0V//tGvSt3d6Xbr5Uojq2H9n8J7F+38SQMihsrgVclx
	 pB0UkJ/rz1YJ7lNHXpItoXd7sO52YUkfTa1tdAjZ5XZ8ZyF7IMCHs9ObtHbid68PJa6ze
	 silTXAWkrUNl+MkEucb4VptuTeIQzYfQ34/WjyXbDLbp858x4Ka3omcXTeZQZdi6ULA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
	b=ozU1+Tp0V8I1AzdryzT8qrGmwmZkOEX+oixvF1UpiBf9SiKcW2F97wjD+M7VdwTkSCBa
	 BiLoB0cJd2bkNJu96C0ZbssOh8EIUsyuBdhH45v5HVbi0Vd28YKmMDj9veko7LhR9jwsA
	 r2dufNvtty6/Y3jOtQwiXytFR9C9xfn8bNErtvJwMKV274NrDnxHmImGexvpmhFW+MKVd
	 DD7C4kjz5OUaw7jzQSJUbphJFAj+99R2ohe4hXiMeljYpFJLMXbYNxgDnm47iAMGjEJYE
	 zLO/xVjtiXaoEdARqlhx0Bzvx24rQ5vok0nbcngaz7QHXVUzFr9qNUj6dV1IsUetKgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzh6BWzx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263CD606A329
	for <mfd@lists.linux.dev>; Sun, 13 Dec 2026 05:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hzh6BWzx
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c413d329b5so942106a12.0
        for <mfd@lists.linux.dev>; Sat, 12 Dec 2026 21:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797139023; cv=none;
        d=google.com; s=arc-20260327;
        b=m5BOx72o8pGFDqKie8CxkNqvcfYaTa3PTN7wwmLrff3BwfOLnwjdsf8J3OouvGcUy+
         HakV2d2yd2h8yNZs6xoM2+SYxXFeDfJXqyXoOEVPePOmhmkjk57N8VLiPdebQYkiwtzn
         ddW1ge3O7C/ULDO+KVqYZLV45txF/Tp294wfe0DyRNH1OeBZ742fnpsruHXjJeiBZ4c8
         kZlgfehk1RkwvB0G4G0Cjfg8KbE9SgbyZi6aMj2klnkaxj24psW/E7vn063+8TRWwLAA
         EKO2jhWSFhPcnPj/xokP5cu8drU4z9+vLgnlyEDOTNFTpHUit7Dx54r6mv9bZ4tddOMJ
         MjKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        fh=AzFgKJTuF9ZE9kaFimKzFedEMRkzD5PDGuZi/YWmG7M=;
        b=dsvtCiyyg4eFr6OI8Ie/Swd7nsUhl78NayqEByxMFOHaGNkJAHkR4ISUoY9hv0mOT9
         aHTQF6FgF/aLsQgF16q8uvOjIIXwJC5hD/GAn6bWWOYDoXYYGbgT9OMKY+gQZaqneY6a
         Y2VeVV8/WquZ5MOGLBCAICJDzasKJAkFsPV4UzRotK+jLDY5LhT9LSmKA1CvmzUv10BX
         MLA6L4POlC8r3HB5AlzT55pIo2rq8rpkRsUnKE2LPkPRR+MU/DY23SWLAeh7hzbTZAW2
         os+C737fPWURVDBs8Qd+Ph2OTZ+j6Gf+3puz98eSTy9IqdtL7xQINRJvBSz0zn3feBCl
         jIkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797139023; x=1797743823; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=Hzh6BWzxzBJZCXWVng33+u4T1Qbwts1q79B+h3T/3IBre1/urdCMPui5OIvktoPfSB
         fHU5MpnN9pvX5C5Eht9LlUu5hwRXRcNtlc7spGQVw2qWDbOT6SZZTuLkAe5iWGHOVyIV
         ega5nF5YByPb4hZ5+fmPMb/VWR0r870mjKRm8DhS0wdiWYiT2SztPe6FU7WdJBttG00m
         fpyvpLMxc3/iSU25o4lKn+ZknXYsjkISLeOuUB7pCqIKs/Q2AeWR4jkQKwSiSbIafnSc
         Knc8mrmN5OrQH61LCFaf9SQtM7gvK3IUgaLQd19ZxRUubiu05xThaeP42d8zmsPOK860
         CYOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797139023; x=1797743823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nC5rQxm/edCqKptpclXfTAuIpHf91T8TTcy9JRC62YU=;
        b=MZVv7cEGGgUBmfaD55OREceojvsf+YKXDvLp4aWm36dxgQqO6nBiiqCI5kCr9kdyvU
         2L0MprPUTw7lUmY+VBRQEAlcyeCbLOzm30KfbCjxP95W/zdaikqAJZgN4z4vS7/Hrd2i
         WiAgOWU/qnKXBjdPB57BprQrzsRvB5TaMivvO5P6C+Z7gU6mz/V5vfKoHzplOes6ho5f
         uETBR0yhexEuSfJdB6+hyTJJgaeIN5cFU3WI8LaN6edeNa0pEZj03ZEwSBUftqK26eu6
         6hAv9WYi4Djo+kM1OBUG5HwN+I1n2HaOYDVJfRzdLYkbFF4ItC9zlPO0JkwlJeUB6/1G
         RzQQ==
X-Forwarded-Encrypted: i=1; AL+hErE2EH2YbHBZx0hHQd+QsBMmS0V+EJaiv2/9AAQ7/CWHJur/KUfnF8KLb6M5HPW5ufV30vI=@lists.linux.dev
X-Gm-Message-State: AB4q+uFcF/pTcPMAq/CKygBXQaAsiMF29O5ivNP/IzJq/fIEQuNY4cYo
	v23FF0BMQcMvJUEqMGSHO59AW8EoRJgCe/mtQgG4pbicE43bCjJBx57LZr5mZVmOXEQy03uDnng
	jMqIAngVX85q2wJU2f0ILO6+mH3MfJms=
X-Gm-Gg: AZFdTZfZ4+Cy0feg5PIUcodAP9dHESuZm0VYUDsNE1hWqPhwMb3CT+4NJfMWtMM2dmX
	1PIkL0KSFgbmPeXVYJ3XmKpABshQsPyzrLi9oBxFxKnh1ofbeHJ1gKfFvDIH6dzr/9LB7Hcdb5i
	UGHJKfLYveUiyk3fFLAm97sGLM+v7kt5QkDjjnvz73yU8fiUB3nZAJvXjB0qJZy4EXxQDPqnF7I
	6ZDRGKN//aXQShb/WNS3ANZdS75T5zDKRQKXj+7HHkYNxQY5RjHwSRGpN6P5Ar1bdX3QwdNrhZi
	knxEdcjKxTvo/Ru8Uy1CqQ75o8rJTGa6TR+/cnPoY2kGMJ9eGiQUAyUPTexhbkOMCi8n98AFMys
	c6G3+bsY+m2aP8xnyKnfZ95hDjPrveVuYDYx1C+IXsS9RzQf/OfVtAGTqJHfXtgNuu5WTV42VKw
	==
X-Received: by 2002:a05:6402:13d2:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6c368877c91mr1582414a12.5.1797139023251; Sat, 12 Dec 2026
 21:17:03 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
 <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com>
In-Reply-To: <20261210163450.1573095-1-weihong.guan@gmail.com>
From: yjun <jerrysteve1101@gmail.com>
Date: Sun, 13 Dec 2026 13:16:51 +0800
X-Gm-Features: Aa3M54q-fiuK5cTbRnxoqKpN66o0cQzjZ8rdhR0z4aXN3s69QJzwC3cJkwK_4RI
Message-ID: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi, Weihong,

Weihong Guan <weihong.guan@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8811=
=E6=97=A5=E5=91=A8=E4=BA=94 00:35=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi Jun,
>
> On Thursday, 10 December 2026, Jun Yan wrote:
> > +     if (manufact_id !=3D SC8886S_MANUFACT_ID)
> > +             return dev_err_probe(dev, -ENODEV,
> > +                                  "Unexpected manufacturer ID 0x%02x (=
expected 0x%02x)\n",
> > +                                  manufact_id, SC8886S_MANUFACT_ID);
>
> A data point from a related part: the YourLand CodeBook, an RK3588
> laptop, has a charger at 0x6b that its vendor kernel describes as a
> Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
> 0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
> 0x01, not 0x03.
>

I've uploaded the datasheets for sc8886 and sc8886s [1].
Also, there are a few inconsistencies in them. Some sections
in the sc8886s document appear to be leftover text carried over
from sc8886 and need careful cross-checking.

According to the sc8886 datasheet, register 0x2E (Manufacturer ID) is liste=
d
as 0x00 (POR default). I think we should rely on the hardware-read value
of 0x01 instead. The Device ID is 0x66, which matches your observation.

> With your series on 7.4-rc6 (this patch's id-table lines added by hand,
> as our base still has the older table style) and the node switched to
> "southchip,sc8886s", the probe stops here:
>
>   bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expecte=
d 0x03)
>
> We have been driving it as "ti,bq25703a": it charges, and its charge
> voltage register reads 0x21f0 (8688 mV), which decodes the same at
> 16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
> tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
> range. Do you know whether the two differ beyond the ID? If they don't,
> a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
> fallback) would cover this laptop; I can test it.
>

The charge voltage registers (0x04 / 0x05) for bq25703a, sc8886 and
sc8886s are almost identical. The difference is the voltage resolution:
bq25703a uses an 11-bit layout (`0x05[6:0] + 0x04[7:4]`), while the
SC parts use a 12-bit layout (`0x05[6:0] + 0x04[7:3]`). Therefore,
the existing bq25703a logic works fine for sc8886 / sc8886s.

The main mismatch is OTG voltage configuration: the register bitfields are
entirely incompatible between bq25703a and the SC chips, and their supporte=
d
voltage ranges also differ. sc8886 and sc8886s share the same bitfields for
these registers, but have different upper OTG limits: BQ is 4.48=E2=80=9320=
.8 V,
sc8886 is 3.0=E2=80=9320.8 V, and sc8886s is 3.0=E2=80=9324 V.

I'm happy to add support for sc8886. Based on the datasheet,
this should only require adding the chip definition and
updating the dt-bindings on top of the existing sc8886s code.

> Thanks,
> Weihong

[1]: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en

Regards,
Jun
