Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796322916;
	b=4VIkbooNMksgoyQY5l2v6JwaKmjJ2F7HwLtsbIzFg7lK8Vjql24ZTE3QopDaj2ikmJn5
	 NWqD1yT8H38vCgDtQE7RcF3fBhbIGYdbo8CrMQhohagbmu/iuhr15IDKXrSsWkcBvr7Ew
	 NJszbcAwC+DUjWLKEVqr4D7YzT+h4FPIP3jp9r7KuQMbK0vX5kLbSr7q/yRlTU0VmdrS7
	 aIBVljm2wkDknO4hqnsnCIDl5+JiuS7v21IaFHg41EGLnmFXi+PGJM9/fKZGKvQw2Ksh3
	 DRavbfndAPgd3SL915PVU0BQe+2dj4K+wM2D+5vJmpaI4v6SJwmsBLiuxTMiVY+Hlfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
	b=P6U5IpSKrMMxPoHZXL7D2OAGud2J5UzlNSv7m1C2j3o0etxyS1rdDNjEMOOGVfkRAosw
	 mHKUp54DlsJpO+dgEwBtEU4lX9vty1jhBXV194U76e93lbS2QG5r5f7dOpOKViD6PhZy6
	 kiSyxpwpOR3hS+MJ5UAxRU/Zkn6PZqpfqLDxMHrXcm8ZawovIZ+DhODLvGv0XAKh003l1
	 fVJTz/Pjgowg/vp56sm9uCOnRPBjR+ALLRS0qlxxNdoxp3VhOLshibHMLcjngcIkmfoK9
	 8VxKI89YD6cdJIkRaMuuI6s56UAOKzXQleN14jVY99y43ewIn2GacBzFNgRfuCkxzhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRJzj5FK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AB0606A330
	for <mfd@lists.linux.dev>; Thu,  3 Dec 2026 18:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRJzj5FK
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be4fea434bso1182916e87.1
        for <mfd@lists.linux.dev>; Thu, 03 Dec 2026 10:35:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796322914; cv=none;
        d=google.com; s=arc-20260327;
        b=KquqtncUqV1vOt/CpbLF+dHJImNyiesAeWoQGDhhZPrpIztJKWtNE+ozfWp/4LFnk9
         V44SqtxRHPyMoz7HH6jZLJaJ/VUHYvq9faQxpEjjwVcpUVGYfaM2szKGP1guXHIwaSG9
         ofYMb+01PeHz686VPzgD/TEpCw1HAYmd3L7TBqS0l+SJZgsieLmoUq6IJj1xqo4YxCa4
         pMoSxNoZ+EaVIIrR0i/emDdYRABd6mmU1cme4QSOcQL9eKuURok7/wgu0GBCPz9RsfNQ
         HW+6QArKjUCRX7QqodDf6lIYDc0mBZIHH5Ei/2JDIpuTGNuOiD5lnLpmyi9cx29Wg7i6
         SIKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        fh=lLZeww4dsaJOro/mosVG4Q9RZIoMh2w0zhwuT5PafCo=;
        b=BfjL7h7OeFeqZnn4ONukee9zqsqtyKgBw7nylFu3rOzUPSJWsCV2mVQFSIv1BEWlFA
         uqQvvU4f1Y/PyV6dPEHC6TfeSyKX0PZNx74v+5t8hNkev/ua1Xi/dwlyVk8jT7CAc0DT
         LIS7UBMD5hVheKcx/8rDsgVgRLC5x+Ty24hleFHK/KLYWMVogd4ieWgr/hB+YVyedEwi
         GLzx0IVPCcdrXusRQnNzw4DyVQ4I20guXIMoJCUmFKDlxTkWKDuMvQrfDX+eb4dk9h0W
         7sqGecWiaK4jiE66hTbjy+DlvKeRDYTpqd+8rU2uDv7/QDMbKgzhxZTHI50WjcKKiGo+
         xcdQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796322914; x=1796927714; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=DRJzj5FKijoFthdRz8UueyLbkIQUkO01dVrtwD8Mb9Ua6aHPFhSNL2DPPVmj+UgjHd
         6pv/FsptNogWoNlcnpNe8qG+YCZLEjErn9XmN4jO4BxdoD21uuG1r65VKgK3IDHSplTR
         Mj66j48IECeZNuDUyTd8TamxkDdtUf6yQVxee5t4xe8D35rduyEZYVedBXhq0snauPWd
         cBXpZAPHYeQxc87QwUJ1VtrbOukZ1Qxn4zBXB2fwJ4LkMa8cQSBmQyjxQwa8l5juhhJf
         3wbZMQfb3TBY/23TSA4zSFxkrNyEEfxOirNLUn4ZLfu44aBxVdDZp4ioK7/Z9arrxZee
         FcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322914; x=1796927714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbbopcTqFV3KCRa2oRk4Xha5f3MiA7hWuE/1l1+K8aI=;
        b=mtVVqAu+YTpj1nXYIrUsU5IIXVuxrnKmySzWE25rYGdhUrjcg91aeDyqXaJg3phwd1
         i4d9Tp8T0O8YmMv2amiMTki9rN29AFL1U53XhXUqHZTLx4ikIz3JJJMM1Vw7HPU4BPWU
         0antDfaQbIDx6LL5G8L420Z9cv1Q+BRlP6BRH+HRcMK+hQE45mk/FA8Gx0srADR0lIYz
         2ZPTpIY1R5QhV4zEDQ6GH8Tg0Y5xMIdfvFeMew7ShsRuDPHk53B8mScoZW2CAdzPA0Jt
         nDNNi+WaiEgmA/2I4BpTcEpSbB1QxLKma2wRvgmByFPukT5vI2JB4wgbtdaXMDkh+OE+
         WljQ==
X-Forwarded-Encrypted: i=1; AL+hErHs4SsCM3rW9BQ4exeec/85OLlVR6rDqlpswzeYLt0jfZV30nDqLUKApGdFxGV1eH9TXV4=@lists.linux.dev
X-Gm-Message-State: APuU4Z/bxFpjwZfthKVN+oNON2h+LU6AZ9S/de0F5o76fsqvmwcQMbA6
	DH6KTNfwI8WxqXpKJbebH4hiZ345Y7IifdE2FwVxljN+FC/tHUp58cC1xiDzxFRq1OTdCUufXyN
	ikEDIpkgFKGQW5SBkt3rk7y/AES0BsE0=
X-Gm-Gg: AZFdTZfUeZE6xXgl6ZHb2893E7pzTC4RuuYLPrm0zR20HOd+x8B16ElYqctO6M2Q2RS
	DbXdBbibxdA8DaOHme2g+OguVk3EhZyqByAjrC41YkqGurFqu2CoTjzQkVfhFSEEIJbzCWohim2
	3a/zbNUmtY2aww3w5cj7aLrI0wjiA5o9rgBfCLpAMSXfv35FyR+gLl2VEEC44wMcSr6QAN0GoPf
	N6UxW8FvlX/jKSxWoIVxno37+EPqo7iqX0oMNmOuLAnJ5jXyIyNWAUegN3Xtz+7Od6oVFijSyRZ
	6S+Th3j42D4caQHyfgE/hJ1bGWftaAR2OVep+6ITyGjA97uT8YrMdyD5nJ6j0MAWF77h+njOlpl
	RcqqU48hQL84U01yWC/Xs4gzmSj59WhVhOI5hov/nbmEE0AMUyc2XKJZfkdXj45/3IgNifqWWRL
	STNttjJW+w4KJKR0VgmifztA1uCQ==
X-Received: by 2002:a05:6512:3f04:b0:5c1:a96d:911e with SMTP id
 2adb3069b0e04-5c37988e932mr784130e87.5.1796322914022; Thu, 03 Dec 2026
 10:35:14 -0800 (PST)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261119134041.16611-1-festevam@gmail.com> <20261121231726.71aa1aba@jic23-hlaptop>
 <CAOMZO5Dp6KYkd6=hsK366x_83ji9tdumq9k5tWXJGvW0EeRpDg@mail.gmail.com> <20261129005010.6379977d@jic23-hlaptop>
In-Reply-To: <20261129005010.6379977d@jic23-hlaptop>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 3 Dec 2026 15:35:00 -0300
X-Gm-Features: Aa3M54qV4dbWWHugSoHGlnql49uy19Y8K8ix-0R2q97zouy9puTPj1fF76xlJ4A
Message-ID: <CAOMZO5BZqPFPStRwC2TpnjKjoj1s-svhr0Uaxh7hh2RiEWGTJQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/4] dt-bindings: mfd: mxs-lradc: Fix interrupt order
To: Jonathan Cameron <jic23@kernel.org>
Cc: lee@kernel.org, maz@kernel.org, andy@kernel.org, dmitry.torokhov@gmail.com, 
	linux-input@vger.kernel.org, mfd@lists.linux.dev, linux-iio@vger.kernel.org, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, crofts@kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jonathan,

On Sat, Nov 28, 2026 at 9:50=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:

> I'm assuming there will be a v6 given other feedback.

I sent v6 with only the two mfd patches (3/4 and 4/4 on v5).

Patch 3/4 failed to apply against the latest codebase, so I rebased it
against linux-next, and now it applies successfully.
