Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912878;
	b=Q/m5+jGdpsW4OPtZq916uhqeyLBDv2Y2J22bFwtI8dt05b2L9jve0lHWHWPZR8xNCpBz
	 DnSySDzQhEVdDAOgIOkCvwKNVBGqTDV8591vetqqAG/LF7ZkXYSyjx9KLp8uLhIaP3f2P
	 n6wmjIM0tAIN1cIYKjmSmy+CdrGKwz1uTF2UauVIPebLqlUPfzRn5sz2rw7gmOk3QArgK
	 IGZ9bGrZvq70vVMlsxecODTvwjgJmnUiJCyI0lqBpoLoV/YD1ES4PHuop0dHnffYXxzIZ
	 DuYzZR5KMiY8//kPRjdAL5GqZRa2kIAATuXdl6Q4iPVRBU4f4tCxi7YaOMF4FIPJHVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912878;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=z3cA3JWSWSuMYAGL+M5nZbPJOqSM3KHXOMRNZuqnWpM=;
	b=fvqAZ+eOPerC71abibVTXWRPxIDu1chZF/Jxg/GRJi6pfnYXEWViUP4c9JK8L0ChmbTE
	 UtYJ/yvUxa/d88n7KXSpmvFgDz6fvR2MgjTN9+BHHq3BeeC8iJYl3x3SSOUAoYUKQz5nG
	 Mkrq+N+JfMUKN5c+PDGi4IJkFmppWQViGO6Lm/3XeKusmQJ5qZ3fM91yQDn/Mw722cgDe
	 XZvan4wQgpRO49CKcLb0FQ0ExYkL8xsDM3zI5n2XxFTWbeLF0Av3i9nsPSQf88KfMyjiH
	 Vb/MA6OXk2hbL1nqo+BsvbltpKZJ02yhFxtAu+4EVB1ni4JZaqfFPF/c4u9LGvGi+nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bY23+bG+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 559A6606A31A
	for <printk@lists.linux.dev>; Thu, 10 Dec 2026 14:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 559A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bY23+bG+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796912879; x=1828448879;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=z3cA3JWSWSuMYAGL+M5nZbPJOqSM3KHXOMRNZuqnWpM=;
  b=bY23+bG+T8245c9sgvoj3rrs0ekkZJ/KT9mQ8wVp2wyeb49mFT8cv5nL
   AuJpl8UjhfONX88jjlI0hr+BAtY1IoUNh2skO2VHcHctYu64o+wESrKiz
   YbhaGst4OtnoFS3MFSKRCUo4RfU8ea2fQV0IDnn91+cxtzpOyvLQfGyn+
   mmioteJa8Vwo7+/hHTh96A75kAhyvCdL0LEMJG+VGNJrk8CHbuOByGOaV
   YZFIsGmRBs/FymvvnNz6JB7Mh/O43iTzPNSVPSraf0OxH0cwJ3E0wlk3M
   3bBXs0ov98MaGRGEvJ6tIWi4zYopd/f5EiC2KeK98kLNlTsGUI/QFJFZr
   g==;
X-CSE-ConnectionGUID: bOdJmGfVRASpmU6lbzuSSA==
X-CSE-MsgGUID: gt3ZJS8LSratgbsQsrEkOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6021672"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="6021672"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:27:46 -0800
X-CSE-ConnectionGUID: noGvHtt2QYC5SMD9gsG89g==
X-CSE-MsgGUID: IejK893TQi6QKofg5tTYPw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15553496"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:27:42 -0800
Date: Thu, 10 Dec 2026 16:27:40 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com
Subject: Re: [PATCH] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
Message-ID: <axq23AxeeYscXREW@ashevche-desk.local>
References: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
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
In-Reply-To: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 09, 2026 at 04:26:48PM -0500, Chris Down wrote:
> Since commit c83a20662dd0 ("proc: Add nbcon support for
> /proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
> console, but the table in proc.rst was never updated. Let's do so.

...

>    > cat /proc/consoles
> -  tty0                 -WU (ECp)       4:7
> -  ttyS0                -W- (Ep)        4:64
> +  ttyS0                -W- (EC N  a)    4:64
> +  tty0                 -WU (E   p  )    4:1

Does this excerpt hold the syntax (exact tab and/or spaces, et cetera)?

-- 
With Best Regards,
Andy Shevchenko


