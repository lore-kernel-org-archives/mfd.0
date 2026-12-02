Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245273;
	b=AJd00urpU2DASXq+2MmR20rGzzjdmfCm8aovy+qaPm+sFbtX1c+eYzBNlHhgAEC9nBon
	 CK6/fgNuv02rvfXTCn8vXJwowHIvnQaiRIGdQnH9wBph8Lqp3xYOnaAa1KUED4lrVjMDB
	 lMnGC+SOCkHRuOdgMJDiHwFfcrDvxbeDhJ+e99ab5bDXIOJfRSD3TLWZgfIEhqq4O1A3I
	 NejPTlqUicDocqs6j6CGnT78lw4aybemcVsj/OaVCfw2GTL1URrLe1lDRbPoyLhafIRXQ
	 86B9Uc4+YC+hb9sAYPDrERTvcpO/uP3l0YWEu9IJMwOLD2IGbmAJW6XeW3844bO3+dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245273;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5jPvRSmnwSRtpPi2qGfqKiYo40ae/JGJoIxSzpEC6a4=;
	b=2l9w+4OcF7J31PqO5RVZe1LeB/63VKvKJ7/f9CTA/gQikBKaNi040Su3/UlO5cgC5abz
	 9k/NvbfdXi1d/XeVXfe5kxLAV06qaWx96Nyhx6HDf5gjOu5UFF8Pnbqqt9AD+cZ8MaNMe
	 BQTmf8eZBCmQPBAh3avV8X1Mq9VXSuA6NPrU1sBfhFHHim/iB+u7CGCTsQeqGZjId0U1e
	 pSrZBiQkZJ3q7PmMVxI/zWiDk741o+UXwFe5DzTcEdvq0hleGRccRpgyWUEcszJKX7V9U
	 9FFjd7QAOWcBM+HvzaUsD1NzyWxdaDOoE7aGuqI31jLcku47S+RHUe7IuM72Sb6/BTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD53606A322
	for <mfd@lists.linux.dev>; Wed,  2 Dec 2026 21:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD53606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=GJfbWbBU
DKIM-Signature: a=rsa-sha256; b=GJfbWbBUxSm7jfwYJHuZHkR4bOct0G2WD9sXLTzV/2YhXfFRmLVPdokHSmOGCR2ral7GwG00RZ7JhCIEr0f8HLF5gkfxc744m/1+8TUalcnA3Cddf7ldRK0/kjbKMt6inUXzCgK9r6JIiQ1SDSntFXJYpu/DsDPrTHPUVKTi/xKa4p6ZTA+oEUY38hdqW5/tVk7gEC7Cy9p/ekjuA1GAymC3pkKyhQ8shp65EDsa14+bUcowswwEQV6sEsN7NDyFnmhm6vPV44Cyh+ghZjwUKNDgj3wEzkZD4JvucOM954afpr40wRD7RyfYNBpLJ2xS9l0XeBUunwpK+t+DYKIS9w==; s=purelymail3; d=purelymail.com; v=1; bh=k7Z9+HbdA6rft2Nn7WwNxW6Y0VFlJhymDrGCCGj32WY=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: mfd@lists.linux.dev
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -678305924;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Wed, 02 Dec 2026 21:00:41 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xYrRQ-00000005WJU-0Xs8;
	Wed, 02 Dec 2026 22:00:40 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: "Thomas Richard (congatec GmbH)" <thomas.richard@bootlin.com>,  Lee
 Jones <lee@kernel.org>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Werner Gartner <Werner.Gartner@congatec.com>,  mfd@lists.linux.dev,
  linux-kernel@vger.kernel.org,  linux-i2c@vger.kernel.org
Subject: Re: [PATCH v8 05/11] i2c: cgbc: Use plateform data to get bus ID
 and adapter name
In-Reply-To: <axAkO0pVqJYOlm5x@zenone.zhora.eu> (Andi Shyti's message of "Wed,
	2 Dec 2026 14:59:40 +0100")
References: <20261130-cgbc-i2c-storage-devices-support-v8-0-83734a668a98@bootlin.com>
	<20261130-cgbc-i2c-storage-devices-support-v8-5-83734a668a98@bootlin.com>
	<axAkO0pVqJYOlm5x@zenone.zhora.eu>
Date: Wed, 02 Dec 2026 22:00:40 +0100
Message-ID: <87ld67v1mv.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Andi" == Andi Shyti <andi.shyti@kernel.org> writes:

 > Hi Thomas,
 > On Mon, Nov 30, 2026 at 03:28:13PM +0100, Thomas Richard (congatec GmbH) wrote:
 >> Obtain the bus ID (from the BC point of view) and adapter name from
 >> platform data. This allows the specific definitions to be removed, leaving
 >> only a generic adapter definition.
 >> 
 >> Signed-off-by: Thomas Richard (congatec GmbH) <thomas.richard@bootlin.com>

NIT: s/plateform/platform/ in the title.

-- 
Bye, Peter Korsgaard
