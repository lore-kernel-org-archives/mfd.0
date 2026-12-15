Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354266;
	b=FLwoQ/KdH5vRVUVAOKzpCh6LvQ1kv+wfbVDYulxrj1A2l1Ocz2JAiM8ScTHA0RYD5sQR
	 QU3Ul96FuctL9mwtowzX5StofYXm9yjJ1y/TJ3KaMTSFWzBh7014XXltLEDY5z4tFHA4m
	 +s1y9iWoGBM7euUv64urRuc0gXcbU1GUliK8d9a6oO75L3fyMnSlVbcW25EdSNIMQ6q23
	 FQVqFM2cSPopAlDKqiapjTN4V5UodSWN/exlDSIgAuBlvL0sggy5hEwIP8LS93+kgYA5+
	 PWNNTcLnAUGa0Ilf/tiETG+0/VANdNfAJPFVETRn3HFm+7BnGHTLuhQDCGs28ef5svQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
	b=jHRnf9zxoeg3ZwpCk7P9w8rxCt+AvOAPqN0sax7cAmAtY41QG77JAYBSxZxTwS9uoBel
	 Z/yMb0+4+Ds1zoEVxibPuVorHEnvT1T2/MFpMotmJmXZColP7NZSl/8vVKD8jNSsvyDHv
	 PJj7W56mgSYj+4JCNPL1W1Hh9phrKknusZ8ubVoc/XJF8zGNSznBb56bClka11NbmBdTI
	 Io3wQKGRavabL6lQ0VPG1a0DRklcwh63GgAslcGFyTX7u8pVJb4Ej82t44/TByjiLf4fi
	 yTocp9jQDqE+vaeBljLPYyxGhhQ2JTWFhW1/O8tFzlRnIezUnXJw5WsI2pPeN42o1HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/rE0NdX";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1AB9606A31D
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 17:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1AB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/rE0NdX
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2dca7d39so1544243eec.0
        for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 09:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354265; x=1797959065; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=n/rE0NdXbpRwIxBTiLL/27Nm3tWVqCXYdwlHg3oViEn627ADXkqUASWo26u538rIdl
         YNjjHFC4+YzNJERzMuzBkwfxV4cR4lpJen7ycBBvR0fWjABwxcL1lwMEAGp6smN4WuKK
         cU8s6Ss7voJtXpP7LmRT8O7jOpHOkiOFWEWsfuwdCCipYErnuL4GxNK3g37VWQhsW2XB
         RjPc/H/PvTYA3X06MALa4iyim4/IRuudMZDMcghUCT8++dy5OvWPR2fgKEmO5jofvZ2t
         uwN8fycLIdJ6tY1Ww5Jc+AOIYToaTzS5g74znBuWnBLHZZSJa0wUOo10v+2FEoJK9s8g
         raNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354265; x=1797959065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GoCF0XKVUKOoROktKPwtPEvT+5mgQm2Ucd7UECcddY=;
        b=Qi9K+Lf4rsoucspaeAjAZmy1ySO5JlXaH+xHqM1PQ0eh+JL0sMrRDlckYGS9PSuzFh
         kiPkSoZz6aRYLXagqwC4Y5pbotxAYcPiSFD+d8kWguIQWIZqguvuCxO8LmlyjB6wuDRW
         L+o1DEOE9fv2zducurW3Hga+dP+n6OoACXepux8ekpgcV7QNMPOwK7tuCMvSXNUWdstj
         OWKAwY8FE9YA40bDjL3KQYOQGDbbQ827NZMMcz5GHO6DQcNYgzJHQZs8+DwwxtXwnjnU
         Fh8beNDsrneYU54/FEIN8cQ5L5Ub6oSyZ5vJ2gx9LR0Qgnrl10aZvrl9qzsNjJ1rMpzw
         A/fQ==
X-Forwarded-Encrypted: i=1; AL+hErF5Jui/iKfS6fFoNdYdtmdh52kPKoVOEUB/C56d4KLBUTx7gUgw5qD6Z/ja75eNJllqJjs=@lists.linux.dev
X-Gm-Message-State: AB4q+uFsMOeoBqDQGB1fM280iOxNIsQY8JDmCAzx3+jaxyYs60Z1T9HI
	iMZ3/2hBtv6kH2XoPNQivrqOeFterQGzNoEdNcFBFqsrMXuZVo7IGuoF
X-Gm-Gg: AZFdTZcLu2TOI3bPpSjOAJHsqGWBlHZNd+e4cb7IuPDkQVf0btMTDvfzHtG2LPLBWKR
	FHxUF0Kt8SFHJmt/9OtpgE1DxBVAnDUhk/jtow0DtkJ6pYTF9NumalHYA558vzAnN3BX/Q5ZChF
	YHHYGIBmNzRcQZ0gRnEicRhWFOw83GKiWbaT4DsvpyBLFeg+bS0jyRmA33N7G2H6FUSQXNOuveh
	H3Lxf2rygWmRlO0u3LmFIoPK7oOU7vQJKRai1TH15OD0HVvbdMKjc1OGUzFkpf2vhkXD2zJBBWQ
	aBxg51zh7BrFNsUveNs1u19sW8M/bCXosoGyDQJ9PBt/+ebp4/c4lzdf1rON9aof4TgC9dWjbhF
	DtAnpmPTZlEAUO1VXMCSiNj5dxDlHchg5DYMotjJPUEjA1x2wUQ2H+UZOEwHSXWak7Nqv8hApge
	ljV4QeuK/jUFlDoc377VFfRi5B8IM9ytT6A1qBvLw3yvxtn+A/lWfT3fnpnXN0v0u9bk2bK1Nq4
	QmigiOwqF4iq9jiRHD/NkZo4NdVcmL54IN7bdjW7YPOhINIhjmRyOkdnyuk21kibJKih6Wz7YLQ
	P4280B8yFi9g6CBRN0zMzyM8G4OFR4fKB+2XiBOZSTnUj2FX/t/qwBKo5R1gAfTR2FQvHHgjc+0
	Msv8nsiY1bXZLSbd7odcK
X-Received: by 2002:a05:7300:b599:b0:387:474a:c46c with SMTP id 5a478bee46e88-389fc92dc25mr12616651eec.12.1797354264756;
        Tue, 15 Dec 2026 09:04:24 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm2430984eec.24.2026.12.15.09.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:04:23 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 17:04:03 +0000
Message-ID: <20261215170405.2073856-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com> <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk>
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

On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> +	if (option3 & SC8886_OTG_RANGE_LOW)
> +		return field * SC8886_OTG_VOLT_STEP_UV;
> +
> +	return SC8886_OTG_VOLT_OFFSET_UV +
> +	       field * SC8886_OTG_VOLT_STEP_UV;

Hi Jun,

On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
never used), with nothing in Linux writing the OTG registers, OTG_VOLT
(0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
microvolts reads 1.28 V (1280000).

That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
minimum. What does the datasheet say the output is for OTG_VOLT values
below the selected range's minimum? If it clamps, the getter could
report that; if not, probe may want to program a valid value. I haven't
enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
constraints.

Thanks,
Weihong
