Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778965;
	b=Jo4R8r0Sosbk6lFHZ0PO7hE5Prs59RxSsUKAH2Hg4mAUKW6X9MDY2qP9VtYFADOfuCEG
	 1X1TKCAs2NmYDCIidc/4OZJiPttbiw0tERVquUym4zwYm+TuQX9J7WL86cVGuPSPZPqhN
	 41BtE1xkfwcpuij4tdkCPddQmzY+XcK3ugVoH+mPrLOxaanSeXCla0D6X1zxmKHPgDkpn
	 HEoRzc8yTsgxL5kSp+CzeKfnZWdNS1Bo+WjTD2x+NlrekNs2tMA/O8hp081OOkUp4mzSQ
	 hqY1qPvSHSBWRnxbdvqL2vPZCEisfEMfq6lz2g/nilX3grcIJfIB9W5FzydEx8ydk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5WT2OMynyWg7mTEDA5gBY+ntxGSZeEpqVJxJz8moB84=;
	b=wIibB0hUEJxgmPRB8foLP8nzhSqtc1rvp/maHzd26LTdsdnTXgyUXJI/Nkyp3+lpdcEP
	 YiIRt7HeViD6LogT1v43q4faR9+kKN+b4rYgynJQ+g65bcbnN2pvhhZvQQcINZi3TlDq9
	 xy7xB6gl28b8cwvFOoNc6SLwZXZc912S1GXpNNbtNySNkUCjGJLcuyVZx+UHbibHgmpSc
	 VHTE1H3vcJhFlmsME0aGVICeoCLV98fdgNCMhVNPFW9IrY/cHP0niGOGlVQ5N9PtrV6zV
	 s67RKbOOYTZpUQydZ4tpHvesdSbkAUr+ru8PWlJVZ2saVAw/4JDUs1BcxDBqyO3SG6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5bdQfA5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C35606A31A
	for <mfd@lists.linux.dev>; Sun, 20 Dec 2026 15:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z5bdQfA5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25FE1F000D9;
	Sun, 20 Dec 2026 15:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778965;
	bh=5WT2OMynyWg7mTEDA5gBY+ntxGSZeEpqVJxJz8moB84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z5bdQfA5wf36aWL7lJwy58XxgPaq8zHr0iO/BDyMDtchpJzqHO5fMZqMG5uW4LHx+
	 t4yUT3LAndmAig3y50WAZEhpG91emro1DjoSnfySR5iZ22JEc3hLKcPTGl9tVTSPVB
	 Y7LDG97KpQ92GRxe0YEFzPPEE8qqMN9pfjK4fu3as7Ec8kxVRGuzsYvAPHR60KeRon
	 CK8pvzS+hQUmrsUa4SoTvsKg54rJyjZ0wwUzN0GCwnMHkxp4KCJuA5MI8d+nAtqWVJ
	 T1XwZNntxyAbsjnJ7HxQzzyF4ZPi2w2+4ZN625cXSvS5sO2BF+HhiuunIXxRtNRhRw
	 dJ8Pjwg30BsMA==
Message-ID: <sashiko-outbox-280472@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] power: supply: Add Maxim MAX77843 wired charger
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: mfd@lists.linux.dev, lee@kernel.org
In-Reply-To: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
References: <20261220-power-supply-max77843-charger-v2-0-d84ae3806cad@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 15:02:44 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-power-supp=
ly-max77843-charger-v2-0-d84ae3806cad@gmail.com
