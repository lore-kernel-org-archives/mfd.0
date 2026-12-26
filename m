Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798293778;
	b=shkHs9lofPYgC2m2ku+ZI0Yh58t/jQyKkOsBKtq2kUiMvDYoMULxxV8eXN22VX3YDZYI
	 hhatUKfJMdCKdQfDQmeGdgCreY+4RMfYe02UX0ymCrYHs65ljv/sHqvd1QYQ5+wL161hx
	 VKObjJAHf1i9ZktRJ6/sxYX+zxhsEQa+mLoVfink+AHurdMqkmDkOAU1gltcurG9bDuZj
	 dRSAfsjVs09wyCSLbHGu8U31lODddBRsbIEfAOdaiAhZOwkugL28PV76cSySdqDhi/TqP
	 3Vbmax3xwZSqEAmNX+UjWHJSpPRugjhIK7JhAsZZmiQpPbp03Ci7aLr1bIE+hMzx7nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
	b=vK3bAHt34mCTD+EHa8vefF30Tuy4m5QKqhy/LQHwSjL5DKJ+ruxABr1RR6NRtIuiu7du
	 gHOohzXd5lOh7i+Kf5oHIwSfaa7AygTJe84Dvrtn2e+t/aeS/H9ZCkNBLns8uMwoxY3q6
	 F50b3Gbg2aBYSRTKXvBiBaLr7k+O7IWugleuKrD1CUvs+V3T2J29L7WzOxeodCnhH/97/
	 pP9banajqXv1kNoGWs05Cl8oV4zHQb8/KHGDKAZVcok1EsY65LPGYUvIri6M6lfdoVM87
	 Zk4gzbc42tb5/b2Kp6Tc+5oj9GOXl1HKaLyO6xRrfMJVYEiByG1vx6SEuYO0z2w972g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDzw9tcV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0180D606A31F
	for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 14:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0180D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kDzw9tcV
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56075a8ef5cso41678401cf.2
        for <mfd@lists.linux.dev>; Sat, 26 Dec 2026 06:02:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293777; cv=none;
        d=google.com; s=arc-20260327;
        b=T2Jkij6Iy4fmEu+fJWo0YhHsAoSaNdx1f4A00LQhMhjGtCTC6qJJ5t7BLboNFbqbOy
         a+f9mD00V7Z5F2/hmNV0RxE5J0UmwIehLnffYFQFqHTVshthbOIufVNJIOHKoY0hm5Oc
         kcquLo2jLtzWoIeH8pzWbgvJnR1meTmYC7Xcwh0S3Qlws9miAyIY/nQKoAtJxMQMbqjv
         3zOehZXdNOog2+TP2oaliTsp0yHIP/9bPK3oaktHCJiozg32gJokIRg5Jhu6DJE1Ar9Y
         H6nr5gZQ6jQ1thLw5E18ByZHd+bq5UbckOK/+Q60LwFKbwsrXGEehMXHtlA6UbarVgeh
         1uGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        fh=yDLgnHaw+ctUPa0GX2bQqb2OfDUokr9OFcZb/grjdso=;
        b=kAA6DL5/sQXWSwITW9eU1mG7qaDWFNItWO19U3+AuQosDPEzDX968qXq/IKIo3jx/N
         uWPeeSqoQ0PuA+K2TrL+9V1XgrIGBkB1AGNjKB1GSyN7k7/3/OQvvziHzzHJxIBDgwMI
         IVSGCpaiICK8lprz4NBI3Xptn18BLJVjLVMXJFJnoYbJa4wnjpvj6SI0wgn84Z1p4xwD
         Ius4Fx9nwIF7P5ii5xXiddP3sWhloDKr2LfV8q6oVLI71bMgTivbhDtJrTvdW2prT8e1
         UwzT2RXKqbxauMmhV7c5VhpiSvhP3uhtZi1mQoVhhiPDxfGh2iyXeOYYEa1yd5nFyH5o
         kMOw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293777; x=1798898577; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=kDzw9tcVg5kRxmb26p5M6g/Vjko6MQlgYsX7Jv6/ePPtMXDaRz6hm0NuWqWIdTSGtw
         oqN5iNbDRtaMJeIo/biZ1ENsGuhasZ4QGSPtwi3lXGJPXvoh9zxL5Id786Hc3Phxbo06
         b+ZK7uOGCJA39hc1v9tJfuBr/PTuypgnWx6XElqW8XwzgjzBvC9pJwlkaxicqzQabb/R
         qMQJtzzWA25UX2Sp2275GjUyDfV4GjyCBlYN9oXT3kZHVxJn+zSXtnHGx233lLvQF8PI
         5rMcxsKfxcLrVAvl80gmpBA0+hKWj9dFnSQrUpHy028Exf1VjYmOmEsQcp1s6Zg4AZiC
         z26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293777; x=1798898577;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PccpRp/TtyjeSrjVbZ+Ox3Jz+zE2lofJ7IGfzkM2pYg=;
        b=zcZ88+cK5N9HCFddXpc66KK3TP2/oJKnAkYIslyunV3itg6xnpzO/BDXxVHEeLLaff
         9IuvbFmDwUk7Q8YYuSERIIjfCbbq7NX/pHTNMBVeZd1nbWOdT2oVwfxflL96xYOVZPal
         TgkqXUbbkvc+DEqF9aOT85yXe6cT/LkhxxmbwDHY0bzH/rjieybHENddWEV3/1Pr9vhK
         RB+Tu3I7ffRQ9RBx1gB4yZ2KcwNbXWf2aJ3O/WM1UVjX1nD1TMlRLUa+CkC/WjJLVqH1
         zk8Zso03BBQ/5Vm98rpCGfRkMNVmCx5emZLIjD2G+6d6TZfmYui/wviPAmN/lz/zB/IH
         VQeA==
X-Forwarded-Encrypted: i=1; AL+hErEHL+qUNIGTK4DnIQyS7rn9r+r+Wjlsr9CDABzY/ehScjIFIodwVEJLM4PQ1ApNStMe8go=@lists.linux.dev
X-Gm-Message-State: AB4q+uFAV/maLgmCG7j6mEGcIG5HnyHtmGRVTOsT7N/Z1vuGP1AZkbz8
	RgXxFFWcUKr+207v5NhWX7X0hxhrnYxuMYTRXcr+WgTSvAQjnezmDcFK4hb0vZSTxASL7ImPbA/
	Y7y2NECBkEi6CqD7LoXlnkpuqkXWakYE=
X-Gm-Gg: AZFdTZcMRpPFgMZETecBOiiBlAyOvd+28oltbQlBdNp5lYhLDFxZThd6LyhmDQCA9u9
	Z0FoHWWkN/QT7EqtiEmUnR/so61PrU1qhOTZR4Zs65j5Z9LVonVx+Tebo4eYrChQmGlsx+DvVUT
	ZcZeXHIvkLnUCkFXOfjtDtejx8GSE2TM/75wfY4Yu/XP/QRcm4M40VTKpX3jAR9jNvut6n63Z2G
	oJIHpsfv2DmlWW7qRJZiN3gO1PiXv7lSHYnlLS7txn/DmvlkkocAFNM1otCfsAppxgy4TpDtAPV
	oadX5J/cpAuffsTjX8wn3Kbe6MLmPbQKex5hY1wuT64/vdUwZLTY+nWzRePpK8R9J034H0ZrKUR
	7HN0Y2PQsrWzaGMXx6K9rrV5rx6S7KJaGJvhIb+JhWST7nCiUM8uM2jCMYNLVFNk5hBfrWR2YuD
	Y=
X-Received: by 2002:a05:622a:8c1b:b0:560:94ee:96e0 with SMTP id
 d75a77b69052e-56094eeab54mr245806101cf.75.1798293776958; Sat, 26 Dec 2026
 06:02:56 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260716171733.300885-1-akkun11.open@gmail.com>
 <20260716171733.300885-2-akkun11.open@gmail.com> <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
In-Reply-To: <4fa4fb82-2118-4ddf-9b8c-510b58835b5f@collabora.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 23:02:46 +0900
X-Gm-Features: Aa3M54o86pKbdKNvxs6lfbalsLbbDWzT39tteLjyuQYrGudTYHxIPDrRP1Lwos8
Message-ID: <CAKr_iV4Gqb2zqh-Dr3RuAWwbWGvahONu5SfwycOc=5vwdLA6fQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible for
 MT6589 SoC
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Sen Chu <sen.chu@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Macpaul Lin <macpaul.lin@mediatek.com>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Flora Fu <flora.fu@mediatek.com>, 
	Alexandre Mergnat <amergnat@baylibre.com>, 
	"open list:MEDIATEK BOARD LEVEL SHUTDOWN DRIVERS" <linux-pm@vger.kernel.org>, 
	"open list:MULTIFUNCTION DEVICES (MFD)" <mfd@lists.linux.dev>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi Angelo,

Sorry for the late reply...
I'm currently working on v2 of this series.

> > @@ -19,8 +19,8 @@ description:
> >
> >     IP Pairing
> >
> > -  On MT8135 the pins of some SoC internal peripherals can be on the PMIC.
> > -  The signals of these pins are routed over the SPI bus using the pwrap
> > +  On MT6589 and MT8135, the pins of some SoC internal peripherals can be on the
>
> Soon, this will become
>
> "On MT6589, MT8135, MT1234, MT3456, MT...." :-)
>
> So, perhaps, it's a better idea if we say:
>
> "In some SoCs, some of the internal peripherals may be accessible only
> through the PMIC.
> The signals of these pins are routed (blahblah)"

As far as I've researched, only MT6589 and MT8135 support this feature,
and since they are quite old, it's unlikely to be added to future SoCs.

Since the list won't grow, do we still need to change it?
Or is your point to improve the overall description of this section
while adding support for the new SoC?

Best regards,
Akari
