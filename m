Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798704377;
	b=EHspKPQa58+1OUpbneo8sSkauDBjNqVsWt1qYRzqq+r3TS9Z/WNeS5aB2X/23Iq1yCQk
	 JppxcTlL1s1AFS1VbAE1H/SyYFzFTO3kDo94FUaMrD/skuxYC77HH8pvI63whny61sXiG
	 gxiuoNGtHxSz9RYswIEMKM46kjTBLaQ+Te9ol4mPh/+2YmhkeZiOC83ZmJrC8VzUxanb1
	 wsBV9nLq58Zg9rT11tpm3nkAPzAlGUe1ilVdztW0T933VTJdJfcjT1dSTPPIFxsyTg8Ie
	 4TqusoKQ2qvfhWv7z+NtYiY0yn33yWeTgkapHb+T7JhUbOWYq+f0vTuATQJ+dIZ0utQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798704377;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Organization;
	bh=2bSmQN99t1weAdbysZjxqVFGtIep3OzXCmBGSoBeAGs=;
	b=Plv86BrBIwra8UKr0nto2nJ9UDgDLOA+LPi5N0rAkGYjkgOm+LJ0j7dzIYhrE1TinSIa
	 jTiZ+0o26+cDT+z5UeHkk576Qcn7OmLrIEBFWqjL80Qucm+iPwSYwdoKxdtzuvDQLr7g+
	 0+pjvlKPqLAJgLlILUQcKaU6R2UsZ7bOubOIGN1r0YTij2+OdHOQS4u985CtwahfenjRq
	 96NMcKlmdlW9ONxGEZeUoSR1ZXbRse7/O++raH8iCU6KY4Gq+653ei+3gv2tn7rwI0PXG
	 P2hVLtwUbqnYhpcP1wlMGHEc+iaefE7I2+VC67B+EezXizrfn7dcdldn5rh37btFZtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dNLtKmGv;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5116C606A31F
	for <printk@lists.linux.dev>; Thu, 31 Dec 2026 08:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5116C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dNLtKmGv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798704377; x=1830240377;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2bSmQN99t1weAdbysZjxqVFGtIep3OzXCmBGSoBeAGs=;
  b=dNLtKmGvPijm09VfMYn/g/xfbFCiZCG424mKEDD68U7Gnr0+tQyg0uGv
   DAuj+tjZJVPd2qqloJxxR4ApMKPh/ZKpDcd2Ozb38Xsz6BPsTOPWxREsF
   Sr0Zlro1wfbw4WGOzXfyNgKkrjHq0pP2LTZYgRg848kzj8o3acXGciiD9
   BEx9xzZJWAn5dYVugUzceag8XAhHv4VxaDtOJLuKpfkVHRiIjhwrV6nFY
   VMbq2dCA8gTNbVAQEEuD6TLYfziVIGQjQWEIBz2xwz/I8oN/W1gNDzFVa
   S5+nr5+cboKfWMto9sNHQipK+hJEEe0+n2hK81llGjab1PXGYIrj+BA5n
   w==;
X-CSE-ConnectionGUID: SGOXaQwxRimBNyx7zUJOUQ==
X-CSE-MsgGUID: Zz2ij/B8QU+FmhKfP1AOaw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7628639"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7628639"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:06:16 -0800
X-CSE-ConnectionGUID: Gu4q6ZnEQLWwKFajnJzQ1A==
X-CSE-MsgGUID: T/MkyFTuQGSFxlf+y1m8KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21196355"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.244.114])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 00:06:14 -0800
Date: Thu, 31 Dec 2026 10:06:11 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: John Ogness <john.ogness@linutronix.de>, Petr Mladek <pmladek@suse.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: printk@lists.linux.dev
Subject: An automatic new line with dev_*() printing macros
Message-ID: <azYM80-BH2_naTWn@ashevche-desk.local>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

Hi!

Not many developers of Linux kernel know that using dev_*() printing macros,
such as dev_err(), add a new line automatically.

This is done in the
https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L2320.

The problem I am stumbled over that this behaviour is inconsistent when
dev == NULL, id est dev_err(NULL, ...). In such a case the __dev_printk()
chooses the simply printk() which obviously can't do the same.

The question here is, do we still want auto new line or not? And do we
want to align the behaviour for NULL-device? If the answers are
- yes, we want auto new line
- yes, would be nice to have the behaviour aligned

I have an idea how to address that (not that I like it, that's why this
email and not a patch). So, the __dev_printk() calls dev_printk_emit()
in both cases (no plain printk() call anymore), but set_dev_info() does
almost nothing, except assigning a new member (say struct device *dev).
With this, the vprintk_store() may add a new line, but avoid copying dev_info
if device pointer is NULL.

https://elixir.bootlin.com/linux/v7.4/source/kernel/printk/printk.c#L2373

Looking further in the ring buffer implementation, the new member seems
not even needed, we may just zeroing the dev_info in the case of dev == NULL.

What do you think on all of this?

-- 
With Best Regards,
Andy Shevchenko


