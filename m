Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906126;
	b=mEpPxvWwdUUczCWqTWguXMvedLRtqM+3dySOrrO3WoR6CoowJ4T0QKFrBX6D5aVqttqJ
	 86YtEZBIB3FNS1/V2wpnH9EBi4+iXMdbadQTmGxstvoGQUI6M/WzfnOGaFJU5KdSTpbW7
	 JL85PjS71NMuVuARcUTaINyGVxaSkx2L32F1CkbVVIHXRA/IK95rVqFvJ/iCLtdk119Jo
	 G4zVEdVp56gfD4v3GKq6Rv9111KyLSo5Vl4N5u1QybtUaghhTgimd4bw0kNLKfIDMZdjY
	 yAbX1RUKLnRU+1xirrRkRAK1FlEqqgGiu1btiUVH1ZR1R9Hhth0lmGgjtgIGcJBKJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
	b=xt+X2XV8hynFQN+JqOnecN5lopYrmXpteGPs8A2OFN+o45ShTjK11l6h1aWGcfNumRo9
	 p4IKou0kLp0u98h9k6NYCaKmoxy/BHVv5Zdab0Qhy7SRu4j+NQk6ERINwJRpGRWc5B610
	 gfJjyuZmMS57obEdYlSFow+UqrW0E4TZbmtH1qxFtJh7FH8wkWZESPahac2jMt6Tt1K+B
	 hUz+0WBGIe0QXbL8285sY3qZysvgXfVe4ZTNnYzo4WJ+BGE/5HhlpXMa+nphNDj2ds+nf
	 jvnYOKyREcdIESjOSEgxFb4eQQ4XDQG893Czs5sVAXZqPE+IOwUFjVHZJ+LJv5QQ4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rq58RIGN;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45694606A6A8
	for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 12:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45694606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rq58RIGN
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso2768789eec.0
        for <mfd@lists.linux.dev>; Thu, 10 Dec 2026 04:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906125; x=1797510925; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=Rq58RIGNlw4LtfPoNPrwQr1Qk/yEjafT0mOMrCoyd2HPW7h6eNcTa9di0v6U0fXhdo
         h08xcz2YDU+pKJK4OHW+iHsaUvCItmHdJjAD9gjBcVpMFD8S9DVRFYSJfl16DqA3pNOf
         /yEgF1o5JlKaOrNqlLZKc3XL+Mn0vJYMQPgp/gOvctxcHXO2P6o32b9QYV09xVReN9sa
         avdzyOU6Qn8cNF4TK37fByQz4O9Tps5vzr83FAEzeUyngkxAm96FvsSCPIYfBqiMRdqI
         yrl5m1rN7Jk8X70yiMBMgyhssqghw9VOjzM49izmqEDp5HcVRO/Vk5LUYzcApHrpAr3K
         lRcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906125; x=1797510925;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7qDvg7qutKZ78nYtGaqwaBS68lN995Zy6VnTYSUCJwA=;
        b=A0BRQVuUJ48i1Mm8V4xKCzu7v+ZT9Gfron8ZKqCOxcET9N0sO2PvtWyrCgZsUDS0Z4
         tgQcrXlcqJymWJPML2AEU2x68VlrgvPm7IaSTHBSiMFEpTcV6Rnv0DC8FikU/KqNytB4
         fIKeogWqjVe3wAlxNSHO/mENsfLxAEUewF5+jo3obb6QWLMe7yrxJdmu4G3EMmTFrnmz
         5FyNwI9xaiqVINNMQ1HFB3cXkQlmaMQ6HWcNhS//3zORvfodmXenYG6tMmoqCPYDIqK7
         tETvRTykyFDAj8oJRWJfoVZXBGVI40rCbLLadBJ9ELwU1EeJ4m7WI1D7aCqDGsRcUtYd
         5Q+w==
X-Forwarded-Encrypted: i=1; AL+hErFBwZNzWthmxUjeQA9CmD1o+hggdKgjTLwq1mHbaMRJVeQUL1CBwnqCqfBBSt3drEY/n1U=@lists.linux.dev
X-Gm-Message-State: AB4q+uHgBL1B2voI+0kXsOOK4wEBiIH8FV8XKvefYTOrDQlfAJPPGKrr
	xM2tjxh1udhxE2M3sOudG9PXruN7uisP3moHvl9/1aD+lwI4sCh77XAz
X-Gm-Gg: AZFdTZfMSLEe8cr0tPA6lsgiqauVhR1+CxRWab4tb42jdMbmdcxjZQAmD5fWIe8F7Ll
	JmiqgYrj3imjvXRyDa8X42ouGt4Wx5q6Gk7OVy1Ql9qKqkcSC6Hv38AAVWY5uKTCvvUPXrSpvC4
	i+191Kvdg2ZA+1p3E95Pt+ho7BSc6oH4G0LJbhjtPiotLJonttvI8yGDGy9buN0jRkcj8/xNRMD
	2flPpn00vB1rdhn5Oz588GTLI8ykCjBLdoWsUtPIlHOuR4rZvB+v9bA+hXsr5aZtqz+qd58XnYO
	98Xg7P+JtLizUqhc/U1CDwauGIurChDg1nHoSKr4PJ1QZmSdVta5e97fP4h5gB6D27O0cvuYpYD
	T07FpE2I6K7nXN0vXOwLrwsOa3iYohdpTde+2eES5I9Wh6DSR/7NZtgnbAI+z9KeeHhEaju1gb4
	wxJqDHeVuCiHkldWTwhAEtaKApzxzhBhrMmWuQ+E0OjHock06dgR07AX+F5ZeXPakkVK80+tCVk
	cKE/+PC3JXzsgS25sdXEeyTGCzoScaR1x3aGZWbkCCMsFBwc7dj6/n4rM3E9epbEaQI9YOqq9Vd
	D8JTC9vnKlspoaphmawpZM5+0xx1WPpEJlmeDeOQgL2Dq4Sz3VpgiQl/s9JmXVYNsnjaid5Ja5W
	bPb0/JzaJ5/QKhcAvI7iHMQ==
X-Received: by 2002:a05:7300:42d3:b0:386:319b:fb0f with SMTP id 5a478bee46e88-389bc6597ebmr6158876eec.38.1796906125279;
        Thu, 10 Dec 2026 04:35:25 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm17294653eec.4.2026.12.10.04.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:35:24 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Eric Anderson <ejona86@gmail.com>,
	mfd@lists.linux.dev,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mfd: rk8xx: Power off an SPI-attached PMIC from the prepare stage
Date: Thu, 10 Dec 2026 12:35:09 +0000
Message-ID: <20261210123512.1471995-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
References: <20261210014155.1436295-1-weihong.guan@gmail.com> <3L_JAPuKRd6vUV2gKjd6UQ@sntech.de>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Heiko,

On Thursday, 10 December 2026, Heiko Stübner wrote:
> With a recent change to the SPI framework [0], we now can also do atomic
> transfers - so this late poweroff for example natively.
>
> So this is definitly not needed.

Thanks, I had missed your series. I've tried it since: on 7.4-rc6 with
this patch reverted and your v4 applied, the CodeBook (RK806 on SPI)
powers off from the final stage without the warning, and the board does
switch off; restart is clean as well. So please consider this patch
withdrawn.

Thanks,
Weihong
