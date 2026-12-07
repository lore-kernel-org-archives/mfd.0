Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=thYO+vPORGtiFuXXP36VSB1f1TTxTgFTQvIrPwVzVjuG3ze52jemkOR/i46GE3iQEUFs
	 coQ3WAOCGfl7wVHvv9WTR/QIEYcVa/lOWTUnZBSXhXBtuaSRZoUURA+pN+uNcMQ0THoi5
	 Kj9Ax4VYqGpx/F6L3kWpwT3zKt+hYJavPTeYShEN6NjP+pedGtT9fnoG2JPuc226rve1t
	 TrShgUa6pmi/I4zZ5v1LfCJpunbHjBSpF1TsqkoeGQMrxinBwBtXaaPrTtISMGzf1xyP4
	 7dnFXlBk2U+dLx4cvNCltDTQc6sUDCRqNOX7pjA25XaGgNssVt65E8p2jsYkpFnJmgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=z5upmoNNIax26UG9HGCJp1H1l63sm5Di6EAHieNYF07g7/El+KEyJ1Ij26WTwZyM+MYa
	 gHHt9vjkyEWGxhAHUDzDHSX92wH+iKtDxqTO7Sq6ItCZNwfpRh6zfdgxj7q0uxpqdlz4/
	 /ZOWNKx4T5HzIKUmZEo/hCqgmjBdz/gFJ1iwWQRKAUIIdAghcv+vpuCfZVFC82oBuuftE
	 2EgzAkmQ3rlPo9ZQkPCAdxOA3nr79nBnq6OACLPIU0oXEjpiY+wyvCtTb/WmunQXT8q3J
	 ZY+uwQd2HM6eBr38OfnDtBHxJ9yfTnQEYfgX0oeAT2l2MlJ896B+NtbYJt7flosfvGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5N+PvP5;
	arc=none smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C7F606A322
	for <mfd@lists.linux.dev>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C7F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5N+PvP5
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so24913191fa.0
        for <mfd@lists.linux.dev>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=B5N+PvP5ll+ZrV+U3WCZqSGyGpENo6K67AB5kcm5TPgE/nOc/qCh+++S4gYAEs0tFt
         oHWGPdM/ihkqQS1UOv9XkAEISgQluuOtD+FkUWWl+pKDLWYDh6XL/nX+JMWEt9X/oymK
         ooofTbMENgrOBR/XfQ9HqMcSsE7ZZATcLbVIhgkTLtb/M2NF135KcYeEq1Iuc6u2Ah0J
         yoprNaUYeik6am8BvDVzZDlmcBM5qasXiI2yfOvWbj/s58cCcqpnvBGkUueu8+qFgS38
         7ak/A9qA4rHf/emEGFm8P7kgkbovKshed4JI6mPbAORO1CPWJsdZ/TZLydFubNrp5Y5m
         9CKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=WtICqAoQZfAnmnWMOZ2lK2CGEXV/8s9WOsRw7wj24DgIHYAfAkiRVYjiOjc9WiC1Pp
         1pMx/grShBEvCROR9DcVBaxpONS9a13YbRjIpLBOtM1aN5t6MURG9PrWzyvoAqiHExGw
         TtdBrvv3wNAC6G3SxtyPvhKl3D/+waHV3heI+wuoF4peKXLxUeiH5dnbvAku6yCxbpq/
         ccwk3F/XL7AHrTy1XhIKWw7SAXaJHMmA8gI0jZrRCaGWc27mTTkjPwnHvDhTYBi7JwGf
         dfS8tNXeWg/Y+FbfUDp2Jr8c+qVATYPSmGEoi1ymsrvRSJCf9M7dcogoo7SetojZ8Lkm
         AeVQ==
X-Forwarded-Encrypted: i=1; AL+hErH1HgbajW49SvGpaVquddFm/sYVd0CAPeA7wIrjTgXcOVwQieaOmYB1al1OseNeBVCzgKA=@lists.linux.dev
X-Gm-Message-State: AB4q+uF3MvHT8XIukxOQ6Qz36/wDb1ZOyDWnn5QIMOIUovJtqQmLrmRm
	YU7K++oz35tlTO3/LLqFSjOD5La8cJCaJg1JCTt6XWweAsHMaZwJT/NU
X-Gm-Gg: AZFdTZejIDTYoM5SDJAMFghKRP2kJJamcPPqiz/kMoqYYr3u/2A/WkkSmF7J/QNNTGY
	GtcmA29L1h6dJ/z9KA4lG0STjmvYD6eyw2xd62ubW1dUQmgWonQjHQHpa43v55V4ul/bNeeT5Gk
	2lJrZxjUtfhr7q8/tslnKXCZDhI7shOw3MXnv3hpBUnHbQJ/weC4uhsAs6WEYed7k82rJoOcikT
	y9E1AQ3i8Y/15DwmCQenKtdCLsx6+mVKj+R2YCBxANspEAMG5r/SK3fsf0glsZ0c0cWTCqRSTtI
	3AgJmLvVV+cKY7qXf3wK+EcKDlqLgkv1M15L/mIDrmaAkQlLFOfwr2uRhURHaXuqUwEoE7+bBa7
	OsDFTTLIkp6H9F22/lNaS41mTI7EeR8fgXVZ+sl8M3nsnQt/Rlv84ytQHp0/E1Nf0aHIfkx0QDu
	tBUVqoDRYOWIOdyYsSBCdOkOtZW21TW/7Pcazq7CYG3KSSyRKEULK3K0QVWxMq/VmJo1zoIrwjJ
	4WA7Je0cHQTtYmQPYZZPSC2tMT38ghcFeU76QippUFnUu0QXFWNn4pIPU630ge7riTcrrAmGuSo
	VMWnFJxNqCSiOaHOj/B0uQyuDC7yVYohHbyIsFAjbt6aMu6ch6NlJ7IFKWblvWL1EBkcuvGgrtw
	d7vw6an0xS2q2/MZfpLu/TH7MVwdIJhqrfMBnVURo58pRFsrvOtJdOw1Qy7/aNqyLQSSHtJ5z5C
	KYNGffb6oJSYLNI09SvCN1OwYguNTaMd4=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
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
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
