Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052125;
	b=uxuVHPCKM4KYsk2GpEb8SrjYrwEXGTXWSdRIX0c2qoqRnTbBOi6mLIZHTxdeEV9g9YSN
	 Uygnnf+DE0VG5FrisG/VTqEbyq8ZlRzfQrffhFdeVvYcSicfOPnT8au8eOKsZzIa7as/U
	 enbMNs1jdw+mAI/ICYIbSza9mNAbd3DAQPQKC0FQStYynlrMAQnPH8GbvuYFHCWNdDdGD
	 gU4dZvsqOQ6ChQyX2bDK30YxccExL2x+NJ5ryK5UewvNgUaPR1qUnwSdhHm+d/VdKmKsw
	 njt2u02b1+Btq+7hSX3lc7riv8igcoFimz+Ufzk7W+O2TCHArryl4vxk5oZUFFIQ8AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
	b=XmCH2xYuX8BpKAUovoLWJ7n/cilt8lUkhZflOqhYXNHqM1nXK78caLW81FelSacW367E
	 lbOTwC2lIVjvxvjEKca7EP0gIJX9TzpnLDjh904I3zYi9YkZ+zRuJt4Pf3B9aiBwXwbYR
	 3H4DZaxbw2SHT7sRL2fOqmCXDh9QYmvA+EBHz4lZ7XYmoBqJkSdtF3OvMDK1ANHPqHPtu
	 t8S4/+YOOC/xbG6trU8b7A0NAC8FIXo9jq0gZGnkRrW4bwBYF5u+aQhm2oS861tETXJ52
	 mN6ZhLwBfFaTRkTJYZI+DC3QeW8Zl1tkhUh1TJucEnYHitS4EtxgHRkmyIXrlMeg3Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUF6L1Xc;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4C62606A69B
	for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 15:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4C62606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zUF6L1Xc
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ab4354db11so104682641fa.1
        for <mfd@lists.linux.dev>; Mon, 30 Nov 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052123; x=1796656923; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=zUF6L1XcNiW95Hz5mrJ2ihdskG/qeRh5GXm/tnvtHXUnz5obYW45FNwPYVGiSM8V/6
         TS7TqjNy3cEsQrKuE1UeUBI5vS4DamXsbXdPNEeXGwYSqSHIAmIgWUc1RUFTliawDTHb
         sMHqqyFdSdzEg3GlndDlmAKQOYVBJGXNtKMQk6chXPjlIuT3A8FkTCw2/IzJqkITYsLa
         MH6mnrM3zl59DzooEvAfiv+lC7eDUQVo7rwSZ3kNoto1Tk78O96F+c/g0F3vFbSaGsOJ
         1rGhHI3k5E0kreMPo7iK5/2qcJ+m0mXm9kxeAG1VEn2hxPep7QEB9XwHQ4djN+kznlz/
         1nPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052123; x=1796656923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IsM2NO7V76UDKySIBXKdGAtTzDUqkkZBNel7avbrTuc=;
        b=iXRyzdE+mA4SeVFu2GpZUXBlYHSQ9ZTIFZLjulqHAxPOIAC4gomb+WgRy9FAon/Wy7
         EIuK8i4ZbeGWLJLAs69db3IBFeMos1cx9ngBxxbUzeq38JzDnGsyEMkRbvi8MskcoM2P
         WYniFIFvgRzWDxYkXSXWzuGN1xdK4prliQQWYtC9utQygfd+U6x/4xIQWosEQG1gsxEq
         TtNZRHOC9qZSMUSVIdASV0XZgQBRjiojSULjAPaJGJD1h+Ab1gelbrQ4/xGbc8SA5IAk
         WpnG6+If/8W5J7dj2CbB7yeuWZ7yX38odUTTILiiUCkp/zFqD6n13CPWGjAmKsNHHfJV
         HCtA==
X-Forwarded-Encrypted: i=1; AL+hErFPshQjtK4dIVXOneVg3990TyUu8xtGSt/Wc2ZywsmWXoFyeGagREatazCdqrLZJyLqiBA=@lists.linux.dev
X-Gm-Message-State: APuU4Z81Y8Vnp/Lm9eAESOBgXZOzhxEzrypaOJYAqDi7DMRulKJ8WV3m
	BArkdN3CaTzvI2wK1vPYaFrjtP9iw93lWhrsXTHkwvzg0AMy2S3Eu4bf
X-Gm-Gg: AZFdTZfYZHLNaiRMGmTaDuVT6UAIyX28HD9IeUkbnORGiry3YyzMVxWFqbkUOYCYQsS
	QwS8CdKvIAiwbjhcpAWX4AXZr/ducqSOlA8FQ0zbIr83D1epzXrK/y6N1QGYtcoFtyubS/E3qst
	jDtmPeuUzON+22UeXZXp/BAietINTnt1+GftOk7UKjGImEHIYNwegYwdEUMgCprxhbEoHo91c9j
	KLT0wVpQxvRFcwgoH56fi3rierUjQ+3rlwxoSbkL3VsNs13+BG0DOqRvDBTT0yvUe7fzjb+1XiH
	8o5DbKa5wG6wkc1r0R+Ur/76VHNYjatThzjVZsBQIj7JXC9ygUBMd3UDlrsrDU8J73VXo7DzB+n
	vAjvorynTO9qzYQYoGeDa/OlyggQl+hKdIkH1Y13iy886z9jG0LFNKSChL4NmSpa8u5XNQ4yzyR
	iAnONoD0Pb4S/2r0507VrIzRMJrYGIUPA7QVUxRyekex1pWvPFttjhEOByKdVEjtaAPUn3071wZ
	FCmp9MuODMUWzHx9q2SKZRobMQtOoMzDaF4crA60/K5CeJOHy8dDVGu8ZXyR/fYk3PdH4BnhRdr
	HQ9LKuLRO3VK9UW6/ib4qy5tOv5pW2amcxzXs2SR2QoAwsz3WMbsbQ/f8rzsDlaOgFpL86w1Wf/
	9UADeuKvF9ZtoGDDg4PvOHGiFzNr2fxI1Xd7vNj+aZuDtmrXirOEOZKVKE2nW+tqVvOoM6zI6sq
	wSYfX2karOE97/K2QvutxTlv+tTEmMazrXYUGR7zGGLwat4anV+KHG
X-Received: by 2002:a05:6512:304e:b0:5c1:4d5e:90e2 with SMTP id 2adb3069b0e04-5c1bc7c9f7fmr8785630e87.27.1796052122645;
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:02 -0800 (PST)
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
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 17:21:56 +0200
Message-ID: <20261130152157.1120287-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:50 +0100, David Heidelberg wrote:
> +	return pmi8998_haptics_write_masked(haptics, HAP_ILIM_CFG_REG,
> +					    HAP_ILIM_SEL_MASK, HAP_ILIM_SEL_1000_MA);

On PM660 only bit 0 of this register sticks: writing 2 reads back 0,
writing 3 reads back 1. So on PM660 this sets 400 mA. The downstream
qpnp-haptic driver also allows only 400 or 800 mA here (ILIM mask
BIT(0)). The stock DT of my phone uses 800 mA, which feels a bit
stronger.

Other than that it works on a Lenovo S5 Pro (PM660, ERM motor) with the
8/9 node: rumble, constant, sine and custom effects, gain, and unloading
the module while it plays.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
