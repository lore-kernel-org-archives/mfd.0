Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720657;
	b=aLwVHAEZTlwfGCxb1CdjreQ/WBVgNKdR1TRCnfJWwOLzGtgrx3SZ1DbFfD1Zw7S8Zaqy
	 u/B6T0apwgjW15AWbEZTHHXnUHIQHRIgai3BvpFDlwCQwYre3fn0w/3EvkXvVk4U1THyJ
	 CA40A1OO31aa0/OwIcNShSQPl0dJeppaXT1N7+/qj7FeUy+ej9OR4QifA1B9V2qwCuf5K
	 fprYVi9tiJJXDgT/1VSaPI4r6vfU470Bl6TAL2PCoVLtF2OK2zBB9H0/WgIt6etodkuVU
	 Py9iLnvg2bhgHaxyxrJ4zHacU5zdF+oHmwEd/tolMdkbKp+Gw/4Wesv+Bwu4J0XNVyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
	b=Wx5YdyVwt4cVZa895rvYSO+X9N6+st23ZZ4k2K0v6uR81Z1IBn8AuF/TeRNm0Db/g4T9
	 urOIzdT2V5tRJlolHomGLFKt57nBXVPooYAM4s0sbXSC7KxjUtv1RAR7aG+S2KD5AxZ/d
	 3OWj7BanPnqw/QL924ptJnyi3sPYPbLlHEmGX468eKkWNv1II045xJFhQECjlWCSuxpmW
	 8qtP9CnupKER9kl+n78Nyeh5ZgJ0tZD3eyiNge5kg16din/rTypHfminKAJEqzBVSOXQF
	 M7boKg2Mbbi2nEg7xVwwBYF/bfQ+AKD8PnTIEVHdy94ILvDtwryB9qbDRbYwegcYQmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ughQdqVO;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0EC606A33C
	for <mfd@lists.linux.dev>; Tue,  8 Dec 2026 09:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0EC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ughQdqVO
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386ab9ab619so1051972eec.1
        for <mfd@lists.linux.dev>; Tue, 08 Dec 2026 01:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720656; x=1797325456; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=ughQdqVOkzH/szvyEyoiKZSjjh+YlWfSum/JgoS5s/00K016V9kWBS9xFGAMsKapcV
         h30MQgpoAMNwuztOu6nt4WfAKSXO0pZVUbsn5TgS6z10/+UZqrW+kB4SKRVPcX4OjmNs
         Y3i/ccb48HuUuUZr9kR6N8+lvcF50K1OrQspXPLquleHXuad+v6fIfYT5UOCB8XnLyu7
         O5uoCW7bbVuWiAqH91ZwyMAPl025zv36FEMhvDPGNLEIJvigk5axPXs+n3YPNVbOQMcv
         7SFek3SC3gnoo8iW5bhHCUoGUyMpZOHPKEgXI52AL+Gz697p4sw2nvlWZVHMBuXlMZaN
         MBsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720656; x=1797325456;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kq/6zTwKOIVsjTyooTExK2FaGREpMxmCFNkAmUmnrrA=;
        b=gYGqRlpi6j2jlw8SEikr2KZMuJ7wesCH3Gzc8Ff5JPO8fvOQsTonWl7bqrRKZ0N5jV
         m21NJ1t7JLBScH776liKMC2dcxthVBXWitN4R+F5ad3paKi0hCwtmc+guiPBOR3BE9zC
         +5wfwR1hvseWxCYNtjVj3ZYDd3B8Cg77tZVF1a4/Q4ZsGakYxnpghG4iL40PpLvkcGqE
         WElokzYo5Hj+9QEJE0E5KPzcvKKEQ0HTr9KK796YaFJVjMjxrr71WzIS4DuXWWNP6nhi
         snGyQua9ykshL6Bq+VPCXC98Pe/3zDaKSK4z7E7zkr4LGPFZHj6LDP0nWVOKmwfQM0tc
         m3Qg==
X-Forwarded-Encrypted: i=1; AL+hErFoabS1+vkOYSbqJYHCxOdMraHbu8Dhjn3ZL0Mn5WYOQIqTIeQiWPtC19fIPblu17F2Cow=@lists.linux.dev
X-Gm-Message-State: AB4q+uGjrqpxwun1rWL/nx0uKdq8UZFgTTlsulLA4AEJ6Jmkc+Tnu6/A
	OMbbr+rRlJSB4ci+y/4Z8ep2Eq7xQFWACvVPQaR8RroiEUg1Olk0jOZO
X-Gm-Gg: AZFdTZenL4t1BbIkKXKCm/V2UWqjqF3a+7+ZSe7bAXMEt7wIANi5wAPYST9yvLlDqD5
	89XQHRBwUtHZPw1pmn8V5LZ36daMsj9Msq6AZaJ5JHLYOS1J1pPh85ubL+5TEs3UjSZa5bFAmvA
	V+624e4h7r6A8Z4Qs5aSs9Ikd6FKbSoQkxqb+Knbt0DFAIvclgtzx8IyWRDjxHjaKn3Iz7FHK6r
	lK6q4f5db2NW4aKo0nG6HEZxh1s8SVN5hb6CGPWc6cvGYL1wL9s55QviOMO1//4jlKIPr87UA3O
	q9pEqtyIdN09p79eZY9ZC7ks7ITRh3qcQ+7No97kFpzSjDupTmOskb+okBz5nfyNOsauStl5omq
	5r70bKcGcGYCAeZj9YVzXt2/wAJBiHh3v7n4yE/1nrLbK/jxqY1YcvPO7/HIJCH9tyJ8X6dQT/p
	cmOeUf384h0G4Qb8Ve63LuRU2aVZKPht27mRY0bVHP0iDJLwAcGd+KAzToMy4wxymeFMaK6VAIh
	crmQZA4DFc3g9Drcpmdg/mDEu5GBge2nHzFkahgTlS3TKOYgJyJIFm5NYy4hYdF+heLm/tZodCE
	P/benOigfLEuBQZiN1zyeL6FkaKm89/UbDJl/q97+VYZ8uDE+8F0aOKPlwqd5A==
X-Received: by 2002:a05:7301:9f06:b0:387:3dd4:e79 with SMTP id 5a478bee46e88-3875212fef3mr18437333eec.26.1796720656279;
        Tue, 08 Dec 2026 01:04:16 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.234])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bcc82sm55513075eec.14.2026.12.08.01.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:04:15 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Markus Elfring <Markus.Elfring@web.de>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	mfd@lists.linux.dev,
	linux-rt-devel@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lee Jones <lee@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abhijeet Dharmapurikar <quic_adharmap@quicinc.com>,
	Clark Williams <clrkwllms@kernel.org>,
	Jia-Ju Bai <baijiaju1990@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Steven Rostedt <rostedt@goodmis.org>
Subject: Re: [PATCH] mfd: qcom-pm8xxx: use raw spinlock for SSBI regmap
Date: Tue,  8 Dec 2026 17:04:06 +0800
Message-ID: <20261208090406.214377-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
References: <20261207065439.18991-1-shanshanzhang711@gmail.com> <a9a99a20-1a30-48fb-870b-308dc87d4183@web.de>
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

On 2026-12-07 10:10:13 [+0100], Markus Elfring wrote:
> Under which circumstances would you become interested to apply a statement
> like "guard(raw_spinlock_irqsave)(&ssbi->lock);"?
> https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/spinlock.h#L594-L597

I would use it in a separate cleanup patch that converts the whole
file to the guard() API.  This patch is a PREEMPT_RT bug fix and I
want to keep it to the lock-type conversion only, so I have not
applied guard() here.  I'm happy to send a follow-up cleanup if you
think it is worth it.

Regards,
ShanShanZhang
