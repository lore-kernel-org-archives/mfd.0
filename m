Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696378;
	b=HiMrc18MbnLyjS6/ktwT/hCMVnkRZnkgpuIhkh/GrxGH7UDcy/yljHqWtx+LoI0mEjzS
	 +rc/5pkwPeEb2SuoDFlw+IksnzEePnhVMhpBepDdo4K5CIK7TDAA+OOd6lBnGhQJqVAZv
	 3ylHFdqVCkVPMfxOEemi081y2/Y0gka5qH4CRSY//oZL3PYxAV6nIZgoH6W/5LgMtVo9V
	 upJYSQP1ob3xMo8mBZFt6Tn0WEqVYBN2wGr6FdHbwDLCuFY//4OV8V44niaAkNopOq8WP
	 sXelJNIPlANWhm1+ZnK6Tm5S6QKta0F3ZncgpO4wCM7dkNid5WsG5cOgL8FrqirF2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
	b=cEgXSP2srL3GlOZd+ySZII/t5ID77JQ5Ksf2U7HLBDLfCewPzOE+/rrn4l9/lERbUWIY
	 odPJp47b5E9FZSIQd4Qj4BUkgxUKIzkxLUFaP2HWr5BvTJ+cRkWBEMKCfC70qYBPNHa0W
	 s+OfQ6O3CUoRWl9rcqUT3zZE0lAM2xh1po50eojyFmJ3uLywbohchOMByBLMJ++B0HGYP
	 NZmNJjRd8tMTUI5VV2Sl0rlxXc5zoPSxne3MrDIFEaM7L4JCEEIinQoYLQrJkCGGKtrKF
	 RSBlhP+JNz93Lbl4HS+xsBXTnByWV6NZaATO8PLdxnqZbOJEOVu5ZjUa/2rAUWfYsEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMs7np8E;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239BD606A33F
	for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 16:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239BD606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QMs7np8E
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso387029eec.0
        for <mfd@lists.linux.dev>; Sat, 19 Dec 2026 08:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696377; x=1798301177; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=QMs7np8EEVUn9kYcZybaDgYSguW2UDI3LaSZvHU7WfqVskoh2/++hp83+a3+JGZ017
         HRALZMypQmnmExC2ZMqPfljJrNnIzEXv9CYvzrigevWgnAbVftnILAQ1V2rz+7kaL2CE
         TnGn2nUBafR42wBK1UbMZSqm6RYlk0Wj372rm1N9lkSvd42Ch9D9g28LYJa/ImC4P8jD
         TzNz06L8+VwFHSrj30xsJJ8+exA6AS63vcUEF7u56vkNIlI6r/dvCb/91Ym+gHupQyCg
         sHXWduaOu3M2oVCizCyVu6/6+7sBeFc06V/gPkq9gxhe5hYbBnzyNc4i0SoZJMvfreUv
         BPmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696377; x=1798301177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yyM3G5mlkKLTzX0t64IaDraUemAEfeOPX6eewPgo25U=;
        b=yCCWeyumyAdgt4xPzneF5eDpxh/bRa74VeL1OaVn2Ovm1E+uN7LPEfAgO+e93C3eNg
         ukaS40wsHpirfx+YpcOnEfMqW4BwURefO0OBUnUrFZtj9jKOR1Rbpqu198bxG458zaUY
         bhCeehOXU69hCzUCRnb5AUNGKZQiE5gInFED+xdncnbG5Dua45E8ATeckM7tKpx8TV6T
         sqQu507L7rehwH+ACgnQWVV4orEt1gws1trinZ4Jq4N3wEDoyz905RsOV6X+FnLZR57i
         PFYCRDo/LDABq9hU2HZddpoG3Qd6Yy5UsKQ6VeVNTQvZY/YlJYELrMWpsxGIT8PzvhjS
         cQ0Q==
X-Forwarded-Encrypted: i=1; AL+hErEsnV88JU9ba9zzr1wsP+nWcXjGrxKNuP3+mqIL5v+Ywe49wAHl3Nh0R0EET3fZtN2jOLo=@lists.linux.dev
X-Gm-Message-State: AB4q+uFXLrjLtUKm6N5OPN9sLKF4WIbOo3LAdRDmWG8QAhhT4by2az1/
	nq+8YU2K2jObTwyx1rafzSpr7iQn6MIKID5dxsSwpxoAag79/l/MVLLh
X-Gm-Gg: AZFdTZfPI8LwhGEYegWx2NKI3DpDg1AyrmqUT+FpFppIAccs93RlaK5w5O3PAZsqGI3
	8nlZ9afhbYaQjo0TQ+mhfzapAtO5QLuhM/9AiPPCEq7QAeF1PQ5ftnQIL+nLStA0E2taIz/QuDk
	mk/KevT11CVEbO1HonDi3lqKZYbfH2F78Njhq4ek5LTaUjZB/rh/xXMwkNRxdrn9EKCpjrWI1Vv
	9G0pEoiPhe9MfT7ZWwGnCTiF3UdPeSKyid+SMgIxYgo0FVriT8hKHANDA43pBk956CKolC7pkrY
	a1qZhN4oaGbSbz2gVnX42YBC9E6EdgKLic9BqJv2RBrjoD+bFLekxgX51h8NjiO17FMft+BKPQW
	pNQ4DBuJUcL8mxKpbOAPUHxrVPzmKtFvFvadP1rkSy6z5822NX0gZ51ECz2qNtLrADiHJWgbEX8
	doK4a243tcuKp8VLerlKEssugHt1iaQA/W9q4PR+SoWzMHc6nXe1eDFKfFpwsfBiNTyGUiDRz+l
	/7HE4XAMxMOm3gawsUfYG4PSThYuouN05HFj00uZX4L+rYkH64Sh5cWtqaGUlXuud4lJVa/iO7i
	amlPBE7oMfVHNbBAFePklXVfzn12VcoqAGcTpzfFLNbB4O3Xf5d4xigidCHFpQH6B9evVC1tlpI
	f07ww9+27Se6gwArNXNsq
X-Received: by 2002:a05:693c:890d:20b0:389:aca9:1cb8 with SMTP id 5a478bee46e88-38a9d091e05mr1747139eec.28.1797696377073;
        Sat, 19 Dec 2026 08:06:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm7640315eec.26.2026.12.19.08.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:06:16 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Quentin Schulz <quentin.schulz@cherry.de>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 3/4] mfd: rk8xx-spi: add system sleep PM ops
Date: Sat, 19 Dec 2026 16:05:47 +0000
Message-ID: <20261219160550.2496966-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-3-cb12621c1fb4@cherry.de>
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

On Thu, 29 Oct 2026, Jakob Unterwurzacher wrote:
> Add the same PM ops as rk8xx-i2c.

Tested on an RK3588 laptop (YourLand CodeBook, two RK806s on SPI),
v7.4-rc6 with patches 1-3, upstream TF-A v2.16.0: 5 of 5
suspend-to-RAM cycles resumed, RTC and power key wake; details in
the reply to the cover letter.

Tested-by: Weihong Guan <weihong.guan@gmail.com>
