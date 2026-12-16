Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382076;
	b=pyVrmAVz9i1WYAG2lztBAS57t+XFm0gsweErjszeUFkL6HypCna8J93N0VOjW335D8Ji
	 hTmS7Ax5zFSSFjdiZ9qIIc9ETqJNFlLGXdBcQa/ct6cDCudQHCy6xYhgkqxh6JkgKywET
	 WaU0Abhfy+XooAQOO5QGBCJttJHEBD/ryi729wJJTKwpz/CkntDfprkxzCGVPuJgP0V9c
	 6E/Sz4BRK9H5gKG/S4l8unNTRtfVg0XFQx7F1qzoWhTlcl88IstiOIoTytVipkmMtTTua
	 msO0QeAx46K2p0GPeiUU+RKuoCUyHlkn0WQmDnhF+jHKg4/zxxHzT2FMY3KnENjgeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=AKTZS/jwQL57SEaUmR5JUiuGNJ9I5+yOdPfqUDrGelg=;
	b=jTEWrReoVfgFVcR1GUiOdFYyzSYoSRFoPy5ZeGob1Xd3O3De/xPJTeuColoHpI/sZmYP
	 Wn90g4AWcZk8gQd365Yz4OQ1j/sK5j8K/XiQnF74dGE/a/8HI3waY/CRZLILxPK0fqV02
	 8hkcbD/Q4pzK71d2RBcO5ExVQXxx57v7I+dzquyvC5/9iXr6L3i6rp5X940K5J2IGlRj5
	 C/JrCk9O3iNZV8ZtYtd2ikYluM2O35l1ih6T6CrSbp+J1t1mW1MpyqQlWdqnE1mm5Mwlu
	 5wNOEGmZMz2wl9Ws3r1ODOSvk8J4UMFFxMuiOchwNN02Pm5iLFGn8KnMNd854irSqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDUOFEn6;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C871606A321
	for <printk@lists.linux.dev>; Wed, 16 Dec 2026 00:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C871606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gDUOFEn6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797382076; x=1828918076;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AKTZS/jwQL57SEaUmR5JUiuGNJ9I5+yOdPfqUDrGelg=;
  b=gDUOFEn695t0JIwrmeAq9+uPcFajWLofHk0m0pir2NUHZYlcBAF7EHIE
   /QbgRkREZfATwX5adkz4pKW1KEbLKI2xBPw87a5NG2RbD7OpUa6BuF5wS
   HP2bxos9gdSIQ/zLBFNdjQrkyomqdMkswRx2mFdb1fW9unbXDgV9i/fem
   V+8yGAK46/Kn25WMez9U72R4yBxtnmW66abB8iT/IcTLRZ6+N/wkNt4qQ
   Qqtg1iiIuectTITZN1l+lAc29J2YHC8ULh8PVYHl5rByW4iMEr9R+Aa+B
   KU/OI1FfmiOrzKf/mqbtzSsEJVVCMe5KP20wShL2oIYqGJe/nQIKK2mjb
   A==;
X-CSE-ConnectionGUID: AOrcRteMTkSk/KtRAUlY0A==
X-CSE-MsgGUID: dxE7i8QjR2+76uh6pGZSPw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6346597"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6346597"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:47:55 -0800
X-CSE-ConnectionGUID: SdSK3DjfTfKWnsxjM6iOvg==
X-CSE-MsgGUID: bRydSBRPQW6eAb548ou4og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17340820"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.244.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:47:51 -0800
Date: Wed, 16 Dec 2026 02:47:48 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>,
	Simon Horman <horms@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org, netdev@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	pmladek@suse.com, john.ogness@linutronix.de, printk@lists.linux.dev,
	kernel-team@meta.com, sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 1/4] netconsole: give the console of each
 target a unique name
Message-ID: <ayHftEEAiiK_Qp8q@ashevche-desk.local>
References: <cover.1797363782.git.chris@chrisdown.name>
 <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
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
In-Reply-To: <0048562aff42c3439efb96d03289fb056af6ed1e.1797363782.git.chris@chrisdown.name>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 15, 2026 at 07:44:19PM +0000, Chris Down wrote:
> Since commit 0d97bae9abbe ("netconsole: register one console per
> target") the console of a target is called netcons_<target name>. Only
> 15 characters of that fit in the name of a console and a target made
> through configfs always has index 0, so targets whose names start with
> the same seven characters get consoles with the same name and index.
> For example, with targets called target_alpha and target_beta:
> 
>     # grep netcons /proc/consoles
>     netcons_target_0     -W- (E  N   )
>     netcons_target_0     -W- (E  N   )
> 
> This becomes a real problem once something is keyed by the name. The
> per-console loglevel series [0] adds /sys/class/console/<name><index>
> for each console, which is also where the replay trigger for
> netconsole is expected to go [1]. With that series applied, enabling
> target_beta prints a stack trace with
> 
>     sysfs: cannot create duplicate filename '/devices/virtual/console/netcons_target_0'
> 
> and the target gets no directory there, so its loglevel can't be set.
> 
> The name of a console can only ever hold part of the target name, so
> let's leave the target name out of it. Every console is now called
> netcons_, and its index comes from an IDA which all targets share. The
> targets above become netcons_0 and netcons_1 and, with that series
> applied, get a directory each in /sys/class/console. The targets from
> netconsole= are created first, so cmdline<N> still has index N.
> 
> The index is allocated when the target is created, so the console keeps
> its name if the target is disabled and enabled again.
> 
> A target's console can no longer be guessed from the target's name, so
> the next patch shows it in configfs.
> 
> The netconsole selftests still pass.

...

> -	/* The index stays 0, printk shows the console as netcons_<name>0 */
> -	snprintf(nt->console.name, sizeof(nt->console.name), "netcons_%s",
> -		 name);

Is this a potential ABI breakage?

-- 
With Best Regards,
Andy Shevchenko


