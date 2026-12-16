Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429891;
	b=VQB6gJMgftfVnwvjnGE3Xm/eXU5zdo9dgcJ4owE2JesE9BSvaUa1DPi7F8xHZ1ibBQmW
	 q04qirvSy6+W+fZkzF/Z3FHd0LwTa2t3KUxEW3cJ+QCU08LrQUVNJpojk0wZcXP4Y/1ec
	 fyO08GJAkZ8rHA4jE2/nLZup3weHUhDpLluJSIycz4JwgQRqFgs04uI5K22Aws/K07V3w
	 WYGR8e8FmtOY/Z3T6MnUAaCOww+iydTGnchwKnZMglMkbMtCGcPXhk5nck+Ai7bj8wAF2
	 aj0lmHjbsbf5+i/dVa5OMKEym/+rAnw8dmKYOW1MV3VQaE+T59DixemfjleF9iuWwOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429891;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=chosyVD/jw92eNXivg5+id+cJB4e1etpyORixZNnK3A=;
	b=2cGHTBxYJq/GkNpT0+mfjPuZ+5qylWzPR59oQUTXs9cHftyGA3G+lcrMD5x5mqR04xK9
	 E9f9jEe7lMCtUbJ+piA+4QaMC5or2rYfFhQHtMHTId6qt447OylBRzITfkninknZo6hDN
	 VLlnOXBKd+hwIspVSIKaWpp2YNPciOfghlpnU5GnTjcOsiqOYBBa2UNhGlzNfhdsGVq6S
	 4YA1qI36pEVLSI/SuF1orUyaJ6DjDJ1nsaV+tZhNXpJ1Iu6ESNAVW7ZWeDq5YTH9plW4E
	 ZC9+NAzFhSdlB4tibuCcv8ZbGARUj7O8AZ0wA9SiqP7g9HbkZsATNowZKASfcdm+sFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BkCwZ4gP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90DE606A329
	for <mfd@lists.linux.dev>; Wed, 16 Dec 2026 14:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90DE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=BkCwZ4gP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 712bc37d9;
	Wed, 16 Dec 2026 22:04:44 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Lee Jones <lee@kernel.org>
Cc: Runyu Xiao <runyu.xiao@seu.edu.cn>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Samuel Ortiz <sameo@linux.intel.com>,
	Milo Kim <Milo.Kim@ti.com>,
	jianhao.xu@seu.edu.cn,
	stable@vger.kernel.org,
	Siying Cheng <chengsiying@seu.edu.cn>,
	Xiaohan Li <xiaohan-li@foxmail.com>
Subject: Re: [PATCH] mfd: lp8788: Free IRQ with the registered dev_id
Date: Wed, 16 Dec 2026 23:04:37 +0900
Message-Id: <20261216140437.1571218-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261216132605.GQ87716@kernel.org>
References: <20261210032111.360429-1-runyu.xiao@seu.edu.cn> <20261216132605.GQ87716@kernel.org>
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
X-HM-Tid: 0aa27f2b75c003a1kunmb72fd26b54b8
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGh9IVklPQ0lJGhlCHk0dGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=BkCwZ4gPxHJaoBIKiZjymNo1V3fpwug5/WG9edDDDsQBiKigRvl1FCR6DtC0QOqurIs0mVzsL5RVUx+IulwNHXni34cKwlXL13eTNF/qt5b6KYvUEThu0/7d4OCHZz85VCJrnM0ZwQ6r0ZsOSS9ClemKY+l9Mcx5ZdlQXNkP1h8=; c=relaxed/relaxed; s=default; d=seu.edu.cn; v=1;
	bh=chosyVD/jw92eNXivg5+id+cJB4e1etpyORixZNnK3A=;
	h=date:mime-version:subject:message-id:from;

On Wed, 16 Dec 2026, Lee Jones wrote:

> Wow!  Did it really take 3 people to create and submit this patch? :)

I found the issue. Siying Cheng and Xiaohan Li are junior students who are just getting started with kernel development. I asked them to help validate the finding and assist with preparing a patch draft. I reviewed their work, finalized the change, and submitted it.

The patch itself is small; the three names reflect the collaboration and mentoring process, rather than the number of people needed to write the changed lines. :)

Regards,
Runyu
