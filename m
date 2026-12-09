Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785313;
	b=ydB4zqGUcbuHWHwVVYg0IrNnmqak0o9zuAkH1S7kdssekShySdyX4RdjsWw10wQE/jT7
	 8bCFcPXkaQ3TRzk6BR57JbDaRG1RqnlnK3dI4FzP0jt0C0LJA3zpg2ki4EnK/EddHDpka
	 iJsLwYUWGg/AQOYTRNGhuQIyB0maxR7vmazMsBU8JpKKHeP6IPcoNLKdzfQzehp7N/WtG
	 4LW6Rmwu9G4mosGGvtXLHpJ6qAkfryJA7mZELP7lEV8gvMZjSrfFVvunQ0uLmp2lXomEs
	 6MkmneYRjlQw/PMhO9aljIboyyCd/hlAX+ooc2K+pCvwN8Iqq+fifLMXe/cKqeCMtFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
	b=ztxD8uR9pdWGqTcGnb3FnzIaFFNqnm2mEBdLUTePj1Am/HGtDpPTo9CHy848t4mSjdWX
	 LFzhtIoiwQXlJ6ClkbkJXfexBIsX0qTZ7rOixcRLvAYx3AWopInowW04VtyzmU0LKZr5E
	 NFa7TRLjvd7I9XB7QE0ajeKAqSnrQ+i2piW5x/ExG028TTxa6Isz7DFRfYaxPBTQ4sQvQ
	 HKm+CYMsBUx1SISKe3eSmBaQ1PQLO2ccp2fJvWoHEg/vNfdi46CAiakbBscX+EP3bAAU/
	 r77FoV21C/dRGoDAFR5+fLMKT64ICVBOGaRPA3wSF1V3apWcVziu6k1XOlc++wIzoiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIpIB2vx;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34862606A320
	for <mfd@lists.linux.dev>; Wed,  9 Dec 2026 03:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34862606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIpIB2vx
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so309454b3a.2
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 19:01:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785312; x=1797390112; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=OIpIB2vxlt7n0U+wKtEWifqLdfc1uJITtcUHeSX4SaeoGAgfTIVGRlNLhNDoNciPnX
         ETl3qi7F/65FU+nAo67GTKnrcLMVHd/I1XqXpaRNzPPvUB2pfzhuSH1zP+mhcQe2okBP
         TwZj5+7qBc1XS+iJztH3apji1nUShnRZd5ClEuWJDORVXNF7md75GcpWMbwleUzTS9fE
         cO/yo9UZ84+wV8lltSgll/N7fQzN2L5y74MQ8XcI9WXnu4X7Hd7WqavxjR3tw6PgARL5
         9tfLnBOAnY2hvdppJ3bI4tMlk5BqwBBi9BbfAlkb36zSJrkWocJMIR+hTC4BFF/OYZyd
         Z5yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785312; x=1797390112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o14doOoIOPYg2lhh+LXYLiY3QeB3WpAUdBPr8iH5iXc=;
        b=I34QmJku2ronw90g63SfjmJ69I7HFEketwHOxrj8sMPWnbHW3XawWo8PuP3oQVQjt3
         l0cCSjCuHBHHCholF36aZLur0Jh5zjTqWOD2WmnvKMHu+hbjFE0K58Gah3GYH8sKLDgk
         YB1kTJtXI5sYh+buDQY4GSpRPPXSqM71BlfRZFf/iK75Wa1HGk9/wZVBn2zoU8mG3SMu
         tJioeXj4JRF3NCCfgT+6OSZwjM8fkfvphpWpFn6kxFsc7sJ0s+oOxeS91yVY+cM329OY
         iP8u08ipcI5qPge/EpYCalmMtWtbsDyCn42QKcMgB1dn5J2/boqerU7tfNEZ7EfzCe8+
         b42Q==
X-Forwarded-Encrypted: i=1; AL+hErH7c4aWNWA3ginsQsFde422Pxyyku1jIDlxjSjMIhoJon6CWAlUzSilS0nM8f93/Oj06Hw=@lists.linux.dev
X-Gm-Message-State: AB4q+uHfEqqaGt3sHeLUA8hp6iqxLSp2WWkLCgFtEg748Z5WR9x4rqFI
	XFKy8+VCHtfLshCgqG85DVoAju1QT1bR9u5HH5bfhYr/AUHn8Rm6NZYp
X-Gm-Gg: AZFdTZedafOxbdnH/PqnBDmgQ9PdTH9QDCh870Bu4RRbcXIkS22n+17VhnR73TLrf3f
	0W36L9z1mPVwDlF2uWcOH4H5cTUms+2qx/2+A1K2SNjKwkFgCCxwBS8Swk8qgEwbFUYlS1xQ9i7
	KO6VBp2QFGp+5nMsMOSZ7RbP0kqBe+TjJXg7uXeybEjWVh+DpDRCszahkVpnD6pHyYv3O7rm373
	1AIelK/oS1oR5rCByb//naRoHvu7SG+UiNYkKNm/Zb87oyD1SJ2RBmBq7gZ2VMfnm3OET4WLC2G
	y1mpRS66btuMCAzcKi7Ck2KMEdmwId2sYGhmLsst/BDQg0zaHSq9QXvYcyU2fXfaVIDtCTQ4830
	Yy0DS/83Bn7SB5d188qb8mUFOPE6LA3/1SWlKdAkpaq2HBPehz/4IXgRBnDJ+qD80v9fIkkoGSp
	nQgo8ijFDwwHlOEWU+5y4EW6s/ZbsuFZS92S+cHvrGacrWJ0qEPRuO/2GYYQKBkjU6qGLUUREsy
	P8VCpCRDS63geMCiYqJpPMHtpqv3h+ZPsnFFAfYyOB4pPrroxLtuh97OmMgzwvJ3uk6x6JgDcoY
	VHVH96PY1x6VlJpMoy/3pDIh8pHKHfU5YPM/iSsN
X-Received: by 2002:a05:6a00:1898:b0:8e1:40a4:f0ec with SMTP id d2e1a72fcca58-8e5001a581emr1717277b3a.42.1796785312560;
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc17cc5esm699845b3a.36.2026.12.08.19.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Lee Jones <lee@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:43 +0800
Message-ID: <20261209030143.222966-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208105431.EV1q0XES@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261208090233.214120-1-shanshanzhang711@gmail.com> <20261208105431.EV1q0XES@linutronix.de>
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

On 2026-12-08 11:54:31 [+0100], Sebastian Andrzej Siewior wrote:
> Worst case is 100us so the worst case is not short. The documented worst
> case is 20us. Might not be sort either.

Thanks for the explanation on IRQF_NO_THREAD.  I fixed the wording in
v3: the sentence now says "bounded udelay() polling" and states both
numbers (20us documented worst case, 100us poll timeout).  Your
Reviewed-by has been added as well.

v3:
https://lore.kernel.org/all/20261209030106.222878-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
