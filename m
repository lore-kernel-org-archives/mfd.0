Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951838;
	b=tVUzWB2BYgS1uoeB0vvogkVoU0G1+uSPLJLxnX/eqbdcJ9DpjzWg9G36k9yE3FqWuGE7
	 EAcaUIujp0R23+Vp/rPvzSrf7moXXOpAZUrhxSXUqwc7NKaeLxW9SnZ8VQSEBdDLv2rPs
	 ryqzeDQX4dYj0lX9IBNvvQYezC8H4T1UC4vCq8vmGNYjCnze1NguOtdy6C8gAEyBPoktn
	 ADNcSfuXEkTlBlHwFNrXITZkBb/kvMySfsx77aDUeiv34c9L55jP9omR0k9uKcN+Etw5+
	 GpY4Udqgpsf3RnwbZYQAz3cUck6qsLueBJcx73UBSbeNuwY19iPUhxqpZUtHrax1isQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951838;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=J4ZUWNpQpwXBRgvF8nZ/0p3qXOgUkdz7qCgfi41IljU=;
	b=49yKS9a/NMP55XLlTTXC5XvGShRvLLgMmkXL2Eiu+6vLT+l2EpUMNTaq8hchVflDTlxS
	 ST92ThsMWquXiUBqPSXCnuCFpRcSXz9uhqmyehvOwcSlmOvn2UTfXJpHc6RhjGOUriJGO
	 Y7vbK9Z3/EFLsCSXa1hI5digNDmw0OCUT+nwNR0e6oSGdsbLWRPDJmJ6WneyWnZmOLNJa
	 eQddzBXad1yq98Ax2/w0BpWE29fvvNX0rvXP7AJo6Z2PqgCf2cS+LWOCiwls31i5xoFYQ
	 3capbs19AnV12bZXnJL6vWRCsaOoh7nlyR5oV2LCLoZJctlgv6KtR/Whx/lpZjv5AXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xlu8yzQx;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70170606A334
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 15:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70170606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xlu8yzQx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797951838; x=1829487838;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=J4ZUWNpQpwXBRgvF8nZ/0p3qXOgUkdz7qCgfi41IljU=;
  b=Xlu8yzQxDorR34EDceQ7+qbANFiTRJfxLAtmxT5bwKCnc2zRAtnMtL5b
   Q2uhqZN0Yv7XeHP8wGjuYFm+wpBNcRo80y1vWXKCiU0jmTMjq6lncdPbw
   d2UQhW5+A2tjpxWLi7CqtIV1QZ7xf3fg3Qa9Ds9usznJ1z8t3brnscJ/3
   HTcRdx2KKoAEhlsQibEua9uCXiryZAzB9kjAtfC2D5iqIhAhAZ1RIvHaO
   stLADzfG1AySGBMk08uVi/Qeyif+PLmLcrRYehzvZbBTopqTYQDHJxbYW
   Cd/dzK4Z7nP2qoSxrAwcrAg7uAIcxV5bYntCDk7hGHcyUEeNBch0CXecw
   A==;
X-CSE-ConnectionGUID: Gc/cbYpSTW+ePjoQr+PSow==
X-CSE-MsgGUID: cMuN8xUORh+5oOC7Mhis7g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6920691"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6920691"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:03:57 -0800
X-CSE-ConnectionGUID: WU45dDbwRoykSFgsm/bTqA==
X-CSE-MsgGUID: XEY+kV/LR3KkDHYK1FiEwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="19148159"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:03:55 -0800
Date: Tue, 22 Dec 2026 17:03:52 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayqRWE6cOwM7aAoB@ashevche-desk.local>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <ayqAdy3n4ja5jHew@black.igk.intel.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayqAdy3n4ja5jHew@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 02:51:51PM +0100, Heikki Krogerus wrote:
> On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > Some firmware leaves the GpioInt() pad of an I²C connected device, such
> > as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> > the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> > driver reconfigures the pad, the idle level on it is seen as an asserted
> > interrupt that none of the LPSS child device drivers claims. When the
> > consumer driver probes late enough, the kernel detects an interrupt storm
> > and disables the line, which leaves the I²C host controller, and hence
> > the touchpad, non-functional.
> > 
> > Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> > when device is powered off") the problem was hidden by the idma64 driver
> > that blindly claimed all interrupts on the line.
> > 
> > Work around this by registering a dummy shared IRQ handler for the LPSS
> > I²C host controllers before adding the MFD child devices, so the line is
> > never disabled. All of the faulty cases observed so far are with I²C
> > connected devices, hence limit it to the I²C host controllers.
> 
> Instead of working around the problem like this, why not just disable
> the Direct IRQ mode with the pads used as GpioInt()?

How? I would like to see problem solved this way, but I have no idea how
to achieve that without ugly hacks all over the kernel.

Note, this has to be done _before_ pin control driver is even considered.

-- 
With Best Regards,
Andy Shevchenko


