Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883615;
	b=Jzs7VznsipC+1c7E2JsN8hHNIpudqjEVemnHjI6jciW9/WkJU3gO3CUuLxunyWyNL/lk
	 pBnrl7p999+mYg/JjXcgj3AgRP2YURykTnP+CxVYi3YdbR3BN0ZuWVxUVqZSg83UozxMh
	 CAW3XsU4q9IoqkrmJqLMUf5IRveSkS2Ot73Q+9n+SKrPn7WwlKjqe5HfaAiio63PBvKow
	 1NMGUq7B+544wA+YxbMLSots812r4T9jpYQCbFgw5W7GKd2jGkaZrH07xK8QEM+iQA3Up
	 C37LFhCAlTY1xI79x0vzhzO3FuVXL+Dd6M3YSzNq9YuvrAKjjk05Afk+KJkNdXiOktA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
	b=FZDzMws90a31TgXtb+Z2iWSJBayDztTMgnRLnl5fAeGt3nmhRck+1Ub9jj30LfTuJG6K
	 2U8ZCrUCr18G0jY0SyXIW1SFT+rb+G7D0PSf1CA0T8rQM8eCJXIAtE6NfHikiA1FQN2Xe
	 7uGRtTVhJduOPO2G0tb1xblVl6eelhVoYoegcD80P+BeJiPBz50VmBcNHpFhowYBz9SY9
	 1xY5+Jq0AZCK8OHHiM1kTqjKxxJXB79LgeBzep9KlGGf7uMhYNsqbbM6ADADOyNgKPJwg
	 CS+KlI29XCm4stcdR6Nwbo5gPl9fLtTdn5syWNBR+33uylEc3kgX20ddKCGyg1cLhtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT23bQf2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F028606A683
	for <mfd@lists.linux.dev>; Sat,  2 Jan 2027 09:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F028606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IT23bQf2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso65197415e9.0
        for <mfd@lists.linux.dev>; Sat, 02 Jan 2027 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883614; x=1799488414; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=IT23bQf2m74ABo4sWlJIIQ7aLW6bV20EVOGtrD3PkKUS5bUrhNlFQ1b8hFi44yBMNM
         QlRYgmOUb/392K6qt+s/KfWsc8+ubcWLygKWVBnlGWXxQLNqQv4ZLBL0QpxxPLp2sqqs
         WVOFXWDpimv/9th+z5X8QqdC7SnCBzgSiRaFkn6uBBt1TD3V67t+OKpBXGxZ6LG5hkEY
         S4bmm8Fa+Chqm6p7eZja/6064rQz0ZR8yz4+PZ/XoX3rGWz7F8IPH0pHjBJ/UcAP8tgC
         /FjnlWuf8VafGUuqFQKlST2sHp6B+CEVlIMEv/W6iR+bF7JlME1TArjQjFMXQj77dUxH
         fvhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883614; x=1799488414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=ZnFakRF8xtN9q+DsYZD7CSDifcq9U2arxwnNXwJX4T+MqBEEByQnY/1lAWOb6mJhFi
         r/2CinNkxwkh6qAuhEQprk5iMnc2nX2iZn7Ysk5QLX8A9/LS3rfG31DpvlpUfbvks2X4
         Y2ky5xFlLq6LjPKEUdhTDqlZP6aFjr8dbDobvnUKYV6967572sYUsPpKEUyM7L5a86H2
         rtD9QPaIENOrp1Mctjax3kOWu9kV77aogH84FZZcaq7M1VdJIUyyTHDsE3ZLbBnkvX9p
         9RotFh3zhZ3tq+Npxxju1w0GklcaILN3yeZ/bNJ6WIW+ZymI2N/0++QTrEXbubWAGKao
         zi5g==
X-Forwarded-Encrypted: i=1; AL+hErGRWj/bMcff38sNdsZfHNCwyUoNmM16UGC2hwGdMTVfVb2/Xg5A2EqhBAjTvWILab7C+h4=@lists.linux.dev
X-Gm-Message-State: AB4q+uFVAvzTcJiJPioSK0zCWDHzVZIv/CBbp9gIvU87o1hTT8FfPzkF
	/SbcNd8VC2htqdbx98okr6Nl+xpTH5e0dVevgNiPs2SOId44HQ2IrJVi
X-Gm-Gg: AZFdTZfJEhZaETx3vAxjbrlYhuhJgiOsdJABAGb8Z6rxnw9wIJWjgtbaj4tDvEcL/F0
	7gjiPsmin4dfX4Icd5eeNyGdcIdHLDxTHBZ6gdGY3KurDP1UYc5JZSdNJpVjIFN8i3ro6kS7WQo
	z6pYG+vtUfGprsK7wQUAKCInQWAH0GoCCvR7mzL2CsQ5z44J+DwFXC/vluLThS6QAzP0aeZjaV2
	6yr1DZRI4gwZhvi9flKBO4dIni76UFDn6mBX9krRvZ/5z9irBQbW2cMgF63/Ex+vvE/jfKTxMuS
	e0Ggp0LpKk53AbHJLkpB5zDMJxk0dHifRWlWruliRw2OuhWPPHRgMF0wrnwEtDsuH/DuB1t/O/6
	ageNcgANFUHAghsTAq2N9n4VYgkYVx70fLkvFI4e35tCV+CLELjV+stuDfuJclG2HXx6enhAZlo
	ZG+P5w48nALk+LJWvTbdOLjYLKLHv8ZE4kPauqatI2uNb3ySMdOZWA1vcmy3zL7dwyPLO2UhQRD
	lW27C7M283FYSpL47t6a3yv9Vpi55S2YsI+pRBQNAqvrCrp/4yNzYQNxoSdeQNdvABUVcsmeI4N
	22uhQSO+wJ67XVkPIqaRgl4yylDAMBUHgqm3dwz1zsOTi0Kh35g6+nxPa5znHMYGXqXBwcB8GJF
	ODAp2Bg==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr510822865e9.29.1798883614134;
        Sat, 02 Jan 2027 01:53:34 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:32 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:30 +0300
Subject: [PATCH v3 4/6] dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270102-zx29usb-v3-4-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=955;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ptM41UVbKo881XxUHfD+HDMny3+TyrzzHp7I+G6xmeU=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1Xkut5c+HKUogSq4GOLRi06dystG/zGffC
 6BcrC+2aOuJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJHJBAAgiAus3YqaHI6rDldMj68etjiBnOA1M7
 N9Jby7xiugVJSfcaheKYJuaseKVe1YRkN8fHccOcVethcbyGi4bWdkxSAbxKRYEKxmwA440cL0z
 f197gDgL74V8iLMgtME92LCszDR2zClbrZjyLmgXSu7wxdbEk+pYuUj72NmVoepzyJ26TLZeb7N
 sd57HGJXGnEaY6wCgTxl0hzH47B+d2FXjJTeYP7r/E6Y9da/fgoJEj6VNuUb5GZJyFqn3hqQxKT
 +XZz0nFbS/YImkBfoF5xVSnNk28583NYZz1jUcTQiq2qyNU84lFxwNEWyzKPwBXERx8Fh2dX+xz
 bCX9/KDKCAZ3+xgRx8BEZTrrYJPTPYIKNTpaw4v4NSNPz8cue+Gyy9mix/kJrX3VFuaHV+Nk+/0
 zC/xGCCuORBFArZB6vpKcHMJ02STa4Xl8oZQY9DaXYrl2Z/WSJfHuwrkOjexlkpszoeQf/L/1uv
 PPF1prNjoflGYtn6KsFy/ml0ml2dXA1OmffMsb29Vx4uTCz3QNPZ/mnPWbVkqg0F4GGMYv0QkjD
 xjxfLPhq81o5w5/gcN7huBiPtupXgDntYM8UqLVII3lmTtTUwI2nqcTYbuvVm95SeYmeFzNRPKc
 pqBBmRvi5ociEG/myHw4IMk71SsBCFYUgGMhhu/Cn6d2iGl5/yn4=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

The zx297520v3 SoC uses a DWC2 USB controller. No particular quirks are
known at this point, so the fallback will match to the dwc2 driver. This
specific .compatible is added in line with the writing-bindings
guidelines for possible future quirks.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 Documentation/devicetree/bindings/usb/dwc2.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/dwc2.yaml b/Documentation/devicetree/bindings/usb/dwc2.yaml
index 3b4763f476ea..74ca53bdcf4b 100644
--- a/Documentation/devicetree/bindings/usb/dwc2.yaml
+++ b/Documentation/devicetree/bindings/usb/dwc2.yaml
@@ -70,6 +70,9 @@ properties:
           - const: snps,dwc2
       - const: samsung,s3c6400-hsotg
       - const: intel,socfpga-agilex-hsotg
+      - items:
+          - const: zte,zx297520v3-usb
+          - const: snps,dwc2
 
   reg:
     maxItems: 1

-- 
2.56.1

