Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796468431;
	b=bn4UUbM12FZnP2j7uU1z17QOyBiqntegD9sypMGn+SoUFNLOtMf0yAKTuEpwnAvzK4Xu
	 n5KzfgkBESm1J3CDoyiDuOPmpfS+c/cdK7jKE3oC6SF26z+GV574c9Qf3KqoihWTkNWMO
	 Hyxohd8Xdw/5sAkpzbnb/28MUjVVJBuqdpH67YcHgXNIZIk0dhQhEXns2sWtXg/nEF/zB
	 9yFbZGIPzLu71pfomQplSuUPMnypudGrZxzXWemgoEkyN9sXCUrkSkTYTG3XrXSncIcW3
	 cd8mZyJ2FpPHNsHQTXmuz48SCmrMqhkFxlYcRmJmuDXMgw7M8wonwt4ldgIiGwZZcYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468431;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=UOPXTdXYa9iJFM6pLm0w8ns7T0XKLOdBijaQhcxk+Xo=;
	b=ACxPFzlOdcU98oZ1Po7qnp7eVBvpJSJK7hN8CUcgthq6n0JcaMQoPTpjd0YwcQFoGh1V
	 8M0UroP5nroFT80cLu6biRzV+mqj/faV7Tek3nNVNuEDrIFfYBzVLq/sIsG1ifnOxQ32A
	 L0xCXSAsyVBNNOliZ3RPyDNP0I9+65LrWdK7gnnKUCV7+zMv0dYNQtAuX/awyLC2ABENK
	 1Pk9uEBzzNTxXnFZNul66N396yb6sA0rx3r05bsDtJif9Y63bbzBcLAZzrdVRhk6nlipa
	 CZFOZXoFS88RqPeOVxZFl1ZmOl+9uDls23X8Eefd95pVq9UcmT18IBThcqoLW7aqSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmIoU2Cg;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C0D606A32F
	for <mfd@lists.linux.dev>; Sat,  5 Dec 2026 11:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C0D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OmIoU2Cg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796468430; x=1828004430;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UOPXTdXYa9iJFM6pLm0w8ns7T0XKLOdBijaQhcxk+Xo=;
  b=OmIoU2CgE+HEwV16kKiNxfLxqvtfhZ/iNn864TzX18MG3Nqt/gcpNCOv
   vtuPHYn10+gip0c7QM/73IXmcmEnjhDx+Jm1VtjYtYCfWZh0YMDCgvWMO
   /WNkHkv/UoSDxhxtIPnUGOgYBLS971Hk5CoEvT/9zEcNHGQ8xbJodl9tG
   EXsfXZrwXWB8uaRS/PRr8iUhS40Y+lP9W7wI/92yOX5wQZOJn9jyfbQ5E
   rHPmG/A8NDYFKOOnmTF8n0JA2nVPRNLXbyHWzkoshWn9MOkb3T4TkCt3s
   LP0iHcZ6dhcYnRNyJHTJ0KQ9DRfRHKHMwNB3PfIh16aIPuhnkwn7HlamE
   A==;
X-CSE-ConnectionGUID: 8jbowtDGTcWl2DkWRpREDg==
X-CSE-MsgGUID: frq4ZfZeRcaFI5JGdyfrzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5327570"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5327570"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:00:30 -0800
X-CSE-ConnectionGUID: txw+icMdT7qVUXdZU2LqZA==
X-CSE-MsgGUID: p37D9arTQOuMPipfyLg3yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14271166"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.126])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 03:00:26 -0800
Date: Sat, 5 Dec 2026 13:00:24 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Julio Cesar Martinez Cibrian <cesarcibrian.ai@gmail.com>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, Lee Jones <lee@kernel.org>,
	mfd@lists.linux.dev,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-i2c@vger.kernel.org, linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org, Danilo Krummrich <dakr@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Johan Hovold <johan@kernel.org>
Subject: Re: [PATCH] mfd: core: Remove software node after unregistering
 platform device
Message-ID: <axPuyEfeVOznTgF6@ashevche-desk.local>
References: <20261204181605.22364-1-cesarcibrian.ai@gmail.com>
 <axMYwoqm-MtmhL6_@ashevche-desk.local>
 <8d70cb6010e7451c7ddbbfc448abd424@gmail.com>
 <axMgrE_z6sGNbMg2@ashevche-desk.local>
 <axMh5IiENa75aWem@google.com>
 <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
X-Mailing-List: mfd@lists.linux.dev
List-Id: <mfd.lists.linux.dev>
List-Post: <mailto:mfd@lists.linux.dev>
List-Help: <mailto:mfd+help@lists.linux.dev>
List-Subscribe: <mailto:mfd+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mfd+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mfd+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CABvj1E2Qu-LY+kFKtDa1+fE04xgQn1cPJqNpyiAeNPN5P6GQgw@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 02:29:14PM -0800, Julio Cesar Martinez Cibrian wrote:
> 
> Thanks for the guidance. I applied Dmitry's series and tested the
> plain removal reorder in mfd_remove_devices_fn() (without the v1
> shared_fwnode workaround) on top of it on my Intel LPSS /
> i2c-designware system: 10 intel-lpss + 3 i2c_designware unbind/bind
> cycles, plus the platform-device-swnode, property-entry and
> software-node-links KUnit tests. Everything passes cleanly, with no
> sysfs duplicate-filename warnings and no -EBUSY on rebind.

Good news, thanks for doing that!

> 
> Dmitry, feel free to add to your series:
> 
> Tested-by: Cesar Cibrian <cesarcibrian.ai@gmail.com>

Taking into account the process, can you reply to that thread, so the existing
tools will pick up the tag automatically?

> Moving device_remove_software_node() after platform_device_unregister()
> strictly depends on Dmitry's patch 1/3: without it, a shared ACPI
> primary node is left with a dangling fn->secondary, leading to a
> use-after-free on rebind. So the two must not be applied out of order.
> 
> How would you prefer to handle it? Dmitry, would you like to carry it
> as 4/4 in your v2? Otherwise I can send it separately with the hard
> dependency stated in the commit message. Lee, do you have a preference
> from the MFD side?

As Dmitry already answered, we are all depend on the respective maintainers.

-- 
With Best Regards,
Andy Shevchenko


