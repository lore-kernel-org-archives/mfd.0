Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341174;
	b=hV+zeFBwRCT3CYre3fZcSYYsDBNefmcMSgTyzKOkPHu9FWTxvFoBwMLkF/DBWXTnpLjN
	 g9aqFzHdwuwCs+Dp2TDQoiANm5vrapluBaVRSZHznLYFnREgsUd6x0rdqIe6RvPr10jvm
	 5fHQSk+rMvN1DrHdfBKzWEpkKOZK6MODIEhs+ewHROEsp2ljo0icF81wvL/s8e0xORi9D
	 XxNaL4E+APVroDZl34/Z9iTHdnkWE++zRM9Dfbf1gdrXdP0hYe3pwV7/f9+RqcwZ1obLI
	 TLwg2g0y9S38V5e/UdZ2N9k6kiNKewmrAjfbMm6IyYfv2X/s9pmeRutLmV0Jm6ibAog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341174;
	h=Received:DKIM-Signature:From:To:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=5WVx42jTTfqR3+rb27JDKaVc+Ui+uHOKplcnZj6AuCU=;
	b=1KJHbA7OdppKwkXfp6sRqkyvfg8UAo2OxtR+RfZmBmbsAGchNfrvLa8Chhix4J9FFSw0
	 b1+cy/0C9dUoFFMpSdI+MtY2/ZIS5pgk0Gkp2DbhhK2JlM0yMlyQ7Gp7Bn/flyy89JQR/
	 7BUVQsQN/NmglZL68XnYPorYhJmjauVMYCwch0QQa7JndVUbKEvhWNdL8dKHbbeWClCag
	 6MqolEyjgs9KuOcbVFdSkSunzX1NwGLClVDdUiGMo3gqkG3u0TagW+wTzzDLge/ZwZj5N
	 2oZkaZPPbwgwVxW6MPhnBOlYG0DT5ToRpHhV0TcTBz4L9/wY/B3RvPgOHMVA1DDRroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qgFNkT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0354606A324
	for <mfd@lists.linux.dev>; Tue, 15 Dec 2026 13:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j3qgFNkT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB64F1F01565;
	Tue, 15 Dec 2026 13:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797341173;
	bh=5WVx42jTTfqR3+rb27JDKaVc+Ui+uHOKplcnZj6AuCU=;
	h=From:To:In-Reply-To:References:Subject:Date;
	b=j3qgFNkTn4yerBQVkFKkrUZYin5RpRXnh0Jq/oCu6b+eKByG8Thn9/uwUbTZzNAin
	 KacjjrI3JyNiou5HWBJcpCkiVSrSZmZ8PRmzoXTzibj00I0t4dO8kC7t9RafUVT1uR
	 lZe9yuJBroyvJ+gP7x47ClDixWULETcyqhm7TtV/plmfabn7hTP15oVuFNwY2nlT0B
	 +zXc6GmRfUWrJmYsT6TmV8ONujkztT8LjoimvrhB9n29cexORvtkesQme4U/Bu8y0P
	 3OEMlxfpBQ3bE8wdYeui4Jgf/tystLJmGVveMYgGRnsEyKBT8a6rH1GAdZZ6zrqSIc
	 5QUsvauTQkTyA==
From: Lee Jones <lee@kernel.org>
To: mfd@lists.linux.dev, lee@kernel.org, sboyd@kernel.org, 
 tony.xie@rock-chips.com, Arash Golgol <arash.golgol@gmail.com>
In-Reply-To: <20261204073756.13896-1-arash.golgol@gmail.com>
References: <20261204073756.13896-1-arash.golgol@gmail.com>
Subject: Re: (subset) [PATCH v2] mfd: rk8xx-core: Don't stop RTC during
 RK809/RK817 probe
Message-Id: <179734117083.68325.2667178737256714803.b4-ty@b4>
Date: Tue, 15 Dec 2026 13:26:10 +0000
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
X-Mailer: b4 0.17-dev-80538

On Fri, 04 Dec 2026 11:07:56 +0330, Arash Golgol wrote:
> RK809 and RK817 have an internal RTC that is managed by the
> rtc-rk808 driver. During probe, rk8xx-core stops the RTC by setting
> RTC_STOP in RK817_RTC_CTRL_REG (via rk817_pre_init_reg), and
> rtc-rk808 later starts it again in its own probe function.
> 
> This unnecessary stop/start cycle causes the RTC to lose time
> between the two probe functions. The duration depends on when
> rtc-rk808 is probed. When both drivers are built-in, the interval
> is short (about 20 ms in my test). However, when rtc-rk808 is
> built as a module, the RTC remains stopped until the module is
> loaded, resulting in a loss of about 1.9 seconds per boot on an
> ASUS Tinker Edge R.
> 
> [...]

Applied, thanks!

[1/1] mfd: rk8xx-core: Don't stop RTC during RK809/RK817 probe
      https://git.kernel.org/lee/mfd/c/6a15dc622e76

--
Lee Jones [李琼斯]

