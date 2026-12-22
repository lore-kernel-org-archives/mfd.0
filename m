Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955789;
	b=q3i5rFoUFqzN4Cpj7KWl4xG5mgpkQQS5kFl8OqNFNKmOKluPel+zaTIGAa2ci3sJZsB2
	 pG0PYLmApaVGd8IpJfwqz8hM5GmxcTfI4SXZ6/ZrkmYHBvMbnXApgQMgherDj+7gt/uj3
	 nxno8oXW/ZQJbq+dJ6ku81amLRB4kXjJt1tIJaoOAkFHBZRVCOawaaH5rI1jFhUGVzyOY
	 jiITlra+UsiRcrS/lYxWfc642RutFWu8JIKUTnAzGwmQF5cAvhhk1Ek0aAuvQ0dEizo+5
	 bOk2e8PC0oOQm9IuCt4Li6w0jGsxz/uWaI6b8szjHvgBmt9HAn8tVsqc5Eo5h6XydHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
	b=vdE6BhNikFOA3aRdlrAMpjWP5N855sFXU1E6dL+yzSnlQL13dqimtKxgN9fH3BZikQta
	 jKp8v0KYAnNoyl5IgfzPASDn8ij/mQ4R/hGcS0ZAqtdv9lEeHmDCcJcNLMPRrGdkvQn3P
	 /hWctZr10iHV3Bqf9xgnuSwAnD31NUaF1bcha/ma33GtuE+HzuO+MiXKNpMWAlsdV+kMF
	 yjP8qysWDEq53sek4ODHvwK8i8+TDi0PdaeB6QMJ03JfKJ8yUQNUCLVgb5ViCXSi1Tp06
	 A1NsClJyaPA+s0CFIz0oT8VWtwGZulKWAb8+D1Bak0FBxb5GXdB5FPW/yc+I604ocww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+hq+OAK;
	arc=fail smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1CC606A682
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 16:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE1CC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+hq+OAK
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2862dbeeso246598eaf.1
        for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 08:09:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955788; cv=none;
        d=google.com; s=arc-20260327;
        b=LBEapCjf1CxPBpHRNB4F981K27GWRZ7UV+5/To2mm7arHdFji7iC416BlejRXk9pG/
         6KYSGKywcoRktdcBnS+H+MGRh1xIRaf7NxsS+5dxLt2QMj50a/ranrTCjAisZ8lTOFT5
         5fxWEAUiDlLK326MyzpxjWL1b3l2TfoSA5mB+qEnrz5a/YYldFqEHpwGlvXZvcLusDZ6
         6uaJYn3CnDp/w3KHfpQY/dcq7P9J0lNLgsaKdl6HTJ9c+kpYiiD1boPJHJ/lSxflX6wL
         jsbFXkHBvrHZip8amoM0cuHEK9Xpc3zf8UrhOJw3dizWsfBzpHcQaZo6zjzHg733AS4g
         sTJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        fh=XStVvtR2pe/ZM2SRouFKAgKijhX7OFNJzMLGmJdBIyc=;
        b=DmK5zCyi1GzIE2r1ow0u9SAfIlIsYH++ILGu1vJczs3Vk2W3fEN3GYKKpxpx9CY9By
         v2kVR5sm35AMELHuSd5TCMonGf7cE/X3tWz9uLuBDYu9ozrwzbvRW4qsrjNFVn+rS5iK
         Qeq4GCPYo3P8l/En5ve7h3jvztOT1nMw65F7vDLwDzTt3xOT3FKz0ybfKcg6frmmO0J1
         r7GZPxlEUgpY8LemrSM2K4CrEDCE0sSuqrxOWwbtXkB7NrD/9/fSsI6tbpXBQmc3AkKk
         GdoEFFMsD+1MIm0dDsXi1wgGM4rE6fHk+vq0YjhJX4MisOrXWRygkDrszaSaOPdvpyTI
         9q9Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955788; x=1798560588; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=Z+hq+OAKQ0I4wchwNus60XBYGE/pqrofxBkL1j9/uQBtATonmdsR3lhu/6Vc4GxCRF
         inIfJtpvEG0Ehlr5KjgyTGAippOkerOwWD0kq/bOXD+OjajP85O+a9OKd7nX1Shmr6os
         Ry+pdhFpshok4nTKRt1GXOco2UNCEMQtbX72BJBJdORm/4a07KEA/TYhyxyqvYo9c4ha
         QtmnGtFU/j0XrxHx6IPpylUcGHUHYKqiU+xp5QO3azLieIYcoCB0A+3eI7cFpxFxfRlr
         khvni4RheC7mb0idyu04KVUtreUWMXsg+l334aQnz35lwALqoQEW/JIm+QakyqIhDnw9
         bQZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955788; x=1798560588;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GG7C/90SNzrgCraVXq4WH2pQA1NzO5OM+Fm8AtWeDqw=;
        b=pKBlxQj3aQaCsHfGOAfnruve8TfDIM0E28/4J/yI38irw1JNg49XSRqwC0EM8xCuGd
         zIKU2KRB8j0dwSIAi1rvDHGffSvWwglPZKPc2DtGrOPLRJDcD6yyqwQvpHyE1cIUJoPE
         wGkIrOGTzflojHixJTNqwzgw70lf6hJiaWC/0jUhGusH/nAexbrQzDf8SLUtmNmYhIsV
         /W3d9D04qIoRLLWQjZydnjDxvXX+CSSrUgfzJ0xym6ylwWTB86kLws5O5bmphX6U/nhE
         0ARwNxzv/ZEzGzPeD4O4m7IPjm04W4XjE9afj46uutyG3RPEntTC5tnGhRLejv+yogDE
         djWg==
X-Forwarded-Encrypted: i=1; AL+hErGGnBmQwtnxw1BIlvbQsHKntSEl1npGRoU/8JoLauZdXf6+vbVPH6cnRp0hWSTNY92+0bs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFhAbTGPWZl8peUK1GF5hgZMFpu5dm81P1QaOxsh0bAsDtnsk5C
	LSNMKMdj+tvI5pcs0henUzlWTZJ8+gdpu9ALe8BwF0c/pb2cm/kUGYaYrhUPIa8ha6v2qcaAedh
	q5WQajYIu5ZU/8jmZPIicbSIxBoqpi3g=
X-Gm-Gg: AZFdTZcSLoEuwHcReChjgfxopjpDtVBskInr73VNxfy3Nz1WQTW/Egw9ctH5WBYcydt
	MjsGNmae9F7F3SOkRSa8pLNr2BpwTRY/YsmQbQkiLv3MJ4rjYU80tTnOrjtJbdKGyIkCwcOXkns
	Zi+XYFzA7T7nnJSmHdCSUwvEDc5gD/FTcLZXCmwMErXcEmKfJg84F4UpVGguhlsYA358nl1Oxf3
	DiCGr/y/OcaLBqKMWd1GjufrFPp8tnYvIfk0mOOfy1g9oWEJBgwEm93x6DUAYAWR3NW/Im6r83e
	Mh86amzzOEjULBk4vPjWh2Zsqr0IrcwoJlvfaLkP+0b/oykjhFwjU6mc9pJfAh2IY/1xbKCmA6q
	VugyQSc9T9ya5HpnCZmRJcAilT2aLU4mggFz7zLsS0Ls3iNiG1eThez9s
X-Received: by 2002:a05:6820:2916:b0:71b:b200:2697 with SMTP id
 006d021491bc7-73ac49a28ebmr1875102eaf.24.1797955787254; Tue, 22 Dec 2026
 08:09:47 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:45 -0800
In-Reply-To: <20261221-passionate-gifted-beluga-4eeac0@quoll>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
 <20261221-regulator-s2mpb02-v3-4-98160fd7eabf@gmail.com> <20261221-passionate-gifted-beluga-4eeac0@quoll>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:45 -0800
X-Gm-Features: Aa3M54rD2SEO9EMWVMD5ZIw_xSOvFTMnUil5N9ojiehIIZlypP4Z_8A2ujzWdlI
Message-ID: <CANiBRxcKrZ0qFSCTeJdinhi5MvExDLMHxkrRSVuhEiZ3h60Myg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] regulator: Add support for Samsung S2MPB02
To: krzk@kernel.org
Cc: krzk+dt@kernel.org, andre.draszik@linaro.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You should explain WHY. I think none of the existing drivers did that
> way...

On S2MPB02, both bucks and BB1 (B1CTRL1, B2CTRL1 and BB1CTRL1) use a
two-bit enable field in bits [7:6]. A nonzero value can select
external control by PWREN. Disabling the regulator clears both bits,
so reading the field at the next enable would lose that selection.
The generic enable operation with both mask bits set would force the
rail on, even when PWREN is deasserted during sleep.

That's why I save the initial nonzero setting and restore it on
enable. If the field is zero at probe, there is no previous selection
to restore, so that case uses the software-on value. One known
limitation is that unbinding and re-probing after disabling a rail
loses the cached boot mode and falls back to software-on. This is
based on the register programming model; I haven't verified the sleep
transition on hardware yet.

Best regards,
Jiang Tianyou
