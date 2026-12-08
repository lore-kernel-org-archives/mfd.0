Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720642;
	b=GF6HQ0AAIa7/0zBEiJXh8Dbmhc7r7YPaosZBBzoOOEESgcb1uTb+m8Qg0SGXkxX4caC+
	 Xmj0Jl/z+VsqruSJxkvPAD6V32oaPyreHMQ9IpflvaoOtDWtBV27l1VsNqRw7qFS1tUOD
	 qfvBOtTQSzB50AcaQUJ/IOZtrdrsaKzeXvJuf5DfMhM4rsw0UUXe4YdK9aNXYJPJS7wQS
	 Qi3S/4Hx7JzIlzGUgTqjXwilBzyFhWvh/jYo1Sy9cUoGB+pFww9MGCxRA/pu+Smatc8pP
	 dBE3DXZY92EXvSsFl5o9DXBQQfIlEJXehcpmJmsbbANWzHdFuI1v13mHH/bh3Qzy1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
	b=hoqczd4F4ekMRKZCuUqmvi1wCSzQQyvQm+RFb+vPVyoXGeXVw74+EXm1pbCeDzK+QtmF
	 hVth0In4zQFkdjGlnxl21hZcLZ68MtlFLz+6fL/jGkaRYlra0vTu/VEWqw4QTcmYq3cRo
	 tedfkB5fWzhCtn8JYqboynGF0iFqBFd+Hwx/froxB2GZr2M318jQ0/yHA8qpkQsdp4ybf
	 TW6XUu2NZlSf51rZFez1NJuDIb4SUXx048P/acplaBZRYceqUPy7E5CFg5L71xDgtT2yj
	 rzCBT2RTKS7CnO8X+bbpKaX6v1Qr/oAFfcUHxBYEpgtY7wywFZ5r1G3kUmQxowC8qHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvL5UpQj;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60ED1606A335
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 09:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60ED1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OvL5UpQj
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b59dfe466bso4906082c88.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 01:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720641; x=1797325441; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=OvL5UpQjzaDJhl8KibhCCEz25uz1JTggdzZpO+4vY0s+icKZ2sLdtbdnw6Et7MdJaP
         t0V2GanqYdXLo56dCwlPyGSsrkNq7/J2qQwIxfaLZgtk0sGEKh+pJQCA/7VrBs6UsvE7
         g3J8Avw1jtbkp5Q46LylJFYlcbfTeDmXVqvXUKYjcbdQd/y3rqR96KFIxXURaPRSC/k7
         48QtuVio+GeZ/FYwYfkTG2DHw1dP17unDrxjxaFOXLd1tJILMb1OHfoL2rFgBTuLqpkH
         l2SbfLYY2H6tyoQn5tlsyWTioaMb2bSYKmTSxj8N5luumSTHXRPbGqcNVIrhpIA9njk0
         oVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720641; x=1797325441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/TnM+/7+RnmroHOAPkdY0XpdUZsh2WS9hZq895zeujY=;
        b=yE2/i2J8dTvitqEqUqVnjPqChTjf5le22E//QXx0lKlHSszswTzLvEw6oNs9Mg/ged
         btxkFHkKSQZEDwerC2PnqB832g5aZkD+muaa04R+zHdWAc10lJNlxWTeQcu6wXaNSfCr
         +fJo4x4Rb1Gapf4yXMCJGvSORBG4reHR6Lcki1hsjgQj/5OPSajMG0rYeSzXyvl0l4TP
         1h6lMC0rb2DiREl5kksrWMrMhnEKZ0YZfF4+mH4JD+PdrhSnA1MAAxWpmE//gmSofLjD
         X7NzhTHWRgSxtoJgS+6PrYgTf4UMbv5AfIJcG4tjOOZcJhQn+WQNnzsQfw4cNQ+jqn2X
         nk9w==
X-Forwarded-Encrypted: i=1; AL+hErFOsD2KvWAqO1jsglayK39LjDSqj8S6CDFWpp99Sz0Kls+VPFGiPBo3ktc9e84AkqazjPU=@lists.linux.dev
X-Gm-Message-State: APuU4Z85y8qQJ4VTcTbHJGE32W/DKxv2ghYICLGQP08QFQ0B71ToQuL8
	gDUtosReem8S3K6m89WVFrTFE7fy3vBNB002njN+GuCAkTgYnVe++lty
X-Gm-Gg: AZFdTZcOMudX8SwWWo6WtbzCfl52SVaos7LICVHxYEahQZKICcsMPtFA4sWA9ZuE+V6
	nIX5XVmBH+OH98VU3XtBHrYtHexp4yaP7gzt91eCVkCtEq2J6FBU6J5A3O8YyV2QPUqZRbb3gTs
	eCCiKc6G4WNJ53kVawkSehCzE99O9x7dKZcjDKXa7ECYv03uHyRdfL/jRi84ruW4wLxUsK5K2Ia
	oFNC8CXbNSlSCT08RYXbXEmebHNK5cLCmVOMOhik3hrcrYgzD9IingNqvzgCPm0PCW/LT1Ak7cj
	lU9QLK0qi1dqjUb+EkiMl2djiPqpnhUeYtJDlHKMxcpimPHAvNIBCPAGheiDxusdMiayKE3sETg
	lukTAu9tiN9l/ooNosa5d6u0PUNgoO3yzIEHL7Wxq0+pB3WyFixgJYiTV1gKCVB9eWTfi0X4ZI7
	JO+sWFEGWVAGgDNc+AWi4RmwqLztx2bYOXE2s4/H/rjMgrrgLRc1B/vbcT94z0LjjkjuOv+lLCV
	k40YbWrPyFP0AIL1d3xOTlGTsik8tI1o+5tVPcsTUtKzDBnVlNiJMIRagma77TwvKM1x5dH0W7g
	Nt18APWU67jspyIevLrFa1/ZQ6z+KwXoXfkouuC0
X-Received: by 2002:a05:7022:6ba0:b0:143:297c:276c with SMTP id a92af1059eb24-1b5d7112baamr19059796c88.33.1796720641171;
        Tue, 08 Dec 2026 01:04:01 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm49979049c88.0.2026.12.08.01.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:00 -0800 (PST)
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
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:03:50 +0800
Message-ID: <20261208090350.214321-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261207094544.Ax0LCyGs@linutronix.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <20261207094544.Ax0LCyGs@linutronix.de>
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

On 2026-12-07 10:45:44 [+0100], Sebastian Andrzej Siewior wrote:
> This looks like the right thing to do.
> The two irq handler
> |         .irq_handler = pm8xxx_irq_handler,
> |         .irq_handler = pm8821_irq_handler,
> 
> are used are IRQ chips if I see this right. Shouldn't those two be
> registered with IRQF_NO_THREAD? The commit message had something
> about setup_irq() but I don't see this.

Thanks for the review.  Both handlers are now registered with
IRQF_NO_THREAD in v2, so they run in hardirq context on PREEMPT_RT
instead of being force-threaded.

Regarding __setup_irq(): the patch does not modify it.  It is the
caller of the ->irq_set_type callback during request_irq():

  request_irq()
    -> __setup_irq()                    (raw desc->lock held)
       -> __irq_set_trigger()
          -> pm8xxx_irq_set_type()
             -> pm8xxx_config_irq()
                -> pm_irq_lock / regmap / ssbi->lock

That is the second atomic entry point into the same three locks, so
the commit message mentions it as a call chain; the fix is the lock
conversion in the driver, not a change to __setup_irq() itself.

v2 is here:
https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/

Thanks,
ShanShanZhang
