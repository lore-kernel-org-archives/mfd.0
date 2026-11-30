Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=SXIjgg+LzWMI24Z8SW3mFyXV0DzdoQlkSnp56jf3TSQxeGkhkI/0yjJMEOdK/7ijaqSO
	 ZMOqxCQBSsRedZ4NiO9W6jUPxpOGBxd1xDLqbMREEHe6QhSFNBvLpDhbbyQQaGfG+N3KF
	 49MWi68Z0twgYCVqbZ7c10LOGEvSCknKKZ1V9O6AePSa0lf+zNKQdMxXREGQP0QUQN+pJ
	 2/6NRbXIDnrHlRCo9Lgz0CkIQpq/11rsNWzO/Pzb8ukNonHM/YIji8I/sL/OUwa6nSlef
	 Y45k2xAmwgpJwd8cYkCyjeBCgPkXu1ehp/azaypr0PNeKL6iVyNr82JN1BY/YE1/o0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=Z8wNhxhYAmhtQt/9k/skHlLg1r854/smnrFjOJXldQbBtYuzWQPvn2ycn8TUf/470lB9
	 ZUiA2rOEQJoNJmeeEbM4ZRfVzB8VwGpIFYIXkUwJLgpanDIUebv90nY8Wn4KdcCACuenI
	 B/uvHzaI1OqEPdFGcV0LWRpDn8+ZXKmJRY/PELcDkpb7atYXTJOUsMhDtZtOanbFHj+4l
	 dqh37mayXaaJs0qYS5V7npY0EMLs7n/gE8LCnbTGIbne+jh2V5PE6gUkG8bmCfiwTHE+6
	 czC/IYs9KJgfeXC5Bb37+coUGtMf3AqPi0nME+xVwkb3zx7Tx4yKDXxkN1v0s9qJdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzc9pleX;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A2E606A6A8
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A2E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dzc9pleX
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c1b8120565so6731046e87.3
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=dzc9pleXOFFbPi+BxZ0HY8vK6qZF4yrLxplBBd3Pte3Rr5t9z3cejxeC4MuffGte04
         K57MfE2z1RNORtX/C0Z0GYFQ9csUxSTXHOPhNdmFmV58m/SRODyxEb83z2OFBWyofZGD
         C/8I3JG3UspXRllaYqBrkVF+Pc3K3MXFsvkKE7vCf68uedGla2sso3DahKQyE1rKVgsE
         DZi+CcO9peST3GJnvWsesFPRRzmliOIV5PD4Rf8jT6fzJRqs0Q0TY/rEXM1K7ec2J+57
         5gv9TNKTeMUbRb3l9km4sOV6sOZqRFRdthpUzylGXvCffpSFuW36dsGhTJD2QaXeidsu
         vjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=ST5H651ikELwFVHZ+pI0XJmMMot1lPGnT0OyQ42N6u0PgffobD4BCGWm0UVQ/uiTCg
         RUUPDxTY5TjHeurgE9XLtGdpCE0qOi6xGx16CCRgCP7bTYoAgLSQOlmwaCzZho3kEsn7
         T/cgpa1YppmqoSj76lu+Qk6PGWZYaqoNmNMHwT3oHmA1Hqtw0axMnTjrb/aF+Mc7ZM/0
         RBqUrVv/axY/JWTPATZJMAdCZf6QnIcNwRFvjEE8u2bexUW8jg1XtFoFwsazaeEfQ65J
         PAOYJeD8N6mnPT5VoK7bjnivJsVPir0wAzfja4tCsxe4Wv5xe9w4CgyoLOpCcubesX8X
         ZJwA==
X-Forwarded-Encrypted: i=1; AL+hErHrrk5OUL203xP4GccfTybRqAfLNLQCU6TSIHwNOXpV1E04IGaeDDzLWNx9eVMudIepEcE=@lists.linux.dev
X-Gm-Message-State: APuU4Z/cDW+iDH8Qz+BvyTELPam4vR8HQEtihXR3lneqlLP2C1+F0LIk
	Pott7eguvk5dH+fM6b6i/ixtekaghokgXhtQRHXX1Cydh+7LVHAE6dIj
X-Gm-Gg: AZFdTZfzEGZBZfJ24vuzoYLQoHRIwK+bBsFH8ND4cMlktBTZhEqJxyk9Z9lcolO4kZW
	ZVcpYbOJ2M0YDe2LCKC6Ch3PwleweeAqX6Mc1ah/H79jFJ1nrhyBBk4VKSYC+43MV/o6e+QB44W
	QP/UuMu1WmMb487hQXBKDdxd0RLqUim98qoAJEM5sZAgxRm+DWMIGP4eAHEKRgAgK74vXl10XVT
	kfbl0+6sc0lqIHTFbpO3exVnNyDYeEN3vcIP6r1wqmptPA6PlsOAhhC57HAgdeimClhgq2GjL/w
	ztWAc1Xod+w7KW6alRy37pSskZOx/gobAfeGCoVz1YBW7DiTnYWE8uHImw1id1LVtz9JAhNnFEg
	Jr9L31yaPc1h9CNKNRGYkda2JndVinB2xedfZT+P5x2U15xpQwWykItPEtparPMdy99KNXlIBGv
	faX7Jr2rc6j2jQ4Q1Fj5yTT1iSAWj2hz2p5rzmoljK4Yx6CzXXcmXiq+h9S7tzMmbKXYXPbbNrP
	5LY4XA0wZu9FjHhvtW07b5yTD27zoyyZBfWe8bjKK+AhXLgfOypjDSSvTubFmpvjjV+xHSnHvmu
	OhKd2RQGHevviHXg91nN06b1bJ4OGMZMZVmaS0jyjIlggts048+QwEvRqzv0bDeofyBdSapY2tb
	db+p0Z3fk8L3Lg5X6G581tzMAaP6vvG9O+YKsfQgayMDmsGs5yaTlRB9nuV2aKkBx0PR91MeN8o
	FyggwlXRIXeVdYfwT9QvKv/TPHh9Qo3Dx1C+y1Fj4ol9E47aERXMR+
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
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
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
