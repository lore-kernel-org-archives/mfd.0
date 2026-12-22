Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968416;
	b=RJqmGiKcX7Dbba4NC07PRCZOpKmVU2F5QuQ8qzKqD1OcPRX967gO9U5zZQpkaO8EKOrG
	 /gJjEEO2Cqk/V83RrtlQ9fr6lILk6WTlfNFYWGhK7unmNAN8VubLxCNfm000Gvl6RNlk8
	 QMFI6yhHCLNkQX74b+7iWo/6xN+6A24joLv7Fl+ppFGp+CbPu2glSzAM17y2jQjSaLuM5
	 bALpcDWAKfJeOHcCN0080bmJWduh4gYdeIkgysMS8EiNNXFmIXJFeK2vHbFK4vfYpzmaq
	 FicjfgSwE2pAW4HmiI4E6uYzCL4bQQMGB+PCt6JWm/nsrFPGhRUoEZvlGiafeJqxW/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=s3+s1Tm5JEa6DMaq8HFD07RU7RojfVkapONqLkNMbvs=;
	b=Q2oROzzkE5BSaPC1owMzl8P0/UsOZUeGCoo3ubYVE5rTRoDjH50NzZLxQLA8YWra6CI3
	 04d9zT4k651iX/D96FPPducuX2cGOsv8dMAAGbGUlLPppZnoZ4izZFa0axQJBiM1/PPdG
	 81HiLnhrpEERveJWXkVOwSSRuhquuefyCBukcsm4gULfzR6vHSMk5m3VW0fMjrX4/HoJ0
	 gHFQhi2dROEhPEeo12pVLBcMjqSjIb4UrlMIYBFdoCuO/xA2TDSJw8Z4IiJIonxHUAu+6
	 I1u5zMLPHXqIJeza81WCzpv0Tzm3vSTvoKl4O8nqJkcbGereffFIKkNuDqo+mxuXKiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZ4IX95Y;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5B3606A31A
	for <mfd@lists.linux.dev>; Tue, 22 Dec 2026 19:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E5B3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YZ4IX95Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797968415; x=1829504415;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=s3+s1Tm5JEa6DMaq8HFD07RU7RojfVkapONqLkNMbvs=;
  b=YZ4IX95Y3gVACh/GxSByk1KytDLahRav4TLFAPobslQDKtKLlv8YxMlN
   FMLN7iCQr1pxrJVDDXp8C+NCUYH/rAB4TTCuToV8q2oEG4bhlONmTRjjT
   QhbYH/swYkxdOL/n9AOqtZzWo2Bk6RaHdwV7EcTCalCUwo4SBxfi/WJBK
   QU655Rkw2frB6D3IxK8406Xtp63XAiILTRU1AdvF3y+sEMpmF0W8Tt0gY
   wO0tVXBjXkNc+RYx481cJnnb9GbTecAlOwimcE3VAp1FUSnUA4ex33Pi1
   bFoLvdWNe2KvahUutUWZrh+zf0mSDo5m6yzO1DEZn6UmIib0xfNzPEUOF
   A==;
X-CSE-ConnectionGUID: D1qUT6DET2qxQmtgT+nNDA==
X-CSE-MsgGUID: Nzzy3Nd/TDO/jwHg/JmVZg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7000394"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7000394"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:40:14 -0800
X-CSE-ConnectionGUID: UK6b09A9Ro2fqmcN4XUlwQ==
X-CSE-MsgGUID: +0f4euHKQoWzPPvdcFr2lQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="16255032"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.118])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 11:40:13 -0800
Date: Tue, 22 Dec 2026 21:40:10 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, mfd@lists.linux.dev,
	Lee Jones <lee@kernel.org>, correctmost <cmlists@sent.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] mfd: =?iso-8859-1?Q?int?=
 =?iso-8859-1?Q?el-lpss=3A_Register_dummy_IRQ_handler_for_I=B2?=
 =?iso-8859-1?Q?C?= host controllers
Message-ID: <ayrSGhUsPeXS50BG@ashevche-desk.local>
References: <20261219083932.1005277-1-andriy.shevchenko@linux.intel.com>
 <ayqAdy3n4ja5jHew@black.igk.intel.com>
 <ayqRWE6cOwM7aAoB@ashevche-desk.local>
 <ayqt1RxC7gRdh4qc@black.igk.intel.com>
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
In-Reply-To: <ayqt1RxC7gRdh4qc@black.igk.intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 06:05:25PM +0100, Heikki Krogerus wrote:
> On Tue, Dec 22, 2026 at 05:03:52PM +0200, Andy Shevchenko wrote:
> > On Tue, Dec 22, 2026 at 02:51:51PM +0100, Heikki Krogerus wrote:
> > > On Sat, Dec 19, 2026 at 10:39:32AM +0200, Andy Shevchenko wrote:
> > > > Some firmware leaves the GpioInt() pad of an I²C connected device, such
> > > > as a touchpad, configured in Direct IRQ mode, i.e. routed directly to
> > > > the IO-APIC line used by the LPSS I²C host controller. Until the consumer
> > > > driver reconfigures the pad, the idle level on it is seen as an asserted
> > > > interrupt that none of the LPSS child device drivers claims. When the
> > > > consumer driver probes late enough, the kernel detects an interrupt storm
> > > > and disables the line, which leaves the I²C host controller, and hence
> > > > the touchpad, non-functional.
> > > > 
> > > > Before the commit 9140ce47872b ("idma64: Don't try to serve interrupts
> > > > when device is powered off") the problem was hidden by the idma64 driver
> > > > that blindly claimed all interrupts on the line.
> > > > 
> > > > Work around this by registering a dummy shared IRQ handler for the LPSS
> > > > I²C host controllers before adding the MFD child devices, so the line is
> > > > never disabled. All of the faulty cases observed so far are with I²C
> > > > connected devices, hence limit it to the I²C host controllers.
> > > 
> > > Instead of working around the problem like this, why not just disable
> > > the Direct IRQ mode with the pads used as GpioInt()?
> > 
> > How? I would like to see problem solved this way, but I have no idea how
> > to achieve that without ugly hacks all over the kernel.
> 
> Why would we need to touch anything else except the pin controller
> driver?

Because the interrupt storm happens as soon as intel-lpss enables IRQ for a
device in question (that has the same RTE, but uses Interrupt() resource for
it). Here is the i2c host controller that has the very same RTE. If you want
to have the quirk in the pin control, you must load it before any of
intel-lpss. Which simply makes no sense to have as modules.

> I can take a look at pinctrl-intel.c. I'm pretty sure we can solve
> this in a generic fashion for platforms that have the pads described
> in ACPI.

Oh, oh, would be so nice!

> > Note, this has to be done _before_ pin control driver is even considered.
> 
> I don't understand? Why?


-- 
With Best Regards,
Andy Shevchenko


